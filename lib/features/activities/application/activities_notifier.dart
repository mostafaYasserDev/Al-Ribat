import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/projects/application/projects_provider.dart';
import 'package:al_ribat/features/projects/data/project_metadata_service.dart';
import 'package:al_ribat/features/stats/application/streak_provider.dart';

final activitiesProvider =
    AsyncNotifierProvider<ActivitiesNotifier, List<ActivityItem>>(
  ActivitiesNotifier.new,
);

class ActivitiesNotifier extends AsyncNotifier<List<ActivityItem>> {
  ActivityRepository get _repository => ref.read(activityRepositoryProvider);

  @override
  Future<List<ActivityItem>> build() async {
    return ref.watch(activityRepositoryProvider).loadAll();
  }

  Future<void> _syncActivityNotifications() async {
    final settings = await ref.read(settingsRepositoryProvider).load();
    final activities = state.valueOrNull ?? await _repository.loadAll();
    try {
      await ref
          .read(notificationServiceProvider)
          .scheduleActivityNotifications(activities, settings);
    } catch (e, st) {
      reportError('scheduleActivityNotifications', e, st);
    }

    // Update Home Widget
    final now = DateTime.now();
    final todayStr = DateFormat('yyyy-MM-dd').format(now);
    final dateDisplay = DateFormat('yyyy/MM/dd').format(now);

    final dueToday =
        activities.where((act) => activityVisibleOnDate(act, now)).toList();

    final totalHabits = dueToday.length;
    final completedHabits = dueToday.where((a) => a.isDoneOn(todayStr)).length;

    final habitsListString = dueToday.map((a) {
      final isDone = a.isDoneOn(todayStr);
      return '${isDone ? "[x]" : "[ ]"} ${a.title}';
    }).join('\n');

    try {
      await HomeWidget.saveWidgetData<int>('totalHabits', totalHabits);
      await HomeWidget.saveWidgetData<int>('completedHabits', completedHabits);
      await HomeWidget.saveWidgetData<String>('currentDate', dateDisplay);
      await HomeWidget.saveWidgetData<String>('habitsList', habitsListString);
      await HomeWidget.updateWidget(
        name: 'HabitsWidgetProvider',
        iOSName: 'HabitsWidget',
      );
    } catch (e, st) {
      reportError('Error updating home widget', e, st);
    }
  }

  Future<void> addActivity(ActivityItem activity) async {
    final existing = state.valueOrNull ?? const <ActivityItem>[];
    final nextOrder = existing.isEmpty
        ? 0
        : existing.map((e) => e.orderIndex).reduce((a, b) => a > b ? a : b) + 1;
    final toSave = activity.orderIndex == 0 && existing.isNotEmpty
        ? activity.copyWith(orderIndex: nextOrder)
        : activity;
    await _repository.save(toSave);
    state = AsyncData([...existing, toSave]);
    await _syncActivityNotifications();
  }

  Future<void> updateActivity(ActivityItem activity) async {
    await _repository.save(activity);
    final existing = state.valueOrNull ?? const <ActivityItem>[];
    state = AsyncData(
      existing.map((e) => e.id == activity.id ? activity : e).toList(),
    );
    await _syncActivityNotifications();
  }

  Future<void> deleteActivity(String id) async {
    await _repository.delete(id);
    final existing = state.valueOrNull ?? const <ActivityItem>[];
    state = AsyncData(existing.where((e) => e.id != id).toList());
    await _syncActivityNotifications();
  }

  Future<void> reorder(
    ActivityItem movedActivity,
    int newIndex,
    List<ActivityItem> source,
  ) async {
    final list = List<ActivityItem>.from(source);
    final oldIndex = list.indexWhere((e) => e.id == movedActivity.id);
    if (oldIndex == -1) return;
    list.removeAt(oldIndex);
    final safeIndex = newIndex.clamp(0, list.length);
    list.insert(safeIndex, movedActivity);

    final all = List<ActivityItem>.from(
      state.valueOrNull ?? const <ActivityItem>[],
    );
    final sourceIds = {for (final s in source) s.id};
    final slots = <int>[];
    for (var i = 0; i < all.length; i++) {
      if (sourceIds.contains(all[i].id)) {
        slots.add(i);
      }
    }
    for (var i = 0; i < slots.length && i < list.length; i++) {
      all[slots[i]] = list[i].copyWith(orderIndex: slots[i]);
    }

    await _repository.reorder(all);
    all.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    state = AsyncData(all);
    await _syncActivityNotifications();
  }

  Future<void> toggleDone(ActivityItem activity, String date) async {
    final isOnce = activity.isSingleCompletion;
    final isDone =
        isOnce ? activity.historyDates.isNotEmpty : activity.isDoneOn(date);
    final newHistory = List<ActivityRecord>.from(activity.history);
    final newHistoryDates = Set<String>.from(activity.historyDates);
    final newSkippedDates = Set<String>.from(activity.skippedDates);

    if (isDone) {
      if (isOnce) {
        newHistory.clear();
        newHistoryDates.clear();
      } else {
        newHistory.removeWhere((r) => r.date == date);
        newHistoryDates.remove(date);
      }
    } else {
      newHistory.removeWhere((r) => r.date == date);
      newHistory.add(
        ActivityRecord(date: date, progress: activity.targetGoal ?? 1.0),
      );
      newHistoryDates.add(date);
      newSkippedDates.remove(date);
    }

    await updateActivity(
      activity.copyWith(
        history: newHistory,
        historyDates: newHistoryDates,
        skippedDates: newSkippedDates,
      ),
    );
    if (!isDone) {
      await updateStreakIfNeeded(ref, date);
    }
  }

