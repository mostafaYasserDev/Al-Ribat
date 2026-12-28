import 'dart:io';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FocusForegroundService {
  FocusForegroundService._();

  static bool get isAndroidForegroundSupported => !kIsWeb && Platform.isAndroid;

  static Future<void> clearAllSessionPrefsStatic(SharedPreferences sp) =>
      _clearAllSessionPrefsStatic(sp);

  static Future<void> requestNotificationIfNeeded() =>
      _requestNotificationIfNeeded();

  /// جلسة نشطة: مؤقت يعمل أو موقوفة مؤقتاً أو نهاية مخزّنة.
  static Future<bool> hasBlockingSession() => _hasBlockingSession();

  static Future<int?> pausedRemainSeconds() => _pausedRemainSeconds();

  static Future<bool> isPausedAsync() => _isPausedAsync();

  static Future<bool> startCountdown({
    required String title,
    required int plannedMinutes,
    int? plannedSeconds,
    String? mode,
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? projectName,
  }) =>
      _startCountdown(
        title,
        plannedMinutes,
        plannedSeconds: plannedSeconds,
        mode: mode,
        linkedActivityId: linkedActivityId,
        linkedActivityTitle: linkedActivityTitle,
        projectName: projectName,
      );

  static Future<bool> _startForegroundService() =>
      _startForegroundServiceImpl();

  /// إيقاف مؤقت من التطبيق (نفس منطق الإشعار) — تبقى الخدمة تعمل ويُحدَّث الإشعار.
  static Future<void> pauseFromApp({int? remainSec}) =>
      _pauseFromApp(remainSec: remainSec);

  static Future<void> _updateNotificationForPausedFromMain() =>
      _updatePausedNotificationFromMain();

  static Future<void> _updateNotificationForRunningFromMain(int remainSec) =>
      _updateRunningNotificationFromMain(remainSec);

  static Future<bool> resumePaused({int? remainSec}) =>
      _resumePaused(remainSec: remainSec);

  static Future<void> cancelCompletely() => _cancelCompletely();

  /// حفظ جزئي من التطبيق إذا مرّ ≥ ١٠ دقائق.
  static Future<bool> trySavePartialFromApp() => _trySavePartialFromApp();

  static Future<void> stop() => _stop();

  static Future<int?> remainingSecondsIfAny() => _remainingSecondsIfAny();

  static Future<void> readSessionMeta({
    required void Function(String title, int plannedMin, int startedMs) onData,
  }) =>
      _readSessionMeta(onData);

  static Future<Map<String, dynamic>?> readFullSessionMeta() =>
      _readFullSessionMeta();

  static Future<Map<String, dynamic>?> consumePendingCompletion() =>
      _consumePendingCompletion();

  static Future<void> updateLinkedMeta({
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? projectName,
    bool clearActivity = false,
    bool clearProject = false,
  }) =>
      _updateLinkedMeta(
        linkedActivityId: linkedActivityId,
        linkedActivityTitle: linkedActivityTitle,
        projectName: projectName,
        clearActivity: clearActivity,
        clearProject: clearProject,
      );

  static Future<void> clearAllSessionPrefs() => _clearAllSessionPrefs();
}

/// مفاتيح تخزين جلسة التركيز.
abstract final class FocusForegroundPrefs {
  static const endMs = 'focus_fg_end_ms';
  static const title = 'focus_fg_title';
  static const plannedMin = 'focus_fg_planned_min';
  static const plannedSec = 'focus_fg_planned_sec';
  static const startedMs = 'focus_fg_started_ms';
  static const pausedRemainSec = 'focus_fg_paused_remain_sec';
  static const mode = 'focus_fg_mode';
  static const linkedActivityId = 'focus_fg_linked_act_id';
  static const linkedActivityTitle = 'focus_fg_linked_act_title';
  static const projectName = 'focus_fg_project_name';
  static const pendingDoneTitle = 'focus_fg_pending_done_title';
  static const pendingDonePlannedMin = 'focus_fg_pending_done_planned_min';
  static const pendingDoneStartedMs = 'focus_fg_pending_done_started_ms';
  static const pendingDoneEndedMs = 'focus_fg_pending_done_ended_ms';
  static const pendingDoneMode = 'focus_fg_pending_done_mode';
  static const pendingDoneLinkedActId = 'focus_fg_pending_done_act_id';
  static const pendingDoneLinkedActTitle = 'focus_fg_pending_done_act_title';

