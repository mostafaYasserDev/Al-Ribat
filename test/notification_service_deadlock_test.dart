import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/domain/settings_repository.dart';
import 'package:al_ribat/services/notification_service.dart';

class _InMemoryActivityRepo implements ActivityRepository {
  final Map<String, ActivityItem> _items = {};

  @override
  Future<List<ActivityItem>> loadAll() async => _items.values.toList();

  @override
  Future<void> save(ActivityItem activity) async {
    _items[activity.id] = activity;
  }

  @override
  Future<void> delete(String id) async {
    _items.remove(id);
  }

  @override
  Future<void> reorder(List<ActivityItem> activities) async {
    for (final a in activities) {
      _items[a.id] = a;
    }
  }
}

class _InMemorySettingsRepo implements SettingsRepository {
  AppSettings _settings = AppSettings.defaults;

  @override
  Future<AppSettings> load() async => _settings;

  @override
  Future<void> saveSettings(AppSettings settings) async {
    _settings = settings;
  }
}

/// Simulates a stalled / deadlocked notification scheduler (like the old
/// Android `_ready -> syncChannels -> _ready` circular await).
class _HangingNotificationService extends NotificationService {
  Completer<void> blocker = Completer<void>();

  @override
  Future<void> scheduleActivityNotifications(
    List<ActivityItem> activities,
    AppSettings settings,
  ) {
    return blocker.future;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'ActivitiesNotifier.addActivity completes immediately even when '
    'NotificationService hangs',
    () async {
      final repo = _InMemoryActivityRepo();
      final settingsRepo = _InMemorySettingsRepo();
      final hangingNotif = _HangingNotificationService();

      final container = ProviderContainer(
        overrides: [
          activityRepositoryProvider.overrideWithValue(repo),
          settingsRepositoryProvider.overrideWithValue(settingsRepo),
          notificationServiceProvider.overrideWithValue(hangingNotif),
          todayPrayerScheduleProvider.overrideWith(
            (ref) async => PrayerSchedule(
              today: const [],
              tomorrowFajr: PrayerTime(
                phase: PrayerPhase.fajr,
                time: DateTime(2026, 1, 2, 5, 0),
              ),
              todaySunrise: DateTime(2026, 1, 1, 6, 30),
            ),
          ),
        ],
      );
      addTearDown(() {
        if (!hangingNotif.blocker.isCompleted) {
          hangingNotif.blocker.complete();
        }
        container.dispose();
      });

      final activity = ActivityItem(
        id: 'test_1',
        title: 'قراءة ورد القرآن',
        createdAt: DateTime(2026, 1, 1, 12),
      );

      // Must finish quickly without blocking on notification scheduling.
      await container
          .read(activitiesProvider.notifier)
          .addActivity(activity)
          .timeout(const Duration(seconds: 2));

      final stored = await repo.loadAll();
      expect(stored.map((a) => a.id), contains('test_1'));
      final stateList = container.read(activitiesProvider).valueOrNull;
      expect(stateList?.map((a) => a.id), contains('test_1'));
    },
  );

  test(
    'ActivitiesNotifier.bulkAssignProject loads existing items when state is '
    'not yet initialized',
    () async {
      final repo = _InMemoryActivityRepo();
      await repo.save(
        ActivityItem(
          id: 'existing_1',
          title: 'مهمة موجودة',
          createdAt: DateTime(2026, 1, 1, 12),
        ),
      );
      await repo.save(
        ActivityItem(
          id: 'existing_2',
          title: 'مهمة أخرى',
          createdAt: DateTime(2026, 1, 1, 12),
        ),
      );
      final settingsRepo = _InMemorySettingsRepo();
      final notif = _HangingNotificationService()..blocker.complete();

      final container = ProviderContainer(
        overrides: [
          activityRepositoryProvider.overrideWithValue(repo),
          settingsRepositoryProvider.overrideWithValue(settingsRepo),
          notificationServiceProvider.overrideWithValue(notif),
        ],
      );
      addTearDown(container.dispose);

      // Call bulkAssignProject before awaiting activitiesProvider.future.
      await container
          .read(activitiesProvider.notifier)
          .bulkAssignProject({'existing_1'}, 'مشروع الخير');

      final stateList = container.read(activitiesProvider).valueOrNull ?? [];
      expect(stateList.length, 2);
      expect(
        stateList.firstWhere((a) => a.id == 'existing_1').projectName,
        'مشروع الخير',
      );
      expect(
        stateList.firstWhere((a) => a.id == 'existing_2').projectName,
        isNull,
      );
    },
  );

  test('NotificationService.syncChannels returns promptly without deadlock',
      () async {
    final service = NotificationService();
    await service
        .syncChannels(AppSettings.defaults)
        .timeout(const Duration(seconds: 2));
  });
}
