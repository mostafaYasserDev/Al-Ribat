import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_activities_sections.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 19);
  const todayStr = '2026-12-19';

  final sampleActivities = [
    ActivityItem(
      id: 'a1',
      title: 'قراءة ورد القرآن',
      repetition: ActivityRepetition.daily,
      type: ActivityType.afterPrayer,
      linkedPrayer: PrayerPhase.fajr,
      createdAt: today,
    ),
    ActivityItem(
      id: 'a2',
      title: 'مراجعة الأهداف اليومية',
      repetition: ActivityRepetition.daily,
      type: ActivityType.independent,
      historyDates: const {todayStr},
      createdAt: today,
    ),
  ];

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets(
      'Home sections render with zero overflow on 360px in ${locale.languageCode}',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: Scaffold(
                body: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Consumer(
                    builder: (context, ref, _) => Column(
                      children: [
                        HomePhaseActivitiesSection(
                          ref: ref,
                          activities: sampleActivities,
                          selectedDate: today,
                          todayStr: todayStr,
                          selectedPhase: PrayerPhase.fajr,
                          onAddForPhase: (_) {},
                        ),
                        HomeIndependentActivitiesSection(
                          ref: ref,
                          activities: sampleActivities,
                          selectedDate: today,
                          todayStr: todayStr,
                          onAddIndependent: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
      },
    );
  }
}
