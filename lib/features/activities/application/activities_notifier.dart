import 'dart:async';

import 'dart:io';

import 'package:flutter/foundation.dart';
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

    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) return;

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

  Future<List<ActivityItem>> _ensureExisting() async {
    return state.valueOrNull ?? await _repository.loadAll();
  }

  Future<void> addActivity(ActivityItem activity) async {
    final existing = await _ensureExisting();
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
    final existing = await _ensureExisting();
    state = AsyncData(
      existing.map((e) => e.id == activity.id ? activity : e).toList(),
    );
    await _syncActivityNotifications();
  }

  Future<void> deleteActivity(String id) async {
    await _repository.delete(id);
    final existing = await _ensureExisting();
    state = AsyncData(existing.where((e) => e.id != id).toList());
    await _syncActivityNotifications();
  }

  /// Restores a previously deleted activity preserving its exact id, history, and orderIndex.
  Future<void> restoreActivity(ActivityItem activity) async {
    final existing = await _ensureExisting();
    if (existing.any((e) => e.id == activity.id)) return;
    await _repository.save(activity);
    final next = [...existing, activity]
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    state = AsyncData(next);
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

    final all = List<ActivityItem>.from(await _ensureExisting());
    final sourceIds = {for (final s in source) s.id};
    final slots = <int>[];
    for (var i = 0; i < all.length; i++) {
      if (sourceIds.contains(all[i].id)) {
        slots.add(i);
      }
    }
    for (var i = 0; i < slots.length && i < list.length; i++) {
      all[slots[i]] = list[i];
    }
    for (var i = 0; i < all.length; i++) {
      all[i] = all[i].copyWith(orderIndex: i);
    }

    // Optimistic state update BEFORE awaiting Hive so the dropped item never
    // snaps back to its old position during the drop animation.
    all.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    state = AsyncData(all);
    await _repository.reorder(all);
    await _syncActivityNotifications();
  }

  Future<void> toggleDone(ActivityItem activity, String date) async {
    final existing = await _ensureExisting();
    final current =
        existing.where((e) => e.id == activity.id).firstOrNull ?? activity;
    final isOnce = current.isSingleCompletion;
    final isDone =
        isOnce ? current.historyDates.isNotEmpty : current.isDoneOn(date);
    final newHistory = List<ActivityRecord>.from(current.history);
    final newHistoryDates = Set<String>.from(current.historyDates);
    final newSkippedDates = Set<String>.from(current.skippedDates);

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
        ActivityRecord(date: date, progress: current.targetGoal ?? 1.0),
      );
      newHistoryDates.add(date);
      newSkippedDates.remove(date);
    }

    await updateActivity(
      current.copyWith(
        history: newHistory,
        historyDates: newHistoryDates,
        skippedDates: newSkippedDates,
      ),
    );
    ref.invalidate(streakProvider);
    if (!isDone) {
      await updateStreakIfNeeded(ref, date);
    }
  }

  Future<void> toggleSkip(ActivityItem activity, String date) async {
    final existing = await _ensureExisting();
    final current =
        existing.where((e) => e.id == activity.id).firstOrNull ?? activity;
    final isSkipped = current.isSkippedOn(date);
    final newHistory = List<ActivityRecord>.from(current.history);
    final newHistoryDates = Set<String>.from(current.historyDates);
    final newSkippedDates = Set<String>.from(current.skippedDates);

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
      current.copyWith(
        history: newHistory,
        historyDates: newHistoryDates,
        skippedDates: newSkippedDates,
      ),
    );
    ref.invalidate(streakProvider);
  }

  Future<void> addProgress(
    ActivityItem activity,
    String date,
    double addedProgress,
  ) async {
    final existing = await _ensureExisting();
    final current =
        existing.where((e) => e.id == activity.id).firstOrNull ?? activity;
    final newHistory = List<ActivityRecord>.from(current.history);
    final idx = newHistory.indexWhere((r) => r.date == date);

    double newProgress = addedProgress;
    if (idx >= 0) {
      final old = newHistory[idx];
      newProgress =
          old.isSkipped ? addedProgress : old.progress + addedProgress;
      newHistory[idx] = ActivityRecord(
        date: date,
        isSkipped: false,
        progress: newProgress,
      );
    } else {
      newHistory.add(ActivityRecord(date: date, progress: newProgress));
    }

    final goal = current.targetGoal ?? 1.0;
    final effectiveProgress = current.isSingleCompletion
        ? newHistory
            .where((r) => !r.isSkipped)
            .fold<double>(0.0, (sum, r) => sum + r.progress)
        : newProgress;

    final newHistoryDates = Set<String>.from(current.historyDates);
    if (effectiveProgress >= goal && goal > 0) {
      newHistoryDates.add(date);
    } else if (!current.isSingleCompletion) {
      newHistoryDates.remove(date);
    }

    final newSkippedDates = Set<String>.from(current.skippedDates);
    newSkippedDates.remove(date);

    await updateActivity(
      current.copyWith(
        history: newHistory,
        historyDates: newHistoryDates,
        skippedDates: newSkippedDates,
      ),
    );
    ref.invalidate(streakProvider);

    if (effectiveProgress >= goal && goal > 0) {
      await updateStreakIfNeeded(ref, date);
    }
  }

  /// إعادة تسمية مشروع لجميع أنشطته
  Future<void> renameProject(String oldName, String newName) async {
    final cleanOld = oldName.trim();
    final cleanNew = newName.trim();
    if (cleanOld.isEmpty || cleanNew.isEmpty || cleanOld == cleanNew) return;
    final existing = await _ensureExisting();
    final updated = <ActivityItem>[];
    for (final act in existing) {
      if (act.projectName?.trim() == cleanOld) {
        final u = act.copyWith(projectName: cleanNew);
        await _repository.save(u);
        updated.add(u);
      } else {
        updated.add(act);
      }
    }
    await ProjectGroupsService.renameProjectMeta(cleanOld, cleanNew);
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    state = AsyncData(updated);
    await _syncActivityNotifications();
  }

  /// إعادة تسمية مجموعة داخل مشروع دفعة واحدة
  Future<void> renameGroup(
    String projectName,
    String oldGroup,
    String newGroup,
  ) async {
    final cleanProj = projectName.trim();
    final cleanOld = oldGroup.trim();
    final cleanNew = newGroup.trim();
    if (cleanProj.isEmpty ||
        cleanOld.isEmpty ||
        cleanNew.isEmpty ||
        cleanOld == cleanNew) {
      return;
    }
    await ProjectGroupsService.renameGroup(cleanProj, cleanOld, cleanNew);
    final existing = await _ensureExisting();
    final updated = <ActivityItem>[];
    for (final act in existing) {
      if (act.projectName?.trim() == cleanProj &&
          act.groupName?.trim() == cleanOld) {
        final next = act.copyWith(groupName: cleanNew);
        await _repository.save(next);
        updated.add(next);
      } else {
        updated.add(act);
      }
    }
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    state = AsyncData(updated);
    await _syncActivityNotifications();
  }

  /// حذف مجموعة داخل مشروع: إما بحذف مهامها أو بنقلها إلى المهام العامة للمشروع
  Future<void> deleteGroup(
    String projectName,
    String groupName, {
    bool deleteActivities = false,
  }) async {
    final cleanProj = projectName.trim();
    final cleanGroup = groupName.trim();
    if (cleanProj.isEmpty || cleanGroup.isEmpty) return;
    final existing = await _ensureExisting();
    if (deleteActivities) {
      for (final act in existing) {
        if (act.projectName?.trim() == cleanProj &&
            act.groupName?.trim() == cleanGroup) {
          await _repository.delete(act.id);
        }
      }
      state = AsyncData(
        existing
            .where(
              (a) => !(a.projectName?.trim() == cleanProj &&
                  a.groupName?.trim() == cleanGroup),
            )
            .toList(),
      );
    } else {
      final updated = <ActivityItem>[];
      for (final act in existing) {
        if (act.projectName?.trim() == cleanProj &&
            act.groupName?.trim() == cleanGroup) {
          final next = act.copyWith(clearGroupName: true);
          await _repository.save(next);
          updated.add(next);
        } else {
          updated.add(act);
        }
      }
      state = AsyncData(updated);
    }
    await ProjectGroupsService.deleteGroup(cleanProj, cleanGroup);
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    await _syncActivityNotifications();
  }

  /// حذف مشروع: إما بحذف أنشطته كلياً أو بفك ارتباطها وجعلها عامة
  Future<void> deleteProject(
    String projectName, {
    bool deleteActivities = false,
  }) async {
    final cleanProj = projectName.trim();
    if (cleanProj.isEmpty) return;
    final existing = await _ensureExisting();
    if (deleteActivities) {
      for (final act in existing) {
        if (act.projectName?.trim() == cleanProj) {
          await _repository.delete(act.id);
        }
      }
      state = AsyncData(
        existing.where((a) => a.projectName?.trim() != cleanProj).toList(),
      );
    } else {
      final updated = <ActivityItem>[];
      for (final act in existing) {
        if (act.projectName?.trim() == cleanProj) {
          final u = act.copyWith(clearProjectName: true, clearGroupName: true);
          await _repository.save(u);
          updated.add(u);
        } else {
          updated.add(act);
        }
      }
      state = AsyncData(updated);
    }
    await ProjectGroupsService.deleteProjectMeta(cleanProj);
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    await _syncActivityNotifications();
  }

  /// إضافة مجموعة أنشطة معاً (لقوالب المشاريع)
  Future<void> addMultipleActivities(List<ActivityItem> newActs) async {
    final existing = await _ensureExisting();
    var nextOrder = existing.isEmpty
        ? 0
        : existing.map((e) => e.orderIndex).reduce((a, b) => a > b ? a : b) + 1;
    final indexed = <ActivityItem>[];
    for (final a in newActs) {
      final toSave =
          a.orderIndex == 0 && (existing.isNotEmpty || indexed.isNotEmpty)
              ? a.copyWith(orderIndex: nextOrder++)
              : a;
      await _repository.save(toSave);
      indexed.add(toSave);
    }
    state = AsyncData([...existing, ...indexed]);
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
