/// Pure Dart utilities for formatting focus countdowns without Flutter/l10n.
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

  /// Rounds [totalSeconds] to the nearest minute using a 30-second threshold
  /// (at least 1 minute) for calm idle countdown displays.
  static int roundToNearestMinute(int totalSeconds) {
    if (totalSeconds <= 0) return 1;
    final rounded = (totalSeconds + 30) ~/ 60;
    return rounded < 1 ? 1 : rounded;
  }
}
