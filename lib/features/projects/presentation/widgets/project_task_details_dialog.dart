import 'package:flutter/material.dart';

import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'anchored_popover.dart';

/// Apple/Telegram anchored popover showing task summary and clean action rows.
Future<void> showProjectTaskPopover(
  BuildContext anchorContext, {
  required ActivityItem activity,
  required String dateStr,
  required VoidCallback onToggleDone,
  required VoidCallback onEdit,
  required VoidCallback onDelete,
  required VoidCallback onAddProgress,
}) {
  return showAnchoredPopover<void>(
    anchorContext,
    width: 264,
    preferAbove: true,
    anchorRadius: 10,
    builder: (ctx) => _TaskPopoverBody(
      activity: activity,
      dateStr: dateStr,
      onToggleDone: onToggleDone,
      onEdit: onEdit,
      onDelete: onDelete,
      onAddProgress: onAddProgress,
    ),
  );
}

class _TaskPopoverBody extends StatelessWidget {
  const _TaskPopoverBody({
    required this.activity,
    required this.dateStr,
    required this.onToggleDone,
    required this.onEdit,
    required this.onDelete,
    required this.onAddProgress,
  });

  final ActivityItem activity;
  final String dateStr;
  final VoidCallback onToggleDone;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onAddProgress;

  String _repetitionLabel(AppLocalizations l10n, ActivityRepetition rep) {
    switch (rep) {
      case ActivityRepetition.daily:
        return l10n.triageScheduleDaily;
      case ActivityRepetition.weekly:
        return l10n.triageScheduleWeekly;
      case ActivityRepetition.monthly:
        return l10n.triageScheduleMonthly;
      case ActivityRepetition.once:
        return l10n.actRepeatOnce;
      case ActivityRepetition.open:
        return l10n.actRepeatOpenUntilDone;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);

    final isDone = activity.isSingleCompletion
        ? activity.historyDates.isNotEmpty
        : activity.isDoneOn(dateStr);
    final iconColor =
        AppIcons.parseColor(activity.colorHex) ?? colorScheme.primary;

    final metaParts = <String>[
      _repetitionLabel(l10n, activity.repetition),
      if (activity.linkedPrayer != null)
        localizedPrayerName(l10n, activity.linkedPrayer!),
      if (activity.isMeasurable && activity.targetGoal != null)
        '${activity.getProgressOn(dateStr).toInt()}/${activity.targetGoal!.toInt()} ${activity.goalUnit ?? ""}',
    ];

    return Column(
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
        if (activity.description != null &&
            activity.description!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 0, 13, 10),
            child: Text(
              activity.description!.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 11.5,
                color: colorScheme.onSurface.withValues(alpha: 0.65),
              ),
            ),
          ),
        Divider(height: 0.6, thickness: 0.6, color: dividerColor),
        PopoverActionRow(
          icon:
              isDone ? Icons.undo_rounded : Icons.check_circle_outline_rounded,
          color: isDone ? const Color(0xFFFF9500) : const Color(0xFF34C759),
          label: isDone ? l10n.actDetailsUndoDone : l10n.projTaskDone,
          onTap: onToggleDone,
        ),
        if (activity.isMeasurable && activity.targetGoal != null) ...[
          Divider(height: 0.6, thickness: 0.6, indent: 52, color: dividerColor),
          PopoverActionRow(
            icon: Icons.add_chart_rounded,
            color: const Color(0xFF007AFF),
            label: l10n.actDetailsLogProgress,
            onTap: onAddProgress,
          ),
        ],
        Divider(height: 0.6, thickness: 0.6, indent: 52, color: dividerColor),
        PopoverActionRow(
          icon: Icons.edit_outlined,
          color: const Color(0xFF007AFF),
          label: l10n.projTaskEdit,
          onTap: onEdit,
        ),
        Divider(height: 0.6, thickness: 0.6, indent: 52, color: dividerColor),
        PopoverActionRow(
          icon: Icons.delete_outline_rounded,
          color: const Color(0xFFFF3B30),
          label: l10n.projTaskDelete,
          isDestructive: true,
          onTap: onDelete,
        ),
      ],
    );
  }
}
