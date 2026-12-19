import 'package:intl/intl.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/date_ranges.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/stats/application/stats_helpers.dart';

class ProjectStatsSnapshot {
  const ProjectStatsSnapshot({
    required this.projectName,
    required this.totalActivities,
    required this.weeklyCompleted,
    required this.monthlyCompleted,
    required this.totalDueThisWeek,
    required this.totalDoneThisWeek,
    required this.completionRateThisWeek,
    required this.weeklyDailyCounts,
    required this.byGroup,
    this.mostSkippedTask,
  });

  final String projectName;
  final int totalActivities;
  final int weeklyCompleted;
  final int monthlyCompleted;
  final int totalDueThisWeek;
  final int totalDoneThisWeek;
  final double completionRateThisWeek;
  final List<int> weeklyDailyCounts;
  final Map<String, int> byGroup;
  final String? mostSkippedTask;
}

class ActivityStatsSnapshot {
  const ActivityStatsSnapshot({
    required this.activity,
    required this.weeklyCompleted,
    required this.monthlyCompleted,
    required this.totalCompletedAllTime,
    required this.totalSkippedAllTime,
    required this.totalDueThisWeek,
    required this.totalDoneThisWeek,
    required this.completionRateThisWeek,
    required this.weeklyDailyCounts,
    required this.weeklyProgressTotal,
  });

  final ActivityItem activity;
  final int weeklyCompleted;
  final int monthlyCompleted;
  final int totalCompletedAllTime;
  final int totalSkippedAllTime;
  final int totalDueThisWeek;
  final int totalDoneThisWeek;
  final double completionRateThisWeek;
  final List<int> weeklyDailyCounts;
  final double weeklyProgressTotal;
}

ProjectStatsSnapshot buildProjectStats(
  String projectName,
  List<ActivityItem> activities, {
  DateTime? referenceDate,
}) {
  final now = referenceDate ?? DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final weekStart = weekStartSaturday(today);
  final monthStart = DateTime(now.year, now.month, 1);

  final projectActs =
      activities.where((a) => a.projectName?.trim() == projectName).toList();

  int weekly = 0;
  int monthly = 0;
  int totalDueThisWeek = 0;
  int totalDoneThisWeek = 0;
  final weeklyDailyCounts = List<int>.filled(7, 0);
  final byGroup = <String, int>{};
  final skipsByTask = <String, int>{};

  for (final act in projectActs) {
    final group = (act.groupName?.trim().isNotEmpty ?? false)
        ? act.groupName!.trim()
        : ActiveL10n.current.statsGeneralNoGroup;
    byGroup.putIfAbsent(group, () => 0);

    int skips = 0;
    for (final h in act.history) {
      final d = DateTime.tryParse(h.date);
      if (d == null) continue;
      final norm = DateTime(d.year, d.month, d.day);

      final isCompleted = !h.isSkipped && act.historyDates.contains(h.date);
      if (!norm.isBefore(weekStart) && !norm.isAfter(today)) {
        if (h.isSkipped) {
          skips++;
        } else if (isCompleted) {
          weekly++;
          final idx = DateTime.utc(norm.year, norm.month, norm.day)
              .difference(
                DateTime.utc(weekStart.year, weekStart.month, weekStart.day),
              )
              .inDays;
          if (idx >= 0 && idx < 7) weeklyDailyCounts[idx]++;
        }
      }
      if (!norm.isBefore(monthStart) && !norm.isAfter(today) && isCompleted) {
        monthly++;
      }
      if (!norm.isAfter(today) && isCompleted) {
        byGroup[group] = (byGroup[group] ?? 0) + 1;
      }
    }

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
        if (act.isDoneOn(dateStr)) totalDoneThisWeek++;
      }
    }

    if (skips > 0) {
      skipsByTask[act.title] = (skipsByTask[act.title] ?? 0) + skips;
    }
  }

  final rate = totalDueThisWeek == 0
      ? 0.0
      : (totalDoneThisWeek / totalDueThisWeek).clamp(0.0, 1.0);

  return ProjectStatsSnapshot(
    projectName: projectName,
    totalActivities: projectActs.length,
    weeklyCompleted: weekly,
    monthlyCompleted: monthly,
    totalDueThisWeek: totalDueThisWeek,
    totalDoneThisWeek: totalDoneThisWeek,
    completionRateThisWeek: rate,
    weeklyDailyCounts: weeklyDailyCounts,
    byGroup: byGroup,
    mostSkippedTask: mostSkippedActivity(skipsByTask),
  );
}

