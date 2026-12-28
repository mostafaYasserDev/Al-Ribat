import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/focus/domain/active_focus_state.dart';

extension FocusSessionModeL10n on FocusSessionMode {
  String get arabicLabel {
    switch (this) {
      case FocusSessionMode.untilPrayer:
        return ActiveL10n.current.focusModeRibat;
      case FocusSessionMode.pomodoro:
        return ActiveL10n.current.focusModePomodoro;
      case FocusSessionMode.customTimer:
        return ActiveL10n.current.focusModeCustom;
      case FocusSessionMode.openStopwatch:
        return ActiveL10n.current.focusModeOpen;
    }
  }
}

/// Localized duration formatters living in the application layer so domain
/// stays pure Dart with zero Flutter/l10n dependencies.
abstract final class FocusTimeLabels {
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
}