  /// يُخزَّن عبر [SharedPreferences.setBool].
  static const paused = 'focus_fg_is_paused';
}

const int _focusServiceId = 887766;

String _formatTimer(int remainSec) {
  final safe = remainSec < 0 ? 0 : remainSec;
  final mm = safe ~/ 60;
  final ss = safe % 60;
  return '${mm.toString().padLeft(2, '0')}:${ss.toString().padLeft(2, '0')}';
}

String _formatProgressBar(int remainSec, int plannedSec) {
  if (plannedSec <= 0) return '';
  final ratio = ((plannedSec - remainSec) / plannedSec).clamp(0.0, 1.0);
  const total = 10;
  final filled = (ratio * total).round().clamp(0, total);
  final pct = (ratio * 100).round();
  return '${'▰' * filled}${'▱' * (total - filled)} $pct%';
}

List<NotificationButton> get _kFocusNotificationButtons => [
      NotificationButton(id: 'focus_pause', text: ActiveL10n.current.fgPause),
      NotificationButton(id: 'focus_save', text: ActiveL10n.current.actionSave),
      NotificationButton(
        id: 'focus_cancel',
        text: ActiveL10n.current.actionCancel,
      ),
    ];

List<NotificationButton> get _kFocusPausedNotificationButtons => [
      NotificationButton(id: 'focus_resume', text: ActiveL10n.current.fgResume),
      NotificationButton(id: 'focus_save', text: ActiveL10n.current.actionSave),
      NotificationButton(
        id: 'focus_cancel',
        text: ActiveL10n.current.actionCancel,
      ),
    ];

bool _pluginInited = false;

Future<void> ensureForegroundTaskPluginInitialized() async {
  if (_pluginInited) return;
  FlutterForegroundTask.init(
    androidNotificationOptions: AndroidNotificationOptions(
      channelId: 'focus_session_v3',
      channelName: ActiveL10n.current.fgChannelName,
      channelDescription: ActiveL10n.current.fgChannelDesc,
      channelImportance: NotificationChannelImportance.LOW,
      priority: NotificationPriority.LOW,
      onlyAlertOnce: true,
    ),
    iosNotificationOptions: const IOSNotificationOptions(
      showNotification: true,
      playSound: false,
    ),
    foregroundTaskOptions: ForegroundTaskOptions(
      eventAction: ForegroundTaskEventAction.repeat(1000),
      autoRunOnBoot: false,
      autoRunOnMyPackageReplaced: false,
      allowWakeLock: true,
      allowWifiLock: false,
    ),
  );
  _pluginInited = true;
}

@pragma('vm:entry-point')
void focusCountdownTaskCallback() {
  FlutterForegroundTask.setTaskHandler(FocusCountdownTaskHandler());
}

class FocusCountdownTaskHandler extends TaskHandler {
  bool _loaded = false;
  bool _busy = false;
  String _title = ActiveL10n.current.fgDefaultTitle;
  int _plannedMin = 25;
  int _startedMs = 0;
  int? _endMs;
  bool _isPaused = false;
  int _pausedRemainSec = 0;
  String? _mode;
  String? _linkedActId;
  String? _linkedActTitle;

