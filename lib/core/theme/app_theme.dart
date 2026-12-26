import 'package:flutter/material.dart';

import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'app_theme_dark.dart';
import 'app_theme_light.dart';

class AppTheme {
  static final ThemeData darkTheme = buildDarkTheme();
  static final ThemeData lightTheme = buildLightTheme();

  static ThemeData lightFor({
    required AppFontFamily fontFamily,
    String? customFontPath,
    String? localeCode,
  }) =>
      buildLightTheme(
        fontFamily: fontFamily,
        customFontPath: customFontPath,
        localeCode: localeCode,
      );

  static ThemeData darkFor({
    required AppFontFamily fontFamily,
    String? customFontPath,
    String? localeCode,
  }) =>
      buildDarkTheme(
        fontFamily: fontFamily,
        customFontPath: customFontPath,
        localeCode: localeCode,
      );
}
