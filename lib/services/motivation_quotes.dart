import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:math';

import 'package:al_ribat/features/settings/domain/app_settings.dart';

/// Short Arabic lines for habit reminders (deterministic pick by [seed]).
class MotivationQuotes {
  static List<String> get builtInLines => _lines;
  static List<String> get _lines {
    final l10n = ActiveL10n.current;
    return [
      l10n.quoteActive01,
      l10n.quoteActive02,
      l10n.quoteActive03,
      l10n.quoteActive04,
      l10n.quoteActive05,
      l10n.quoteActive06,
      l10n.quoteActive07,
      l10n.quoteActive08,
      l10n.quoteActive09,
      l10n.quoteActive10,
      l10n.quoteActive11,
    ];
  }

  static List<String> get _emptyLines {
    final l10n = ActiveL10n.current;
    return [
      l10n.quoteIdle01,
      l10n.quoteIdle02,
      l10n.quoteIdle03,
      l10n.quoteIdle04,
      l10n.quoteIdle05,
      l10n.quoteIdle06,
      l10n.quoteIdle07,
    ];
  }

  static String pickFor(String seed) {
    final hash = seed.hashCode.abs();
    return _lines[hash % _lines.length];
  }

  static String randomLine() {
    return _lines[Random().nextInt(_lines.length)];
  }

  static String randomEmptyLine() {
    return _emptyLines[Random().nextInt(_emptyLines.length)];
  }

  /// Resolves a quote respecting the user's [AppSettings] (pinned or rotating
  /// through custom quotes, falling back to built-in suggestions).
  static String resolveForSettings(AppSettings settings, {String? seed}) {
    if (settings.quoteDisplayMode == QuoteDisplayMode.pinned) {
      final pinned = settings.pinnedQuote?.trim() ?? '';
      if (pinned.isNotEmpty) return pinned;
    }
    final pool =
        settings.customQuotes.isNotEmpty ? settings.customQuotes : _lines;
    if (seed != null) {
      return pool[seed.hashCode.abs() % pool.length];
    }
    return pool[Random().nextInt(pool.length)];
  }
}