  Future<void> _ensureLoaded(SharedPreferences sp,
      {bool forceReload = false}) async {
    if (!_loaded || forceReload) {
      await sp.reload();
      _title = sp.getString(FocusForegroundPrefs.title) ??
          ActiveL10n.current.fgDefaultTitle;
      _plannedMin = sp.getInt(FocusForegroundPrefs.plannedMin) ?? 25;
      _startedMs = sp.getInt(FocusForegroundPrefs.startedMs) ??
          DateTime.now().millisecondsSinceEpoch;
      _endMs = sp.getInt(FocusForegroundPrefs.endMs);
      _isPaused = sp.getBool(FocusForegroundPrefs.paused) ?? false;
      _pausedRemainSec = sp.getInt(FocusForegroundPrefs.pausedRemainSec) ?? 0;
      _mode = sp.getString(FocusForegroundPrefs.mode);
      _linkedActId = sp.getString(FocusForegroundPrefs.linkedActivityId);
      _linkedActTitle = sp.getString(FocusForegroundPrefs.linkedActivityTitle);
      _loaded = true;
    }
  }

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    final sp = await SharedPreferences.getInstance();
    await _ensureLoaded(sp, forceReload: true);
  }

  @override
  void onNotificationButtonPressed(String id) {
    _handleButton(id);
  }

  @override
  void onRepeatEvent(DateTime timestamp) {
    _handleTick();
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {
    if (!isTimeout) return;
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.reload();
      final endMs = sp.getInt(FocusForegroundPrefs.endMs);
      if (endMs != null) {
        final remain =
            ((endMs - timestamp.millisecondsSinceEpoch) / 1000).ceil();
        if (remain > 0) {
          await sp.setInt(FocusForegroundPrefs.pausedRemainSec, remain);
          await sp.setBool(FocusForegroundPrefs.paused, true);
          await sp.remove(FocusForegroundPrefs.endMs);
        }
      }
    } catch (_) {}
  }

  Future<void> _handleButton(String id) async {
    while (_busy) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    _busy = true;
    try {
      await _handleButtonLocked(id);
    } finally {
      _busy = false;
    }
  }

  Future<void> _handleButtonLocked(String id) async {
    final sp = await SharedPreferences.getInstance();
    await _ensureLoaded(sp, forceReload: true);

    if (id == 'focus_pause') {
      final end = _endMs;
      if (end == null) return;
      final remain =
          ((end - DateTime.now().millisecondsSinceEpoch) / 1000).ceil();
      if (remain > 0) {
        _isPaused = true;
        _pausedRemainSec = remain;
        _endMs = null;
        // Write remaining seconds BEFORE setting paused=true so readers never
        // observe paused=true with pausedRemainSec=0.
        await sp.setInt(FocusForegroundPrefs.pausedRemainSec, remain);
        await sp.setBool(FocusForegroundPrefs.paused, true);
        await sp.remove(FocusForegroundPrefs.endMs);
      }
      FlutterForegroundTask.sendDataToMain(
          <String, dynamic>{'type': 'focus_paused'});
      return;
    }

    if (id == 'focus_resume') {
      final rem = _pausedRemainSec;
      if (rem <= 0) {
        _isPaused = false;
        await sp.setBool(FocusForegroundPrefs.paused, false);
        return;
      }
      _isPaused = false;
      _pausedRemainSec = 0;
      final endMs =
          DateTime.now().add(Duration(seconds: rem)).millisecondsSinceEpoch;
      _endMs = endMs;
      await sp.setBool(FocusForegroundPrefs.paused, false);
      await sp.remove(FocusForegroundPrefs.pausedRemainSec);
      await sp.setInt(FocusForegroundPrefs.endMs, endMs);
      FlutterForegroundTask.sendDataToMain(<String, dynamic>{
        'type': 'focus_resumed',
        'remainSec': rem,
      });
      return;
    }

    if (id == 'focus_cancel') {
      _endMs = null;
      _isPaused = false;
      _pausedRemainSec = 0;
      await FocusForegroundService.clearAllSessionPrefsStatic(sp);
      await FlutterForegroundTask.stopService();
      FlutterForegroundTask.sendDataToMain(
          <String, dynamic>{'type': 'focus_cancelled'});
      return;
    }

    if (id == 'focus_save') {
      final elapsed = DateTime.now().millisecondsSinceEpoch - _startedMs;
      if (elapsed < 600000) {
        FlutterForegroundTask.sendDataToMain(<String, dynamic>{
          'type': 'focus_save_too_short',
        });
        return;
      }
      final title = _title;
      final planned = _plannedMin;
      final started = _startedMs;
      final linkedActId = _linkedActId;
      final linkedActTitle = _linkedActTitle;
      final mode = _mode;
      final remain = _isPaused
          ? _pausedRemainSec
          : (_endMs != null
              ? ((_endMs! - DateTime.now().millisecondsSinceEpoch) / 1000)
                  .ceil()
                  .clamp(0, 86400)
              : 0);
      final plannedSec =
          sp.getInt(FocusForegroundPrefs.plannedSec) ?? (planned * 60);
      final elapsedSec = (plannedSec - remain).clamp(0, 86400);
      _endMs = null;
      _isPaused = false;
      _pausedRemainSec = 0;
      await FocusForegroundService.clearAllSessionPrefsStatic(sp);
      await FlutterForegroundTask.stopService();
      FlutterForegroundTask.sendDataToMain(<String, dynamic>{
        'type': 'focus_save_partial',
        'title': title,
        'plannedMin': planned,
        'startedMs': started,
        'elapsedSec': elapsedSec,
        'linkedActivityId': linkedActId,
        'linkedActivityTitle': linkedActTitle,
        'mode': mode,
      });
    }
  }

  bool _pausedNotificationRendered = false;

  Future<void> _handleTick() async {
    if (_busy) return;
    _busy = true;
    try {
      final sp = await SharedPreferences.getInstance();
      // Always reload SharedPreferences in the background isolate so main-isolate
      // updates (pause/resume/linked activity/title) are never missed.
      await _ensureLoaded(sp, forceReload: true);

      if (_isPaused) {
        final rem = _pausedRemainSec;
        if (rem <= 0) {
          _isPaused = false;
          _pausedNotificationRendered = false;
          await sp.setBool(FocusForegroundPrefs.paused, false);
          await FlutterForegroundTask.stopService();
          return;
        }
        // Only update notification once when entering pause to avoid waking
        // the CPU and redrawing every second while paused.
        if (!_pausedNotificationRendered) {
          final plannedSec =
              sp.getInt(FocusForegroundPrefs.plannedSec) ?? (_plannedMin * 60);
          final timeStr = _formatTimer(rem);
          final bar = _formatProgressBar(rem, plannedSec);
          await FlutterForegroundTask.updateService(
            notificationTitle:
                '⏸ $timeStr · ${ActiveL10n.current.fgPausedText}',
            notificationText: bar.isEmpty ? _title : '$_title\n$bar',
            notificationButtons: _kFocusPausedNotificationButtons,
          );
          _pausedNotificationRendered = true;
        }
        return;
      }
      _pausedNotificationRendered = false;

      final end = _endMs;
      if (end == null) {
        await FlutterForegroundTask.stopService();
        return;
      }
      final remainSec =
          ((end - DateTime.now().millisecondsSinceEpoch) / 1000).ceil();
      if (remainSec <= 0) {
        final title = _title;
        final plannedMin = _plannedMin;
        final startedMs = _startedMs;
        final mode = _mode;
        final linkedActId = _linkedActId;
        final linkedActTitle = _linkedActTitle;

        // Persist pending completion in case main isolate is dead.
        await sp.setString(FocusForegroundPrefs.pendingDoneTitle, title);
        await sp.setInt(FocusForegroundPrefs.pendingDonePlannedMin, plannedMin);
        await sp.setInt(FocusForegroundPrefs.pendingDoneStartedMs, startedMs);
        await sp.setInt(
          FocusForegroundPrefs.pendingDoneEndedMs,
          DateTime.now().millisecondsSinceEpoch,
        );
        if (mode != null) {
          await sp.setString(FocusForegroundPrefs.pendingDoneMode, mode);
        }
        if (linkedActId != null) {
          await sp.setString(
            FocusForegroundPrefs.pendingDoneLinkedActId,
            linkedActId,
          );
        }
        if (linkedActTitle != null) {
          await sp.setString(
            FocusForegroundPrefs.pendingDoneLinkedActTitle,
            linkedActTitle,
          );
        }

        _endMs = null;
        _isPaused = false;
        _pausedRemainSec = 0;
        await FocusForegroundService.clearAllSessionPrefsStatic(sp);
        await FlutterForegroundTask.stopService();
        FlutterForegroundTask.sendDataToMain(<String, dynamic>{
          'type': 'focus_done',
          'title': title,
        });
        return;
      }

      final timeStr = _formatTimer(remainSec);
      final bar = _formatProgressBar(remainSec, _plannedMin * 60);
      await FlutterForegroundTask.updateService(
        notificationTitle: '⏱ $timeStr · ${ActiveL10n.current.fgDefaultTitle}',
        notificationText: bar.isEmpty ? _title : '$_title\n$bar',
        notificationButtons: _kFocusNotificationButtons,
      );
      FlutterForegroundTask.sendDataToMain(<String, dynamic>{
        'type': 'focus_tick',
        'remainSec': remainSec,
      });
    } finally {
      _busy = false;
    }
  }
}

