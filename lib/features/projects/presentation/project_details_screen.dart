import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui/error_view.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/presentation/widgets/add_activity_sheet.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../application/project_metadata_facade.dart';
import '../domain/project_aggregate.dart';
import 'project_aggregate_ui.dart';
import 'widgets/anchored_popover.dart';
import 'widgets/bulk_assign_tasks_sheet.dart';
import 'widgets/project_details_dialogs.dart';
import 'widgets/project_details_header.dart';
import 'widgets/project_group_accordion.dart';
import 'widgets/project_task_actions.dart';
import 'widgets/share_project_sheet.dart';

class ProjectDetailsScreen extends ConsumerStatefulWidget {
  const ProjectDetailsScreen({super.key, required this.projectName});
  final String projectName;

  @override
  ConsumerState<ProjectDetailsScreen> createState() =>
      _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends ConsumerState<ProjectDetailsScreen> {
  late String _currentProjectName;

  @override
  void initState() {
    super.initState();
    _currentProjectName = widget.projectName;
  }

  Future<void> _handleRenameProject(String projName) async {
    final newName =
        await ProjectDetailsDialogs.showRename(context, ref, projName);
    if (newName != null && newName.isNotEmpty && mounted) {
      setState(() => _currentProjectName = newName);
      appSnack(
        context,
        AppLocalizations.of(context).projectRenamedSnack(newName),
      );
    }
  }

  Future<void> _handleDeleteProject(String projName) async {
    final deleted =
        await ProjectDetailsDialogs.showDelete(context, ref, projName);
    if (deleted && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final projectsAsync = ref.watch(projectsProvider);
    return projectsAsync.when(
      loading: () => Directionality(
        textDirection: Directionality.of(context),
        child: Scaffold(
          appBar: AppBar(title: Text(_currentProjectName)),
          body: const Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (err, _) => Directionality(
        textDirection: Directionality.of(context),
        child: Scaffold(
          appBar: AppBar(title: Text(_currentProjectName)),
          body: AppErrorView(
            error: err,
            onRetry: () => ref.invalidate(activitiesProvider),
          ),
        ),
      ),
      data: (all) => _buildLoaded(context, all),
    );
  }

  Widget _buildLoaded(BuildContext context, List<ProjectAggregate> all) {
    final proj = all.where((p) => p.name == _currentProjectName).firstOrNull;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    if (proj == null) {
      return Directionality(
        textDirection: Directionality.of(context),
        child: Scaffold(
          appBar: AppBar(title: Text(_currentProjectName)),
          body: Center(child: Text(l10n.projectNotFound)),
        ),
      );
    }

    final savedGroups = ProjectGroupsService.getGroups(proj.name);
    final groupMap = <String, List<ActivityItem>>{};
    for (final sg in savedGroups) {
      groupMap[sg.name] = proj.groups[sg.name] ?? [];
    }
    for (final g in proj.groups.keys) {
      groupMap.putIfAbsent(g, () => proj.groups[g]!);
    }

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverAppBar(
              pinned: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: theme.scaffoldBackgroundColor,
              title: Text(
                proj.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: Builder(
                    builder: (btnCtx) => GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.lightImpact();
                        showAnchoredPopover<void>(
                          btnCtx,
                          width: 215,
                          preferAbove: false,
                          anchorRadius: 12,
                          builder: (popCtx) => Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              PopoverActionRow(
                                icon: Icons.playlist_add_check_rounded,
                                color: const Color(0xFF0F3D2E),
                                label: l10n.projectAddExistingTasks,
                                onTap: () {
                                  Navigator.pop(popCtx);
                                  BulkAssignTasksSheet.open(
                                    context,
                                    initialProjectName: proj.name,
                                  );
                                },
                              ),
                              Divider(
                                height: 0.6,
                                thickness: 0.6,
                                indent: 52,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.08),
                              ),
                              PopoverActionRow(
                                icon: Icons.share_rounded,
                                color: const Color(0xFF34C759),
                                label: l10n.projShareMenuLabel,
                                onTap: () {
                                  Navigator.pop(popCtx);
                                  ShareProjectSheet.open(
                                    context,
                                    project: proj,
                                  );
                                },
                              ),
                              Divider(
                                height: 0.6,
                                thickness: 0.6,
                                indent: 52,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.08),
                              ),
                              Builder(
                                builder: (_) {
                                  final curSettings =
                                      ref.read(settingsProvider).valueOrNull ??
                                          AppSettings.defaults;
                                  final isShown = curSettings
                                      .isProjectVisibleOnHome(proj.name);
                                  return PopoverActionRow(
                                    icon: isShown
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: const Color(0xFF5856D6),
                                    label: isShown
                                        ? l10n.projectHideFromHomeLabel
                                        : l10n.projectShowOnHomeLabel,
                                    onTap: () async {
                                      Navigator.pop(popCtx);
                                      final nextOverrides =
                                          Map<String, bool>.from(
                                        curSettings.projectHomeVisibility,
                                      );
                                      final key = proj.name.trim();
                                      final target = !isShown;
                                      if (target ==
                                          curSettings.showProjectTasksOnHome) {
                                        nextOverrides.remove(key);
                                      } else {
                                        nextOverrides[key] = target;
                                      }
                                      await ref
                                          .read(settingsProvider.notifier)
                                          .updateSettings(
                                            curSettings.copyWith(
                                              projectHomeVisibility:
                                                  nextOverrides,
                                            ),
                                          );
                                      if (context.mounted) {
                                        appSnack(
                                          context,
                                          target
                                              ? l10n.projectShownOnHomeSnack(
                                                  proj.name,
                                                )
                                              : l10n.projectHiddenFromHomeSnack(
                                                  proj.name,
                                                ),
                                        );
                                      }
                                    },
                                  );
                                },
                              ),
                              Divider(
                                height: 0.6,
                                thickness: 0.6,
                                indent: 52,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.08),
                              ),
                              PopoverActionRow(
                                icon: Icons.edit_outlined,
                                color: const Color(0xFF007AFF),
                                label: l10n.projectRenameTitle,
                                onTap: () {
                                  Navigator.pop(popCtx);
                                  _handleRenameProject(proj.name);
                                },
                              ),
                              Divider(
                                height: 0.6,
                                thickness: 0.6,
                                indent: 52,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.08),
                              ),
                              PopoverActionRow(
                                icon: Icons.delete_outline_rounded,
                                color: const Color(0xFFFF3B30),
                                label: l10n.projectDeleteMenuLabel,
                                isDestructive: true,
                                onTap: () {
                                  Navigator.pop(popCtx);
                                  _handleDeleteProject(proj.name);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF152036)
                              : theme.colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.more_horiz_rounded,
                          size: 20,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(0.6),
                child: Container(
                  height: 0.6,
                  color: theme.colorScheme.onSurface
                      .withValues(alpha: isDark ? 0.08 : 0.06),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 40),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  ProjectDetailsHeader(
                    project: proj,
                    onRename: () => _handleRenameProject(proj.name),
                    onDelete: () => _handleDeleteProject(proj.name),
                  ),
                  const SizedBox(height: 16),
                  if (groupMap.isEmpty && proj.generalTasks.isEmpty) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 26,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: isDark ? 0.08 : 0.07),
                          width: 0.7,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: proj.color.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.folder_open_rounded,
                              size: 28,
                              color: proj.color,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            l10n.projectEmptyGroupsTitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.projectEmptyGroupsSub,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.55),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (groupMap.isNotEmpty)
                    ReorderableListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      buildDefaultDragHandles: false,
                      itemCount: groupMap.length,
                      onReorderItem: (oldIndex, newIndex) async {
                        final names = groupMap.keys.toList();
                        final moved = names.removeAt(oldIndex);
                        names.insert(newIndex.clamp(0, names.length), moved);
                        HapticFeedback.selectionClick();
                        await ProjectGroupsService.saveGroupsOrder(
                          proj.name,
                          names,
                        );
                        if (mounted) setState(() {});
                      },
                      itemBuilder: (context, index) {
                        final entry = groupMap.entries.elementAt(index);
                        final desc = savedGroups
                            .where((g) => g.name == entry.key)
                            .firstOrNull
                            ?.description;
                        return ProjectGroupAccordion(
                          key: ValueKey('group_${entry.key}'),
                          groupName: entry.key,
                          description: desc,
                          tasks: entry.value,
                          color: proj.color,
                          dragHandle: ReorderableDragStartListener(
                            index: index,
                            child: Icon(
                              Icons.drag_indicator_rounded,
                              size: 18,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.38),
                            ),
                          ),
                          onToggleDone: (t) =>
                              ProjectTaskActions.toggleDone(context, ref, t),
                          onOpenDetails: (t, anchorCtx) =>
                              ProjectTaskActions.openDetails(anchorCtx, ref, t),
                          onAddTask: () =>
                              _openAddTaskSheet(proj.name, entry.key),
                          onRenameGroup: (anchorCtx) => _openRenameGroupPopover(
                            anchorCtx,
                            proj.name,
                            entry.key,
                          ),
                          onReorderTasks: (oldIdx, newIdx) {
                            ref.read(activitiesProvider.notifier).reorder(
                                  entry.value[oldIdx],
                                  newIdx,
                                  entry.value,
                                );
                          },
                        );
                      },
                    ),
                  if (proj.generalTasks.isNotEmpty)
                    ProjectGroupAccordion(
                      groupName: l10n.projectGeneralTasks,
                      description: l10n.projectGeneralTasksSub,
                      tasks: proj.generalTasks,
                      color: proj.color,
                      onToggleDone: (t) =>
                          ProjectTaskActions.toggleDone(context, ref, t),
                      onOpenDetails: (t, anchorCtx) =>
                          ProjectTaskActions.openDetails(anchorCtx, ref, t),
                      onAddTask: () => _openAddTaskSheet(proj.name, null),
                      onReorderTasks: (oldIdx, newIdx) {
                        ref.read(activitiesProvider.notifier).reorder(
                              proj.generalTasks[oldIdx],
                              newIdx,
                              proj.generalTasks,
                            );
                      },
                    ),
                  const SizedBox(height: 4),
                  _AddGroupActionCard(
                    accentColor: proj.color,
                    onTap: () => ProjectDetailsDialogs.showAddGroup(
                      context,
                      ref,
                      proj.name,
                      () {
                        if (mounted) setState(() {});
                      },
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openRenameGroupPopover(
    BuildContext anchorCtx,
    String projectName,
    String oldName,
  ) {
    showAnchoredPopover<void>(
      anchorCtx,
      width: 268,
      preferAbove: false,
      anchorRadius: 8,
      builder: (popCtx) => _RenameGroupPopoverBody(
        projectName: projectName,
        oldName: oldName,
        ref: ref,
        onDone: (msg) {
          if (mounted) {
            setState(() {});
            appSnack(context, msg);
          }
        },
      ),
    );
  }

  void _openAddTaskSheet(String projectName, String? groupName) {
    AddActivitySheet.open(
      context,
      initialProject: projectName,
      initialGroup: groupName,
      isIndependentInitial: true,
      onSave: (activity) async {
        await ref.read(activitiesProvider.notifier).addActivity(activity);
        lightSuccessHaptic();
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          final target = activity.groupName ?? l10n.projectGeneralTasks;
          appSnack(context, l10n.projectTaskAddedTo(target));
        }
        return true;
      },
    );
  }
}

class _RenameGroupPopoverBody extends StatefulWidget {
  const _RenameGroupPopoverBody({
    required this.projectName,
    required this.oldName,
    required this.ref,
    required this.onDone,
  });

  final String projectName;
  final String oldName;
  final WidgetRef ref;
  final ValueChanged<String> onDone;

  @override
  State<_RenameGroupPopoverBody> createState() =>
      _RenameGroupPopoverBodyState();
}

class _RenameGroupPopoverBodyState extends State<_RenameGroupPopoverBody> {
  late final TextEditingController _ctrl;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.oldName);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _rename() async {
    final newName = _ctrl.text.trim();
    if (newName.isEmpty || newName == widget.oldName.trim()) {
      Navigator.pop(context);
      return;
    }
    setState(() => _busy = true);
    try {
      await widget.ref
          .read(activitiesProvider.notifier)
          .renameGroup(widget.projectName, widget.oldName, newName);
      if (mounted) {
        final msg =
            AppLocalizations.of(context).projectGroupRenamedSnack(newName);
        Navigator.pop(context);
        widget.onDone(msg);
      }
    } catch (e) {
      if (mounted) appError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await widget.ref.read(activitiesProvider.notifier).deleteGroup(
            widget.projectName,
            widget.oldName,
            deleteActivities: false,
          );
      if (mounted) {
        final msg = AppLocalizations.of(context).projectGroupDeletedSnack;
        Navigator.pop(context);
        widget.onDone(msg);
      }
    } catch (e) {
      if (mounted) appError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.projectGroupEditTitle,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _ctrl,
            autofocus: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _rename(),
            decoration: InputDecoration(
              hintText: l10n.projectGroupNewNameHint,
              hintStyle: TextStyle(
                fontSize: 12.5,
                color: colorScheme.onSurface.withValues(alpha: 0.36),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: _busy ? null : _rename,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    l10n.brainDumpBtnSave,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: l10n.projectGroupDeleteTooltip,
                onPressed: _busy ? null : _delete,
                style: IconButton.styleFrom(
                  backgroundColor:
                      const Color(0xFFFF3B30).withValues(alpha: 0.14),
                  foregroundColor: const Color(0xFFFF3B30),
                ),
                icon: const Icon(Icons.delete_outline_rounded, size: 19),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddGroupActionCard extends StatefulWidget {
  const _AddGroupActionCard({
    required this.accentColor,
    required this.onTap,
  });

  final Color accentColor;
  final VoidCallback onTap;

  @override
  State<_AddGroupActionCard> createState() => _AddGroupActionCardState();
}

class _AddGroupActionCardState extends State<_AddGroupActionCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return AnimatedScale(
      scale: _pressed ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 90),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: theme.colorScheme.onSurface
                .withValues(alpha: isDark ? 0.08 : 0.07),
            width: 0.7,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onHighlightChanged: (v) {
              if (_pressed != v) setState(() => _pressed = v);
            },
            onTap: () {
              HapticFeedback.lightImpact();
              widget.onTap();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: widget.accentColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      Icons.add_rounded,
                      size: 20,
                      color: widget.accentColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context).projectAddNewGroupCard,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        color: widget.accentColor,
                      ),
                    ),
                  ),
                  Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    size: 20,
                    color: widget.accentColor.withValues(alpha: 0.7),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
