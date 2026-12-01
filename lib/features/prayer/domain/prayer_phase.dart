enum PrayerPhase {
  fajr,
  dhuhr,
  asr,
  maghrib,
  isha;

  static PrayerPhase? fromName(String name) {
    for (final phase in PrayerPhase.values) {
      if (phase.name.toLowerCase() == name.toLowerCase()) return phase;
    }
    return null;
  }
}

extension PrayerPhaseX on PrayerPhase {
  String get arabicName {
    switch (this) {
      case PrayerPhase.fajr:
        return 'الفجر';
      case PrayerPhase.dhuhr:
        return 'الظهر';
      case PrayerPhase.asr:
        return 'العصر';
      case PrayerPhase.maghrib:
        return 'المغرب';
      case PrayerPhase.isha:
        return 'العشاء';
    }
  }

  String get englishName {
    switch (this) {
      case PrayerPhase.fajr:
        return 'Fajr';
      case PrayerPhase.dhuhr:
        return 'Dhuhr';
      case PrayerPhase.asr:
        return 'Asr';
      case PrayerPhase.maghrib:
        return 'Maghrib';
      case PrayerPhase.isha:
        return 'Isha';
    }
  }

  List<int> get gradientArgb {
    switch (this) {
      case PrayerPhase.fajr:
        return const [0xFF152238, 0xFF2A3F66];
      case PrayerPhase.dhuhr:
        return const [0xFF545C66, 0xFF8E99A7];
      case PrayerPhase.asr:
        return const [0xFF78532D, 0xFFB1844A];
      case PrayerPhase.maghrib:
        return const [0xFF7A3D1A, 0xFFC46C3A];
      case PrayerPhase.isha:
        return const [0xFF0B1A33, 0xFF1A2A4A];
    }
  }

  /// خلفيات أفتح للوضع الفاتح (اليوم) بدل التدرجات الداكنة الافتراضية.
  List<int> get lightGradientArgb {
    switch (this) {
      case PrayerPhase.fajr:
        return const [0xFFD9E8F5, 0xFFE8F0FA];
      case PrayerPhase.dhuhr:
        return const [0xFFE5E8EC, 0xFFF2F4F7];
      case PrayerPhase.asr:
        return const [0xFFF2E6D8, 0xFFFAF0E6];
      case PrayerPhase.maghrib:
        return const [0xFFF5E4DC, 0xFFFAEFE8];
      case PrayerPhase.isha:
        return const [0xFFDDE5F3, 0xFFEEF2FA];
    }
  }
}
