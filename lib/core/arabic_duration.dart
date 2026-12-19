import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'constants/prayer_phase.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';

class ArabicTimeFormatter {
  const ArabicTimeFormatter._();

  /// Formats remaining time until the next prayer using the active locale.
  /// Preserves natural Arabic dual/plural grammar when `localeCode == 'ar'`.
  static String formatRemaining(Duration remaining) {
    final l10n = ActiveL10n.current;
    if (remaining.isNegative || remaining.inSeconds <= 0) {
      return l10n.durPrayerNow;
    }
    final totalMin = remaining.inMinutes;
    final h = totalMin ~/ 60;
    final m = totalMin % 60;

    if (ActiveL10n.localeCode != 'ar') {
      if (h == 0 && m == 0) return l10n.durLessThanMin;
      final parts = <String>[
        if (h > 0) '$h${l10n.unitHourShort}',
        if (m > 0) '$m${l10n.unitMinShort}',
      ];
      return l10n.durRemainingShort(parts.join(' '));
    }

    if (h == 0) {
      if (m == 0) return l10n.durLessThanMin;
      if (m == 1) return 'دقيقة واحدة متبقية';
      if (m == 2) return 'دقيقتان متبقيتان';
      if (m <= 10) return '$m دقائق متبقية';
      return '$m دقيقة متبقية';
    }
    final hourPart = () {
      if (h == 1) return 'ساعة واحدة';
      if (h == 2) return 'ساعتان';
      if (h <= 10) return '$h ساعات';
      return '$h ساعة';
    }();
    if (m == 0) return l10n.durRemainingShort(hourPart);
    final minPart = () {
      if (m == 1) return 'ودقيقة واحدة';
      if (m == 2) return 'ودقيقتان';
      if (m <= 10) return 'و$m دقائق';
      return 'و$m دقيقة';
    }();
    return l10n.durRemainingShort('$hourPart $minPart');
  }

  /// Formats the window duration between two consecutive prayers.
  static String betweenPrayersSentence(
    PrayerTime current,
    PrayerSchedule schedule,
  ) {
    final l10n = ActiveL10n.current;
    final idx = schedule.today.indexWhere((p) => p.phase == current.phase);
    final next = (idx >= 0 && idx < schedule.today.length - 1)
        ? schedule.today[idx + 1]
        : schedule.tomorrowFajr;
    final d = next.time.difference(current.time);
    final h = d.inHours;
    final m = d.inMinutes % 60;
    final duration = h > 0
        ? (m > 0
            ? '$h${l10n.unitHourShort} $m${l10n.unitMinShort}'
            : '$h${l10n.unitHourShort}')
        : '$m${l10n.unitMinShort}';
    return l10n.durBetweenPrayers(
      current.phase.arabicName,
      next.phase.arabicName,
      duration,
    );
  }
}

/// Backward-compatible helper.
String formatArabicPrayerRemaining(Duration remaining) =>
    ArabicTimeFormatter.formatRemaining(remaining);