Future<void> _clearAllSessionPrefsStatic(SharedPreferences sp) async {
  await sp.remove(FocusForegroundPrefs.endMs);
  await sp.remove(FocusForegroundPrefs.title);
  await sp.remove(FocusForegroundPrefs.plannedMin);
  await sp.remove(FocusForegroundPrefs.plannedSec);
  await sp.remove(FocusForegroundPrefs.startedMs);
  await sp.remove(FocusForegroundPrefs.pausedRemainSec);
  await sp.remove(FocusForegroundPrefs.paused);
  await sp.remove(FocusForegroundPrefs.mode);
  await sp.remove(FocusForegroundPrefs.linkedActivityId);
  await sp.remove(FocusForegroundPrefs.linkedActivityTitle);
  await sp.remove(FocusForegroundPrefs.projectName);
}

/// جلسة نشطة: مؤقت يعمل أو موقوفة مؤقتاً أو نهاية مخزّنة.
Future<bool> _hasBlockingSession() async {
  if (FocusForegroundService.isAndroidForegroundSupported &&
      await FlutterForegroundTask.isRunningService) {
    return true;
  }
  final sp = await SharedPreferences.getInstance();
  if (sp.getInt(FocusForegroundPrefs.endMs) != null) return true;
  if (sp.getBool(FocusForegroundPrefs.paused) ?? false) return true;
  if (sp.getInt(FocusForegroundPrefs.pausedRemainSec) != null) return true;
  return false;
}

