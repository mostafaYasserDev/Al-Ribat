import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'custom_font_loader.dart';

/// Shared typography helper applying the selected [AppFontFamily] to any
/// Material [TextTheme], keeping Google Fonts, bundled `ThmanyahSans`, and
/// dynamically loaded custom user fonts completely consistent across themes.
abstract final class AppTypography {
  static const String thmanyahFamily = 'ThmanyahSans';
  static const String urduFamily = 'IBMPlexSansArabic';

  /// Allows automated screenshot generators running under `flutter test` to
  /// render authentic bundled fonts & native OpenType swashes.
  static bool forceRealFontsInTest = false;

  /// True OpenType calligraphic swashes bundled natively inside `ThmanyahSans`.
  static const List<FontFeature> thmanyahSwashFeatures = [
    FontFeature.enable('swsh'),
    FontFeature.enable('salt'),
    FontFeature.enable('calt'),
    FontFeature.enable('liga'),
  ];

  static TextTheme buildTextTheme({
    required TextTheme base,
    required AppFontFamily fontFamily,
    required Color bodyColor,
    required Color displayColor,
    Color? titleColor,
    String? customFontPath,
    String? localeCode,
  }) {
    if (!forceRealFontsInTest &&
        Platform.environment.containsKey('FLUTTER_TEST')) {
      return base.apply(bodyColor: bodyColor, displayColor: displayColor);
    }

    final useUrduFont =
        localeCode == 'ur' && fontFamily == AppFontFamily.thmanyah;
    final resolvedBase = switch (fontFamily) {
      AppFontFamily.tajawal => GoogleFonts.tajawalTextTheme(base),
      AppFontFamily.cairo => GoogleFonts.cairoTextTheme(base),
      AppFontFamily.ibmPlexSansArabic =>
        GoogleFonts.ibmPlexSansArabicTextTheme(base),
      AppFontFamily.rubik => GoogleFonts.rubikTextTheme(base),
      AppFontFamily.thmanyah => base.apply(
          fontFamily: useUrduFont ? urduFamily : thmanyahFamily,
          fontFamilyFallback:
              useUrduFont ? const [urduFamily, 'Tajawal'] : const ['Tajawal'],
        ),
      AppFontFamily.custom => (CustomFontLoader.isLoaded &&
              customFontPath != null &&
              CustomFontLoader.loadedPath == customFontPath)
          ? base.apply(
              fontFamily: CustomFontLoader.familyName,
              fontFamilyFallback: const ['Tajawal'],
            )
          : GoogleFonts.tajawalTextTheme(base),
    };

    final effectiveTitleColor = titleColor ?? displayColor;
    final themed = resolvedBase.apply(
      bodyColor: bodyColor,
      displayColor: displayColor,
    );

    final isThmanyah = fontFamily == AppFontFamily.thmanyah && !useUrduFont;
    final swash = isThmanyah ? thmanyahSwashFeatures : null;
    final bodyLineHeight = useUrduFont ? 1.62 : 1.45;
    final smallLineHeight = useUrduFont ? 1.50 : 1.35;

    return themed.copyWith(
      displayLarge: themed.displayLarge?.copyWith(fontFeatures: swash),
      displayMedium: themed.displayMedium?.copyWith(fontFeatures: swash),
      displaySmall: themed.displaySmall?.copyWith(fontFeatures: swash),
      headlineLarge: themed.headlineLarge?.copyWith(fontFeatures: swash),
      headlineMedium: themed.headlineMedium?.copyWith(fontFeatures: swash),
      headlineSmall: themed.headlineSmall?.copyWith(fontFeatures: swash),
      titleLarge: themed.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: useUrduFont ? 1.45 : null,
        color: effectiveTitleColor,
        fontFeatures: swash,
      ),
      titleMedium: themed.titleMedium?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        height: useUrduFont ? 1.45 : null,
        color: effectiveTitleColor,
      ),
      titleSmall: themed.titleSmall?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: useUrduFont ? 1.45 : null,
        color: bodyColor,
      ),
      bodyLarge: themed.bodyLarge?.copyWith(
        fontSize: 16,
        height: bodyLineHeight,
        color: bodyColor,
      ),
      bodyMedium: themed.bodyMedium?.copyWith(
        fontSize: 15,
        height: bodyLineHeight,
        color: bodyColor,
      ),
      bodySmall: themed.bodySmall?.copyWith(
        fontSize: 13,
        height: smallLineHeight,
      ),
    );
  }

  /// Returns a small preview [TextStyle] for rendering a font name in itself.
  static TextStyle previewStyleFor(
    AppFontFamily font, {
    double fontSize = 15,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
  }) {
    if (!forceRealFontsInTest &&
        Platform.environment.containsKey('FLUTTER_TEST')) {
      return TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );
    }
    return switch (font) {
      AppFontFamily.tajawal => GoogleFonts.tajawal(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      AppFontFamily.cairo => GoogleFonts.cairo(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      AppFontFamily.ibmPlexSansArabic => GoogleFonts.ibmPlexSansArabic(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      AppFontFamily.rubik => GoogleFonts.rubik(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      AppFontFamily.thmanyah => TextStyle(
          fontFamily: thmanyahFamily,
          fontFamilyFallback: const ['Tajawal'],
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      AppFontFamily.custom => TextStyle(
          fontFamily:
              CustomFontLoader.isLoaded ? CustomFontLoader.familyName : null,
          fontFamilyFallback: const ['Tajawal'],
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
    };
  }

  /// Previously stretched headings manually with tatweel (`ـــ`).
  /// Now `ThmanyahSans` applies native OpenType swashes (`swsh` / `salt`) via
  /// [thmanyahSwashFeatures] inside [buildTextTheme], keeping underlying text
  /// clean, copyable, searchable, and screen-reader-safe.
  static String kashidaDisplay(
    String text, {
    required AppFontFamily fontFamily,
    required Locale locale,
  }) =>
      text;
}
