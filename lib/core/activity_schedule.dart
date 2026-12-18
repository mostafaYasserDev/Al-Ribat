import 'package:intl/intl.dart';

import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'constants/prayer_phase.dart';

/// Returns whether [activity] should appear on [date] (past, today, or future).
bool activityVisibleOnDate(ActivityItem activity, DateTime date) {
  final dateStr = DateFormat('yyyy-MM-dd').format(date);
  final queryDate = DateTime(date.year, date.month, date.day);

  // Completed open tasks always remain visible on the date(s) they were completed,
  // even if completed before createdAt.
  if (activity.repetition == ActivityRepetition.open &&
      activity.historyDates.isNotEmpty) {
    return activity.historyDates.contains(dateStr);
  }

  final createdDate = DateTime(
    activity.createdAt.year,
    activity.createdAt.month,
    activity.createdAt.day,
  );

  DateTime startDate = createdDate;
  if (activity.targetDate != null) {
    final target = DateTime.tryParse(activity.targetDate!);
    if (target != null && target.isBefore(startDate)) {
      startDate = DateTime(target.year, target.month, target.day);
    }
  }

  if (queryDate.isBefore(startDate)) return false;

  if (activity.endDate != null) {
    final endTarget = DateTime.tryParse(activity.endDate!);
    if (endTarget != null) {
      final endTargetDate =
          DateTime(endTarget.year, endTarget.month, endTarget.day);
      if (queryDate.isAfter(endTargetDate)) return false;
    }
  }

  switch (activity.repetition) {
    case ActivityRepetition.once:
      final target = activity.targetDate ??
          DateFormat('yyyy-MM-dd').format(activity.createdAt);
      return target == dateStr;
    case ActivityRepetition.open:
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      // Uncompleted open tasks show from today onwards (never cluttering past archive days).
      return !queryDate.isBefore(today);
    case ActivityRepetition.daily:
      return true;
    case ActivityRepetition.weekly:
      return activity.repeatDays.contains(date.weekday);
    case ActivityRepetition.monthly:
      if (activity.repeatDays.contains(date.day)) return true;
      final lastDay = DateTime(date.year, date.month + 1, 0).day;
      return date.day == lastDay && activity.repeatDays.any((d) => d > lastDay);
  }
}

List<ActivityItem> activitiesForPhase(
  List<ActivityItem> activities,
  PrayerPhase phase,
  DateTime date,
) {
  return activities
      .where((a) => a.type != ActivityType.independent)
      .where((a) => activityVisibleOnDate(a, date))
      .where((a) => a.linkedPrayer == phase)
      .toList();
}

List<ActivityItem> independentActivities(
  List<ActivityItem> activities,
  DateTime date,
) {
  return activities
      .where((a) => a.type == ActivityType.independent)
      .where((a) => activityVisibleOnDate(a, date))
      .toList();
}
