import 'dart:io';

import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/features/onboarding/presentation/onboarding_screen.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ribat_onboarding_test_');
    Hive.init(tempDir.path);
    await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
  });

  tearDown(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('AppSettings default language is system (device language)', () {
    expect(AppSettings.defaults.language, AppLanguage.system);
  });

  test('OnboardingStorage shows on fresh install and skips existing users',
      () async {
    expect(OnboardingStorage.shouldShow(), isTrue);
    await OnboardingStorage.markSeen();
    expect(OnboardingStorage.shouldShow(), isFalse);

    await Hive.box<String>('meta_box').clear();
    await Hive.box<String>('activities_box').put('a1', '{}');
    expect(OnboardingStorage.shouldShow(), isFalse);
    expect(
      Hive.box<String>('meta_box').get(OnboardingStorage.seenKey),
      'true',
    );
  });

  testWidgets('OnboardingScreen advances through all 5 scenes and completes',
      (tester) async {
    var completed = false;
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.lightTheme,
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(390, 844),
              disableAnimations: true,
            ),
            child: OnboardingScreen(
              onComplete: () => completed = true,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('التالي'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('التالي'));
      await tester.pumpAndSettle();
    }
    expect(find.text('ابدأ رحلتك'), findsOneWidget);
    await tester.runAsync(() async {
      await tester.tap(find.text('ابدأ رحلتك'));
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump();

    expect(completed, isTrue);
    expect(
      Hive.box<String>('meta_box').get(OnboardingStorage.seenKey),
      'true',
    );
  });
}