Future<int?> _pausedRemainSeconds() async {
  final sp = await SharedPreferences.getInstance();
  if (!(sp.getBool(FocusForegroundPrefs.paused) ?? false)) return null;
  final v = sp.getInt(FocusForegroundPrefs.pausedRemainSec);
  return v != null && v > 0 ? v : null;
}

Future<bool> _isPausedAsync() async {
  final sp = await SharedPreferences.getInstance();
  return sp.getBool(FocusForegroundPrefs.paused) ?? false;
}

Future<int?> _remainingSecondsIfAny() async {
  final sp = await SharedPreferences.getInstance();
  if (sp.getBool(FocusForegroundPrefs.paused) ?? false) {
    final r = sp.getInt(FocusForegroundPrefs.pausedRemainSec);
    return r != null && r > 0 ? r : null;
  }
  final end = sp.getInt(FocusForegroundPrefs.endMs);
  if (end == null) return null;
  final sec = ((end - DateTime.now().millisecondsSinceEpoch) / 1000).ceil();
  return sec > 0 ? sec : null;
}

Future<void> _readSessionMeta(
  void Function(String title, int plannedMin, int startedMs) onData,
) async {
  final sp = await SharedPreferences.getInstance();
  final title = sp.getString(FocusForegroundPrefs.title) ??
      ActiveL10n.current.fgDefaultTitle;
  final planned = sp.getInt(FocusForegroundPrefs.plannedMin) ?? 25;
  final started = sp.getInt(FocusForegroundPrefs.startedMs) ??
      DateTime.now().millisecondsSinceEpoch;
  onData(title, planned, started);
}

