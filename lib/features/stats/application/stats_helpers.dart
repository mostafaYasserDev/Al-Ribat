import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';

String statsFeedback({
  required int activitiesWeek,
  required int focusMin,
}) {
  final l10n = ActiveL10n.current;
  if (activitiesWeek >= 12 && focusMin >= 60) {
    return l10n.statsFeedbackGreat;
  }
  if (activitiesWeek >= 6) {
    return l10n.statsFeedbackGood;
  }
  return l10n.statsFeedbackStart;
}

PrayerPhase? mostProductivePhase(Map<PrayerPhase, int> byPhase) {
  PrayerPhase? productivePhase;
  var maxCount = -1;
  for (final entry in byPhase.entries) {
    if (entry.value > maxCount && entry.value > 0) {
      maxCount = entry.value;
      productivePhase = entry.key;
    }
  }
  return productivePhase;
}

String? mostSkippedActivity(Map<String, int> skipsByActivity) {
  String? mostSkipped;
  var maxSkips = -1;
  for (final entry in skipsByActivity.entries) {
    if (entry.value > maxSkips) {
      maxSkips = entry.value;
      mostSkipped = entry.key;
    }
  }
  return mostSkipped;
}
