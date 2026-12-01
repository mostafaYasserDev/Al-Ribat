class ReflectionColorOption {
  const ReflectionColorOption({
    required this.key,
    required this.label,
    required this.lightBgArgb,
    required this.darkBgArgb,
  });

  final String key;
  final String label;
  final int lightBgArgb;
  final int darkBgArgb;

  int resolveArgb({required bool isDark}) => isDark ? darkBgArgb : lightBgArgb;
}

/// Soft pastel note backgrounds inspired by Google Keep,
/// carefully tuned for both Light and Dark themes.
abstract final class ReflectionColors {
  static const List<ReflectionColorOption> palette = [
    ReflectionColorOption(
      key: 'sage',
      label: 'أخضر هادئ',
      lightBgArgb: 0xFFE6F4EA,
      darkBgArgb: 0xFF1B3126,
    ),
    ReflectionColorOption(
      key: 'sand',
      label: 'رملي دافئ',
      lightBgArgb: 0xFFFEF7E0,
      darkBgArgb: 0xFF332D1B,
    ),
    ReflectionColorOption(
      key: 'sky',
      label: 'سماوي',
      lightBgArgb: 0xFFE8F0FE,
      darkBgArgb: 0xFF1B2838,
    ),
    ReflectionColorOption(
      key: 'lavender',
      label: 'خزامى',
      lightBgArgb: 0xFFF3E8FD,
      darkBgArgb: 0xFF2B2038,
    ),
    ReflectionColorOption(
      key: 'rose',
      label: 'وردي ناعم',
      lightBgArgb: 0xFFFCE8E6,
      darkBgArgb: 0xFF362023,
    ),
    ReflectionColorOption(
      key: 'amber',
      label: 'عنبري',
      lightBgArgb: 0xFFFFF0DB,
      darkBgArgb: 0xFF35281A,
    ),
  ];

  static int? resolveBackgroundArgb(String? key, {required bool isDark}) {
    if (key == null || key.isEmpty) return null;
    for (final opt in palette) {
      if (opt.key == key) return opt.resolveArgb(isDark: isDark);
    }
    return null;
  }
}