  Future<void> toggleSkip(ActivityItem activity, String date) async {
    final isSkipped = activity.isSkippedOn(date);
    final newHistory = List<ActivityRecord>.from(activity.history);
    final newHistoryDates = Set<String>.from(activity.historyDates);
    final newSkippedDates = Set<String>.from(activity.skippedDates);

    if (isSkipped) {
      newHistory.removeWhere((r) => r.date == date);
      newSkippedDates.remove(date);
    } else {
      newHistory.removeWhere((r) => r.date == date);
      newHistory.add(ActivityRecord(date: date, isSkipped: true));
      newSkippedDates.add(date);
      newHistoryDates.remove(date);
    }

    await updateActivity(
      activity.copyWith(
        history: newHistory,
        historyDates: newHistoryDates,
        skippedDates: newSkippedDates,
      ),
    );
  }

  Future<void> addProgress(
    ActivityItem activity,
    String date,
    double addedProgress,
  ) async {
    final newHistory = List<ActivityRecord>.from(activity.history);
    final idx = newHistory.indexWhere((r) => r.date == date);

    double newProgress = addedProgress;
    if (idx >= 0) {
      final old = newHistory[idx];
      newProgress = old.progress + addedProgress;
      newHistory[idx] = ActivityRecord(
        date: date,
        isSkipped: old.isSkipped,
        progress: newProgress,
      );
    } else {
      newHistory.add(ActivityRecord(date: date, progress: newProgress));
    }

    final newHistoryDates = Set<String>.from(activity.historyDates);
    if (newProgress >= (activity.targetGoal ?? 1.0)) {
      newHistoryDates.add(date);
    } else {
      newHistoryDates.remove(date);
    }

    final newSkippedDates = Set<String>.from(activity.skippedDates);
    newSkippedDates.remove(date);

    await updateActivity(
      activity.copyWith(
        history: newHistory,
        historyDates: newHistoryDates,
        skippedDates: newSkippedDates,
      ),
    );

    if (newProgress >= (activity.targetGoal ?? 1.0) &&
        (activity.targetGoal ?? 1.0) > 0) {
      await updateStreakIfNeeded(ref, date);
    }
  }

  /// إعادة تسمية مشروع لجميع أنشطته
  Future<void> renameProject(String oldName, String newName) async {
    final existing = state.valueOrNull ?? const <ActivityItem>[];
    final updated = <ActivityItem>[];
    for (final act in existing) {
      if (act.projectName?.trim() == oldName.trim()) {
        final u = act.copyWith(projectName: newName.trim());
        await _repository.save(u);
        updated.add(u);
      } else {
        updated.add(act);
      }
    }
    await ProjectGroupsService.renameProjectMeta(oldName, newName.trim());
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    state = AsyncData(updated);
    await _syncActivityNotifications();
  }

  /// حذف مشروع: إما بحذف أنشطته كلياً أو بفك ارتباطها وجعلها عامة
  Future<void> deleteProject(
    String projectName, {
    bool deleteActivities = false,
  }) async {
    final existing = state.valueOrNull ?? const <ActivityItem>[];
    if (deleteActivities) {
      for (final act in existing) {
        if (act.projectName?.trim() == projectName.trim()) {
          await _repository.delete(act.id);
        }
      }
      state = AsyncData(
        existing
            .where((a) => a.projectName?.trim() != projectName.trim())
            .toList(),
      );
    } else {
      final updated = <ActivityItem>[];
      for (final act in existing) {
        if (act.projectName?.trim() == projectName.trim()) {
          final u = act.copyWith(clearProjectName: true, clearGroupName: true);
          await _repository.save(u);
          updated.add(u);
        } else {
          updated.add(act);
        }
      }
      state = AsyncData(updated);
    }
    await ProjectGroupsService.deleteProjectMeta(projectName);
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    await _syncActivityNotifications();
  }

  /// إضافة مجموعة أنشطة معاً (لقوالب المشاريع)
  Future<void> addMultipleActivities(List<ActivityItem> newActs) async {
    final existing = state.valueOrNull ?? const <ActivityItem>[];
    for (final a in newActs) {
      await _repository.save(a);
    }
    state = AsyncData([...existing, ...newActs]);
    await _syncActivityNotifications();
  }

  /// نقل مجموعة مهام موجودة إلى مشروع (ومجموعة اختيارية) دفعة واحدة مع الحفاظ على سجلها.
  Future<void> bulkAssignProject(
    Set<String> activityIds,
    String projectName, {
    String? groupName,
  }) async {
    if (activityIds.isEmpty) return;
    final cleanProject = projectName.trim();
    if (cleanProject.isEmpty) return;
    final cleanGroup = (groupName == null || groupName.trim().isEmpty)
        ? null
        : groupName.trim();

    final existing = state.valueOrNull ?? const <ActivityItem>[];
    final updated = <ActivityItem>[];
    for (final act in existing) {
      if (activityIds.contains(act.id)) {
        final next = act.copyWith(
          projectName: cleanProject,
          groupName: cleanGroup,
          clearGroupName: cleanGroup == null,
        );
        await _repository.save(next);
        updated.add(next);
      } else {
        updated.add(act);
      }
    }
    state = AsyncData(updated);
    await _syncActivityNotifications();
  }
}
