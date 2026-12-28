import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:al_ribat/features/prayer/application/prayer_schedule_provider.dart';
import 'package:al_ribat/features/projects/application/projects_provider.dart';
import 'package:al_ribat/features/projects/data/project_metadata_service.dart';
import 'package:al_ribat/features/stats/application/streak_provider.dart';
import 'package:al_ribat/services/home_widget_sync_service.dart';
import 'package:al_ribat/services/review_prompt_service.dart';

final activitiesProvider =
    AsyncNotifierProvider<ActivitiesNotifier, List<ActivityItem>>(
  ActivitiesNotifier.new,
);

class ActivitiesNotifier extends AsyncNotifier<List<ActivityItem>> {
  ActivityRepository get _repository => ref.read(activityRepositoryProvider);
  Future<void> _mutationQueue = Future.value();
  bool _disposed = false;

  Future<T> _runSerialized<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _mutationQueue = _mutationQueue.then((_) async {
      try {
        completer.complete(await action());
      } catch (e, st) {
        completer.completeError(e, st);
      }
    });
    return completer.future;
  }

  @override
  Future<List<ActivityItem>> build() async {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    return ref.watch(activityRepositoryProvider).loadAll();
  }

  void _scheduleSync() {
    if (_disposed) return;
    unawaited(_syncActivityNotifications());
  }

  Future<void> _syncActivityNotifications() async {
    if (_disposed) return;
    try {
      final settings = await ref.read(settingsRepositoryProvider).load();
      if (_disposed) return;
      final activities = state.valueOrNull ?? await _repository.loadAll();
      if (_disposed) return;
      try {
        await ref
            .read(notificationServiceProvider)
            .scheduleActivityNotifications(activities, settings);
      } catch (e, st) {
        if (!_disposed) {
          reportError('scheduleActivityNotifications', e, st);
        }
      }
      if (_disposed) return;

      // Update all Wave 1 native home-screen widgets
      final schedule = ref.read(todayPrayerScheduleProvider).valueOrNull;
      final activeFocus = ref.read(activeFocusProvider);
      await HomeWidgetSyncService.syncAll(
        activities: activities,
        schedule: schedule,
        settings: settings,
        activeFocus: activeFocus,
      );
    } catch (e, st) {
      if (!_disposed) {
        reportError('_syncActivityNotifications', e, st);
      }
    }
  }

  Future<List<ActivityItem>> _ensureExisting() async {
    return state.valueOrNull ?? await _repository.loadAll();
  }

  Future<void> addActivity(ActivityItem activity) => _runSerialized(() async {
        final existing = await _ensureExisting();
        final nextOrder = existing.isEmpty
            ? 0
            : existing
                    .map((e) => e.orderIndex)
                    .reduce((a, b) => a > b ? a : b) +
                1;
        final toSave = activity.orderIndex == 0 && existing.isNotEmpty
            ? activity.copyWith(orderIndex: nextOrder)
            : activity;
        await _repository.save(toSave);
        if (!_disposed) {
          state = AsyncData([...existing, toSave]);
          _scheduleSync();
        }
      });

  Future<void> updateActivity(ActivityItem activity) =>
      _runSerialized(() async {
        final existing = await _ensureExisting();
        await _repository.save(activity);
        final hasItem = existing.any((e) => e.id == activity.id);
        final next = hasItem
            ? existing.map((e) => e.id == activity.id ? activity : e).toList()
            : ([...existing, activity]
              ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex)));
        if (!_disposed) {
          state = AsyncData(next);
          _scheduleSync();
        }
      });

  Future<void> deleteActivity(String id) => _runSerialized(() async {
        final existing = await _ensureExisting();
        await _repository.delete(id);
        if (!_disposed) {
          state = AsyncData(existing.where((e) => e.id != id).toList());
          _scheduleSync();
        }
      });

  Future<void> deleteMultipleActivities(Iterable<String> ids) =>
      _runSerialized(() async {
        final idSet = ids.toSet();
        if (idSet.isEmpty) return;
        final existing = await _ensureExisting();
        for (final id in idSet) {
          await _repository.delete(id);
        }
        if (!_disposed) {
          state =
              AsyncData(existing.where((e) => !idSet.contains(e.id)).toList());
          _scheduleSync();
        }
      });

  /// Restores a previously deleted activity preserving its exact id, history, and orderIndex.
  Future<void> restoreActivity(ActivityItem activity) =>
      _runSerialized(() async {
        final existing = await _ensureExisting();
        if (existing.any((e) => e.id == activity.id)) return;
        await _repository.save(activity);
        final next = [...existing, activity]
          ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
        if (!_disposed) {
          state = AsyncData(next);
          _scheduleSync();
        }
      });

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
    _scheduleSync();
  }

  Future<void> toggleDone(ActivityItem activity, String date) =>
      _runSerialized(() async {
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
            if (current.targetGoal != null && newHistory.length > 1) {
              // Preserve prior partial-progress records; only remove the completion
              // record for this date (or the chronologically latest completion date).
              final removeDate = newHistoryDates.contains(date)
                  ? date
                  : (newHistoryDates.toList()..sort()).last;
              newHistory.removeWhere((r) => r.date == removeDate);
              newHistoryDates.remove(removeDate);
            } else {
              newHistory.clear();
              newHistoryDates.clear();
            }
          } else {
            newHistory.removeWhere((r) => r.date == date);
            newHistoryDates.remove(date);
          }
        } else {
          newHistory.removeWhere((r) => r.date == date);
          var recordProgress = current.targetGoal ?? 1.0;
          if (isOnce && current.targetGoal != null) {
            final priorProgress = newHistory
                .where((r) => !r.isSkipped)
                .fold<double>(0.0, (sum, r) => sum + r.progress);
            recordProgress = (current.targetGoal! - priorProgress)
                .clamp(0.0, current.targetGoal!)
                .toDouble();
          }
          if (recordProgress > 0 || !isOnce || current.targetGoal == null) {
            newHistory.add(
              ActivityRecord(date: date, progress: recordProgress),
            );
          }
          newHistoryDates.add(date);
          newSkippedDates.remove(date);
        }

        final updatedItem = current.copyWith(
          history: newHistory,
          historyDates: newHistoryDates,
          skippedDates: newSkippedDates,
        );
        await _repository.save(updatedItem);
        if (!_disposed) {
          final hasItem = existing.any((e) => e.id == updatedItem.id);
          state = AsyncData(
            hasItem
                ? existing
                    .map((e) => e.id == updatedItem.id ? updatedItem : e)
                    .toList()
                : ([...existing, updatedItem]
                  ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex))),
          );
          _scheduleSync();
        }
        if (!isDone) {
          await updateStreakIfNeeded(ref, date);
        }
        if (!_disposed) {
          ref.invalidate(streakProvider);
        }
        if (!isDone && !_disposed) {
          final streak =
              await ref.read(streakProvider.future).catchError((_) => 0);
          unawaited(
            ReviewPromptService.recordPositiveCompletion(streakDays: streak),
          );
        }
      });

  Future<void> toggleSkip(ActivityItem activity, String date) =>
      _runSerialized(() async {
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

        final updatedItem = current.copyWith(
          history: newHistory,
          historyDates: newHistoryDates,
          skippedDates: newSkippedDates,
        );
        await _repository.save(updatedItem);
        if (!_disposed) {
          final hasItem = existing.any((e) => e.id == updatedItem.id);
          state = AsyncData(
            hasItem
                ? existing
                    .map((e) => e.id == updatedItem.id ? updatedItem : e)
                    .toList()
                : ([...existing, updatedItem]
                  ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex))),
          );
          _scheduleSync();
          ref.invalidate(streakProvider);
        }
      });

  Future<void> addProgress(
    ActivityItem activity,
    String date,
    double addedProgress,
  ) =>
      _runSerialized(() async {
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

        final updatedItem = current.copyWith(
          history: newHistory,
          historyDates: newHistoryDates,
          skippedDates: newSkippedDates,
        );
        await _repository.save(updatedItem);
        if (!_disposed) {
          final hasItem = existing.any((e) => e.id == updatedItem.id);
          state = AsyncData(
            hasItem
                ? existing
                    .map((e) => e.id == updatedItem.id ? updatedItem : e)
                    .toList()
                : ([...existing, updatedItem]
                  ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex))),
          );
          _scheduleSync();
        }
        if (effectiveProgress >= goal && goal > 0) {
          await updateStreakIfNeeded(ref, date);
        }
        if (!_disposed) {
          ref.invalidate(streakProvider);
        }
      });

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
    _scheduleSync();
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
    _scheduleSync();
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
    _scheduleSync();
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
    _scheduleSync();
  }

  /// إضافة مجموعة أنشطة معاً (لقوالب المشاريع)
  Future<void> addMultipleActivities(List<ActivityItem> newActs) =>
      _runSerialized(() async {
        final existing = await _ensureExisting();
        var nextOrder = existing.isEmpty
            ? 0
            : existing
                    .map((e) => e.orderIndex)
                    .reduce((a, b) => a > b ? a : b) +
                1;
        final indexed = <ActivityItem>[];
        for (final a in newActs) {
          final toSave =
              a.orderIndex == 0 && (existing.isNotEmpty || indexed.isNotEmpty)
                  ? a.copyWith(orderIndex: nextOrder++)
                  : a;
          await _repository.save(toSave);
          indexed.add(toSave);
        }
        if (!_disposed) {
          state = AsyncData([...existing, ...indexed]);
          _scheduleSync();
        }
      });

  /// نقل مجموعة مهام موجودة إلى مشروع (ومجموعة اختيارية) دفعة واحدة مع الحفاظ على سجلها.
  Future<void> bulkAssignProject(
    Set<String> activityIds,
    String projectName, {
    String? groupName,
  }) =>
      _runSerialized(() async {
        if (activityIds.isEmpty) return;
        final cleanProject = projectName.trim();
        if (cleanProject.isEmpty) return;
        final cleanGroup = (groupName == null || groupName.trim().isEmpty)
            ? null
            : groupName.trim();

        final existing = await _ensureExisting();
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
        if (!_disposed) {
          state = AsyncData(updated);
          _scheduleSync();
        }
      });
}
