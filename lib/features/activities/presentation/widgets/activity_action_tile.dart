import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui_confirm.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/core/widgets/arabic_time_picker.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import 'package:al_ribat/features/activities/presentation/widgets/activity_add_progress_sheet.dart';
import 'package:al_ribat/features/activities/presentation/widgets/add_activity_sheet.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

class ActivityActionTile extends StatelessWidget {
  const ActivityActionTile({
    super.key,
    required this.activity,
    required this.dateStr,
    required this.onToggleDone,
    required this.onToggleSkip,
    required this.onDelete,
    this.onRestore,
    required this.onUpdate,
    required this.onAddProgress,
    this.isInsideGradientCard = false,
    this.dragHandle,
  });

  final ActivityItem activity;
  final String dateStr;
  final Future<void> Function(ActivityItem, String) onToggleDone;
  final Future<void> Function(ActivityItem, String) onToggleSkip;
  final Future<void> Function(ActivityItem) onDelete;
  final Future<void> Function(ActivityItem)? onRestore;
  final Future<void> Function(ActivityItem) onUpdate;
  final Future<void> Function(ActivityItem, String, double) onAddProgress;
  final bool isInsideGradientCard;
  final Widget? dragHandle;

  static String formatProgress(double p) {
    return p == p.toInt() ? p.toInt().toString() : p.toStringAsFixed(1);
  }

  String _repetitionLabel(AppLocalizations l10n, ActivityRepetition rep) {
    switch (rep) {
      case ActivityRepetition.daily:
        return l10n.triageScheduleDaily;
      case ActivityRepetition.weekly:
        return l10n.triageScheduleWeekly;
      case ActivityRepetition.monthly:
        return l10n.triageScheduleMonthly;
      case ActivityRepetition.once:
        return l10n.activityRepOnce;
      case ActivityRepetition.open:
        return l10n.activityRepOpenLong;
    }
  }

