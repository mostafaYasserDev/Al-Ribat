import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:al_ribat/app/app.dart';
import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/ui/responsive_layout.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final dir = await Directory.systemTemp.createTemp('al_ribat_resp_');
    Hive.init(dir.path);
    await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
    await Hive.openBox<String>('reflections_box');
    await Hive.openBox<String>('work_sessions_box');
    await initializeDateFormatting('ar');
  });

  test('ResponsiveBreakpoints returns expected project grid column counts', () {
    expect(ResponsiveBreakpoints.projectsGridColumns(360), 2);
    expect(ResponsiveBreakpoints.projectsGridColumns(599), 2);
    expect(ResponsiveBreakpoints.projectsGridColumns(600), 3);
    expect(ResponsiveBreakpoints.projectsGridColumns(900), 3);
    expect(ResponsiveBreakpoints.projectsGridColumns(1024), 4);
    expect(ResponsiveBreakpoints.projectsGridColumns(1440), 4);
  });

  for (final size in const [
    Size(360, 800), // Compact phone
    Size(768, 1024), // 7-10" portrait tablet
    Size(1280, 800), // 10"+ landscape tablet / Linux desktop
  ]) {
    testWidgets(
        'App renders cleanly without overflow at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final meta = Hive.box<String>('meta_box');
      meta.put('location_pref_v1', '1');
      meta.put('has_seen_onboarding_v1', 'true');
      meta.put('settings', '{"language":"ar"}');

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            prayerScheduleProvider.overrideWith((ref) async {
              final d = DateTime.now();
              final base = DateTime(d.year, d.month, d.day);
              return PrayerSchedule(
                today: [
                  PrayerTime(
                    phase: PrayerPhase.fajr,
                    time: base.add(const Duration(hours: 5)),
                  ),
                  PrayerTime(
                    phase: PrayerPhase.dhuhr,
                    time: base.add(const Duration(hours: 12)),
                  ),
                  PrayerTime(
                    phase: PrayerPhase.asr,
                    time: base.add(const Duration(hours: 15)),
                  ),
                  PrayerTime(
                    phase: PrayerPhase.maghrib,
                    time: base.add(const Duration(hours: 18)),
                  ),
                  PrayerTime(
                    phase: PrayerPhase.isha,
                    time: base.add(const Duration(hours: 20)),
                  ),
                ],
                tomorrowFajr: PrayerTime(
                  phase: PrayerPhase.fajr,
                  time: base.add(const Duration(days: 1, hours: 5)),
                ),
                todaySunrise: base.add(const Duration(hours: 6, minutes: 30)),
              );
            }),
          ],
          child: const AlRibatApp(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
    });
  }
}
