import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_tool_executor.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_tool_call.dart';
import 'package:al_ribat/features/focus/data/work_session_item_model.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'package:al_ribat/features/reflections/domain/reflection_entry.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/domain/settings_repository.dart';
import 'package:al_ribat/services/backup_export_service.dart';
import 'package:al_ribat/services/home_widget_sync_service.dart';
import 'package:al_ribat/services/notification_service.dart';

class _MemActivityRepo implements ActivityRepository {
  final Map<String, ActivityItem> _map = {};

  @override
  Future<List<ActivityItem>> loadAll() async => _map.values.toList();

  @override
  Future<void> save(ActivityItem activity) async {
    _map[activity.id] = activity;
  }

  @override
  Future<void> delete(String id) async {
    _map.remove(id);
  }

  @override
  Future<void> reorder(List<ActivityItem> activities) async {
    for (final a in activities) {
      _map[a.id] = a;
    }
  }
}

class _MemSettingsRepo implements SettingsRepository {
  AppSettings _settings = AppSettings.defaults;

  @override
  Future<AppSettings> load() async => _settings;

  @override
  Future<void> saveSettings(AppSettings settings) async {
    _settings = settings;
  }
}

class _NoopNotificationService extends NotificationService {
  @override
  Future<void> scheduleActivityNotifications(
    List<ActivityItem> activities,
    AppSettings settings,
  ) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('ribat_ruthless_audit_');
    Hive.init(tempDir.path);
    await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
    await Hive.openBox<String>('reflections_box');
    await Hive.openBox<String>('work_sessions_box');
  });

  tearDownAll(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  setUp(() async {
    await Hive.box<String>('meta_box').clear();
    await Hive.box<String>('activities_box').clear();
    await Hive.box<String>('reflections_box').clear();
    await Hive.box<String>('work_sessions_box').clear();
  });

  test(
      'BackupExportService exports and restores prayer_checkins_v1 in both '
      'replace and merge modes', () async {
    final meta = Hive.box<String>('meta_box');
    await meta.put(
      'prayer_checkins_v1',
      jsonEncode({
        '2026-12-26': ['fajr', 'dhuhr'],
        '2026-12-27': ['fajr'],
      }),
    );

    final backupJson = await BackupExportService.buildJsonString();
    expect(backupJson, contains('prayerCheckIns'));

    // Replace mode restores exact check-in history.
    await meta.clear();
    await BackupExportService.restoreFromJsonString(
      backupJson,
      mode: BackupRestoreMode.replace,
    );
    final afterReplace =
        jsonDecode(meta.get('prayer_checkins_v1')!) as Map<String, dynamic>;
    expect(afterReplace['2026-12-26'], ['fajr', 'dhuhr']);
    expect(afterReplace['2026-12-27'], ['fajr']);

    // Merge mode unions prayers per day without wiping existing check-ins.
    await meta.put(
      'prayer_checkins_v1',
      jsonEncode({
        '2026-12-27': ['asr'],
        '2026-12-28': ['maghrib'],
      }),
    );
    await BackupExportService.restoreFromJsonString(
      backupJson,
      mode: BackupRestoreMode.merge,
    );
    final afterMerge =
        jsonDecode(meta.get('prayer_checkins_v1')!) as Map<String, dynamic>;
    expect(afterMerge['2026-12-26'], unorderedEquals(['fajr', 'dhuhr']));
    expect(afterMerge['2026-12-27'], unorderedEquals(['asr', 'fajr']));
    expect(afterMerge['2026-12-28'], ['maghrib']);
  });

  test(
      'HomeWidgetSyncService.readTodayFocusMinutes ignores 0-minute aborted '
      'sessions', () async {
    final now = DateTime.now();
    final workBox = Hive.box<String>('work_sessions_box');
    final aborted = WorkSessionItemModel(
      id: 'aborted_1',
      name: 'جلسة قصيرة',
      plannedMinutes: 25,
      startedAt: now,
      endedAt: now.add(const Duration(seconds: 20)),
      completed: false,
    );
    final real = WorkSessionItemModel(
      id: 'real_1',
      name: 'مذاكرة',
      plannedMinutes: 30,
      startedAt: now,
      endedAt: now.add(const Duration(minutes: 15)),
      completed: false,
    );
    await workBox.put(aborted.id, aborted.toJson());
    await workBox.put(real.id, real.toJson());

    expect(HomeWidgetSyncService.readTodayFocusMinutes(now), 15);
  });

  test(
      'EditActivityToolCall sanitizes repeatDays on monthly->weekly and '
      'prevents linkedPrayer-less non-independent activities', () async {
    final repo = _MemActivityRepo();
    await repo.save(
      ActivityItem(
        id: 'm1',
        title: 'مراجعة شهرية',
        repetition: ActivityRepetition.monthly,
        repeatDays: const [15],
        type: ActivityType.independent,
        createdAt: DateTime(2026, 12, 1),
      ),
    );

    final container = ProviderContainer(
      overrides: [
        activityRepositoryProvider.overrideWithValue(repo),
        settingsRepositoryProvider.overrideWithValue(_MemSettingsRepo()),
        notificationServiceProvider
            .overrideWithValue(_NoopNotificationService()),
      ],
    );
    addTearDown(container.dispose);
    await container.read(activitiesProvider.future);

    const executor = AiToolExecutor();
    final testRefProvider = Provider<Ref>((ref) => ref);
    final ref = container.read(testRefProvider);

    await executor.execute(
      ref,
      const EditActivityToolCall(
        targetTitle: 'مراجعة شهرية',
        newRepetition: 'weekly',
        newType: 'afterPrayer',
      ),
    );

    final updated = (await repo.loadAll()).firstWhere((a) => a.id == 'm1');
    // Must not keep invalid weekday 15.
    expect(updated.repeatDays, isNotEmpty);
    expect(updated.repeatDays.every((d) => d >= 1 && d <= 7), isTrue);
    // Must fall back to independent when no linkedPrayer is provided.
    expect(updated.type, ActivityType.independent);
    expect(updated.linkedPrayer, isNull);
  });

  test(
      'stats_calculation includes partial saved focus minutes while '
      'counting only completed sessions in workSessionsThisWeek', () async {
    final now = DateTime.now();
    final sessions = [
      WorkSessionItem(
        id: 'c1',
        name: 'مكتملة',
        plannedMinutes: 25,
        startedAt: now,
        endedAt: now.add(const Duration(minutes: 25)),
        completed: true,
      ),
      WorkSessionItem(
        id: 'p1',
        name: 'جزئية',
        plannedMinutes: 45,
        startedAt: now,
        endedAt: now.add(const Duration(minutes: 15)),
        completed: false,
      ),
    ];

    final container = ProviderContainer(
      overrides: [
        activitiesProvider.overrideWith(_EmptyActivitiesNotifier.new),
        reflectionsProvider.overrideWith(_EmptyReflectionsNotifier.new),
        workSessionsProvider.overrideWith(
          () => _StaticWorkSessionsNotifier(sessions),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(activitiesProvider.future);
    await container.read(reflectionsProvider.future);
    await container.read(workSessionsProvider.future);

    final snapProvider = Provider((ref) => buildStatsSnapshot(ref));
    final snap = container.read(snapProvider);

    expect(snap.workSessionsThisWeek, 1);
    expect(snap.focusMinutesThisWeek, 40);
  });

  test(
      'formatPrayerInterval wraps cleanly across midnight using calendar '
      'date math', () {
    final start = DateTime(2026, 12, 27, 23, 30);
    final end = DateTime(2026, 12, 27, 5, 0);
    expect(formatPrayerInterval(start, end, languageCode: 'en'), '5h 30m');
  });
}

class _EmptyActivitiesNotifier extends ActivitiesNotifier {
  @override
  Future<List<ActivityItem>> build() async => const [];
}

class _EmptyReflectionsNotifier extends ReflectionNotifier {
  @override
  Future<List<ReflectionEntry>> build() async => const [];
}

class _StaticWorkSessionsNotifier extends WorkSessionsNotifier {
  _StaticWorkSessionsNotifier(this._sessions);
  final List<WorkSessionItem> _sessions;

  @override
  Future<List<WorkSessionItem>> build() async => _sessions;
}
