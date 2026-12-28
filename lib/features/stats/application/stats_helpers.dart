import 'package:intl/intl.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';

final DateFormat statsDateKeyFormat = DateFormat('yyyy-MM-dd');

/// Computes deduplicated due/done counts for [act] between [weekStart] and [today].
({int due, int done}) computeWeeklyDueAndDone(
  ActivityItem act, {
  required DateTime weekStart,
  required DateTime today,
}) {
  if (act.repetition == ActivityRepetition.open) {
    final todayStr = statsDateKeyFormat.format(today);
    final doneThisWeek = act.historyDates.any((ds) {
      final parsed = DateTime.tryParse(ds);
      if (parsed == null) return false;
      final norm = DateTime(parsed.year, parsed.month, parsed.day);
      return !norm.isBefore(weekStart) && !norm.isAfter(today);
    });
    if (doneThisWeek) {
      return (due: 1, done: 1);
    }
    if (activityVisibleOnDate(act, today) && !act.isSkippedOn(todayStr)) {
      return (due: 1, done: act.historyDates.isNotEmpty ? 1 : 0);
    }
    return (due: 0, done: 0);
  }

  var due = 0;
  var done = 0;
  for (var d = weekStart;
      !d.isAfter(today);
      d = DateTime(d.year, d.month, d.day + 1)) {
    if (!activityVisibleOnDate(act, d)) continue;
    final dateStr = statsDateKeyFormat.format(d);
    if (act.isSkippedOn(dateStr)) continue;
    due++;
    if (act.isDoneOn(dateStr)) done++;
  }
  return (due: due, done: done);
}

String statsFeedback({
  required int activitiesWeek,
  required int focusMin,
}) {
  final l10n = ActiveL10n.current;
  if (activitiesWeek >= 12 && focusMin >= 60) {
    return l10n.statsFeedbackGreat;
  }
  if (activitiesWeek >= 6) {
    return l10n.statsFeedbackGood;
  }
  return l10n.statsFeedbackStart;
}

PrayerPhase? mostProductivePhase(Map<PrayerPhase, int> byPhase) {
  PrayerPhase? productivePhase;
  var maxCount = -1;
  for (final entry in byPhase.entries) {
    if (entry.value > maxCount && entry.value > 0) {
      maxCount = entry.value;
      productivePhase = entry.key;
    }
  }
  return productivePhase;
}

String? mostSkippedActivity(Map<String, int> skipsByActivity) {
  String? mostSkipped;
  var maxSkips = -1;
  for (final entry in skipsByActivity.entries) {
    if (entry.value > maxSkips) {
      maxSkips = entry.value;
      mostSkipped = entry.key;
    }
  }
  return mostSkipped;
}
