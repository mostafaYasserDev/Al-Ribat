import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'numeral_formatter.dart';

/// Lightweight, zero-dependency Hijri date converter using the standard
/// Kuwaiti astronomical tabular algorithm.
///
/// Note: Astronomical tabular dates may occasionally differ by ±1 day from
/// local moon sightings.
class HijriDate {
  const HijriDate({
    required this.year,
    required this.month,
    required this.day,
  });

  final int year;
  final int month;
  final int day;

  static List<String> get arabicMonthNames {
    final l10n = ActiveL10n.current;
    return [
      l10n.hijriMonth1,
      l10n.hijriMonth2,
      l10n.hijriMonth3,
      l10n.hijriMonth4,
      l10n.hijriMonth5,
      l10n.hijriMonth6,
      l10n.hijriMonth7,
      l10n.hijriMonth8,
      l10n.hijriMonth9,
      l10n.hijriMonth10,
      l10n.hijriMonth11,
      l10n.hijriMonth12,
    ];
  }

  factory HijriDate.fromGregorian(DateTime date) {
    final day = date.day;
    var month = date.month;
    var year = date.year;

    if (month < 3) {
      year -= 1;
      month += 12;
    }

    final a = (year / 100).floor();
    var b = 2 - a + (a / 4).floor();
    if (year < 1583) b = 0;
    if (year == 1582) {
      if (month > 10) b = -10;
      if (month == 10 && day > 4) b = -10;
    }

    final jd = (365.25 * (year + 4716)).floor() +
        (30.6001 * (month + 1)).floor() +
        day +
        b -
        1524;

    const iYear = 10631.0 / 30.0;
    const epochAstro = 1948084;
    const shift1 = 8.01 / 60.0;

    var z = jd - epochAstro;
    final cyc = (z / 10631.0).floor();
    z = z - 10631 * cyc;
    final j = ((z - shift1) / iYear).floor();
    final iy = 30 * cyc + j;
    z = z - (j * iYear + shift1).floor();
    var im = ((z + 28.5001) / 29.5).floor();
    if (im == 13) im = 12;
    final id = z - (29.5001 * im - 29).floor();

    return HijriDate(year: iy, month: im, day: id);
  }

  String get monthName =>
      (month >= 1 && month <= 12) ? arabicMonthNames[month - 1] : '';

  static const List<String> latinMonthNames = [
    'Muharram',
    'Safar',
    'Rabi al-Awwal',
    'Rabi al-Thani',
    'Jumada al-Ula',
    'Jumada al-Akhirah',
    'Rajab',
    'Shaban',
    'Ramadan',
    'Shawwal',
    'Dhu al-Qadah',
    'Dhu al-Hijjah',
  ];

  String formatLocalized({
    required String languageCode,
    AppNumeralSystem numerals = AppNumeralSystem.western,
    bool includeYear = true,
  }) {
    final isRtlScript = languageCode == 'ar' || languageCode == 'ur';
    if (isRtlScript) {
      return formatArabic(numerals: numerals, includeYear: includeYear);
    }
    final name = (month >= 1 && month <= 12) ? latinMonthNames[month - 1] : '';
    final suffix = languageCode == 'fr' ? 'H' : 'AH';
    final base = includeYear ? '$day $name $year $suffix' : '$day $name';
    return NumeralFormatter.format(base, numerals);
  }

  String formatArabic({
    AppNumeralSystem numerals = AppNumeralSystem.western,
    bool includeYear = true,
  }) {
    final base = includeYear
        ? '$day $monthName $year ${ActiveL10n.current.hijriYearSuffix}'
        : '$day $monthName';
    return NumeralFormatter.format(base, numerals);
  }
}
