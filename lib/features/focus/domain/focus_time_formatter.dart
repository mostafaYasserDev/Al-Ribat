import 'package:al_ribat/core/l10n/active_l10n.dart';

/// Pure Dart utilities for formatting focus durations and countdowns
/// consistently across the timer card, mini-player, mode selector, and history.
abstract final class FocusTimeFormatter {
  /// Formats [totalSeconds] into `HH:MM:SS` when >= 1 hour,
  /// or `MM:SS` when under 1 hour.
  static String formatCountdown(int totalSeconds) {
    final clamped = totalSeconds < 0 ? 0 : totalSeconds;
    final hours = clamped ~/ 3600;
    final minutes = (clamped % 3600) ~/ 60;
    final seconds = clamped % 60;

    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');

    if (hours > 0) {
      final hh = hours.toString().padLeft(2, '0');
      return '$hh:$mm:$ss';
    }
    return '$mm:$ss';
  }

  /// Formats [totalMinutes] into a readable Arabic duration string,
  /// e.g., `1س 30د`, `2س`, `25د`, or `0د`.
  static String formatDurationReadable(int totalMinutes) {
    final clamped = totalMinutes < 0 ? 0 : totalMinutes;
    final hours = clamped ~/ 60;
    final minutes = clamped % 60;

    if (hours > 0 && minutes > 0) {
      return '$hours${ActiveL10n.current.unitHourShort} $minutes${ActiveL10n.current.unitMinShort}';
    }
    if (hours > 0) {
      return '$hours${ActiveL10n.current.unitHourShort}';
    }
    return '$minutes${ActiveL10n.current.unitMinShort}';
  }

  /// Formats [totalSeconds] into a readable Arabic duration string
  /// preserving seconds for short sessions (e.g., `45ث`, `1د 20ث`, `1س 15د`).
  static String formatSecondsReadable(int totalSeconds) {
    final clamped = totalSeconds < 0 ? 0 : totalSeconds;
    if (clamped < 60) {
      return '$clamped${ActiveL10n.current.unitSecShort}';
    }
    final hours = clamped ~/ 3600;
    final minutes = (clamped % 3600) ~/ 60;
    final seconds = clamped % 60;

    if (hours > 0) {
      return minutes > 0
          ? '$hours${ActiveL10n.current.unitHourShort} $minutes${ActiveL10n.current.unitMinShort}'
          : '$hours${ActiveL10n.current.unitHourShort}';
    }
    if (seconds > 0 && minutes < 10) {
      return '$minutes${ActiveL10n.current.unitMinShort} $seconds${ActiveL10n.current.unitSecShort}';
    }
    return '$minutes${ActiveL10n.current.unitMinShort}';
  }

  /// Rounds [totalSeconds] to the nearest minute using a 30-second threshold
  /// (at least 1 minute) for calm idle countdown displays.
  static int roundToNearestMinute(int totalSeconds) {
    if (totalSeconds <= 0) return 1;
    final rounded = (totalSeconds + 30) ~/ 60;
    return rounded < 1 ? 1 : rounded;
  }
}
