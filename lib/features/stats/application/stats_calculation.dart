import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/date_ranges.dart';
import 'package:al_ribat/features/activities/application/activities_notifier.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/focus/application/work_sessions_notifier.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/reflections/application/reflection_notifier.dart';
import 'package:al_ribat/features/reflections/domain/reflection_entry.dart';
import 'package:al_ribat/features/stats/application/stats_helpers.dart';
import 'package:al_ribat/features/stats/domain/stats_snapshot.dart';

StatsSnapshot buildStatsSnapshot(Ref ref) {
  final activities =
      ref.watch(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
  final reflections =
      ref.watch(reflectionsProvider).valueOrNull ?? const <ReflectionEntry>[];
  final workSessions =
      ref.watch(workSessionsProvider).valueOrNull ?? const <WorkSessionItem>[];

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final weekStart = weekStartSaturday(today);
  final monthStart = DateTime(now.year, now.month, 1);

  int weekly = 0;
  int monthly = 0;
  int independentCompleted = 0;
  final byPhase = <PrayerPhase, int>{
    for (final p in PrayerPhase.values) p: 0,
  };
  final weeklyDailyCounts = List<int>.filled(7, 0);

  final skipsByActivity = <String, int>{};
  int totalDueThisWeek = 0;
  int totalDoneThisWeek = 0;

  for (final act in activities) {
    int actSkips = 0;
    for (final history in act.history) {
      final historyDate = DateTime.tryParse(history.date);
      if (historyDate == null) continue;
      final normalizedHistory = DateTime(
        historyDate.year,
        historyDate.month,
        historyDate.day,
      );

      if (!normalizedHistory.isBefore(weekStart) &&
          !normalizedHistory.isAfter(today)) {
        if (history.isSkipped) {
          actSkips++;
        } else if (act.historyDates.contains(history.date)) {
          weekly++;
          final dayIndex = DateTime.utc(
            normalizedHistory.year,
            normalizedHistory.month,
            normalizedHistory.day,
          )
              .difference(
                DateTime.utc(weekStart.year, weekStart.month, weekStart.day),
              )
              .inDays;
          if (dayIndex >= 0 && dayIndex < 7) {
            weeklyDailyCounts[dayIndex]++;
          }
        }
      }

      if (!normalizedHistory.isBefore(monthStart) &&
          !normalizedHistory.isAfter(today) &&
          !history.isSkipped &&
          act.historyDates.contains(history.date)) {
        monthly++;
      }

      if (!normalizedHistory.isAfter(today) &&
          !history.isSkipped &&
          act.historyDates.contains(history.date)) {
        if (act.linkedPrayer != null) {
          byPhase[act.linkedPrayer!] = (byPhase[act.linkedPrayer!] ?? 0) + 1;
        } else {
          independentCompleted++;
        }
      }
    }

    // Accurate weekly commitment: compare due days from Saturday..today vs done
    if (act.repetition == ActivityRepetition.open) {
      final todayStr = DateFormat('yyyy-MM-dd').format(today);
      final doneThisWeek = act.historyDates.any((ds) {
        final parsed = DateTime.tryParse(ds);
        if (parsed == null) return false;
        final norm = DateTime(parsed.year, parsed.month, parsed.day);
        return !norm.isBefore(weekStart) && !norm.isAfter(today);
      });
      if (doneThisWeek) {
        totalDueThisWeek++;
        totalDoneThisWeek++;
      } else if (activityVisibleOnDate(act, today) &&
          !act.isSkippedOn(todayStr)) {
        totalDueThisWeek++;
        if (act.historyDates.isNotEmpty) {
          totalDoneThisWeek++;
        }
      }
    } else {
      for (var d = weekStart;
          !d.isAfter(today);
          d = DateTime(d.year, d.month, d.day + 1)) {
        if (!activityVisibleOnDate(act, d)) continue;
        final dateStr = DateFormat('yyyy-MM-dd').format(d);
        if (act.isSkippedOn(dateStr)) continue;
        totalDueThisWeek++;
        if (act.isDoneOn(dateStr)) {
          totalDoneThisWeek++;
        }
      }
    }

    if (actSkips > 0) {
      skipsByActivity[act.title] = (skipsByActivity[act.title] ?? 0) + actSkips;
    }
  }

  final productivePhase = mostProductivePhase(byPhase);
  final mostSkipped = mostSkippedActivity(skipsByActivity);

  final completionRateThisWeek = totalDueThisWeek == 0
      ? 0.0
      : (totalDoneThisWeek / totalDueThisWeek).clamp(0.0, 1.0);

  final reflectionsThisMonth =
      reflections.where((e) => !e.createdAt.isBefore(monthStart)).length;

  final wsWeek =
      workSessions.where((e) => !e.startedAt.isBefore(weekStart)).toList();
  final workSessionsThisWeek = wsWeek.where((e) => e.completed).length;
  final focusMinutesThisWeek = wsWeek.where((e) => e.completed).fold<int>(
        0,
        (a, b) =>
            a +
            (b.plannedMinutes > 0
                ? b.actualMinutes.clamp(0, b.plannedMinutes + 5)
                : b.actualMinutes),
      );

  return StatsSnapshot(
    weeklyCompleted: weekly,
    monthlyCompleted: monthly,
    byPhase: byPhase,
    reflectionsThisMonth: reflectionsThisMonth,
    workSessionsThisWeek: workSessionsThisWeek,
    focusMinutesThisWeek: focusMinutesThisWeek,
    habitsMarkedThisWeek: weekly,
    feedbackLine: statsFeedback(
      activitiesWeek: weekly,
      focusMin: focusMinutesThisWeek,
    ),
    mostProductivePhase: productivePhase,
    mostSkippedActivity: mostSkipped,
    completionRateThisWeek: completionRateThisWeek,
    weeklyDailyCounts: weeklyDailyCounts,
    independentCompleted: independentCompleted,
    totalDueThisWeek: totalDueThisWeek,
    totalDoneThisWeek: totalDoneThisWeek,
  );
}
