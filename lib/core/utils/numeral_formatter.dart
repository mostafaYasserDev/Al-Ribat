import 'package:al_ribat/features/settings/domain/app_settings.dart';

/// Formats digits inside a string to either Western (`0-9`) or Arabic-Indic
/// (`٠-٩`) numerals based on the user's [AppNumeralSystem] preference.
abstract final class NumeralFormatter {
  static const _western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  static const _arabicIndic = [
    '٠',
    '١',
    '٢',
    '٣',
    '٤',
    '٥',
    '٦',
    '٧',
    '٨',
    '٩',
  ];

  static String format(String input, AppNumeralSystem system) {
    if (system == AppNumeralSystem.western) {
      return _replace(input, _arabicIndic, _western);
    }
    return _replace(input, _western, _arabicIndic);
  }

  static String formatNumber(num value, AppNumeralSystem system) {
    return format(value.toString(), system);
  }

  static String _replace(String input, List<String> from, List<String> to) {
    var out = input;
    for (var i = 0; i < from.length; i++) {
      out = out.replaceAll(from[i], to[i]);
    }
    return out;
  }
}
