import 'package:flutter/material.dart';

import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'app_typography.dart';

ThemeData buildLightTheme({
  AppFontFamily fontFamily = AppFontFamily.thmanyah,
  String? customFontPath,
  String? localeCode,
}) {
  const surface = Color(0xFFF2F4F3);
  const card = Color(0xFFFFFFFF);
  const primary = Color(0xFF1F6F4A);
  final baseText =
      ThemeData(brightness: Brightness.light, useMaterial3: true).textTheme;
  final textTheme = AppTypography.buildTextTheme(
    base: baseText,
    fontFamily: fontFamily,
    bodyColor: const Color(0xFF2C3530),
    displayColor: const Color(0xFF1A1F24),
    titleColor: const Color(0xFF142018),
    customFontPath: customFontPath,
    localeCode: localeCode,
  );
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      surface: surface,
      onSurface: Color(0xFF1A1F24),
      primary: primary,
      onPrimary: Colors.white,
      secondary: Color(0xFFB8893A),
      onSecondary: Color(0xFF1A1208),
      secondaryContainer: Color(0xFFE4EFE9),
      onSecondaryContainer: Color(0xFF1A3A2B),
      surfaceContainerHighest: Color(0xFFE3E8E5),
    ),
    scaffoldBackgroundColor: surface,
    textTheme: textTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      foregroundColor: Color(0xFF142018),
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: card,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFE8EEEA),
      hintStyle: const TextStyle(
        color: Color(0x5C1A1F24),
        fontWeight: FontWeight.w500,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