Future<Map<String, dynamic>?> _readFullSessionMeta() async {
  final sp = await SharedPreferences.getInstance();
  await sp.reload();
  return <String, dynamic>{
    'title': sp.getString(FocusForegroundPrefs.title) ??
        ActiveL10n.current.fgDefaultTitle,
    'plannedMin': sp.getInt(FocusForegroundPrefs.plannedMin) ?? 25,
    'plannedSec': sp.getInt(FocusForegroundPrefs.plannedSec),
    'startedMs': sp.getInt(FocusForegroundPrefs.startedMs) ??
        DateTime.now().millisecondsSinceEpoch,
    'mode': sp.getString(FocusForegroundPrefs.mode),
    'linkedActivityId': sp.getString(FocusForegroundPrefs.linkedActivityId),
    'linkedActivityTitle':
        sp.getString(FocusForegroundPrefs.linkedActivityTitle),
    'projectName': sp.getString(FocusForegroundPrefs.projectName),
  };
}

Future<Map<String, dynamic>?> _consumePendingCompletion() async {
  final sp = await SharedPreferences.getInstance();
  await sp.reload();
  final title = sp.getString(FocusForegroundPrefs.pendingDoneTitle);
  if (title == null) return null;
  final data = <String, dynamic>{
    'title': title,
    'plannedMin': sp.getInt(FocusForegroundPrefs.pendingDonePlannedMin) ?? 25,
    'startedMs': sp.getInt(FocusForegroundPrefs.pendingDoneStartedMs) ??
        DateTime.now().millisecondsSinceEpoch,
    'endedMs': sp.getInt(FocusForegroundPrefs.pendingDoneEndedMs) ??
        DateTime.now().millisecondsSinceEpoch,
    'mode': sp.getString(FocusForegroundPrefs.pendingDoneMode),
    'linkedActivityId':
        sp.getString(FocusForegroundPrefs.pendingDoneLinkedActId),
    'linkedActivityTitle':
        sp.getString(FocusForegroundPrefs.pendingDoneLinkedActTitle),
  };
  await sp.remove(FocusForegroundPrefs.pendingDoneTitle);
  await sp.remove(FocusForegroundPrefs.pendingDonePlannedMin);
  await sp.remove(FocusForegroundPrefs.pendingDoneStartedMs);
  await sp.remove(FocusForegroundPrefs.pendingDoneEndedMs);
  await sp.remove(FocusForegroundPrefs.pendingDoneMode);
  await sp.remove(FocusForegroundPrefs.pendingDoneLinkedActId);
  await sp.remove(FocusForegroundPrefs.pendingDoneLinkedActTitle);
  return data;
}

Future<void> _updateLinkedMeta({
  String? linkedActivityId,
  String? linkedActivityTitle,
  String? projectName,
  bool clearActivity = false,
  bool clearProject = false,
}) async {
  final sp = await SharedPreferences.getInstance();
  if (clearActivity) {
    await sp.remove(FocusForegroundPrefs.linkedActivityId);
    await sp.remove(FocusForegroundPrefs.linkedActivityTitle);
  } else if (linkedActivityId != null && linkedActivityTitle != null) {
    await sp.setString(
      FocusForegroundPrefs.linkedActivityId,
      linkedActivityId,
    );
    await sp.setString(
      FocusForegroundPrefs.linkedActivityTitle,
      linkedActivityTitle,
    );
  }
  if (clearProject) {
    await sp.remove(FocusForegroundPrefs.projectName);
  } else if (projectName != null) {
    await sp.setString(FocusForegroundPrefs.projectName, projectName);
  }
}

Future<void> _clearAllSessionPrefs() async {
  final sp = await SharedPreferences.getInstance();
  await _clearAllSessionPrefsStatic(sp);
}

