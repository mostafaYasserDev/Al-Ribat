import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/core/ui/error_view.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_action_sheet.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../application/project_metadata_facade.dart';
import 'project_details_screen.dart';
import 'widgets/general_tasks_bottom_card.dart';
import 'widgets/new_project_dialog.dart';
import 'widgets/project_task_actions.dart';
import 'widgets/project_templates_sheet.dart';
import 'widgets/bulk_assign_tasks_sheet.dart';
import 'widgets/import_project_sheet.dart';
import 'widgets/projects_grid_view.dart';

class ProjectsScreen extends ConsumerStatefulWidget {
  const ProjectsScreen({super.key});

  @override
  ConsumerState<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends ConsumerState<ProjectsScreen> {
  final _menuBtnKey = GlobalKey();

  Future<void> _openActionsMenu(
    BuildContext context, {
    required int ungroupedCount,
  }) async {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final choice = await showAnchoredSettingsMenu<String>(
      context: context,
      anchorKey: _menuBtnKey,
      title: l10n.projectsMenuTitle,
      options: [
        AnchoredMenuOption(
          value: 'templates',
          title: l10n.projectsTemplatesButton,
          subtitle: l10n.projectsTemplatesTooltip,
          icon: Icons.auto_awesome_rounded,
          color: theme.colorScheme.primary,
        ),
        AnchoredMenuOption(
          value: 'import',
          title: l10n.projectsImportSharedTitle,
          subtitle: l10n.projectsImportSharedSub,
          icon: Icons.file_download_outlined,
          color: const Color(0xFF007AFF),
        ),
        if (ungroupedCount > 0)
          AnchoredMenuOption(
            value: 'bulk_assign',
            title: l10n.projectsBulkAssignTooltip,
            subtitle: l10n.projectsBulkAssignCountSub(ungroupedCount),
            icon: Icons.drive_file_move_outlined,
            color: const Color(0xFFFF9500),
          ),
      ],
    );
    if (choice == null || !context.mounted) return;
    switch (choice) {
      case 'templates':
        _openTemplates(context);
      case 'import':
        ImportProjectSheet.open(context);
      case 'bulk_assign':
        BulkAssignTasksSheet.open(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final projectsAsync = ref.watch(projectsProvider);
    final actsAsync = ref.watch(activitiesProvider);
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final hasProjects = projectsAsync.valueOrNull?.isNotEmpty ?? false;
    final acts = actsAsync.valueOrNull ?? const <ActivityItem>[];
    final general = acts
        .where((a) => a.projectName == null || a.projectName!.isEmpty)
        .toList();

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        floatingActionButton: Builder(
          builder: (fabCtx) => AnimatedScale(
            scale: hasProjects ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutBack,
            child: AnimatedOpacity(
              opacity: hasProjects ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 180),
              child: IgnorePointer(
                ignoring: !hasProjects,
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: AlignmentDirectional.topStart,
                      end: AlignmentDirectional.bottomEnd,
                      colors: [
                        Color.lerp(
                          theme.colorScheme.primary,
                          const Color(0xFF10B981),
                          0.30,
                        )!,
                        theme.colorScheme.primary,
                      ],
                    ),
                    boxShadow: isDark
                        ? [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.36),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.30),
                              blurRadius: 18,
                              offset: const Offset(0, 7),
                            ),
                          ],
                  ),
                  child: Tooltip(
                    message: l10n.projectsNewButton,
                    child: Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          HapticFeedback.lightImpact();
                          _openNewProject(fabCtx);
                        },
                        child: const Center(
                          child: Icon(
                            Icons.add_rounded,
                            size: 26,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const AlignmentDirectional(-0.85, -0.88),
                      radius: 1.05,
                      colors: [
                        theme.colorScheme.primary
                            .withValues(alpha: isDark ? 0.11 : 0.06),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const AlignmentDirectional(0.9, 0.72),
                      radius: 0.95,
                      colors: [
                        const Color(0xFF007AFF)
                            .withValues(alpha: isDark ? 0.06 : 0.035),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  stretch: true,
                  expandedHeight: 92,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  backgroundColor: Colors.transparent,
                  actions: hasProjects
                      ? [
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 16),
                            child: KeyedSubtree(
                              key: _menuBtnKey,
                              child: _HeaderActionButton(
                                tooltip: l10n.projectsMenuTitle,
                                icon: Icons.more_horiz_rounded,
                                isDark: isDark,
                                onTap: () => _openActionsMenu(
                                  context,
                                  ungroupedCount: general.length,
                                ),
                              ),
                            ),
                          ),
                        ]
                      : null,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: EdgeInsetsDirectional.only(
                      start: 20,
                      bottom: 14,
                      end: hasProjects ? 72 : 20,
                    ),
                    centerTitle: false,
                    title: Text(
                      AppTypography.kashidaDisplay(
                        l10n.projectsTitle,
                        fontFamily: ref
                                .watch(settingsProvider)
                                .valueOrNull
                                ?.fontFamily ??
                            AppFontFamily.thmanyah,
                        locale: Localizations.localeOf(context),
                      ),
                      semanticsLabel: l10n.projectsTitle,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 20,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(0.6),
                    child: Container(
                      height: 0.6,
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: isDark ? 0.08 : 0.06),
                    ),
                  ),
                ),
                projectsAsync.when(
                  loading: () => const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (err, _) => SliverFillRemaining(
                    hasScrollBody: false,
                    child: AppErrorView(
                      error: err,
                      onRetry: () => ref.invalidate(activitiesProvider),
                    ),
                  ),
                  data: (projects) {
                    return SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 132),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          ProjectsGridView(
                            projects: projects,
                            onSelectProject: (p) => Navigator.push(
                              context,
                              CupertinoPageRoute<void>(
                                builder: (_) =>
                                    ProjectDetailsScreen(projectName: p.name),
                              ),
                            ),
                            onOpenTemplates: () => _openTemplates(context),
                            onNewProject: () => _openNewProject(context),
                            onImportProject: () =>
                                ImportProjectSheet.open(context),
                          ),
                          if (general.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            GeneralTasksBottomCard(
                              tasks: general,
                              onToggleDone: (act) =>
                                  ProjectTaskActions.toggleDone(
                                      context, ref, act),
                              onOpenDetails: (act, anchorCtx) =>
                                  ProjectTaskActions.openDetails(
                                      anchorCtx, ref, act),
                            ),
                          ],
                        ]),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openTemplates(BuildContext sourceContext) {
    ProjectTemplatesSheet.open(
      context,
      sourceContext: sourceContext,
      sourceColor: Theme.of(context).colorScheme.primaryContainer,
      onSelect: (t) async {
        await ProjectGroupsService.saveProjectInfo(
          t.title,
          description: t.description,
          iconName: t.iconName,
          colorHex: t.colorHex,
        );
        if (t.groups.isNotEmpty) {
          final now = DateTime.now();
          final list = <ActivityItem>[];
          for (final entry in t.groups.entries) {
            await ProjectGroupsService.saveGroup(t.title, entry.key, null);
            for (final title in entry.value) {
              list.add(ActivityItem(
                id: (now.microsecondsSinceEpoch + list.length).toString(),
                title: title,
                createdAt: now,
                repetition: ActivityRepetition.open,
                projectName: t.title,
                groupName: entry.key,
                colorHex: t.colorHex,
              ));
            }
          }
          await ref
              .read(activitiesProvider.notifier)
              .addMultipleActivities(list);
        }
        if (!mounted) return;
        ref.read(projectsMetadataRevisionProvider.notifier).state++;
        appSnack(
          context,
          AppLocalizations.of(context).projectsCreatedMessage(t.title),
        );
      },
    );
  }

  void _openNewProject(BuildContext sourceContext) {
    NewProjectDialog.open(
      context,
      sourceContext: sourceContext,
      sourceColor: Theme.of(context).colorScheme.primaryContainer,
      onOpenTemplates: () => _openTemplates(context),
      onImportProject: () => ImportProjectSheet.open(context),
      onCreate: ({
        required projectName,
        description,
        iconName,
        colorHex,
      }) async {
        await ProjectGroupsService.saveProjectInfo(
          projectName,
          description: description,
          iconName: iconName,
          colorHex: colorHex,
        );
        if (!mounted) return;
        ref.read(projectsMetadataRevisionProvider.notifier).state++;
        appSnack(
          context,
          AppLocalizations.of(context).projectsCreatedMessage(projectName),
        );
      },
    );
  }
}

class _HeaderActionButton extends StatefulWidget {
  const _HeaderActionButton({
    required this.tooltip,
    required this.icon,
    required this.isDark,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;

  @override
  State<_HeaderActionButton> createState() => _HeaderActionButtonState();
}

class _HeaderActionButtonState extends State<_HeaderActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = widget.isDark
        ? const Color(0xFF152036)
        : colorScheme.surfaceContainerHighest.withValues(alpha: 0.72);

    return Tooltip(
      message: widget.tooltip,
      child: AnimatedScale(
        scale: _pressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOutCubic,
        child: Material(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onHighlightChanged: (v) {
              if (_pressed != v) setState(() => _pressed = v);
            },
            onTap: () {
              HapticFeedback.lightImpact();
              widget.onTap();
            },
            child: Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: colorScheme.onSurface
                      .withValues(alpha: widget.isDark ? 0.08 : 0.05),
                  width: 0.7,
                ),
              ),
              child: Icon(
                widget.icon,
                size: 20,
                color: colorScheme.onSurface.withValues(alpha: 0.85),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
