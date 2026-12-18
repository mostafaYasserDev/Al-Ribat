import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/features/settings/data/app_settings_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('All 6 ARB files contain every key defined in app_ar.arb', () {
    final arMap = jsonDecode(
      File('lib/l10n/app_ar.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final arKeys = arMap.keys.where((k) => !k.startsWith('@')).toSet();

    for (final code in ['en', 'id', 'tr', 'fr', 'ur']) {
      final map = jsonDecode(
        File('lib/l10n/app_$code.arb').readAsStringSync(),
      ) as Map<String, dynamic>;
      final keys = map.keys.where((k) => !k.startsWith('@')).toSet();
      final missing = arKeys.difference(keys);
      expect(
        missing,
        isEmpty,
        reason: 'app_$code.arb is missing keys: $missing',
      );
    }
  });

  test('AppSettingsModel persists selected AppLanguage', () {
    for (final lang in AppLanguage.values) {
      final model = AppSettingsModel.fromEntity(
        AppSettings.defaults.copyWith(language: lang),
      );
      final decoded = AppSettingsModel.fromJson(model.toJson());
      expect(decoded.language, lang);
    }
  });

  testWidgets('Directionality resolves RTL for ar/ur and LTR for en/id/tr/fr',
      (tester) async {
    const cases = {
      'ar': TextDirection.rtl,
      'ur': TextDirection.rtl,
      'en': TextDirection.ltr,
      'id': TextDirection.ltr,
      'tr': TextDirection.ltr,
      'fr': TextDirection.ltr,
    };

    for (final entry in cases.entries) {
      TextDirection? actual;
      String? title;
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(entry.key),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Builder(
            builder: (ctx) {
              actual = Directionality.of(ctx);
              title = AppLocalizations.of(ctx).appTitle;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pump();
      expect(actual, entry.value, reason: 'locale=${entry.key}');
      expect(title, isNotEmpty, reason: 'locale=${entry.key}');
    }
  });
}