Future<void> _requestNotificationIfNeeded() async {
  if (!Platform.isAndroid && !Platform.isIOS) return;
  try {
    final p = await FlutterForegroundTask.checkNotificationPermission();
    if (p != NotificationPermission.granted) {
      await FlutterForegroundTask.requestNotificationPermission();
    }
  } catch (e, st) {
    reportError('FocusForegroundService', e, st);
  }
}

Future<void> _cancelCompletely() async {
  await FlutterForegroundTask.stopService();
  final sp = await SharedPreferences.getInstance();
  await _clearAllSessionPrefsStatic(sp);
}

/// حفظ جزئي من التطبيق إذا مرّ ≥ ١٠ دقائق.
Future<bool> _trySavePartialFromApp() async {
  final sp = await SharedPreferences.getInstance();
  final started = sp.getInt(FocusForegroundPrefs.startedMs);
  if (started == null) return false;
  final elapsed = DateTime.now().millisecondsSinceEpoch - started;
  if (elapsed < 600000) return false;
  await FlutterForegroundTask.stopService();
  await _clearAllSessionPrefsStatic(sp);
  return true;
}

Future<void> _stop() async {
  await FlutterForegroundTask.stopService();
  final sp = await SharedPreferences.getInstance();
  await _clearAllSessionPrefsStatic(sp);
}

Future<bool> _startCountdown(
  String title,
  int plannedMinutes, {
  int? plannedSeconds,
  String? mode,
  String? linkedActivityId,
  String? linkedActivityTitle,
  String? projectName,
}) async {
  if (!FocusForegroundService.isAndroidForegroundSupported) return false;
  if (await FlutterForegroundTask.isRunningService) {
    await FlutterForegroundTask.stopService();
  }
  await ensureForegroundTaskPluginInitialized();
  await _requestNotificationIfNeeded();

  final sp = await SharedPreferences.getInstance();
  await _clearAllSessionPrefsStatic(sp);
  final started = DateTime.now();
  final totalSeconds =
      (plannedSeconds ?? (plannedMinutes * 60)).clamp(1, 86400);
  final endMs =
      started.add(Duration(seconds: totalSeconds)).millisecondsSinceEpoch;
  await sp.setInt(FocusForegroundPrefs.endMs, endMs);
  await sp.setString(FocusForegroundPrefs.title, title);
  await sp.setInt(FocusForegroundPrefs.plannedMin, plannedMinutes);
  await sp.setInt(FocusForegroundPrefs.plannedSec, totalSeconds);
  await sp.setInt(
      FocusForegroundPrefs.startedMs, started.millisecondsSinceEpoch);
  if (mode != null) {
    await sp.setString(FocusForegroundPrefs.mode, mode);
  }
  if (linkedActivityId != null) {
    await sp.setString(FocusForegroundPrefs.linkedActivityId, linkedActivityId);
  }
  if (linkedActivityTitle != null) {
    await sp.setString(
      FocusForegroundPrefs.linkedActivityTitle,
      linkedActivityTitle,
    );
  }
  if (projectName != null) {
    await sp.setString(FocusForegroundPrefs.projectName, projectName);
  }
  await sp.remove(FocusForegroundPrefs.pausedRemainSec);
  await sp.setBool(FocusForegroundPrefs.paused, false);

  return FocusForegroundService._startForegroundService();
}

Future<bool> _startForegroundServiceImpl() async {
  final sp = await SharedPreferences.getInstance();
  final title = sp.getString(FocusForegroundPrefs.title) ??
      ActiveL10n.current.fgDefaultTitle;
  if (await FlutterForegroundTask.isRunningService) {
    await FlutterForegroundTask.stopService();
  }
  final result = await FlutterForegroundTask.startService(
    serviceId: _focusServiceId,
    notificationTitle: title,
    notificationText: '…',
    notificationIcon: null,
    notificationButtons: _kFocusNotificationButtons,
    callback: focusCountdownTaskCallback,
  );
  return switch (result) {
    ServiceRequestSuccess() => true,
    ServiceRequestFailure() => false,
  };
}

