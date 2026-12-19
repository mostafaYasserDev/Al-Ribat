import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/backup_export_service.dart';
import 'package:al_ribat/services/calendar/google_calendar_sync_service.dart';
import 'package:al_ribat/services/calendar/ics_export_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ribat_sync_p1_');
    Hive.init(tempDir.path);
    await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
    await Hive.openBox<String>('reflections_box');
    await Hive.openBox<String>('work_sessions_box');
  });

  tearDown(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('GoogleCalendarSyncService.findStaleUids matches YYYY-MM-DD UIDs', () {
    final today = DateTime(2026, 12, 20);
    final tomorrow = DateTime(2026, 12, 21);
    final stale = GoogleCalendarSyncService.findStaleUids(
      trackedUids: const [
        'alribat-act-2026-12-20-keep@alribat.app',
        'alribat-act-2026-12-20-removed@alribat.app',
        'alribat-act-2026-12-21-removed2@alribat.app',
        'alribat-act-2026-12-19-old@alribat.app',
        'alribat-prayer-2026-12-20-fajr@alribat.app',
      ],
      activeUids: const {
        'alribat-act-2026-12-20-keep@alribat.app',
      },
      syncedDates: [today, tomorrow],
    );
    expect(stale, [
      'alribat-act-2026-12-20-removed@alribat.app',
      'alribat-act-2026-12-21-removed2@alribat.app',
    ]);
  });

  test(
      'BackupExportService exports and restores AI style profile & active session',
      () async {
    final meta = Hive.box<String>('meta_box');
    await meta.put('ai_user_style_profile_v1', '{"tone":"firm"}');
    await meta.put('ai_active_session_id_v1', 'sess_42');

    final json = await BackupExportService.buildJsonString();
    final summary = BackupExportService.inspectJsonString(json);
    expect(summary.version, 2);

    await meta.clear();
    expect(meta.get('ai_user_style_profile_v1'), isNull);
    expect(meta.get('ai_active_session_id_v1'), isNull);

    await BackupExportService.restoreFromJsonString(
      json,
      mode: BackupRestoreMode.replace,
    );
    expect(meta.get('ai_user_style_profile_v1'), '{"tone":"firm"}');
    expect(meta.get('ai_active_session_id_v1'), 'sess_42');
  });

  test('BackupExportService rejects oversized payloads', () {
    final huge =
        '{"version":2,"pad":"${'a' * (BackupExportService.maxBackupBytes + 10)}"}';
    expect(
      () => BackupExportService.inspectJsonString(huge),
      throwsA(isA<FormatException>()),
    );
  });

  test('BackupExportService clears missing customFontPath on restore',
      () async {
    final settingsMap = {
      'fontFamily': 'custom',
      'customFontPath': '/nonexistent/device/path/MyFont.ttf',
      'customFontName': 'MyFont',
    };
    final raw = jsonEncode({
      'version': 2,
      'settingsJson': jsonEncode(settingsMap),
      'activities': <String>[],
      'reflections': <String>[],
      'workSessions': <String>[],
    });
    await BackupExportService.restoreFromJsonString(
      raw,
      mode: BackupRestoreMode.replace,
    );
    final restoredRaw = Hive.box<String>('meta_box').get('settings');
    expect(restoredRaw, isNotNull);
    final restored = jsonDecode(restoredRaw!) as Map<String, dynamic>;
    expect(restored['customFontPath'], isNull);
    expect(restored['fontFamily'], 'thmanyah');
  });

  test(
      'IcsExportService.buildEventsForIcs emits RRULE for multi-day daily task',
      () {
    final today = DateTime(2026, 12, 20);
    final schedule = PrayerSchedule(
      today: [
        PrayerTime(
            phase: PrayerPhase.fajr, time: DateTime(2026, 12, 20, 5, 10)),
      ],
      todaySunrise: DateTime(2026, 12, 20, 6, 40),
      tomorrowFajr: PrayerTime(
        phase: PrayerPhase.fajr,
        time: DateTime(2026, 12, 21, 5, 11),
      ),
    );
    final act = ActivityItem(
      id: 'daily_1',
      title: 'Morning Adhkar',
      repetition: ActivityRepetition.daily,
      type: ActivityType.independent,
      reminderHour: 6,
      reminderMinute: 0,
      createdAt: today,
    );
    final events = IcsExportService.buildEventsForIcs(
      schedule: schedule,
      activities: [act],
      settings: AppSettings.defaults,
      days: 7,
      startDate: today,
    );
    final actEvents =
        events.where((e) => e.summary == 'Morning Adhkar').toList();
    expect(actEvents, hasLength(1));
    expect(actEvents.first.rrule, 'FREQ=DAILY;COUNT=7');
    final ics = IcsExportService.buildIcsContent(events);
    expect(ics, contains('RRULE:FREQ=DAILY;COUNT=7'));
  });
}
