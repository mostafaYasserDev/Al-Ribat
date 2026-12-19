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

  static TextTheme buildTextTheme({
    required TextTheme base,
    required AppFontFamily fontFamily,
    required Color bodyColor,
    required Color displayColor,
    Color? titleColor,
    String? customFontPath,
  }) {
    if (Platform.environment.containsKey('FLUTTER_TEST')) {
      return base.apply(bodyColor: bodyColor, displayColor: displayColor);
    }

    final resolvedBase = switch (fontFamily) {
      AppFontFamily.tajawal => GoogleFonts.tajawalTextTheme(base),
      AppFontFamily.cairo => GoogleFonts.cairoTextTheme(base),
      AppFontFamily.ibmPlexSansArabic =>
        GoogleFonts.ibmPlexSansArabicTextTheme(base),
      AppFontFamily.rubik => GoogleFonts.rubikTextTheme(base),
      AppFontFamily.thmanyah => base.apply(
          fontFamily: thmanyahFamily,
          fontFamilyFallback: const ['Tajawal'],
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

    return themed.copyWith(
      titleLarge: themed.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: effectiveTitleColor,
      ),
      titleMedium: themed.titleMedium?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: effectiveTitleColor,
      ),
      titleSmall: themed.titleSmall?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: bodyColor,
      ),
      bodyLarge: themed.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.45,
        color: bodyColor,
      ),
      bodyMedium: themed.bodyMedium?.copyWith(
        fontSize: 15,
        height: 1.45,
        color: bodyColor,
      ),
      bodySmall: themed.bodySmall?.copyWith(
        fontSize: 13,
        height: 1.35,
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
    if (Platform.environment.containsKey('FLUTTER_TEST')) {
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

  static const Map<String, String> _arabicKashidaTitles = {
    'الرباط': 'الـــربــــاط',
    'المشاريع': 'المشـاريع',
    'التركيز': 'التركـيز',
    'التأملات': 'التأمـلات',
    'الإعدادات': 'الإعـدادات',
  };

  /// Returns a visually stretched (kashida/tatweel) variant of known Arabic
  /// app/tab headings when [fontFamily] is [AppFontFamily.thmanyah] and the
  /// active locale is Arabic. Always pass the original [text] as
  /// `semanticsLabel` on the [Text] widget for clean screen-reader output.
  static String kashidaDisplay(
    String text, {
    required AppFontFamily fontFamily,
    required Locale locale,
  }) {
    if (locale.languageCode != 'ar' || fontFamily != AppFontFamily.thmanyah) {
      return text;
    }
    return _arabicKashidaTitles[text] ??
        (text.startsWith('الرباط ')
            ? text.replaceFirst('الرباط', _arabicKashidaTitles['الرباط']!)
            : text);
  }
}
