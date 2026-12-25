import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:al_ribat/features/prayer/data/prayer_check_in_store.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/settings/data/app_settings_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/domain/notification_preferences.dart';

void main() {
  group('NotificationPreferences & AppSettingsModel', () {
    test('defaults use calm for prayer, chime for focus, breeze for tasks', () {
      const defaults = AppSettings.defaults;
      expect(defaults.prayerSound, NotificationSoundOption.calm);
      expect(defaults.focusSound, NotificationSoundOption.chime);
      expect(defaults.taskSound, NotificationSoundOption.breeze);
      expect(defaults.prayerEntryNotifEnabled, isTrue);
      expect(defaults.muteTasksDuringPrayerWindow, isTrue);
      expect(defaults.morningSummaryMode, SummaryTimingMode.afterPrayer);
      expect(defaults.morningSummaryOffsetMinutes, 25);
      expect(defaults.eveningSummaryMode, SummaryTimingMode.afterPrayer);
      expect(defaults.eveningSummaryOffsetMinutes, 30);
    });

    test('round-trips new notification fields and custom sound URI', () {
      final original = AppSettings.defaults.copyWith(
        prayerSound: NotificationSoundOption.custom,
        customPrayerSound: const CustomNotificationSound(
          uri: 'content://media/external/audio/media/42',
          displayName: 'short_takbeer.mp3',
          channelVersion: 3,
        ),
        focusSound: NotificationSoundOption.resonant,
        taskSound: NotificationSoundOption.silent,
        morningSummaryMode: SummaryTimingMode.fixedTime,
        morningSummaryHour: 6,
        morningSummaryMinute: 45,
        eveningSummaryMode: SummaryTimingMode.fixedTime,
        eveningSummaryHour: 22,
        eveningSummaryMinute: 0,
        muteTasksDuringPrayerWindow: false,
      );

      final encoded = AppSettingsModel.fromEntity(original).toJson();
      final decoded = AppSettingsModel.fromJson(encoded);

      expect(decoded.prayerSound, NotificationSoundOption.custom);
      expect(
        decoded.customPrayerSound?.uri,
        'content://media/external/audio/media/42',
      );
      expect(decoded.customPrayerSound?.displayName, 'short_takbeer.mp3');
      expect(decoded.customPrayerSound?.channelVersion, 3);
      expect(decoded.focusSound, NotificationSoundOption.resonant);
      expect(decoded.taskSound, NotificationSoundOption.silent);
      expect(decoded.morningSummaryMode, SummaryTimingMode.fixedTime);
      expect(decoded.morningSummaryHour, 6);
      expect(decoded.morningSummaryMinute, 45);
      expect(decoded.eveningSummaryMode, SummaryTimingMode.fixedTime);
      expect(decoded.eveningSummaryHour, 22);
      expect(decoded.eveningSummaryMinute, 0);
      expect(decoded.muteTasksDuringPrayerWindow, isFalse);
    });

    test('channel IDs version custom sounds cleanly', () {
      expect(
        buildNotificationChannelId(
          NotificationCategory.prayer,
          NotificationSoundOption.calm,
        ),
        'ribat_prayer_calm',
      );
      expect(
        buildNotificationChannelId(
          NotificationCategory.focus,
          NotificationSoundOption.custom,
          customVersion: 4,
        ),
        'ribat_focus_custom_v4',
      );
    });

    test('dailyCopyVariantIndex stays in bounds and rotates by day', () {
      final d1 = DateTime(2026, 12, 25);
      final d2 = DateTime(2026, 12, 26);
      final v1 = dailyCopyVariantIndex(date: d1, slotSeed: 0, variantCount: 3);
      final v2 = dailyCopyVariantIndex(date: d2, slotSeed: 0, variantCount: 3);
      expect(v1, inInclusiveRange(0, 2));
      expect(v2, inInclusiveRange(0, 2));
      expect(v1, isNot(equals(v2)));
    });

    test('bundled raw sound assets and keep.xml exist', () {
      for (final name in [
        'ribat_calm.ogg',
        'ribat_chime.ogg',
        'ribat_breeze.ogg',
        'ribat_resonant.ogg',
        'keep.xml',
      ]) {
        final f = File('android/app/src/main/res/raw/$name');
        expect(f.existsSync(), isTrue, reason: 'Missing $name');
        expect(f.lengthSync(), greaterThan(0), reason: 'Empty $name');
      }
    });
  });

  group('PrayerCheckInStore', () {
    late Directory tempDir;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      tempDir = await Directory.systemTemp.createTemp('ribat_checkin_test_');
      Hive.init(tempDir.path);
      await Hive.openBox<String>('meta_box');
    });

    tearDown(() async {
      await Hive.close();
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('records foreground check-ins and merges background pending entries',
        () async {
      final today = DateTime.now();
      final dayKey = PrayerCheckInStore.dateKey(today);

      await PrayerCheckInStore.markPrayed(PrayerPhase.fajr, today);
      expect(PrayerCheckInStore.isPrayedOn(PrayerPhase.fajr, today), isTrue);
      expect(PrayerCheckInStore.isPrayedOn(PrayerPhase.dhuhr, today), isFalse);
      expect(PrayerCheckInStore.prayedCountOn(today), 1);

      // Simulate background isolate action tap
      await PrayerCheckInStore.recordBackgroundCheckIn('dhuhr', dayKey);
      final merged = await PrayerCheckInStore.mergeBackgroundPending();
      expect(merged, 1);
      expect(PrayerCheckInStore.isPrayedOn(PrayerPhase.dhuhr, today), isTrue);
      expect(PrayerCheckInStore.prayedCountOn(today), 2);
    });
  });
}
