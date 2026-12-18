import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/home/domain/day_state.dart';
import 'package:al_ribat/features/prayer/application/prayer_schedule_provider.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/stats/application/streak_provider.dart';

final dayStateProvider = Provider<DayState>((ref) {
  final sched = ref.watch(prayerScheduleProvider).valueOrNull;
  final prayers = sched?.today ?? const <PrayerTime>[];
  final streak = ref.watch(streakProvider).valueOrNull ?? 0;
  final selectedDate = ref.watch(selectedDateProvider);
  final now = DateTime.now();

  PrayerPhase current = PrayerPhase.fajr;

  // If the selected date is in the past, default to Isha. If in the future, default to Fajr.
  if (selectedDate.year < now.year ||
      (selectedDate.year == now.year && selectedDate.month < now.month) ||
      (selectedDate.year == now.year &&
          selectedDate.month == now.month &&
          selectedDate.day < now.day)) {
    current = PrayerPhase.isha;
  } else if (selectedDate.year > now.year ||
      (selectedDate.year == now.year && selectedDate.month > now.month) ||
      (selectedDate.year == now.year &&
          selectedDate.month == now.month &&
          selectedDate.day > now.day)) {
    current = PrayerPhase.fajr;
  } else if (prayers.isNotEmpty && now.isBefore(prayers.first.time)) {
    current = PrayerPhase.isha;
  } else {
    for (final p in prayers) {
      if (!now.isBefore(p.time)) {
        current = p.phase;
      }
    }
  }

  return DayState(currentPrayerPhase: current, streakCount: streak);
});
