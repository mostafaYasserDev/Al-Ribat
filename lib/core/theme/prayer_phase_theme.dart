import 'package:flutter/material.dart';

import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';

extension PrayerPhaseThemeX on PrayerPhase {
  List<Color> get gradient =>
      gradientArgb.map(Color.new).toList(growable: false);

  List<Color> get lightGradient =>
      lightGradientArgb.map(Color.new).toList(growable: false);
}
