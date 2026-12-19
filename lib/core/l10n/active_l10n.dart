import 'dart:ui';

import 'package:al_ribat/l10n/app_localizations.dart';

/// Holds the active app locale code for services, notifications, and
/// `AppFailure` messages that run without a `BuildContext`.
abstract final class ActiveL10n {
  static const Set<String> _supported = {'ar', 'en', 'id', 'tr', 'fr', 'ur'};
  static String _code = 'ar';

  static String get localeCode => _code;

  static void setLocaleCode(String? code) {
    if (code != null && _supported.contains(code)) {
      _code = code;
    }
  }

  static AppLocalizations get current => lookupAppLocalizations(Locale(_code));
}