  void _showDetailsPopover(BuildContext anchorCtx, BuildContext hostCtx) {
    HapticFeedback.lightImpact();
    final l10n = AppLocalizations.of(hostCtx);
    final isDone = activity.isDoneOn(dateStr);
    final isSkipped = activity.isSkippedOn(dateStr);
    final theme = Theme.of(hostCtx);
    final colorScheme = theme.colorScheme;
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
    final iconColor =
        AppIcons.parseColor(activity.colorHex) ?? colorScheme.primary;
    final metaParts = <String>[
      _repetitionLabel(l10n, activity.repetition),
      if (activity.linkedPrayer != null)
        localizedPrayerName(l10n, activity.linkedPrayer!),
      if (activity.isMeasurable && activity.targetGoal != null)
        '${formatProgress(activity.getProgressOn(dateStr))}/${formatProgress(activity.targetGoal!)} ${activity.goalUnit ?? ""}',
    ];

    showAnchoredPopover<void>(
      anchorCtx,
      width: 264,
      preferAbove: true,
      anchorRadius: 10,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 12, 13, 10),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    AppIcons.getIconData(activity.iconName),
                    color: iconColor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        metaParts.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: colorScheme.onSurface.withValues(alpha: 0.58),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 0.6, thickness: 0.6, color: dividerColor),
          PopoverActionRow(
            icon: isDone
                ? Icons.undo_rounded
                : Icons.check_circle_outline_rounded,
            color: isDone ? const Color(0xFFFF9500) : const Color(0xFF34C759),
            label: isDone ? l10n.activityUndoDone : l10n.activityMarkDone,
            onTap: () async {
              Navigator.pop(popCtx);
              await _handleToggleDoneDirect(hostCtx);
            },
          ),
          if (activity.isMeasurable && activity.targetGoal != null) ...[
            Divider(
              height: 0.6,
              thickness: 0.6,
              indent: 52,
              color: dividerColor,
            ),
            PopoverActionRow(
              icon: Icons.add_chart_rounded,
              color: const Color(0xFF007AFF),
              label: l10n.activityAddProgress,
              onTap: () {
                Navigator.pop(popCtx);
                _showAddProgressDialog(hostCtx);
              },
            ),
          ],
          if (!isDone) ...[
            Divider(
              height: 0.6,
              thickness: 0.6,
              indent: 52,
              color: dividerColor,
            ),
            PopoverActionRow(
              icon: isSkipped ? Icons.undo_rounded : Icons.skip_next_rounded,
              color: const Color(0xFFFF9500),
              label: isSkipped ? l10n.activityUnskip : l10n.activitySkipToday,
              onTap: () async {
                Navigator.pop(popCtx);
                HapticFeedback.selectionClick();
                await onToggleSkip(activity, dateStr);
              },
            ),
          ],
          Divider(
            height: 0.6,
            thickness: 0.6,
            indent: 52,
            color: dividerColor,
          ),
          PopoverActionRow(
            icon: Icons.edit_outlined,
            color: const Color(0xFF007AFF),
            label: l10n.activityEdit,
            onTap: () async {
              Navigator.pop(popCtx);
              await _handleEdit(hostCtx);
            },
          ),
          Divider(
            height: 0.6,
            thickness: 0.6,
            indent: 52,
            color: dividerColor,
          ),
          PopoverActionRow(
            icon: Icons.delete_outline_rounded,
            color: const Color(0xFFFF3B30),
            label: l10n.activityDelete,
            isDestructive: true,
            onTap: () async {
              Navigator.pop(popCtx);
              await _handleDelete(hostCtx);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _handleToggleDoneDirect(BuildContext context) async {
    HapticFeedback.selectionClick();
    final l10n = AppLocalizations.of(context);
    final wasDone = activity.isDoneOn(dateStr);
    await onToggleDone(activity, dateStr);
    if (!context.mounted) return;
    if (!wasDone) {
      appSnack(
        context,
        l10n.activityDoneSnack(activity.title),
        actionLabel: l10n.actionUndo,
        onAction: () => onToggleDone(activity, dateStr),
      );
    } else {
      appSnack(context, l10n.activityUndoneSnack(activity.title));
    }
  }

  void _showAddProgressDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ActivityAddProgressSheet.show(
      context,
      activity: activity,
      dateStr: dateStr,
      onAdd: (val) async {
        await onAddProgress(activity, dateStr, val);
        if (context.mounted) {
          appSnack(
            context,
            l10n.activityProgressAddedSnack(
              formatProgress(val),
              activity.goalUnit ?? '',
              activity.title,
            ),
          );
        }
      },
    );
  }

  Future<void> _handleDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final snapshot = activity;
    final option = await showActivityDeleteOptions(context, snapshot.title);
    if (option == null || !context.mounted) return;
    switch (option) {
      case ActivityDeleteOption.skipToday:
        await onToggleSkip(snapshot, dateStr);
        if (context.mounted) {
          appSnack(
            context,
            l10n.activitySkippedTodaySnack(snapshot.title),
            actionLabel: l10n.actionUndo,
            onAction: () => onToggleSkip(snapshot, dateStr),
          );
        }
        break;
      case ActivityDeleteOption.endFuture:
        final current = DateTime.tryParse(dateStr) ?? DateTime.now();
        final prev = DateTime(current.year, current.month, current.day - 1);
        final prevStr =
            "${prev.year.toString().padLeft(4, '0')}-${prev.month.toString().padLeft(2, '0')}-${prev.day.toString().padLeft(2, '0')}";
        await onUpdate(snapshot.copyWith(endDate: prevStr));
        if (context.mounted) {
          appSnack(
            context,
            l10n.activityStoppedFutureSnack(snapshot.title),
            actionLabel: l10n.actionUndo,
            onAction: () => onUpdate(snapshot),
          );
        }
        break;
      case ActivityDeleteOption.deleteCompletely:
        await onDelete(snapshot);
        if (context.mounted) {
          appSnack(
            context,
            l10n.activityDeletedSnack(snapshot.title),
            actionLabel: l10n.actionUndo,
            onAction: () {
              final restore = onRestore;
              if (restore != null) {
                restore(snapshot);
              } else {
                onUpdate(snapshot);
              }
            },
          );
        }
        break;
    }
  }

