import 'package:al_ribat/features/settings/domain/app_settings.dart';

/// Infers smart regional defaults for prayer calculation method and Asr madhab
/// based on location name or geographic coordinates.
abstract final class LocationPrayerDefaults {
  static ({PrayerCalculationMethod method, AsrMadhab madhab}) infer({
    String? locationLabel,
    double? latitude,
    double? longitude,
  }) {
    final label = (locationLabel ?? '').toLowerCase().trim();
    if (label.isNotEmpty) {
      // Check Oman before Levant so "سلطنة عمان" / "عُمان" is not matched by
      // Jordan's "عمان" (Amman) keyword.
      if (_matchesAny(label, _omanKeywords)) {
        return (
          method: PrayerCalculationMethod.dubai,
          madhab: AsrMadhab.shafi,
        );
      }
      // Check country-level Levant/Egypt/Gulf/SouthAsia keywords before city substrings.
      if (_matchesAny(label, _levantKeywords)) {
        return (
          method: PrayerCalculationMethod.egyptian,
          madhab: AsrMadhab.shafi,
        );
      }
      if (_matchesAny(label, _egyptKeywords)) {
        return (
          method: PrayerCalculationMethod.egyptian,
          madhab: AsrMadhab.shafi,
        );
      }
      if (_matchesAny(label, _uaeKeywords)) {
        return (
          method: PrayerCalculationMethod.dubai,
          madhab: AsrMadhab.shafi,
        );
      }
      if (_matchesAny(label, _southAsiaKeywords)) {
        return (
          method: PrayerCalculationMethod.karachi,
          madhab: AsrMadhab.hanafi,
        );
      }
      if (_matchesAny(label, _hanafiMwlKeywords)) {
        return (
          method: PrayerCalculationMethod.muslimWorldLeague,
          madhab: AsrMadhab.hanafi,
        );
      }
      if (_matchesAny(label, _saudiKeywords)) {
        return (
          method: PrayerCalculationMethod.ummAlQura,
          madhab: AsrMadhab.shafi,
        );
      }
    }

    if (latitude != null && longitude != null) {
      // Turkey (checked before Egypt/Levant so southern Turkey is not captured)
      if (latitude >= 35.8 &&
          latitude <= 42.1 &&
          longitude >= 26.0 &&
          longitude <= 44.8) {
        return (
          method: PrayerCalculationMethod.muslimWorldLeague,
          madhab: AsrMadhab.hanafi,
        );
      }
      // Levant: Palestine, Jordan, Lebanon, Syria (do not fall into Saudi UmmAlQura)
      if (latitude >= 29.5 &&
          latitude <= 35.8 &&
          longitude >= 34.2 &&
          longitude <= 39.5) {
        return (
          method: PrayerCalculationMethod.egyptian,
          madhab: AsrMadhab.shafi,
        );
      }
      // Egypt & North-East Africa including Sinai (Egyptian General Authority)
      if (latitude >= 15.0 &&
          latitude <= 34.5 &&
          longitude >= 20.0 &&
          longitude <= 35.5 &&
          !(latitude < 29.3 && longitude >= 35.0)) {
        return (
          method: PrayerCalculationMethod.egyptian,
          madhab: AsrMadhab.shafi,
        );
      }
      // Gulf (UAE, Oman, Qatar, Kuwait — excluding Eastern Saudi Arabia)
      if ((latitude >= 16.5 &&
              latitude <= 26.5 &&
              longitude >= 51.5 &&
              longitude <= 59.9) ||
          (latitude >= 24.4 &&
              latitude <= 26.2 &&
              longitude >= 50.7 &&
              longitude < 51.6) ||
          (latitude >= 28.5 &&
              latitude <= 30.1 &&
              longitude >= 47.0 &&
              longitude < 51.5)) {
        return (
          method: PrayerCalculationMethod.dubai,
          madhab: AsrMadhab.shafi,
        );
      }
      // Saudi Arabia & Yemen
      if (latitude >= 12.1 &&
          latitude <= 32.2 &&
          longitude >= 34.5 &&
          longitude <= 55.7) {
        return (
          method: PrayerCalculationMethod.ummAlQura,
          madhab: AsrMadhab.shafi,
        );
      }
      // Pakistan, India, Bangladesh
      if (latitude >= 6.0 &&
          latitude <= 37.1 &&
          longitude >= 60.8 &&
          longitude <= 97.4) {
        return (
          method: PrayerCalculationMethod.karachi,
          madhab: AsrMadhab.hanafi,
        );
      }
    }

    return (
      method: PrayerCalculationMethod.muslimWorldLeague,
      madhab: AsrMadhab.shafi,
    );
  }

  static bool _matchesAny(String value, List<String> keywords) {
    for (final k in keywords) {
      if (value.contains(k)) return true;
    }
    return false;
  }

  static const _omanKeywords = [
    'سلطنة عمان',
    'سلطنة عُمان',
    'عُمان',
    'oman',
    'مسقط',
    'muscat',
    'صلالة',
    'salalah',
    'صحار',
    'sohar',
    'نزوى',
    'nizwa',
  ];

  static const _levantKeywords = [
    'فلسطين',
    'palestine',
    'القدس',
    'jerusalem',
    'غزة',
    'gaza',
    'رام الله',
    'الأردن',
    'jordan',
    'عمّان',
    'عمان',
    'amman',
    'لبنان',
    'lebanon',
    'بيروت',
    'beirut',
    'سوريا',
    'syria',
    'دمشق',
    'damascus',
    'السودان',
    'sudan',
    'الخرطوم',
    'khartoum',
  ];

  static const _egyptKeywords = [
    'مصر',
    'egypt',
    'القاهرة',
    'قاهرة',
    'cairo',
    'الإسكندرية',
    'اسكندرية',
    'alexandria',
    'أسيوط',
    'اسيوط',
    'asyut',
    'assiut',
    'المنصورة',
    'منصورة',
    'mansoura',
    'الجيزة',
    'giza',
    'أسوان',
    'الأقصر',
    'طنطا',
    'الزقازيق',
  ];

  static const _saudiKeywords = [
    'السعودية',
    'saudi',
    'مكة',
    'makkah',
    'mecca',
    'المدينة',
    'madinah',
    'medina',
    'الرياض',
    'رياض',
    'riyadh',
    'جدة',
    'jeddah',
    'jiddah',
    'الدمام',
    'dammam',
    'الخبر',
  ];

  static const _uaeKeywords = [
    'الإمارات',
    'الامارات',
    'emirates',
    'uae',
    'دبي',
    'dubai',
    'أبو ظبي',
    'ابو ظبي',
    'ابوظبي',
    'abu dhabi',
    'الشارقة',
    'sharjah',
  ];

  static const _southAsiaKeywords = [
    'باكستان',
    'pakistan',
    'karachi',
    'lahore',
    'islamabad',
    'الهند',
    'india',
    'delhi',
    'mumbai',
    'بنغلاديش',
    'bangladesh',
    'dhaka',
  ];

  static const _hanafiMwlKeywords = [
    'تركيا',
    'turkey',
    'türkiye',
    'إسطنبول',
    'اسطنبول',
    'istanbul',
    'ankara',
    'أفغانستان',
    'afghanistan',
    'kabul',
  ];
}
