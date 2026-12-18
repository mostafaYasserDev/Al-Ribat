import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/projects/data/project_metadata_service.dart';

/// Bottom sheet allowing users to select multiple existing tasks and assign
/// them to a project (and optional group) in one action.
class BulkAssignTasksSheet extends ConsumerStatefulWidget {
  const BulkAssignTasksSheet({
    super.key,
    this.initialProjectName,
    this.initialGroupName,
  });

  final String? initialProjectName;
  final String? initialGroupName;

  static Future<void> open(
    BuildContext context, {
    String? initialProjectName,
    String? initialGroupName,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => BulkAssignTasksSheet(
        initialProjectName: initialProjectName,
        initialGroupName: initialGroupName,
      ),
    );
  }

  @override
  ConsumerState<BulkAssignTasksSheet> createState() =>
      _BulkAssignTasksSheetState();
}

class _BulkAssignTasksSheetState extends ConsumerState<BulkAssignTasksSheet> {
  final Set<String> _selectedIds = {};
  final TextEditingController _searchCtrl = TextEditingController();
  final TextEditingController _newProjectCtrl = TextEditingController();
  String? _selectedProject;
  String? _selectedGroup;
  bool _creatingNewProject = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _selectedProject = widget.initialProjectName;
    _selectedGroup = widget.initialGroupName;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _newProjectCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit(
    String? effectiveProject,
    Set<String> visibleIds,
  ) async {
    final targetProject = _creatingNewProject
        ? _newProjectCtrl.text.trim()
        : (effectiveProject ?? '').trim();
    final idsToAssign = _selectedIds.intersection(visibleIds);
    if (targetProject.isEmpty) {
      appSnack(context, 'اختر مشروعاً أو اكتب اسم مشروع جديد أولاً.');
      return;
    }
    if (idsToAssign.isEmpty) {
      appSnack(context, 'اختر مهمة واحدة على الأقل لنقلها.');
      return;
    }

    setState(() => _saving = true);
    try {
      if (_creatingNewProject) {
        await ProjectGroupsService.saveProjectInfo(targetProject);
      }
      await ref.read(activitiesProvider.notifier).bulkAssignProject(
            idsToAssign,
            targetProject,
            groupName: _selectedGroup,
          );
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      final messenger = ScaffoldMessenger.maybeOf(context);
      Navigator.pop(context);
      messenger?.showSnackBar(
        SnackBar(
          content: Text(
            'تم نقل ${idsToAssign.length} مهام إلى مشروع «$targetProject».',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final allActs =
        ref.watch(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
    final knownProjects = <String>{
      ...ProjectGroupsService.getAllProjectNames(),
      for (final a in allActs)
        if ((a.projectName ?? '').trim().isNotEmpty) a.projectName!.trim(),
    }.toList()
      ..sort();

    final currentProject = _creatingNewProject
        ? null
        : (_selectedProject ?? knownProjects.firstOrNull);
    final groupNames = <String>{
      if (currentProject != null) ...[
        ...ProjectGroupsService.getGroups(currentProject).map((g) => g.name),
        for (final a in allActs)
          if (a.projectName?.trim() == currentProject &&
              (a.groupName ?? '').trim().isNotEmpty)
            a.groupName!.trim(),
      ],
    }.toList()
      ..sort();

    final query = _searchCtrl.text.trim().toLowerCase();
    final eligible = allActs.where((a) {
      if (currentProject != null &&
          a.projectName?.trim() == currentProject &&
          (a.groupName?.trim() ?? '') == (_selectedGroup ?? '')) {
        return false;
      }
      return true;
    }).toList();
    final eligibleIds = eligible.map((a) => a.id).toSet();
    final filtered = eligible.where((a) {
      if (query.isEmpty) return true;
      return a.title.toLowerCase().contains(query) ||
          (a.projectName ?? '').toLowerCase().contains(query);
    }).toList()
      ..sort((a, b) {
        final aUnassigned = (a.projectName ?? '').trim().isEmpty ? 0 : 1;
        final bUnassigned = (b.projectName ?? '').trim().isEmpty ? 0 : 1;
        if (aUnassigned != bUnassigned) {
          return aUnassigned.compareTo(bUnassigned);
        }
        return a.orderIndex.compareTo(b.orderIndex);
      });

    final unassignedIds = filtered
        .where((a) => (a.projectName ?? '').trim().isEmpty)
        .map((a) => a.id)
        .toSet();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.82,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (context, scrollCtrl) => Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            0,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.checklist_rtl_rounded,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'توزيع المهام على مشروع',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'اختر عدة مهام وانقلها دفعة واحدة مع الحفاظ على سجلها',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (widget.initialProjectName == null) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final p in knownProjects)
                      ChoiceChip(
                        label: Text(p),
                        selected: !_creatingNewProject && currentProject == p,
                        onSelected: (_) {
                          setState(() {
                            _creatingNewProject = false;
                            _selectedProject = p;
                            _selectedGroup = null;
                          });
                        },
                      ),
                    ActionChip(
                      avatar: const Icon(Icons.add_rounded, size: 16),
                      label: const Text('مشروع جديد'),
                      onPressed: () {
                        setState(() {
                          _creatingNewProject = true;
                          _selectedGroup = null;
                        });
                      },
                    ),
                  ],
                ),
                if (_creatingNewProject) ...[
                  const SizedBox(height: 10),
                  TextField(
                    controller: _newProjectCtrl,
                    decoration: const InputDecoration(
                      labelText: 'اسم المشروع الجديد',
                      hintText: 'مثال: حفظ القرآن / العمل',
                    ),
                  ),
                ],
                const SizedBox(height: 10),
              ],
              if (groupNames.isNotEmpty) ...[
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: const Text('مهام عامة'),
                        selected: _selectedGroup == null,
                        onSelected: (_) =>
                            setState(() => _selectedGroup = null),
                      ),
                      const SizedBox(width: 8),
                      for (final gName in groupNames) ...[
                        ChoiceChip(
                          label: Text(gName),
                          selected: _selectedGroup == gName,
                          onSelected: (_) =>
                              setState(() => _selectedGroup = gName),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'ابحث عن مهمة…',
                        prefixIcon: Icon(Icons.search_rounded, size: 20),
                        isDense: true,
                      ),
                    ),
                  ),
                  if (unassignedIds.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          if (unassignedIds.every(_selectedIds.contains)) {
                            _selectedIds.removeAll(unassignedIds);
                          } else {
                            _selectedIds.addAll(unassignedIds);
                          }
                        });
                      },
                      child: Text(
                        unassignedIds.every(_selectedIds.contains)
                            ? 'إلغاء غير المصنفة'
                            : 'تحديد غير المصنفة',
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Text(
                          'لا توجد مهام متاحة للنقل حالياً.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.5),
                          ),
                        ),
                      )
                    : ListView.separated(
                        controller: scrollCtrl,
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => Divider(
                          height: 0.6,
                          color: colorScheme.onSurface.withValues(alpha: 0.08),
                        ),
                        itemBuilder: (context, index) {
                          final act = filtered[index];
                          final checked = _selectedIds.contains(act.id);
                          final currentProj =
                              (act.projectName ?? '').trim().isEmpty
                                  ? 'بدون مشروع'
                                  : act.projectName!;
                          return CheckboxListTile(
                            value: checked,
                            onChanged: (val) {
                              HapticFeedback.selectionClick();
                              setState(() {
                                if (val == true) {
                                  _selectedIds.add(act.id);
                                } else {
                                  _selectedIds.remove(act.id);
                                }
                              });
                            },
                            title: Text(
                              act.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              currentProj,
                              style: TextStyle(
                                fontSize: 12,
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.55),
                              ),
                            ),
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                          );
                        },
                      ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: _saving
                    ? null
                    : () => _submit(
                          currentProject,
                          eligibleIds,
                        ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  _saving
                      ? 'جاري النقل…'
                      : 'نقل (${_selectedIds.intersection(eligibleIds).length}) إلى المشروع',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