  Future<void> _handleEdit(BuildContext context) async {
    final updated = await AddActivitySheet.open(
      context,
      initialActivity: activity,
      onSave: (edited) async => true,
    );
    if (updated != null) {
      await onUpdate(updated);
    }
  }

  String _buildSubtitle(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final parts = <String>[];
    if (activity.type != ActivityType.independent &&
        activity.linkedPrayer != null) {
      final rel = activity.type == ActivityType.beforePrayer
          ? l10n.wordBefore
          : l10n.wordAfter;
      parts.add('$rel ${localizedPrayerName(l10n, activity.linkedPrayer!)}');
    }
    if (activity.projectName != null && activity.projectName!.isNotEmpty) {
      parts.add('[${activity.projectName}]');
    }
    if (activity.reminderHour != null && activity.reminderMinute != null) {
      parts.add(
        formatArabicTime(
          TimeOfDay(
            hour: activity.reminderHour!,
            minute: activity.reminderMinute!,
          ),
        ),
      );
    }
    if (activity.description != null && activity.description!.isNotEmpty) {
      parts.add(activity.description!);
    }
    return parts.isEmpty ? l10n.activityFreeTask : parts.join(' · ');
  }

  Widget _buildCardContent(
    BuildContext context,
    Color? titleColor,
    bool isDone,
    bool isSkipped,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final iconColor =
        AppIcons.parseColor(activity.colorHex) ?? colorScheme.primary;
    final hasProgress = activity.isMeasurable && activity.targetGoal != null;
    final isGoalReached =
        hasProgress && activity.getProgressOn(dateStr) >= activity.targetGoal!;

    return Material(
      type: MaterialType.transparency,
      borderRadius: BorderRadius.circular(15),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          8,
          8,
          dragHandle != null ? 4 : 8,
          hasProgress ? 8 : 8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                if (dragHandle != null) ...[
                  dragHandle!,
                  const SizedBox(width: 2),
                ],
                InkWell(
                  onTap: () => _handleToggleDoneDirect(context),
                  borderRadius: BorderRadius.circular(18),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOutBack,
                      transitionBuilder: (child, anim) =>
                          ScaleTransition(scale: anim, child: child),
                      child: isDone
                          ? const Icon(
                              Icons.check_circle_rounded,
                              key: ValueKey('done'),
                              color: Color(0xFF2EB85C),
                              size: 23,
                            )
                          : (isSkipped
                              ? const Icon(
                                  Icons.skip_next_rounded,
                                  key: ValueKey('skipped'),
                                  color: Color(0xFFFF9500),
                                  size: 23,
                                )
                              : Icon(
                                  Icons.circle_outlined,
                                  key: const ValueKey('pending'),
                                  color: colorScheme.outline
                                      .withValues(alpha: 0.72),
                                  size: 23,
                                )),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                if (activity.iconName != null) ...[
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: iconColor.withValues(
                        alpha: isDone ? 0.09 : 0.14,
                      ),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      AppIcons.getIconData(activity.iconName),
                      size: 16,
                      color: isDone
                          ? iconColor.withValues(alpha: 0.65)
                          : iconColor,
                    ),
                  ),
                  const SizedBox(width: 9),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: (theme.textTheme.bodyMedium ?? const TextStyle())
                            .copyWith(
                          fontSize: 14.5,
                          fontWeight:
                              isDone ? FontWeight.w600 : FontWeight.w700,
                          decoration: (isDone || isSkipped)
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: isSkipped
                              ? const Color(0xFFFF9500)
                              : (isDone
                                  ? colorScheme.onSurface
                                      .withValues(alpha: 0.36)
                                  : null),
                          decorationThickness: 1.5,
                          color: isSkipped
                              ? const Color(0xFFFF9500)
                              : (isDone
                                  ? colorScheme.onSurface
                                      .withValues(alpha: 0.56)
                                  : (titleColor ?? colorScheme.onSurface)),
                        ),
                        child: Text(
                          activity.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        _buildSubtitle(context),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDone
                              ? colorScheme.onSurface.withValues(alpha: 0.42)
                              : (isInsideGradientCard &&
                                      theme.brightness != Brightness.light
                                  ? const Color(0xFFD0D7DE)
                                  : colorScheme.onSurfaceVariant),
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, anim) => ScaleTransition(
                    scale: anim,
                    child: FadeTransition(opacity: anim, child: child),
                  ),
                  child: (activity.isMeasurable && !isDone && !isGoalReached)
                      ? Padding(
                          key: const ValueKey('add_prog_btn'),
                          padding: const EdgeInsetsDirectional.only(start: 6),
                          child: Material(
                            color: colorScheme.primary.withValues(alpha: 0.12),
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () {
                                HapticFeedback.lightImpact();
                                _showAddProgressDialog(context);
                              },
                              child: SizedBox(
                                width: 28,
                                height: 28,
                                child: Icon(
                                  Icons.add_rounded,
                                  size: 17,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(key: ValueKey('add_prog_empty')),
                ),
                const SizedBox(width: 2),
                Builder(
                  builder: (moreCtx) => GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _showDetailsPopover(moreCtx, context),
                    child: SizedBox(
                      width: 30,
                      height: 30,
                      child: Center(
                        child: Icon(
                          Icons.more_horiz_rounded,
                          size: 19,
                          color: colorScheme.onSurface.withValues(alpha: 0.48),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (hasProgress) ...[
              const SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: _buildProgressBar(context),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar(BuildContext context) {
    final current = activity.getProgressOn(dateStr);
    final target = activity.targetGoal!;
    final progress = (current / target).clamp(0.0, 1.0);
    final isComplete = current >= target;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4.5,
              backgroundColor: colorScheme.onSurface.withValues(alpha: 0.08),
              valueColor: AlwaysStoppedAnimation<Color>(
                isComplete ? const Color(0xFF2EB85C) : colorScheme.primary,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${formatProgress(current)}/${formatProgress(target)} ${activity.goalUnit ?? ""}'
              .trim(),
          style: TextStyle(
            fontSize: 10.5,
            color: isComplete
                ? const Color(0xFF2EB85C)
                : colorScheme.onSurface.withValues(alpha: 0.56),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDone = activity.isDoneOn(dateStr);
    final isSkipped = activity.isSkippedOn(dateStr);
    final theme = Theme.of(context);
    final light = theme.brightness == Brightness.light;
    final colorScheme = theme.colorScheme;

    Color? titleColor;
    Color bgColor;
    Color borderColor;

    if (isDone) {
      titleColor = light ? const Color(0xFF6B7872) : const Color(0xFFA9B7C7);
      bgColor = light ? const Color(0xFFF3FAF5) : const Color(0xFF0E2118);
      borderColor = const Color(0xFF34C759).withValues(alpha: 0.22);
    } else if (isSkipped) {
      titleColor = const Color(0xFFFF9500);
      bgColor = light ? const Color(0xFFFFFBF2) : const Color(0xFF261D0C);
      borderColor = const Color(0xFFFF9500).withValues(alpha: 0.26);
    } else if (isInsideGradientCard && !light) {
      titleColor = const Color(0xFFF2F6FC);
      bgColor = Colors.black.withValues(alpha: 0.25);
      borderColor = Colors.white12;
    } else {
      bgColor = theme.cardTheme.color ??
          (light ? Colors.white : const Color(0xFF152036));
      borderColor =
          colorScheme.onSurface.withValues(alpha: light ? 0.08 : 0.09);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: borderColor, width: 0.7),
      ),
      child: _buildCardContent(context, titleColor, isDone, isSkipped),
    );
  }
}
