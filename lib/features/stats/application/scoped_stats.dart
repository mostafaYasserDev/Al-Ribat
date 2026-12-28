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
    final seenDates = <String>{};
    for (final h in act.history) {
      if (!seenDates.add(h.date)) continue;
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

    final commitment = computeWeeklyDueAndDone(
      act,
      weekStart: weekStart,
      today: today,
    );
    totalDueThisWeek += commitment.due;
    totalDoneThisWeek += commitment.done;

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

  final seenDates = <String>{};
  for (final h in activity.history) {
    final isFirstForDate = seenDates.add(h.date);
    final isCompleted = isFirstForDate &&
        !h.isSkipped &&
        activity.historyDates.contains(h.date);
    if (isFirstForDate && h.isSkipped) {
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

  final commitment = computeWeeklyDueAndDone(
    activity,
    weekStart: weekStart,
    today: today,
  );
  totalDueThisWeek = commitment.due;
  totalDoneThisWeek = commitment.done;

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
