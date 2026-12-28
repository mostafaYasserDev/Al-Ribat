import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'activity_action_tile.dart';

class IndependentActivitiesCard extends StatelessWidget {
  const IndependentActivitiesCard({
    super.key,
    required this.activities,
    required this.onToggleActivity,
    required this.onSkipActivity,
    required this.onDeleteActivity,
    required this.onEditActivity,
    required this.onAddProgressActivity,
    required this.onReorder,
    required this.dateStr,
    this.onRestoreActivity,
  });

  final List<ActivityItem> activities;
  final Future<void> Function(ActivityItem, String date) onToggleActivity;
  final Future<void> Function(ActivityItem, String date) onSkipActivity;
  final Future<void> Function(ActivityItem) onDeleteActivity;
  final Future<void> Function(ActivityItem) onEditActivity;
  final Future<void> Function(ActivityItem)? onRestoreActivity;
  final Future<void> Function(ActivityItem, String, double)
      onAddProgressActivity;
  final void Function(ActivityItem movedActivity, int newIndex) onReorder;
  final String dateStr;

  static const _onGradient = TextStyle(
    color: Color(0xFFF2F6FC),
    shadows: [
      Shadow(offset: Offset(0, 1), blurRadius: 8, color: Colors.black38)
    ],
  );

  TextStyle _cardTitleStyle(BuildContext context, bool light) {
    if (light) {
      return Theme.of(context).textTheme.titleMedium?.copyWith(
                color: const Color(0xFF142018),
                fontWeight: FontWeight.w700,
              ) ??
          const TextStyle(
              color: Color(0xFF142018), fontWeight: FontWeight.w700);
    }
    return Theme.of(context).textTheme.titleMedium?.merge(_onGradient) ??
        _onGradient;
  }

  TextStyle _cardBodyStyle(BuildContext context, bool light) {
    if (light) {
      return Theme.of(context).textTheme.bodySmall?.copyWith(
                color: const Color(0xFF4A5568),
              ) ??
          const TextStyle(color: Color(0xFF4A5568));
    }
    return Theme.of(context).textTheme.bodySmall?.merge(_onGradient) ??
        _onGradient;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final light = Theme.of(context).brightness == Brightness.light;
    final cardGradient = light
        ? const [Color(0xFF80CBC4), Color(0xFF4DB6AC)]
        : const [Color(0xFF004D40), Color(0xFF00695C)];
    final titleMed = _cardTitleStyle(context, light);
    final bodySmall = _cardBodyStyle(context, light);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(colors: cardGradient),
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(l10n.actFreeTasksTitle, style: titleMed),
                  ),
                  Icon(
                    Icons.dashboard_customize,
                    color: light ? Colors.black54 : Colors.white70,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(l10n.actFreeTasksCount(activities.length), style: bodySmall),
              const SizedBox(height: 10),
              if (activities.isEmpty)
                Text(l10n.actFreeTasksEmpty, style: bodySmall)
              else
                ReorderableListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: activities.length,
                  onReorderItem: (oldIndex, newIndex) {
                    HapticFeedback.selectionClick();
                    onReorder(activities[oldIndex], newIndex);
                  },
                  itemBuilder: (context, index) {
                    final activity = activities[index];
                    return ActivityActionTile(
                      key: ValueKey(activity.id),
                      activity: activity,
                      dateStr: dateStr,
                      isInsideGradientCard: true,
                      onToggleDone: onToggleActivity,
                      onToggleSkip: onSkipActivity,
                      onDelete: onDeleteActivity,
                      onRestore: onRestoreActivity,
                      onUpdate: onEditActivity,
                      onAddProgress: onAddProgressActivity,
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
