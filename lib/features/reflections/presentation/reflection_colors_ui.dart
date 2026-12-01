import 'package:flutter/material.dart';

import '../domain/reflection_colors.dart';

extension ReflectionColorOptionUiX on ReflectionColorOption {
  Color get lightBg => Color(lightBgArgb);
  Color get darkBg => Color(darkBgArgb);

  Color resolve(Brightness brightness) =>
      Color(resolveArgb(isDark: brightness == Brightness.dark));
}

abstract final class ReflectionColorsUi {
  static Color? resolveBackground(String? key, Brightness brightness) {
    final argb = ReflectionColors.resolveBackgroundArgb(
      key,
      isDark: brightness == Brightness.dark,
    );
    return argb == null ? null : Color(argb);
  }
}
