import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/core/utils/hijri_date.dart';
import 'package:al_ribat/core/utils/numeral_formatter.dart';
import 'package:al_ribat/features/settings/data/app_settings_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('NumeralFormatter converts between Western and Arabic-Indic digits', () {
    expect(
      NumeralFormatter.format('05:12 — 2026', AppNumeralSystem.arabicIndic),
      '٠٥:١٢ — ٢٠٢٦',
    );
    expect(
      NumeralFormatter.format('٠٥:١٢ — ٢٠٢٦', AppNumeralSystem.western),
      '05:12 — 2026',
    );
  });

  test('HijriDate converts Gregorian date and formats with chosen numerals',
      () {
    final h = HijriDate.fromGregorian(DateTime(2026, 12, 19));
    expect(h.year, greaterThanOrEqualTo(1447));
    expect(h.month, inInclusiveRange(1, 12));
    expect(h.day, inInclusiveRange(1, 30));

    final western = h.formatArabic(numerals: AppNumeralSystem.western);
    final indic = h.formatArabic(numerals: AppNumeralSystem.arabicIndic);
    expect(western, contains('هـ'));
    expect(indic, contains('هـ'));
    expect(RegExp(r'[٠-٩]').hasMatch(indic), isTrue);
  });

  test('AppSettingsModel persists font, scale, numerals, and hijri flag', () {
    final original = AppSettings.defaults.copyWith(
      fontFamily: AppFontFamily.cairo,
      textScale: AppTextScale.comfortable,
      numeralSystem: AppNumeralSystem.arabicIndic,
      showHijriDate: false,
    );
    final encoded = AppSettingsModel.fromEntity(original).toJson();
    final decoded = AppSettingsModel.fromJson(encoded);

    expect(decoded.fontFamily, AppFontFamily.cairo);
    expect(decoded.textScale, AppTextScale.comfortable);
    expect(decoded.numeralSystem, AppNumeralSystem.arabicIndic);
    expect(decoded.showHijriDate, isFalse);

    final cleared = decoded.copyWith(
      fontFamily: AppFontFamily.tajawal,
      clearCustomFont: true,
    );
    expect(cleared.customFontPath, isNull);
    expect(cleared.customFontName, isNull);
  });

  test('Thmanyah is the default font and Rubik persists cleanly', () {
    expect(AppSettings.defaults.fontFamily, AppFontFamily.thmanyah);
    expect(AppSettingsModel.fromJson('{}').fontFamily, AppFontFamily.thmanyah);

    final rubikSettings = AppSettings.defaults.copyWith(
      fontFamily: AppFontFamily.rubik,
    );
    final decoded = AppSettingsModel.fromJson(
      AppSettingsModel.fromEntity(rubikSettings).toJson(),
    );
    expect(decoded.fontFamily, AppFontFamily.rubik);
  });

  test('kashidaDisplay preserves clean text while swash features are enabled',
      () {
    expect(
      AppTypography.kashidaDisplay(
        'الرباط',
        fontFamily: AppFontFamily.thmanyah,
        locale: const Locale('ar'),
      ),
      'الرباط',
    );
    expect(
      AppTypography.kashidaDisplay(
        'المشاريع',
        fontFamily: AppFontFamily.thmanyah,
        locale: const Locale('ar'),
      ),
      'المشاريع',
    );
    expect(
      AppTypography.thmanyahSwashFeatures.map((f) => f.feature),
      containsAll(['swsh', 'salt', 'calt', 'liga']),
    );
    expect(
      AppTypography.kashidaDisplay(
        'الرباط',
        fontFamily: AppFontFamily.rubik,
        locale: const Locale('ar'),
      ),
      'الرباط',
    );
    expect(
      AppTypography.kashidaDisplay(
        'الرباط',
        fontFamily: AppFontFamily.thmanyah,
        locale: const Locale('en'),
      ),
      'الرباط',
    );
  });
}
