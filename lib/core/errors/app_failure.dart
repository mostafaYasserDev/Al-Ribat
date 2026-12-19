import 'package:al_ribat/core/l10n/active_l10n.dart';

/// نموذج أخطاء موحّد لكل طبقات التطبيق.
///
/// الهدف: ألا تظهر رسائل Dart الخام للمستخدم، وأن تكون لكل حالة
/// رسالة واضحة بلغة التطبيق توضّح ما يمكنه فعله بعدها.
sealed class AppFailure implements Exception {
  const AppFailure(this.userMessage, {this.debugMessage});

  /// الرسالة التي تُعرض للمستخدم.
  final String userMessage;

  /// تفاصيل تقنية للتطوير فقط، لا تُعرض في الواجهة.
  final String? debugMessage;

  factory AppFailure.from(Object error, {String? fallback}) {
    if (error is AppFailure) return error;
    final l10n = ActiveL10n.current;
    final text = error.toString().toLowerCase();

    if (text.contains('location') ||
        text.contains('geolocat') ||
        text.contains('موقع') ||
        text.contains('geocode')) {
      return LocationFailure(debugMessage: error.toString());
    }
    if (text.contains('permission') ||
        text.contains('إذن') ||
        text.contains('صلاحية')) {
      return PermissionFailure(debugMessage: error.toString());
    }
    if (text.contains('notification') || text.contains('إشعار')) {
      return NotificationFailure(debugMessage: error.toString());
    }
    if (text.contains('apiexception: 10') ||
        text.contains('developer_error') ||
        text.contains('sign_in_failed')) {
      return ValidationFailure(
        l10n.failGoogleSha1,
        debugMessage: error.toString(),
      );
    }
    if (text.contains('network_error') || text.contains('socketexception')) {
      return ValidationFailure(
        l10n.failNoInternet,
        debugMessage: error.toString(),
      );
    }
    if (text.contains('firebase') ||
        text.contains('firestore') ||
        text.contains('sync') ||
        text.contains('مزامنة') ||
        text.contains('sign_in') ||
        text.contains('تسجيل الدخول')) {
      return SyncFailure(debugMessage: error.toString());
    }
    if (error is FormatException ||
        text.contains('format') ||
        text.contains('صيغة')) {
      return ValidationFailure(
        l10n.failInvalidData,
        debugMessage: error.toString(),
      );
    }

    return UnknownFailure(fallback: fallback, debugMessage: error.toString());
  }
}

final class StorageFailure extends AppFailure {
  StorageFailure({super.debugMessage}) : super(ActiveL10n.current.failStorage);
}

final class LocationFailure extends AppFailure {
  LocationFailure({super.debugMessage})
      : super(ActiveL10n.current.failLocation);
}

final class PermissionFailure extends AppFailure {
  PermissionFailure({super.debugMessage})
      : super(ActiveL10n.current.failPermission);
}

final class NotificationFailure extends AppFailure {
  NotificationFailure({super.debugMessage})
      : super(ActiveL10n.current.failNotification);
}

final class SyncFailure extends AppFailure {
  SyncFailure({super.debugMessage}) : super(ActiveL10n.current.failSync);
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure(super.userMessage, {super.debugMessage});
}

final class UnknownFailure extends AppFailure {
  UnknownFailure({String? fallback, super.debugMessage})
      : super(fallback ?? ActiveL10n.current.failUnknown);
}
