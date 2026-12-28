import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/activities/application/activities_notifier.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:al_ribat/features/focus/domain/active_focus_state.dart';
import 'package:al_ribat/features/prayer/data/prayer_check_in_store.dart';
import 'package:al_ribat/features/prayer/data/prayer_repository_impl.dart';
import 'package:al_ribat/features/prayer/domain/location_prayer_defaults.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/settings/application/settings_notifier.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/home_widget_sync_service.dart';
import 'package:al_ribat/services/notification_service.dart';

Future<void> _syncNotificationsAfterSchedule(
  NotificationService notifier,
  ActivityRepository activityRepo,
  PrayerSchedule schedule,
  AppSettings settings, {
  ActiveFocusState? activeFocus,
  void Function()? onActivitiesMerged,
}) async {
  try {
    await PrayerCheckInStore.mergeBackgroundPending();
  } catch (e, st) {
    reportError('PrayerCheckInStore.merge', e, st);
  }
  try {
    await notifier.schedulePrayerNotifications(
      schedule.today,
      settings,
      tomorrowFajr: schedule.tomorrowFajr,
    );
  } catch (e, st) {
    reportError('schedulePrayerNotifications', e, st);
  }
  try {
    final mergedCount =
        await HomeWidgetSyncService.mergePendingTaskToggles(activityRepo);
    if (mergedCount > 0) {
      onActivitiesMerged?.call();
    }
  } catch (e, st) {
    reportError('HomeWidgetSyncService.mergePendingTaskToggles', e, st);
  }
  try {
    final activities = await activityRepo.loadAll();
    await notifier.scheduleActivityNotifications(activities, settings);
    final now = DateTime.now();
    final todayKey = PrayerCheckInStore.dateKey(now);
    final dueToday =
        activities.where((a) => activityVisibleOnDate(a, now)).toList();
    final pendingCount = dueToday
        .where((a) => !a.isDoneOn(todayKey) && !a.isSkippedOn(todayKey))
        .length;
    final doneCount = dueToday.where((a) => a.isDoneOn(todayKey)).length;
    final focusMinutesToday = HomeWidgetSyncService.readTodayFocusMinutes(now);
    await notifier.scheduleDailySummaries(
      todayPrayers: schedule.today,
      settings: settings,
      pendingTasksCount: pendingCount,
      completedTasksToday: doneCount,
      focusMinutesToday: focusMinutesToday,
      tomorrowFajr: schedule.tomorrowFajr,
    );
    await HomeWidgetSyncService.syncAll(
      activities: activities,
      schedule: schedule,
      settings: settings,
      activeFocus: activeFocus,
    );
  } catch (e, st) {
    reportError('scheduleActivityNotifications', e, st);
  }
}

final selectedDateProvider = StateProvider<DateTime>((ref) {
  return DateTime.now();
});

final prayerScheduleProvider = FutureProvider<PrayerSchedule>((ref) async {
  final date = ref.watch(selectedDateProvider);
  final now = DateTime.now();
  final isToday =
      date.year == now.year && date.month == now.month && date.day == now.day;
  if (isToday) {
    return ref.watch(todayPrayerScheduleProvider.future);
  }
  // Keep today's notifications synced when settings change even while browsing another date.
  ref.watch(todayPrayerScheduleProvider);
  final repo = ref.watch(prayerRepositoryProvider);
  final settings = await ref.watch(settingsProvider.future);
  return repo.getPrayerSchedule(settings, date: date);
});

/// Real-time prayer schedule for [DateTime.now()], independent of [selectedDateProvider].
final todayPrayerScheduleProvider = FutureProvider<PrayerSchedule>((ref) async {
  var disposed = false;
  final sub = PrayerRepositoryImpl.gpsRefreshedController.stream.listen((pos) {
    if (disposed) return;
    final currentSettings = ref.read(settingsProvider).valueOrNull;
    var updatedSettings = false;
    // Auto-infer prayerMethod and asrMadhab on the initial GPS lock only.
    // Once inferred (or customized manually by the user), subsequent GPS
    // refreshes update coordinates without silently overwriting user choices.
    final alreadyInferred = Hive.isBoxOpen('meta_box') &&
        Hive.box<String>('meta_box').get('auto_method_inferred_v1') == '1';
    if (!alreadyInferred &&
        currentSettings != null &&
        currentSettings.prayerLocationMode == PrayerLocationMode.automatic) {
      if (Hive.isBoxOpen('meta_box')) {
        Hive.box<String>('meta_box').put('auto_method_inferred_v1', '1');
      }
      final smart = LocationPrayerDefaults.infer(
        latitude: pos.lat,
        longitude: pos.lng,
      );
      if (smart.method != currentSettings.prayerMethod ||
          smart.madhab != currentSettings.asrMadhab) {
        updatedSettings = true;
        unawaited(
          ref.read(settingsProvider.notifier).updateSettings(
                currentSettings.copyWith(
                  prayerMethod: smart.method,
                  asrMadhab: smart.madhab,
                ),
              ),
        );
      }
    }
    if (!updatedSettings) {
      ref.invalidateSelf();
    }
  });
  ref.onDispose(() {
    disposed = true;
    sub.cancel();
  });

  final repo = ref.watch(prayerRepositoryProvider);
  final notificationSvc = ref.read(notificationServiceProvider);
  final activityRepo = ref.read(activityRepositoryProvider);
  final settings = await ref.watch(settingsProvider.future);
  final schedule = await repo.getPrayerSchedule(settings, date: DateTime.now());
  if (disposed) return schedule;

  if (settings.prayerLocationMode == PrayerLocationMode.automatic &&
      Hive.isBoxOpen('meta_box')) {
    final box = Hive.box<String>('meta_box');
    if (box.get('auto_method_inferred_v1') != '1') {
      final gps = PrayerRepositoryImpl.cachedGpsCoordinates();
      if (gps != null) {
        await box.put('auto_method_inferred_v1', '1');
        if (disposed) return schedule;
        final smart = LocationPrayerDefaults.infer(
          latitude: gps.latitude,
          longitude: gps.longitude,
        );
        if (smart.method != settings.prayerMethod ||
            smart.madhab != settings.asrMadhab) {
          unawaited(
            ref.read(settingsProvider.notifier).updateSettings(
                  settings.copyWith(
                    prayerMethod: smart.method,
                    asrMadhab: smart.madhab,
                  ),
                ),
          );
        }
      }
    }
  }

  unawaited(
    _syncNotificationsAfterSchedule(
      notificationSvc,
      activityRepo,
      schedule,
      settings,
      activeFocus: ref.read(activeFocusProvider),
      onActivitiesMerged: () {
        if (!disposed) ref.invalidate(activitiesProvider);
      },
    ),
  );
  return schedule;
});