/// إيقاف مؤقت من التطبيق (نفس منطق الإشعار) — تبقى الخدمة تعمل ويُحدَّث الإشعار.
Future<void> _pauseFromApp({int? remainSec}) async {
  if (!FocusForegroundService.isAndroidForegroundSupported) return;
  final sp = await SharedPreferences.getInstance();
  await sp.reload();
  final end = sp.getInt(FocusForegroundPrefs.endMs);
  final computed = end != null
      ? ((end - DateTime.now().millisecondsSinceEpoch) / 1000).ceil()
      : (remainSec ?? 0);
  final remain = (remainSec != null && remainSec > 0) ? remainSec : computed;
  if (remain > 0) {
    // Write remaining seconds BEFORE setting paused=true to prevent the
    // background isolate from observing paused=true with pausedRemainSec=0.
    await sp.setInt(FocusForegroundPrefs.pausedRemainSec, remain);
    await sp.setBool(FocusForegroundPrefs.paused, true);
    await sp.remove(FocusForegroundPrefs.endMs);
  }
  await ensureForegroundTaskPluginInitialized();
  await FocusForegroundService._updateNotificationForPausedFromMain();
}

Future<bool> _resumePaused({int? remainSec}) async {
  if (!FocusForegroundService.isAndroidForegroundSupported) return false;
  final sp = await SharedPreferences.getInstance();
  await sp.reload();
  final stored = sp.getInt(FocusForegroundPrefs.pausedRemainSec);
  final sec = (remainSec != null && remainSec > 0) ? remainSec : stored;
  if (sec == null || sec <= 0) return false;
  // Write endMs BEFORE clearing paused=false so the background isolate always
  // observes a valid end timestamp.
  final endMs =
      DateTime.now().add(Duration(seconds: sec)).millisecondsSinceEpoch;
  await sp.setInt(FocusForegroundPrefs.endMs, endMs);
  await sp.setBool(FocusForegroundPrefs.paused, false);
  await sp.remove(FocusForegroundPrefs.pausedRemainSec);
  await ensureForegroundTaskPluginInitialized();
  await _requestNotificationIfNeeded();
  if (await FlutterForegroundTask.isRunningService) {
    await FocusForegroundService._updateNotificationForRunningFromMain(sec);
    return true;
  }
  return FocusForegroundService._startForegroundService();
}

Future<void> _updatePausedNotificationFromMain() async {
  if (!await FlutterForegroundTask.isRunningService) return;
  final sp = await SharedPreferences.getInstance();
  final title = sp.getString(FocusForegroundPrefs.title) ??
      ActiveL10n.current.fgDefaultTitle;
  final rem = sp.getInt(FocusForegroundPrefs.pausedRemainSec) ?? 0;
  final plannedMin = sp.getInt(FocusForegroundPrefs.plannedMin) ?? 25;
  if (rem <= 0) return;
  final timeStr = _formatTimer(rem);
  final bar = _formatProgressBar(rem, plannedMin * 60);
  await FlutterForegroundTask.updateService(
    notificationTitle: '⏸ $timeStr · ${ActiveL10n.current.fgPausedText}',
    notificationText: bar.isEmpty ? title : '$title\n$bar',
    notificationButtons: _kFocusPausedNotificationButtons,
  );
}

Future<void> _updateRunningNotificationFromMain(int remainSec) async {
  if (!await FlutterForegroundTask.isRunningService) return;
  final sp = await SharedPreferences.getInstance();
  final title = sp.getString(FocusForegroundPrefs.title) ??
      ActiveL10n.current.fgDefaultTitle;
  final plannedMin = sp.getInt(FocusForegroundPrefs.plannedMin) ?? 25;
  final timeStr = _formatTimer(remainSec);
  final bar = _formatProgressBar(remainSec, plannedMin * 60);
  await FlutterForegroundTask.updateService(
    notificationTitle: '⏱ $timeStr · ${ActiveL10n.current.fgDefaultTitle}',
    notificationText: bar.isEmpty ? title : '$title\n$bar',
    notificationButtons: _kFocusNotificationButtons,
  );
}