ActivityStatsSnapshot buildActivityStats(
  ActivityItem activity, {
  DateTime? referenceDate,
}) {
  final now = referenceDate ?? DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final weekStart = weekStartSaturday(today);
  final monthStart = DateTime(now.year, now.month, 1);

  int weekly = 0;
  int monthly = 0;
  int totalDone = 0;
  int totalSkipped = 0;
  int totalDueThisWeek = 0;
  int totalDoneThisWeek = 0;
  double weeklyProgress = 0;
  final weeklyDailyCounts = List<int>.filled(7, 0);

  for (final h in activity.history) {
    final isCompleted = !h.isSkipped && activity.historyDates.contains(h.date);
    if (h.isSkipped) {
      totalSkipped++;
    } else if (isCompleted) {
      totalDone++;
    }
    final d = DateTime.tryParse(h.date);
    if (d == null) continue;
    final norm = DateTime(d.year, d.month, d.day);

    if (!norm.isBefore(weekStart) && !norm.isAfter(today) && !h.isSkipped) {
      weeklyProgress += h.progress;
      if (isCompleted) {
        weekly++;
        final idx = DateTime.utc(norm.year, norm.month, norm.day)
            .difference(
              DateTime.utc(weekStart.year, weekStart.month, weekStart.day),
            )
            .inDays;
        if (idx >= 0 && idx < 7) weeklyDailyCounts[idx]++;
      }
    }
    if (!norm.isBefore(monthStart) && !norm.isAfter(today) && isCompleted) {
      monthly++;
    }
  }

  if (activity.repetition == ActivityRepetition.open) {
    final todayStr = DateFormat('yyyy-MM-dd').format(today);
    final doneThisWeek = activity.historyDates.any((ds) {
      final parsed = DateTime.tryParse(ds);
      if (parsed == null) return false;
      final norm = DateTime(parsed.year, parsed.month, parsed.day);
      return !norm.isBefore(weekStart) && !norm.isAfter(today);
    });
    if (doneThisWeek) {
      totalDueThisWeek++;
      totalDoneThisWeek++;
    } else if (activityVisibleOnDate(activity, today) &&
        !activity.isSkippedOn(todayStr)) {
      totalDueThisWeek++;
      if (activity.historyDates.isNotEmpty) {
        totalDoneThisWeek++;
      }
    }
  } else {
    for (var d = weekStart;
        !d.isAfter(today);
        d = DateTime(d.year, d.month, d.day + 1)) {
      if (!activityVisibleOnDate(activity, d)) continue;
      final dateStr = DateFormat('yyyy-MM-dd').format(d);
      if (activity.isSkippedOn(dateStr)) continue;
      totalDueThisWeek++;
      if (activity.isDoneOn(dateStr)) totalDoneThisWeek++;
    }
  }

  final rate = totalDueThisWeek == 0
      ? 0.0
      : (totalDoneThisWeek / totalDueThisWeek).clamp(0.0, 1.0);

  return ActivityStatsSnapshot(
    activity: activity,
    weeklyCompleted: weekly,
    monthlyCompleted: monthly,
    totalCompletedAllTime: totalDone,
    totalSkippedAllTime: totalSkipped,
    totalDueThisWeek: totalDueThisWeek,
    totalDoneThisWeek: totalDoneThisWeek,
    completionRateThisWeek: rate,
    weeklyDailyCounts: weeklyDailyCounts,
    weeklyProgressTotal: weeklyProgress,
  );
}
