import 'package:flutter/material.dart';

/// Canonical visual & motion tokens for Al-Ribat (Apple iOS + Telegram style).
///
/// Use these tokens in new UI code instead of inventing ad-hoc radii,
/// durations, curves, or hairline border widths.
abstract final class AppDesignTokens {
  // Corner radii
  static const double radiusSheet = 26;
  static const double radiusCard = 20;
  static const double radiusControl = 14;
  static const double radiusBadge = 12;
  static const double radiusPill = 20;

  // Borders & hairlines
  static const double hairline = 0.7;
  static const double borderLightAlpha = 0.06;
  static const double borderDarkAlpha = 0.08;

  // Soft tints
  static const double tintAlphaLight = 0.11;
  static const double tintAlphaDark = 0.18;
  static const double destructiveTintAlpha = 0.11;

  // Motion durations
  static const Duration fast = Duration(milliseconds: 140);
  static const Duration normal = Duration(milliseconds: 220);
  static const Duration entrance = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 460);

  // Motion curves
  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve springOut = Curves.easeOutBack;

  // Surface helpers
  static Color cardColor(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
  }

  static Color hairlineColor(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return theme.colorScheme.onSurface.withValues(
      alpha: isDark ? borderDarkAlpha : borderLightAlpha,
    );
  }

  static double tintAlpha(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? tintAlphaDark
        : tintAlphaLight;
  }
}
