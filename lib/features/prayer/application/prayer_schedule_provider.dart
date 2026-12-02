import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/prayer/data/prayer_repository_impl.dart';
import 'package:al_ribat/features/prayer/domain/location_prayer_defaults.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/settings/application/settings_notifier.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';

Future<void> _syncNotificationsAfterSchedule(
  Ref ref,
  PrayerSchedule schedule,
  AppSettings settings,
) async {
  final notifier = ref.read(notificationServiceProvider);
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
    final activities = await ref.read(activityRepositoryProvider).loadAll();
    await notifier.scheduleActivityNotifications(activities, settings);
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
  final settings = await ref.watch(settingsProvider.future);
  final repo = ref.watch(prayerRepositoryProvider);
  return repo.getPrayerSchedule(settings, date: date);
});

/// Real-time prayer schedule for [DateTime.now()], independent of [selectedDateProvider].
final todayPrayerScheduleProvider = FutureProvider<PrayerSchedule>((ref) async {
  final sub = PrayerRepositoryImpl.gpsRefreshedController.stream.listen((pos) {
    final currentSettings = ref.read(settingsProvider).valueOrNull;
    if (currentSettings != null &&
        currentSettings.prayerLocationMode == PrayerLocationMode.automatic) {
      final smart = LocationPrayerDefaults.infer(
        latitude: pos.lat,
        longitude: pos.lng,
      );
      if (smart.method != currentSettings.prayerMethod ||
          smart.madhab != currentSettings.asrMadhab) {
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
    ref.invalidateSelf();
  });
  ref.onDispose(sub.cancel);

  final settings = await ref.watch(settingsProvider.future);
  final repo = ref.watch(prayerRepositoryProvider);
  final schedule = await repo.getPrayerSchedule(settings, date: DateTime.now());

  if (settings.prayerLocationMode == PrayerLocationMode.automatic &&
      Hive.isBoxOpen('meta_box')) {
    final box = Hive.box<String>('meta_box');
    if (box.get('auto_method_inferred_v1') != '1') {
      final gps = PrayerRepositoryImpl.cachedGpsCoordinates();
      if (gps != null) {
        await box.put('auto_method_inferred_v1', '1');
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

  unawaited(_syncNotificationsAfterSchedule(ref, schedule, settings));
  return schedule;
});
