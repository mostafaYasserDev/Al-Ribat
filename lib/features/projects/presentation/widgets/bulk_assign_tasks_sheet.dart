import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/projects/application/project_metadata_facade.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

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
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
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
    final l10n = AppLocalizations.of(context);
    final targetProject = _creatingNewProject
        ? _newProjectCtrl.text.trim()
        : (effectiveProject ?? '').trim();
    final idsToAssign = _selectedIds.intersection(visibleIds);
    if (targetProject.isEmpty) {
      appSnack(context, l10n.bulkAssignPickProjectErr);
      return;
    }
    if (idsToAssign.isEmpty) {
      appSnack(context, l10n.bulkAssignPickTaskErr);
      return;
    }

    setState(() => _saving = true);
    try {
      if (_creatingNewProject &&
          ProjectGroupsService.getProjectInfo(targetProject) == null) {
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
          l10n.bulkAssignDoneSnack(idsToAssign.length, targetProject),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardBg = AppDesignTokens.cardColor(context);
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
      textDirection: Directionality.of(context),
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
              AppSheetHeader(
                icon: Icons.checklist_rtl_rounded,
                title: l10n.bulkAssignTitle,
                subtitle: l10n.bulkAssignSubtitle,
              ),
              if (widget.initialProjectName == null) ...[
                Padding(
                  padding:
                      const EdgeInsetsDirectional.only(start: 16, bottom: 6),
                  child: Text(
                    l10n.bulkAssignTargetProject,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface.withValues(alpha: 0.55),
                    ),
                  ),
                ),
                EdgeFadeHorizontalList(
                  children: [
                    for (final p in knownProjects)
                      SelectablePill(
                        label: p,
                        icon: Icons.folder_rounded,
                        selected: !_creatingNewProject && currentProject == p,
                        color: colorScheme.primary,
                        onTap: () => setState(() {
                          _creatingNewProject = false;
                          _selectedProject = p;
                          _selectedGroup = null;
                        }),
                      ),
                    SelectablePill(
                      label: l10n.bulkAssignNewProject,
                      icon: Icons.add_rounded,
                      selected: _creatingNewProject,
                      color: colorScheme.primary,
                      onTap: () => setState(() {
                        _creatingNewProject = true;
                        _selectedGroup = null;
                      }),
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: AppDesignTokens.normal,
                  curve: AppDesignTokens.easeOut,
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
                              hintText: l10n.bulkAssignNewProjectHint,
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
              if (groupNames.isNotEmpty) ...[
                Padding(
                  padding:
                      const EdgeInsetsDirectional.only(start: 16, bottom: 6),
                  child: Text(
                    l10n.bulkAssignGroupLabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface.withValues(alpha: 0.55),
                    ),
                  ),
                ),
                EdgeFadeHorizontalList(
                  height: 34,
                  spacing: 7,
                  children: [
                    SelectablePill(
                      label: l10n.projectGeneralTasks,
                      selected: _selectedGroup == null,
                      color: colorScheme.primary,
                      compact: true,
                      onTap: () => setState(() => _selectedGroup = null),
                    ),
                    for (final gName in groupNames)
                      SelectablePill(
                        label: gName,
                        selected: _selectedGroup == gName,
                        color: colorScheme.primary,
                        compact: true,
                        onTap: () => setState(() => _selectedGroup = gName),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: l10n.bulkAssignSearchHint,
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
                      borderRadius:
                          BorderRadius.circular(AppDesignTokens.radiusControl),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 7,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (unassignedIds.isNotEmpty)
                            _QuickActionPill(
                              label: allUnassignedSelected
                                  ? l10n.bulkAssignClearUnassigned
                                  : l10n.bulkAssignUnassignedCount(
                                      unassignedIds.length,
                                    ),
                              active: allUnassignedSelected,
                              color: colorScheme.primary,
                              onTap: () => setState(() {
                                if (allUnassignedSelected) {
                                  _selectedIds.removeAll(unassignedIds);
                                } else {
                                  _selectedIds.addAll(unassignedIds);
                                }
                              }),
                            ),
                          if (filteredIds.isNotEmpty)
                            _QuickActionPill(
                              label: allFilteredSelected
                                  ? l10n.bulkAssignClearAll
                                  : l10n.bulkAssignSelectAll,
                              active: allFilteredSelected,
                              color: colorScheme.primary,
                              onTap: () => setState(() {
                                if (allFilteredSelected) {
                                  _selectedIds.removeAll(filteredIds);
                                } else {
                                  _selectedIds.addAll(filteredIds);
                                }
                              }),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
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
                          l10n.bulkAssignSelectedCount(selectedCount),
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
                              l10n.bulkAssignEmpty,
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
                          InsetGroupedCard(
                            borderRadius: 18,
                            elevationShadow: false,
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
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  border: Border(
                    top: BorderSide(
                      color: AppDesignTokens.hairlineColor(context),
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
                        ? l10n.bulkAssignMoving
                        : selectedCount == 0
                            ? l10n.bulkAssignChooseTasks
                            : l10n.bulkAssignMoveCount(selectedCount),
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
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: AppDesignTokens.fast,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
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
              CircularCheckToggle(checked: selected, color: accent),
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
                        isUnassigned
                            ? AppLocalizations.of(context).triageNoProject
                            : projectName,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: isUnassigned
                              ? colorScheme.onSurface.withValues(alpha: 0.52)
                              : accent,
                        ),
                      ),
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
