import 'package:al_ribat/features/focus/domain/active_focus_state.dart';
import 'package:al_ribat/features/focus/presentation/widgets/animated_timer_digits.dart';
import 'package:al_ribat/features/focus/presentation/widgets/focus_timer_card.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
      'FocusTimerCard keeps 08:06:00 on one line and formats Adhan/duration in correct order',
      (tester) async {
    tester.view.physicalSize = const Size(320, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(320, 720),
            disableAnimations: true,
          ),
          child: Scaffold(
            body: Center(
              child: FocusTimerCard(
                selectedMode: FocusSessionMode.untilPrayer,
                selectedSeconds: 29160,
                isPomodoroPreset: false,
                displayTime: '08:06:00',
                isActive: false,
                isPaused: false,
                progress: 0.0,
                nextPrayerName: 'الفجر',
                nextPrayerTime: DateTime(2026, 12, 20, 5, 13),
                remainingPrayerMinutes: 486,
                onSelectPreset: (_, {isPomodoro = false}) {},
                onDurationSecondsChanged: (_) {},
              ),
            ),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));

    expect(find.bySemanticsLabel('08:06:00'), findsOneWidget);
    expect(find.textContaining('الأذان ٠٥:١٣'), findsOneWidget);
    expect(find.textContaining('المدة: 8س 6د'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('AnimatedTimerDigits transitions smoothly when seconds tick',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: AnimatedTimerDigits(
              displayTime: '00:10',
              isActive: true,
              style: TextStyle(fontSize: 48),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 50));

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: AnimatedTimerDigits(
              displayTime: '00:09',
              isActive: true,
              style: TextStyle(fontSize: 48),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 120));
    await tester.pump(const Duration(milliseconds: 220));

    expect(find.bySemanticsLabel('00:09'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
