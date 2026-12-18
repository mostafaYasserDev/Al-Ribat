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
    final theme = Theme.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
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
      final navigator = Navigator.of(context);
      final rootContext = navigator.context;
      navigator.pop();
      if (rootContext.mounted) {
        appSnack(
          rootContext,
          'تم نقل ${idsToAssign.length} مهام إلى مشروع «$targetProject».',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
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
    final filteredIds = filtered.map((a) => a.id).toSet();
    final selectedCount = _selectedIds.intersection(eligibleIds).length;
    final allUnassignedSelected =
        unassignedIds.isNotEmpty && unassignedIds.every(_selectedIds.contains);
    final allFilteredSelected =
        filteredIds.isNotEmpty && filteredIds.every(_selectedIds.contains);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        minChildSize: 0.52,
        maxChildSize: 0.94,
        builder: (context, scrollCtrl) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 8),
                  width: 38,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurface.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(
                        Icons.checklist_rtl_rounded,
                        color: colorScheme.primary,
                        size: 21,
                      ),
                    ),
                    const SizedBox(width: 12),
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
                            'اختر المهام وانقلها دفعة واحدة مع حفظ سجلها',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.58),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.close_rounded,
                        color: colorScheme.onSurface.withValues(alpha: 0.55),
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),

              // Project Selector
              if (widget.initialProjectName == null) ...[
                Padding(
                  padding:
                      const EdgeInsetsDirectional.only(start: 16, bottom: 6),
                  child: Text(
                    'المشروع المستهدف',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface.withValues(alpha: 0.55),
                    ),
                  ),
                ),
                SizedBox(
                  height: 36,
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.transparent,
                        Colors.white,
                        Colors.white,
                        Colors.transparent,
                      ],
                      stops: [0.0, 0.04, 0.96, 1.0],
                    ).createShader(bounds),
                    blendMode: BlendMode.dstIn,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        for (final p in knownProjects) ...[
                          _SelectablePill(
                            label: p,
                            icon: Icons.folder_rounded,
                            selected:
                                !_creatingNewProject && currentProject == p,
                            color: colorScheme.primary,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _creatingNewProject = false;
                                _selectedProject = p;
                                _selectedGroup = null;
                              });
                            },
                          ),
                          const SizedBox(width: 8),
                        ],
                        _SelectablePill(
                          label: 'مشروع جديد',
                          icon: Icons.add_rounded,
                          selected: _creatingNewProject,
                          color: colorScheme.primary,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() {
                              _creatingNewProject = true;
                              _selectedGroup = null;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  child: _creatingNewProject
                      ? Padding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          child: TextField(
                            controller: _newProjectCtrl,
                            autofocus: true,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: 'اسم المشروع الجديد (مثال: حفظ القرآن)',
                              isDense: true,
                              filled: true,
                              fillColor: cardBg,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                                borderSide: BorderSide(
                                  color: colorScheme.primary
                                      .withValues(alpha: 0.28),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                                borderSide: BorderSide(
                                  color: colorScheme.primary,
                                  width: 1.3,
                                ),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                const SizedBox(height: 10),
              ],

              // Group Selector
              if (groupNames.isNotEmpty) ...[
                Padding(
                  padding:
                      const EdgeInsetsDirectional.only(start: 16, bottom: 6),
                  child: Text(
                    'المجموعة داخل المشروع',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface.withValues(alpha: 0.55),
                    ),
                  ),
                ),
                SizedBox(
                  height: 34,
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.transparent,
                        Colors.white,
                        Colors.white,
                        Colors.transparent,
                      ],
                      stops: [0.0, 0.04, 0.96, 1.0],
                    ).createShader(bounds),
                    blendMode: BlendMode.dstIn,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _SelectablePill(
                          label: 'مهام عامة',
                          selected: _selectedGroup == null,
                          color: colorScheme.primary,
                          compact: true,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() => _selectedGroup = null);
                          },
                        ),
                        const SizedBox(width: 7),
                        for (final gName in groupNames) ...[
                          _SelectablePill(
                            label: gName,
                            selected: _selectedGroup == gName,
                            color: colorScheme.primary,
                            compact: true,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() => _selectedGroup = gName);
                            },
                          ),
                          const SizedBox(width: 7),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Search Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن مهمة أو مشروع...',
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: colorScheme.onSurface.withValues(alpha: 0.45),
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHighest
                        .withValues(alpha: isDark ? 0.35 : 0.55),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // Quick Selection Actions Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                child: Row(
                  children: [
                    if (unassignedIds.isNotEmpty) ...[
                      _QuickActionPill(
                        label: allUnassignedSelected
                            ? 'إلغاء غير المصنفة'
                            : 'غير المصنفة (${unassignedIds.length})',
                        active: allUnassignedSelected,
                        color: colorScheme.primary,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (allUnassignedSelected) {
                              _selectedIds.removeAll(unassignedIds);
                            } else {
                              _selectedIds.addAll(unassignedIds);
                            }
                          });
                        },
                      ),
                      const SizedBox(width: 7),
                    ],
                    if (filteredIds.isNotEmpty)
                      _QuickActionPill(
                        label:
                            allFilteredSelected ? 'إلغاء الكل' : 'تحديد الكل',
                        active: allFilteredSelected,
                        color: colorScheme.primary,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (allFilteredSelected) {
                              _selectedIds.removeAll(filteredIds);
                            } else {
                              _selectedIds.addAll(filteredIds);
                            }
                          });
                        },
                      ),
                    const Spacer(),
                    if (selectedCount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$selectedCount محددة',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Tasks Inset Grouped List
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.task_alt_rounded,
                              size: 38,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.25),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'لا توجد مهام متاحة للنقل حالياً',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.5),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView(
                        controller: scrollCtrl,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: cardBg,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: colorScheme.onSurface
                                    .withValues(alpha: isDark ? 0.08 : 0.06),
                                width: 0.8,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              children: [
                                for (var i = 0; i < filtered.length; i++) ...[
                                  _TaskSelectRow(
                                    activity: filtered[i],
                                    selected:
                                        _selectedIds.contains(filtered[i].id),
                                    accent: colorScheme.primary,
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      setState(() {
                                        final id = filtered[i].id;
                                        if (_selectedIds.contains(id)) {
                                          _selectedIds.remove(id);
                                        } else {
                                          _selectedIds.add(id);
                                        }
                                      });
                                    },
                                  ),
                                  if (i < filtered.length - 1)
                                    Divider(
                                      height: 0.6,
                                      thickness: 0.6,
                                      indent: 50,
                                      color: colorScheme.onSurface
                                          .withValues(alpha: 0.07),
                                    ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
              ),

              // Bottom Action Button
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  border: Border(
                    top: BorderSide(
                      color: colorScheme.onSurface
                          .withValues(alpha: isDark ? 0.08 : 0.06),
                      width: 0.6,
                    ),
                  ),
                ),
                child: FilledButton.icon(
                  onPressed: _saving || selectedCount == 0
                      ? null
                      : () => _submit(currentProject, eligibleIds),
                  icon: _saving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.drive_file_move_rounded, size: 19),
                  style: FilledButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.7),
                    disabledForegroundColor:
                        colorScheme.onSurface.withValues(alpha: 0.42),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  label: Text(
                    _saving
                        ? 'جاري النقل...'
                        : selectedCount == 0
                            ? 'اختر المهام للنقل'
                            : 'نقل ($selectedCount) إلى المشروع',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectablePill extends StatelessWidget {
  const _SelectablePill({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
    this.icon,
    this.compact = false,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 11 : 12,
          vertical: compact ? 6 : 7,
        ),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: isDark ? 0.24 : 0.13)
              : colorScheme.surfaceContainerHighest
                  .withValues(alpha: isDark ? 0.35 : 0.55),
          borderRadius: BorderRadius.circular(compact ? 11 : 12),
          border: Border.all(
            color: selected
                ? color.withValues(alpha: 0.55)
                : colorScheme.onSurface.withValues(alpha: 0.06),
            width: selected ? 1.1 : 0.7,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                selected ? Icons.check_circle_rounded : icon,
                size: 14.5,
                color: selected
                    ? color
                    : colorScheme.onSurface.withValues(alpha: 0.58),
              ),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: compact ? 12 : 12.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                color: selected
                    ? color
                    : colorScheme.onSurface.withValues(alpha: 0.78),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionPill extends StatelessWidget {
  const _QuickActionPill({
    required this.label,
    required this.active,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool active;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active
              ? color.withValues(alpha: 0.14)
              : onSurface.withValues(alpha: 0.055),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: active ? color : onSurface.withValues(alpha: 0.68),
          ),
        ),
      ),
    );
  }
}

class _TaskSelectRow extends StatelessWidget {
  const _TaskSelectRow({
    required this.activity,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final ActivityItem activity;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final projectName = (activity.projectName ?? '').trim();
    final isUnassigned = projectName.isEmpty;

    return Material(
      color: selected
          ? accent.withValues(alpha: isDark ? 0.11 : 0.06)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                width: 23,
                height: 23,
                decoration: BoxDecoration(
                  color: selected ? accent : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? accent
                        : colorScheme.onSurface.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: Colors.white,
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.title,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: isUnassigned
                                ? colorScheme.onSurface.withValues(alpha: 0.055)
                                : accent.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            isUnassigned ? 'بدون مشروع' : projectName,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: isUnassigned
                                  ? colorScheme.onSurface
                                      .withValues(alpha: 0.52)
                                  : accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
