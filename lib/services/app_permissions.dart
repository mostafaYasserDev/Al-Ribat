import 'dart:io';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:permission_handler/permission_handler.dart';

/// Android 13+ notifications and exact-alarm capability where applicable.
class AppPermissions {
  static Future<void> requestNotificationIfNeeded() async {
    if (!Platform.isAndroid && !Platform.isIOS && !Platform.isMacOS) return;
    final status = await Permission.notification.status;
    if (status.isGranted) return;
    await Permission.notification.request();
  }

  static Future<void> requestExactAlarmIfNeeded() async {
    if (!Platform.isAndroid) return;
    try {
      final status = await Permission.scheduleExactAlarm.status;
      if (status.isGranted) return;
      await Permission.scheduleExactAlarm.request();
    } catch (e, st) {
      reportError('AppPermissions.requestExactAlarmIfNeeded', e, st);
    }
  }

  static Future<void> requestIgnoreBatteryOptimizationsIfNeeded() async {
    if (!Platform.isAndroid) return;
    try {
      final status = await Permission.ignoreBatteryOptimizations.status;
      if (status.isGranted) return;
      // Open standard App Settings (Battery -> Unrestricted) instead of
      // requesting the restricted REQUEST_IGNORE_BATTERY_OPTIMIZATIONS permission.
      await openAppSettings();
    } catch (e, st) {
      reportError(
        'AppPermissions.requestIgnoreBatteryOptimizationsIfNeeded',
        e,
        st,
      );
    }
  }
}
