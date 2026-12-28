import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/projects/application/project_metadata_facade.dart';
import 'package:al_ribat/features/projects/domain/project_aggregate.dart';
import 'package:al_ribat/features/projects/presentation/project_aggregate_ui.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/projects/presentation/widgets/new_project_dialog.dart';

class ProjectLinkEditor extends ConsumerWidget {
  const ProjectLinkEditor({
    super.key,
    required this.projectController,
    required this.groupController,
    required this.onChanged,
  });

  final TextEditingController projectController;
  final TextEditingController groupController;
  final VoidCallback onChanged;

  void _openProjectPicker(
    BuildContext anchorContext,
    BuildContext hostContext,
    List<ProjectAggregate> projects,
  ) {
    HapticFeedback.selectionClick();
    final currentProject = projectController.text.trim();

    showAnchoredPopover(
      anchorContext,
      width: 268,
      preferAbove: true,
      anchorRadius: 12,
      builder: (popCtx) {
        final l10n = AppLocalizations.of(popCtx);
        final theme = Theme.of(popCtx);
        final colorScheme = theme.colorScheme;
        final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
        return ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 320),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  children: [
                    _PopoverSelectRow(
                      icon: Icons.block_rounded,
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                      label: l10n.triageNoProject,
                      selected: currentProject.isEmpty,
                      onTap: () {
                        projectController.clear();
                        groupController.clear();
                        onChanged();
                        Navigator.pop(popCtx);
                      },
                    ),
                    for (final proj in projects) ...[
                      Divider(
                        height: 0.6,
                        thickness: 0.6,
                        indent: 46,
                        color: dividerColor,
                      ),
                      _PopoverSelectRow(
                        icon: proj.icon,
                        color: proj.color,
                        label: proj.name,
                        selected: currentProject == proj.name,
                        onTap: () {
                          projectController.text = proj.name;
                          groupController.clear();
                          onChanged();
                          Navigator.pop(popCtx);
                        },
                      ),
                    ],
                  ],
                ),
              ),
              Divider(height: 0.6, thickness: 0.6, color: dividerColor),
              InkWell(
                onTap: () {
                  Navigator.pop(popCtx);
                  NewProjectDialog.open(
                    hostContext,
                    sourceContext: anchorContext,
                    sourceColor: colorScheme.primary.withValues(alpha: 0.14),
                    sourceRadius: 12,
                    onCreate: ({
                      required String projectName,
                      String? description,
                      String? iconName,
                      String? colorHex,
                    }) async {
                      await ProjectGroupsService.saveProjectInfo(
                        projectName,
                        description: description,
                        iconName: iconName,
                        colorHex: colorHex,
                      );
                      projectController.text = projectName;
                      groupController.clear();
                      onChanged();
                    },
                  );
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  child: Row(
                    children: [
                      Icon(
                        Icons.add_circle_outline_rounded,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.addActCreateNewProject,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openGroupPicker(
    BuildContext anchorContext,
    Set<String> groups,
  ) {
    HapticFeedback.selectionClick();
    final currentGroup = groupController.text.trim();
    final newGroupCtrl = TextEditingController();

    showAnchoredPopover(
      anchorContext,
      width: 268,
      preferAbove: true,
      anchorRadius: 12,
      builder: (popCtx) {
        final l10n = AppLocalizations.of(popCtx);
        final theme = Theme.of(popCtx);
        final colorScheme = theme.colorScheme;
        final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
        return ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 330),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  children: [
                    _PopoverSelectRow(
                      icon: Icons.layers_outlined,
                      color: colorScheme.onSurface.withValues(alpha: 0.55),
                      label: l10n.addActGeneralGroup,
                      selected: currentGroup.isEmpty,
                      onTap: () {
                        groupController.clear();
                        onChanged();
                        Navigator.pop(popCtx);
                      },
                    ),
                    for (final g in groups) ...[
                      Divider(
                        height: 0.6,
                        thickness: 0.6,
                        indent: 46,
                        color: dividerColor,
                      ),
                      _PopoverSelectRow(
                        icon: Icons.layers_rounded,
                        color: colorScheme.primary,
                        label: g,
                        selected: currentGroup == g,
                        onTap: () {
                          groupController.text = g;
                          onChanged();
                          Navigator.pop(popCtx);
                        },
                      ),
                    ],
                  ],
                ),
              ),
              Divider(height: 0.6, thickness: 0.6, color: dividerColor),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 36,
                        child: TextField(
                          controller: newGroupCtrl,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (val) {
                            final t = val.trim();
                            if (t.isNotEmpty) {
                              groupController.text = t;
                              onChanged();
                            }
                            Navigator.pop(popCtx);
                          },
                          style: const TextStyle(fontSize: 12.5),
                          decoration: InputDecoration(
                            hintText: l10n.addActAddGroupHint,
                            hintStyle: TextStyle(
                              fontSize: 12,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.36),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    FilledButton(
                      onPressed: () {
                        final t = newGroupCtrl.text.trim();
                        if (t.isNotEmpty) {
                          groupController.text = t;
                          onChanged();
                        }
                        Navigator.pop(popCtx);
                      },
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        l10n.actionSave,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final innerBg = colorScheme.surfaceContainerHighest.withValues(alpha: 0.38);
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
    final activities =
        ref.watch(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
    final projects =
        ref.watch(projectsProvider).valueOrNull ?? const <ProjectAggregate>[];
    final currentProject = projectController.text.trim();
    final currentGroup = groupController.text.trim();

    ProjectAggregate? selectedProj;
    for (final p in projects) {
      if (p.name == currentProject) {
        selectedProj = p;
        break;
      }
    }

    final groupsForSelected = <String>{
      if (currentProject.isNotEmpty)
        ...ProjectGroupsService.getGroups(currentProject).map((g) => g.name),
    };
    for (final a in activities) {
      if (a.projectName?.trim() == currentProject) {
        final g = a.groupName?.trim();
        if (g != null && g.isNotEmpty) groupsForSelected.add(g);
      }
    }
    if (currentGroup.isNotEmpty) groupsForSelected.add(currentGroup);

    final projectRowKey = GlobalKey();
    final groupRowKey = GlobalKey();

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 2, 14, 14),
      child: Material(
        color: innerBg,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              key: projectRowKey,
              onTap: () => _openProjectPicker(
                projectRowKey.currentContext ?? context,
                context,
                projects,
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: (selectedProj?.color ?? const Color(0xFFFF9500))
                            .withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        selectedProj?.icon ?? Icons.folder_outlined,
                        size: 16,
                        color: selectedProj?.color ?? const Color(0xFFFF9500),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.actDetailsProject,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface.withValues(alpha: 0.72),
                        ),
                      ),
                    ),
                    Flexible(
                      child: Text(
                        currentProject.isEmpty
                            ? l10n.triageNoProject
                            : currentProject,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: currentProject.isEmpty
                              ? colorScheme.onSurface.withValues(alpha: 0.45)
                              : (selectedProj?.color ?? colorScheme.primary),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.unfold_more_rounded,
                      size: 18,
                      color: colorScheme.onSurface.withValues(alpha: 0.45),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: currentProject.isNotEmpty
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Divider(
                          height: 0.6,
                          thickness: 0.6,
                          indent: 50,
                          color: dividerColor,
                        ),
                        InkWell(
                          key: groupRowKey,
                          onTap: () => _openGroupPicker(
                            groupRowKey.currentContext ?? context,
                            groupsForSelected,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 11),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.layers_rounded,
                                    size: 16,
                                    color: colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    l10n.addActGroupLabel,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.onSurface
                                          .withValues(alpha: 0.72),
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    currentGroup.isEmpty
                                        ? l10n.addActGeneralShort
                                        : currentGroup,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: currentGroup.isEmpty
                                          ? colorScheme.onSurface
                                              .withValues(alpha: 0.45)
                                          : colorScheme.primary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.unfold_more_rounded,
                                  size: 18,
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.45),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PopoverSelectRow extends StatelessWidget {
  const _PopoverSelectRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 15, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected ? colorScheme.primary : colorScheme.onSurface,
                ),
              ),
            ),
            if (selected)
              Icon(
                Icons.check_rounded,
                size: 18,
                color: colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
