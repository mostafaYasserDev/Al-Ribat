import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/data/prayer_check_in_store.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/domain/notification_preferences.dart';
import 'notification_sound_platform.dart';

/// Top-level background entry point for Android/iOS notification action taps
/// when `showsUserInterface` is `false`.
@pragma('vm:entry-point')
Future<void> ribatNotificationBackgroundCallback(
  NotificationResponse response,
) async {
  WidgetsFlutterBinding.ensureInitialized();
  final actionId = response.actionId;
  final payload = response.payload ?? '';
  if (actionId == null || payload.isEmpty) return;

  final plugin = FlutterLocalNotificationsPlugin();
  const android = AndroidInitializationSettings('@mipmap/ic_launcher');
  const darwin = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  );
  await plugin.initialize(
    const InitializationSettings(android: android, iOS: darwin, macOS: darwin),
  );

  if (actionId == NotificationActions.prayerDone &&
      payload.startsWith('prayer|')) {
    final parts = payload.split('|');
    if (parts.length >= 4) {
      final phaseName = parts[1];
      final dayKey = parts[2];
      final followUpId = int.tryParse(parts[3]);
      await PrayerCheckInStore.recordBackgroundCheckIn(phaseName, dayKey);
      if (followUpId != null) {
        await plugin.cancel(followUpId);
      }
    }
    return;
  }

  if ((actionId == NotificationActions.prayerSnooze15 &&
          payload.startsWith('prayer|')) ||
      (actionId == NotificationActions.taskSnooze30 &&
          payload.startsWith('task|'))) {
    try {
      tz_data.initializeTimeZones();
    } catch (_) {}
    final isPrayer = actionId == NotificationActions.prayerSnooze15;
    final minutes = isPrayer ? 15 : 30;
    final parts = payload.split('|');
    final key = parts.length >= 2 ? parts[1] : payload;
    final snoozeId = isPrayer
        ? 970 + (PrayerPhase.fromName(key)?.index ?? 0)
        : 9800 + (key.hashCode.abs() % 100);
    final when = tz.TZDateTime.now(tz.local).add(Duration(minutes: minutes));
    final channelId = isPrayer
        ? buildNotificationChannelId(
            NotificationCategory.prayer,
            NotificationSoundOption.calm,
          )
        : buildNotificationChannelId(
            NotificationCategory.task,
            NotificationSoundOption.calm,
          );
    final l10n = ActiveL10n.current;
    final title = isPrayer
        ? _prayerFollowUpTitle(
            PrayerPhase.fromName(key) ?? PrayerPhase.fajr,
            when,
          )
        : l10n.notifTasksSectionHeader;
    final body =
        isPrayer ? l10n.notifPrayerCheckBody : l10n.notifTaskBodyDefault;
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        isPrayer ? l10n.notifPrePrayerChannel : l10n.notifTasksSectionHeader,
        importance: Importance.high,
        priority: Priority.high,
        actions: isPrayer
            ? [
                AndroidNotificationAction(
                  NotificationActions.prayerDone,
                  l10n.notifActionPrayed,
                  showsUserInterface: false,
                  cancelNotification: true,
                ),
                AndroidNotificationAction(
                  NotificationActions.prayerSnooze15,
                  l10n.notifActionSnooze15,
                  showsUserInterface: false,
                  cancelNotification: true,
                ),
              ]
            : [
                AndroidNotificationAction(
                  NotificationActions.taskSnooze30,
                  l10n.notifActionSnooze30,
                  showsUserInterface: false,
                  cancelNotification: true,
                ),
              ],
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
    await plugin.zonedSchedule(
      snoozeId,
      title,
      body,
      when,
      details,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}

/// Stable action identifiers attached to interactive notification buttons.
abstract final class NotificationActions {
  static const prayerDone = 'prayer_done';
  static const prayerSnooze15 = 'prayer_snooze_15';
  static const taskDone = 'task_done';
  static const taskSnooze30 = 'task_snooze_30';
  static const focusStartBreak = 'focus_start_break';
  static const focusOpenReflection = 'focus_open_reflection';
  static const summaryOpenHome = 'summary_open_home';
  static const summaryOpenReflection = 'summary_open_reflection';
}

/// Emitted when a user taps a notification or action button in the foreground.
class NotificationTapEvent {
  const NotificationTapEvent({this.actionId, this.payload});
  final String? actionId;
  final String? payload;
}

class NotificationService {
  static const int focusCompleteNotificationId = 971002;
  static const int morningSummaryNotificationId = 972001;
  static const int eveningSummaryNotificationId = 972002;
  static const int testNotificationId = 972099;
  static const int _proactiveAiNotificationId = 99001;
  static const int _modelDownloadNotificationId = 99002;
  static const String _modelDownloadChannelId = 'ai_model_download_v1';

  /// Global broadcast stream for notification action taps handled in the UI.
  static final StreamController<NotificationTapEvent> actionStreamController =
      StreamController<NotificationTapEvent>.broadcast();

  NotificationService() {
    _ready = _initializeNotifications(this);
  }

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  late final Future<void> _ready;
  Future<void> _prayerScheduleQueue = Future<void>.value();
  Future<void> _activityScheduleQueue = Future<void>.value();
  AppSettings? _lastSettings;
  List<PrayerTime> _lastPrayerWindowRefs = const [];

  /// Desktop previews silently skip OS notification scheduling.
  static bool get _notificationsSupported =>
      Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

  Future<void> ensureNotificationPermission() =>
      _ensureNotificationPermission(this);

  Future<void> cancelFollowUpForPrayer(int slotIndex) async {
    if (!_notificationsSupported) return;
    await _ready;
    await _plugin.cancel(100 + slotIndex);
  }

  /// Syncs dynamic sound-based Android notification channels for all categories.
  Future<void> syncChannels(AppSettings settings) async {
    _lastSettings = settings;
    if (!_notificationsSupported || !Platform.isAndroid) return;
    await _ready;
    await _syncChannelsInternal(settings);
  }

  /// Internal channel sync helper safe to call during [_initializeNotifications]
  /// without awaiting [_ready] (prevents self-deadlock on Android).
  Future<void> _syncChannelsInternal(AppSettings settings) async {
    _lastSettings = settings;
    if (!_notificationsSupported || !Platform.isAndroid) return;
    final l10n = ActiveL10n.current;

    await NotificationSoundPlatform.ensureSoundChannel(
      channelId: buildNotificationChannelId(
        NotificationCategory.prayer,
        settings.prayerSound,
        customVersion: settings.customPrayerSound?.channelVersion ?? 1,
      ),
      channelName: l10n.notifPrePrayerChannel,
      option: settings.prayerSound,
      customUri: settings.customPrayerSound?.uri,
      importance: 4, // HIGH
    );
    await NotificationSoundPlatform.ensureSoundChannel(
      channelId: buildNotificationChannelId(
        NotificationCategory.focus,
        settings.focusSound,
        customVersion: settings.customFocusSound?.channelVersion ?? 1,
      ),
      channelName: l10n.notifFocusEndedChannel,
      option: settings.focusSound,
      customUri: settings.customFocusSound?.uri,
      importance: 4, // HIGH
    );
    await NotificationSoundPlatform.ensureSoundChannel(
      channelId: buildNotificationChannelId(
        NotificationCategory.task,
        settings.taskSound,
        customVersion: settings.customTaskSound?.channelVersion ?? 1,
      ),
      channelName: l10n.notifActsChannel,
      option: settings.taskSound,
      customUri: settings.customTaskSound?.uri,
      importance: 3, // DEFAULT/HIGH without jarring max popup
    );
    await NotificationSoundPlatform.ensureSoundChannel(
      channelId: buildNotificationChannelId(
        NotificationCategory.summary,
        NotificationSoundOption.breeze,
      ),
      channelName: l10n.notifSummaryChannelName,
      option: NotificationSoundOption.breeze,
      importance: 3,
    );
  }

  Future<void> schedulePrayerNotifications(
    List<PrayerTime> prayers,
    AppSettings settings, {
    PrayerTime? tomorrowFajr,
    List<PrayerTime>? additionalPrayers,
  }) {
    _lastSettings = settings;
    _lastPrayerWindowRefs = [
      ...prayers,
      if (tomorrowFajr != null) tomorrowFajr,
    ];
    final next = _prayerScheduleQueue.then(
      (_) => _schedulePrayerNotifications(
        this,
        prayers,
        settings,
        tomorrowFajr: tomorrowFajr,
        additionalPrayers: additionalPrayers,
      ),
    );
    _prayerScheduleQueue = next.catchError((_) {});
    return next;
  }

  Future<void> scheduleActivityNotifications(
    List<ActivityItem> activities,
    AppSettings settings,
  ) {
    _lastSettings = settings;
    final next = _activityScheduleQueue.then(
      (_) => _scheduleActivityNotifications(this, activities, settings),
    );
    _activityScheduleQueue = next.catchError((_) {});
    return next;
  }

  Future<void> scheduleDailySummaries({
    required List<PrayerTime> todayPrayers,
    required AppSettings settings,
    required int pendingTasksCount,
    required int completedTasksToday,
    required int focusMinutesToday,
    PrayerTime? tomorrowFajr,
  }) =>
      _scheduleDailySummaries(
        this,
        todayPrayers: todayPrayers,
        settings: settings,
        pendingTasksCount: pendingTasksCount,
        completedTasksToday: completedTasksToday,
        focusMinutesToday: focusMinutesToday,
        tomorrowFajr: tomorrowFajr,
      );

  Future<void> showFocusSessionComplete({
    required String sessionTitle,
    required String body,
    int? plannedMinutes,
  }) =>
      _showFocusSessionComplete(
        this,
        sessionTitle: sessionTitle,
        body: body,
        plannedMinutes: plannedMinutes,
      );

  /// Fires an immediate preview prayer notification so users can hear their
  /// selected tone and try the interactive check-in buttons on the spot.
  Future<void> sendTestPrayerNotification(AppSettings settings) async {
    _lastSettings = settings;
    if (!_notificationsSupported) return;
    await _ready;
    await syncChannels(settings);
    final l10n = ActiveL10n.current;
    const phase = PrayerPhase.dhuhr;
    final localizedPhase = _localizedPrayerName(phase);
    final channelId = buildNotificationChannelId(
      NotificationCategory.prayer,
      settings.prayerSound,
      customVersion: settings.customPrayerSound?.channelVersion ?? 1,
    );
    final todayKey = PrayerCheckInStore.dateKey(DateTime.now());

    await _plugin.show(
      testNotificationId,
      l10n.notifPrayerEntryTitle1(localizedPhase),
      l10n.notifPrayerEntryBody,
      _prayerDetails(
        channelId: channelId,
        channelName: l10n.notifPrePrayerChannel,
        sound: settings.prayerSound,
        withActions: true,
      ),
      payload: 'prayer|${phase.name}|$todayKey|999',
    );
  }

  Future<void> showModelDownloadProgress({
    required String modelName,
    required int receivedBytes,
    required int totalBytes,
    required double bytesPerSecond,
  }) async {
    if (!_notificationsSupported) return;
    await _ready;
    final pct = totalBytes > 0
        ? ((receivedBytes / totalBytes) * 100).round().clamp(0, 100)
        : 0;
    final recMb = (receivedBytes / (1024 * 1024)).toStringAsFixed(1);
    final totMb = (totalBytes / (1024 * 1024)).toStringAsFixed(0);
    final speedMb = (bytesPerSecond / (1024 * 1024)).toStringAsFixed(1);

    await _plugin.show(
      _modelDownloadNotificationId,
      ActiveL10n.current.notifAiDlTitle(modelName, pct),
      ActiveL10n.current.notifAiDlBody(recMb, totMb, speedMb),
      NotificationDetails(
        android: AndroidNotificationDetails(
          _modelDownloadChannelId,
          ActiveL10n.current.notifAiDlChannel,
          channelDescription: ActiveL10n.current.notifAiDlChannelDesc,
          importance: Importance.low,
          priority: Priority.low,
          onlyAlertOnce: true,
          ongoing: true,
          showProgress: true,
          maxProgress: 100,
          progress: pct,
          indeterminate: totalBytes <= 0,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: false,
          presentBadge: false,
          presentSound: false,
        ),
      ),
    );
  }

  Future<void> showModelDownloadPaused({
    required String modelName,
    required int receivedBytes,
    required int totalBytes,
  }) async {
    if (!_notificationsSupported) return;
    await _ready;
    final pct = totalBytes > 0
        ? ((receivedBytes / totalBytes) * 100).round().clamp(0, 100)
        : 0;
    final recMb = (receivedBytes / (1024 * 1024)).toStringAsFixed(1);
    await _plugin.show(
      _modelDownloadNotificationId,
      ActiveL10n.current.notifAiDlPausedTitle(modelName, pct),
      ActiveL10n.current.notifAiDlPausedBody(recMb),
      NotificationDetails(
        android: AndroidNotificationDetails(
          _modelDownloadChannelId,
          ActiveL10n.current.notifAiDlChannel,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          onlyAlertOnce: true,
        ),
        iOS: const DarwinNotificationDetails(presentAlert: true),
      ),
    );
  }

  Future<void> showModelDownloadComplete({required String modelName}) async {
    if (!_notificationsSupported) return;
    await _ready;
    await _plugin.show(
      _modelDownloadNotificationId,
      ActiveL10n.current.notifAiDlDoneTitle(modelName),
      ActiveL10n.current.notifAiDlDoneBody,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _modelDownloadChannelId,
          ActiveL10n.current.notifAiDlChannel,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentSound: true,
        ),
      ),
    );
  }

  Future<void> cancelModelDownloadNotification() async {
    if (!_notificationsSupported) return;
    await _ready;
    await _plugin.cancel(_modelDownloadNotificationId);
  }

  Future<void> scheduleProactiveAiReminder({
    required String title,
    required String body,
  }) async {
    if (!_notificationsSupported) return;
    await _ready;
    final scheduled = tz.TZDateTime.now(tz.local).add(const Duration(hours: 3));
    await _plugin.zonedSchedule(
      _proactiveAiNotificationId,
      title,
      body,
      scheduled,
      NotificationDetails(
        android: AndroidNotificationDetails(
          'ai_proactive_channel',
          ActiveL10n.current.notifAiAlertsChannel,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> cancelProactiveAiReminder() async {
    if (!_notificationsSupported) return;
    await _ready;
    await _plugin.cancel(_proactiveAiNotificationId);
  }
}

String _localizedPrayerName(PrayerPhase phase) {
  final l10n = ActiveL10n.current;
  return switch (phase) {
    PrayerPhase.fajr => l10n.prayerFajr,
    PrayerPhase.dhuhr => l10n.prayerDhuhr,
    PrayerPhase.asr => l10n.prayerAsr,
    PrayerPhase.maghrib => l10n.prayerMaghrib,
    PrayerPhase.isha => l10n.prayerIsha,
  };
}

String _prayerEntryTitle(PrayerPhase phase, DateTime date) {
  final l10n = ActiveL10n.current;
  final name = _localizedPrayerName(phase);
  final variant = dailyCopyVariantIndex(
    date: date,
    slotSeed: phase.index,
    variantCount: 3,
  );
  return switch (variant) {
    0 => l10n.notifPrayerEntryTitle1(name),
    1 => l10n.notifPrayerEntryTitle2(name),
    _ => l10n.notifPrayerEntryTitle3(name),
  };
}

String _prayerFollowUpTitle(PrayerPhase phase, DateTime date) {
  final l10n = ActiveL10n.current;
  final name = _localizedPrayerName(phase);
  final variant = dailyCopyVariantIndex(
    date: date,
    slotSeed: phase.index + 5,
    variantCount: 2,
  );
  return variant == 0
      ? l10n.notifPrayerCheckTitle1(name)
      : l10n.notifPrayerCheckTitle2(name);
}

AndroidNotificationSound? _androidSoundFor(NotificationSoundOption option) {
  final raw = option.rawResourceName;
  if (raw == null) return null;
  return RawResourceAndroidNotificationSound(raw);
}

NotificationDetails _prayerDetails({
  required String channelId,
  required String channelName,
  required NotificationSoundOption sound,
  required bool withActions,
}) {
  final l10n = ActiveL10n.current;
  final playSound = sound != NotificationSoundOption.silent;
  return NotificationDetails(
    android: AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.high,
      priority: Priority.high,
      playSound: playSound,
      sound: sound == NotificationSoundOption.custom
          ? null
          : _androidSoundFor(sound),
      enableVibration: true,
      category: AndroidNotificationCategory.reminder,
      actions: withActions
          ? <AndroidNotificationAction>[
              AndroidNotificationAction(
                NotificationActions.prayerDone,
                l10n.notifActionPrayed,
                showsUserInterface: false,
                cancelNotification: true,
              ),
              AndroidNotificationAction(
                NotificationActions.prayerSnooze15,
                l10n.notifActionSnooze15,
                showsUserInterface: false,
                cancelNotification: true,
              ),
            ]
          : null,
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: playSound,
    ),
  );
}

Future<void> _initializeNotifications(NotificationService service) async {
  if (!NotificationService._notificationsSupported) return;
  const android = AndroidInitializationSettings('@mipmap/ic_launcher');
  const darwin = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  );
  const settings = InitializationSettings(
    android: android,
    iOS: darwin,
    macOS: darwin,
  );
  await service._plugin.initialize(
    settings,
    onDidReceiveNotificationResponse: (response) async {
      await _handleForegroundNotificationResponse(service, response);
    },
    onDidReceiveBackgroundNotificationResponse:
        ribatNotificationBackgroundCallback,
  );

  if (Platform.isAndroid) {
    try {
      const defaults = AppSettings.defaults;
      await service._syncChannelsInternal(defaults);
    } catch (e, st) {
      reportError('NotificationService.initChannels', e, st);
    }
  }
}

Future<void> _handleForegroundNotificationResponse(
  NotificationService service,
  NotificationResponse response,
) async {
  final actionId = response.actionId;
  final payload = response.payload ?? '';

  if (actionId == NotificationActions.prayerDone &&
      payload.startsWith('prayer|')) {
    final parts = payload.split('|');
    if (parts.length >= 4) {
      final phase = PrayerPhase.fromName(parts[1]);
      final day = DateTime.tryParse(parts[2]) ?? DateTime.now();
      final followUpId = int.tryParse(parts[3]);
      if (phase != null) {
        await PrayerCheckInStore.markPrayed(phase, day);
      }
      if (followUpId != null) {
        await service._plugin.cancel(followUpId);
      }
    }
  } else if (actionId == NotificationActions.prayerSnooze15 &&
      payload.startsWith('prayer|')) {
    final parts = payload.split('|');
    if (parts.length >= 4) {
      final phase = PrayerPhase.fromName(parts[1]);
      if (phase != null) {
        final settings = service._lastSettings ?? AppSettings.defaults;
        final channelId = buildNotificationChannelId(
          NotificationCategory.prayer,
          settings.prayerSound,
          customVersion: settings.customPrayerSound?.channelVersion ?? 1,
        );
        final when = tz.TZDateTime.now(tz.local).add(
          const Duration(minutes: 15),
        );
        await _zonedScheduleWithFallback(
          service: service,
          id: 970 + phase.index,
          title: _prayerFollowUpTitle(phase, when),
          body: ActiveL10n.current.notifPrayerCheckBody,
          when: when,
          details: _prayerDetails(
            channelId: channelId,
            channelName: ActiveL10n.current.notifPrePrayerChannel,
            sound: settings.prayerSound,
            withActions: true,
          ),
          payload: payload,
        );
      }
    }
  } else if (actionId == NotificationActions.taskSnooze30 &&
      payload.startsWith('task|')) {
    final taskId = payload.substring('task|'.length);
    if (taskId.isNotEmpty) {
      final settings = service._lastSettings ?? AppSettings.defaults;
      final channelId = buildNotificationChannelId(
        NotificationCategory.task,
        settings.taskSound,
        customVersion: settings.customTaskSound?.channelVersion ?? 1,
      );
      final when = tz.TZDateTime.now(tz.local).add(
        const Duration(minutes: 30),
      );
      final l10n = ActiveL10n.current;
      final snoozeId = 9800 + (taskId.hashCode.abs() % 100);
      await _zonedScheduleWithFallback(
        service: service,
        id: snoozeId,
        title: l10n.notifTasksSectionHeader,
        body: l10n.notifTaskBodyDefault,
        when: when,
        details: NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            l10n.notifTasksSectionHeader,
            importance: Importance.high,
            priority: Priority.high,
            actions: [
              AndroidNotificationAction(
                NotificationActions.taskSnooze30,
                l10n.notifActionSnooze30,
                showsUserInterface: false,
                cancelNotification: true,
              ),
            ],
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: payload,
      );
    }
  }

  NotificationService.actionStreamController.add(
    NotificationTapEvent(actionId: actionId, payload: payload),
  );
}

Future<AndroidScheduleMode> _resolveAndroidScheduleMode(
  NotificationService service,
) async {
  if (!Platform.isAndroid) {
    return AndroidScheduleMode.exactAllowWhileIdle;
  }
  try {
    final status = await Permission.scheduleExactAlarm.status;
    if (status.isGranted) {
      return AndroidScheduleMode.exactAllowWhileIdle;
    }
  } catch (e, st) {
    reportError('NotificationService.resolveExactAlarmMode', e, st);
  }
  return AndroidScheduleMode.inexactAllowWhileIdle;
}

Future<void> _ensureNotificationPermission(NotificationService service) async {
  if (!NotificationService._notificationsSupported) return;
  if (Platform.isAndroid) {
    try {
      await Permission.notification.status;
    } catch (e, st) {
      reportError('NotificationService.permissionNotification', e, st);
    }
  }
}

Future<void> _cancelPendingWhere(
  NotificationService service,
  bool Function(int id) test,
) async {
  await service._ready;
  final pending = await service._plugin.pendingNotificationRequests();
  for (final request in pending) {
    if (test(request.id)) {
      await service._plugin.cancel(request.id);
    }
  }
}

tz.TZDateTime _nextDartWeekdayOccurrence(
  int hour,
  int minute,
  int dartWeekday,
) {
  final now = tz.TZDateTime.now(tz.local);
  for (var add = 0; add < 14; add++) {
    final cal = DateTime(now.year, now.month, now.day + add);
    final t = tz.TZDateTime(
      tz.local,
      cal.year,
      cal.month,
      cal.day,
      hour,
      minute,
    );
    if (t.weekday == dartWeekday && t.isAfter(now)) {
      return t;
    }
  }
  return tz.TZDateTime(
    tz.local,
    now.year,
    now.month,
    now.day + 1,
    hour,
    minute,
  );
}

Future<void> _zonedScheduleWithFallback({
  required NotificationService service,
  required int id,
  required String title,
  required String body,
  required tz.TZDateTime when,
  required NotificationDetails details,
  DateTimeComponents? matchDateTimeComponents,
  String? payload,
}) async {
  final primary = await _resolveAndroidScheduleMode(service);
  final modes = <AndroidScheduleMode>[
    primary,
    if (primary != AndroidScheduleMode.inexactAllowWhileIdle)
      AndroidScheduleMode.inexactAllowWhileIdle,
  ];
  Object? lastError;
  for (final mode in modes) {
    try {
      await service._plugin.zonedSchedule(
        id,
        title,
        body,
        when,
        details,
        payload: payload,
        androidScheduleMode: mode,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: matchDateTimeComponents,
      );
      return;
    } catch (e, st) {
      reportError('NotificationService', e, st);
      lastError = e;
    }
  }
  throw lastError ?? StateError('zonedSchedule failed for id=$id');
}

DateTime _shiftOutOfPrayerWindow(
  DateTime candidate,
  List<PrayerTime> prayers,
  AppSettings settings,
) {
  if (!settings.muteTasksDuringPrayerWindow || prayers.isEmpty) {
    return candidate;
  }
  final windowMin = settings.prayerSlotDurationMinutes.clamp(10, 45);
  for (final p in prayers) {
    final start = p.time;
    final end = p.time.add(Duration(minutes: windowMin));
    if (!candidate.isBefore(start) && candidate.isBefore(end)) {
      return end.add(const Duration(minutes: 2));
    }
  }
  return candidate;
}

Future<void> _schedulePrayerNotifications(
  NotificationService service,
  List<PrayerTime> prayers,
  AppSettings settings, {
  PrayerTime? tomorrowFajr,
  List<PrayerTime>? additionalPrayers,
}) async {
  if (!NotificationService._notificationsSupported) return;
  await service._ready;
  if (!settings.notificationsEnabled) {
    await _cancelPendingWhere(service, (id) => id >= 1 && id < 400);
    return;
  }
  await _ensureNotificationPermission(service);
  await service.syncChannels(settings);

  await _cancelPendingWhere(service, (id) => id >= 1 && id < 400);

  final combinedPrayers = <PrayerTime>[
    ...prayers,
    if (tomorrowFajr != null) tomorrowFajr,
    ...?additionalPrayers,
  ];

  final seen = <String>{};
  final uniquePrayers = <PrayerTime>[];
  for (final p in combinedPrayers) {
    final key = '${p.phase.name}_${p.time.year}_${p.time.month}_${p.time.day}';
    if (seen.add(key)) {
      uniquePrayers.add(p);
    }
  }

  final channelId = buildNotificationChannelId(
    NotificationCategory.prayer,
    settings.prayerSound,
    customVersion: settings.customPrayerSound?.channelVersion ?? 1,
  );
  final l10n = ActiveL10n.current;
  final now = DateTime.now();

  for (var i = 0; i < uniquePrayers.length && i < 99; i++) {
    final p = uniquePrayers[i];
    final dayKey = PrayerCheckInStore.dateKey(p.time);
    final followUpId = 100 + i;
    final payload = 'prayer|${p.phase.name}|$dayKey|$followUpId';
    final alreadyPrayed = PrayerCheckInStore.isPrayedOn(p.timePhase, p.time);

    final preTime = p.time.subtract(
      Duration(minutes: settings.focusLeadMinutes),
    );
    final afterTime = p.time.add(
      Duration(minutes: settings.prayerSlotDurationMinutes),
    );

    // 1. Pre-prayer preparation reminder (IDs 1..99)
    if (settings.focusModeEnabled && preTime.isAfter(now)) {
      try {
        await _zonedScheduleWithFallback(
          service: service,
          id: i + 1,
          title: l10n.notifPrePrayerTitle(_localizedPrayerName(p.phase)),
          body: l10n.notifPrePrayerQuietBody,
          when: tz.TZDateTime.from(preTime, tz.local),
          details: _prayerDetails(
            channelId: channelId,
            channelName: l10n.notifPrePrayerChannel,
            sound: settings.prayerSound,
            withActions: false,
          ),
          payload: payload,
        );
      } catch (e, st) {
        reportError('NotificationService.prePrayer', e, st);
      }
    }

    // 2. Actual prayer entry alert with [صليت ✓] / [بعد 15 د] (IDs 300..399)
    if (settings.prayerEntryNotifEnabled && p.time.isAfter(now)) {
      try {
        await _zonedScheduleWithFallback(
          service: service,
          id: 300 + i,
          title: _prayerEntryTitle(p.phase, p.time),
          body: l10n.notifPrayerEntryBody,
          when: tz.TZDateTime.from(p.time, tz.local),
          details: _prayerDetails(
            channelId: channelId,
            channelName: l10n.notifPrePrayerChannel,
            sound: settings.prayerSound,
            withActions: true,
          ),
          payload: payload,
        );
      } catch (e, st) {
        reportError('NotificationService.prayerEntry', e, st);
      }
    }

    // 3. Single gentle "Did you pray?" follow-up (IDs 100..199)
    // Auto-skipped if already marked prayed, and cancelled immediately when tapped.
    if (settings.phasePromptsEnabled &&
        !alreadyPrayed &&
        afterTime.isAfter(now)) {
      try {
        await _zonedScheduleWithFallback(
          service: service,
          id: followUpId,
          title: _prayerFollowUpTitle(p.phase, p.time),
          body: l10n.notifPrayerCheckBody,
          when: tz.TZDateTime.from(afterTime, tz.local),
          details: _prayerDetails(
            channelId: channelId,
            channelName: l10n.notifPostPrayerChannel,
            sound: settings.prayerSound,
            withActions: true,
          ),
          payload: payload,
        );
      } catch (e, st) {
        reportError('NotificationService.prayerFollowUp', e, st);
      }
    }
  }
}

extension on PrayerTime {
  PrayerPhase get timePhase => phase;
}

Future<void> _scheduleDailySummaries(
  NotificationService service, {
  required List<PrayerTime> todayPrayers,
  required AppSettings settings,
  required int pendingTasksCount,
  required int completedTasksToday,
  required int focusMinutesToday,
  PrayerTime? tomorrowFajr,
}) async {
  if (!NotificationService._notificationsSupported) return;
  await service._ready;
  await service._plugin
      .cancel(NotificationService.morningSummaryNotificationId);
  await service._plugin
      .cancel(NotificationService.eveningSummaryNotificationId);
  if (!settings.notificationsEnabled) return;

  final l10n = ActiveL10n.current;
  final now = DateTime.now();
  final summaryChannelId = buildNotificationChannelId(
    NotificationCategory.summary,
    NotificationSoundOption.breeze,
  );
  final detailsMorning = NotificationDetails(
    android: AndroidNotificationDetails(
      summaryChannelId,
      l10n.notifSummaryChannelName,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      sound: const RawResourceAndroidNotificationSound('ribat_breeze'),
      actions: <AndroidNotificationAction>[
        AndroidNotificationAction(
          NotificationActions.summaryOpenHome,
          l10n.notifActionStartDay,
          showsUserInterface: true,
          cancelNotification: true,
        ),
      ],
    ),
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: false,
      presentSound: true,
    ),
  );
  final detailsEvening = NotificationDetails(
    android: AndroidNotificationDetails(
      summaryChannelId,
      l10n.notifSummaryChannelName,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      sound: const RawResourceAndroidNotificationSound('ribat_breeze'),
      actions: <AndroidNotificationAction>[
        AndroidNotificationAction(
          NotificationActions.summaryOpenReflection,
          l10n.notifActionWriteReflection,
          showsUserInterface: true,
          cancelNotification: true,
        ),
      ],
    ),
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: false,
      presentSound: true,
    ),
  );

  // Morning Briefing
  if (settings.morningSummaryEnabled) {
    DateTime? morningWhen;
    if (settings.morningSummaryMode == SummaryTimingMode.afterPrayer) {
      final fajr =
          todayPrayers.where((p) => p.phase == PrayerPhase.fajr).firstOrNull;
      final candidate = fajr?.time.add(
        Duration(minutes: settings.morningSummaryOffsetMinutes),
      );
      if (candidate != null && candidate.isAfter(now)) {
        morningWhen = candidate;
      } else if (tomorrowFajr != null) {
        morningWhen = tomorrowFajr.time.add(
          Duration(minutes: settings.morningSummaryOffsetMinutes),
        );
      }
    } else {
      var candidate = DateTime(
        now.year,
        now.month,
        now.day,
        settings.morningSummaryHour,
        settings.morningSummaryMinute,
      );
      if (!candidate.isAfter(now)) {
        candidate = DateTime(
          now.year,
          now.month,
          now.day + 1,
          settings.morningSummaryHour,
          settings.morningSummaryMinute,
        );
      }
      morningWhen = candidate;
    }

    if (morningWhen != null && morningWhen.isAfter(now)) {
      final nextPrayer =
          todayPrayers.where((p) => p.time.isAfter(morningWhen!)).firstOrNull ??
              tomorrowFajr;
      final nextLabel = nextPrayer != null
          ? '${_localizedPrayerName(nextPrayer.phase)} (${DateFormat.jm().format(nextPrayer.time)})'
          : l10n.prayerFajr;
      try {
        await _zonedScheduleWithFallback(
          service: service,
          id: NotificationService.morningSummaryNotificationId,
          title: l10n.notifMorningTitle,
          body: l10n.notifMorningBody(pendingTasksCount, nextLabel),
          when: tz.TZDateTime.from(morningWhen, tz.local),
          details: detailsMorning,
          matchDateTimeComponents:
              settings.morningSummaryMode == SummaryTimingMode.fixedTime
                  ? DateTimeComponents.time
                  : null,
          payload: 'summary|morning',
        );
      } catch (e, st) {
        reportError('NotificationService.morningSummary', e, st);
      }
    }
  }

  // Evening Review
  if (settings.eveningSummaryEnabled) {
    DateTime? eveningWhen;
    if (settings.eveningSummaryMode == SummaryTimingMode.afterPrayer) {
      final isha =
          todayPrayers.where((p) => p.phase == PrayerPhase.isha).firstOrNull;
      final candidate = isha?.time.add(
        Duration(minutes: settings.eveningSummaryOffsetMinutes),
      );
      if (candidate != null && candidate.isAfter(now)) {
        eveningWhen = candidate;
      }
    } else {
      var candidate = DateTime(
        now.year,
        now.month,
        now.day,
        settings.eveningSummaryHour,
        settings.eveningSummaryMinute,
      );
      if (!candidate.isAfter(now)) {
        candidate = DateTime(
          now.year,
          now.month,
          now.day + 1,
          settings.eveningSummaryHour,
          settings.eveningSummaryMinute,
        );
      }
      eveningWhen = candidate;
    }

    if (eveningWhen != null && eveningWhen.isAfter(now)) {
      final prayedCount = PrayerCheckInStore.prayedCountOn(now);
      try {
        await _zonedScheduleWithFallback(
          service: service,
          id: NotificationService.eveningSummaryNotificationId,
          title: l10n.notifEveningTitle,
          body: l10n.notifEveningBody(
            prayedCount,
            completedTasksToday,
            focusMinutesToday,
          ),
          when: tz.TZDateTime.from(eveningWhen, tz.local),
          details: detailsEvening,
          matchDateTimeComponents:
              settings.eveningSummaryMode == SummaryTimingMode.fixedTime
                  ? DateTimeComponents.time
                  : null,
          payload: 'summary|evening',
        );
      } catch (e, st) {
        reportError('NotificationService.eveningSummary', e, st);
      }
    }
  }
}

Future<void> _scheduleActivityNotifications(
  NotificationService service,
  List<ActivityItem> activities,
  AppSettings settings,
) async {
  if (!NotificationService._notificationsSupported) return;
  await service._ready;
  await _cancelPendingWhere(service, (id) => id >= 2000 && id < 9900);

  if (!settings.notificationsEnabled || !settings.taskRemindersEnabled) {
    return;
  }
  await _ensureNotificationPermission(service);

  var nid = 2000;
  final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final l10n = ActiveL10n.current;
  final taskChannelId = buildNotificationChannelId(
    NotificationCategory.task,
    settings.taskSound,
    customVersion: settings.customTaskSound?.channelVersion ?? 1,
  );
  final playSound = settings.taskSound != NotificationSoundOption.silent;

  for (final act in activities) {
    if (!act.notificationsEnabled ||
        act.reminderHour == null ||
        act.reminderMinute == null) {
      continue;
    }

    // Concise, practical micro-copy (no repetitive motivational quote spam).
    final desc = act.description?.trim();
    final proj = act.projectName?.trim();
    final bodyText = (desc != null && desc.isNotEmpty)
        ? desc
        : (proj != null && proj.isNotEmpty ? proj : l10n.notifTaskBodyDefault);

    final activityDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        taskChannelId,
        l10n.notifActsChannel,
        importance: Importance.high,
        priority: Priority.defaultPriority,
        playSound: playSound,
        sound: settings.taskSound == NotificationSoundOption.custom
            ? null
            : _androidSoundFor(settings.taskSound),
        enableVibration: true,
        actions: <AndroidNotificationAction>[
          AndroidNotificationAction(
            NotificationActions.taskDone,
            l10n.notifActionDone,
            showsUserInterface: true,
            cancelNotification: true,
          ),
          AndroidNotificationAction(
            NotificationActions.taskSnooze30,
            l10n.notifActionSnooze30,
            showsUserInterface: false,
            cancelNotification: true,
          ),
        ],
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: playSound,
      ),
    );

    if (act.endDate != null) {
      final parsedEnd = DateTime.tryParse(act.endDate!);
      if (parsedEnd != null) {
        final endDay = DateTime(parsedEnd.year, parsedEnd.month, parsedEnd.day);
        final todayDate = DateTime.tryParse(todayStr);
        if (todayDate != null && endDay.isBefore(todayDate)) {
          continue;
        }
      }
    }

    if (act.repetition == ActivityRepetition.weekly) {
      nid = await _scheduleWeeklyActivity(
        service,
        act,
        nid,
        bodyText,
        activityDetails,
        todayStr,
        settings,
      );
    } else if (act.repetition == ActivityRepetition.daily) {
      nid = await _scheduleDailyActivity(
        service,
        act,
        nid,
        bodyText,
        activityDetails,
        todayStr,
        settings,
      );
    } else if (act.repetition == ActivityRepetition.once) {
      nid = await _scheduleOnceActivity(
        service,
        act,
        nid,
        bodyText,
        activityDetails,
        todayStr,
        settings,
      );
    } else if (act.repetition == ActivityRepetition.open) {
      if (act.historyDates.isEmpty) {
        nid = await _scheduleDailyActivity(
          service,
          act,
          nid,
          bodyText,
          activityDetails,
          todayStr,
          settings,
        );
      }
    } else {
      nid = await _scheduleMonthlyActivity(
        service,
        act,
        nid,
        bodyText,
        activityDetails,
        todayStr,
        settings,
      );
    }
  }
}

Future<int> _scheduleWeeklyActivity(
  NotificationService service,
  ActivityItem act,
  int nid,
  String bodyText,
  NotificationDetails activityDetails,
  String todayStr,
  AppSettings settings,
) async {
  final now = tz.TZDateTime.now(tz.local);
  for (final wd in act.repeatDays) {
    if (nid >= 9899) break;
    var when = _nextDartWeekdayOccurrence(
      act.reminderHour!,
      act.reminderMinute!,
      wd,
    );
    final isSameDay =
        when.year == now.year && when.month == now.month && when.day == now.day;
    if (isSameDay && (act.isDoneOn(todayStr) || act.isSkippedOn(todayStr))) {
      when = tz.TZDateTime(
        tz.local,
        when.year,
        when.month,
        when.day + 7,
        act.reminderHour!,
        act.reminderMinute!,
      );
    }
    final shifted = _shiftOutOfPrayerWindow(
      when,
      service._lastPrayerWindowRefs,
      settings,
    );
    try {
      await _zonedScheduleWithFallback(
        service: service,
        id: nid,
        title: act.title,
        body: bodyText,
        when: tz.TZDateTime.from(shifted, tz.local),
        details: activityDetails,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: 'task|${act.id}',
      );
    } catch (e, st) {
      reportError('NotificationService', e, st);
    }
    nid++;
  }
  return nid;
}

Future<int> _scheduleDailyActivity(
  NotificationService service,
  ActivityItem act,
  int nid,
  String bodyText,
  NotificationDetails activityDetails,
  String todayStr,
  AppSettings settings,
) async {
  final now = tz.TZDateTime.now(tz.local);
  var when = tz.TZDateTime(
    tz.local,
    now.year,
    now.month,
    now.day,
    act.reminderHour!,
    act.reminderMinute!,
  );
  if (!when.isAfter(now) ||
      act.isDoneOn(todayStr) ||
      act.isSkippedOn(todayStr)) {
    when = tz.TZDateTime(
      tz.local,
      when.year,
      when.month,
      when.day + 1,
      act.reminderHour!,
      act.reminderMinute!,
    );
  }
  final shifted = _shiftOutOfPrayerWindow(
    when,
    service._lastPrayerWindowRefs,
    settings,
  );
  try {
    await _zonedScheduleWithFallback(
      service: service,
      id: nid,
      title: act.title,
      body: bodyText,
      when: tz.TZDateTime.from(shifted, tz.local),
      details: activityDetails,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'task|${act.id}',
    );
  } catch (e, st) {
    reportError('NotificationService', e, st);
  }
  return nid + 1;
}

Future<int> _scheduleOnceActivity(
  NotificationService service,
  ActivityItem act,
  int nid,
  String bodyText,
  NotificationDetails activityDetails,
  String todayStr,
  AppSettings settings,
) async {
  final effectiveTarget =
      act.targetDate ?? DateFormat('yyyy-MM-dd').format(act.createdAt);
  if (act.historyDates.isNotEmpty || act.isSkippedOn(effectiveTarget)) {
    return nid;
  }
  final parsed = DateTime.tryParse(effectiveTarget);
  if (parsed == null) return nid;
  final now = tz.TZDateTime.now(tz.local);
  final when = tz.TZDateTime(
    tz.local,
    parsed.year,
    parsed.month,
    parsed.day,
    act.reminderHour!,
    act.reminderMinute!,
  );
  if (when.isAfter(now)) {
    final shifted = _shiftOutOfPrayerWindow(
      when,
      service._lastPrayerWindowRefs,
      settings,
    );
    try {
      await _zonedScheduleWithFallback(
        service: service,
        id: nid,
        title: act.title,
        body: bodyText,
        when: tz.TZDateTime.from(shifted, tz.local),
        details: activityDetails,
        payload: 'task|${act.id}',
      );
    } catch (e, st) {
      reportError('NotificationService', e, st);
    }
    nid++;
  }
  return nid;
}

tz.TZDateTime _nextMonthlyOccurrence(
  tz.TZDateTime now,
  int dayOfMonth,
  int hour,
  int minute,
) {
  final clampedDay = dayOfMonth.clamp(1, 31);
  for (var monthOffset = 0; monthOffset < 13; monthOffset++) {
    final targetMonthStart = DateTime(now.year, now.month + monthOffset, 1);
    final daysInMonth =
        DateTime(targetMonthStart.year, targetMonthStart.month + 1, 0).day;
    final day = clampedDay <= daysInMonth ? clampedDay : daysInMonth;
    final candidate = tz.TZDateTime(
      tz.local,
      targetMonthStart.year,
      targetMonthStart.month,
      day,
      hour,
      minute,
    );
    if (candidate.isAfter(now)) {
      return candidate;
    }
  }
  return tz.TZDateTime(
    tz.local,
    now.year,
    now.month,
    now.day + 30,
    now.hour,
    now.minute,
    now.second,
  );
}

Future<int> _scheduleMonthlyActivity(
  NotificationService service,
  ActivityItem act,
  int nid,
  String bodyText,
  NotificationDetails activityDetails,
  String todayStr,
  AppSettings settings,
) async {
  final tzNow = tz.TZDateTime.now(tz.local);
  final doneOrSkippedToday =
      act.isDoneOn(todayStr) || act.isSkippedOn(todayStr);
  for (final day in act.repeatDays) {
    if (nid >= 9899) break;
    var when = _nextMonthlyOccurrence(
      tzNow,
      day,
      act.reminderHour!,
      act.reminderMinute!,
    );
    final isSameDay = when.year == tzNow.year &&
        when.month == tzNow.month &&
        when.day == tzNow.day;
    if (isSameDay && doneOrSkippedToday) {
      when = _nextMonthlyOccurrence(
        tz.TZDateTime(tz.local, tzNow.year, tzNow.month, tzNow.day, 23, 59, 59),
        day,
        act.reminderHour!,
        act.reminderMinute!,
      );
    }
    final shifted = _shiftOutOfPrayerWindow(
      when,
      service._lastPrayerWindowRefs,
      settings,
    );
    try {
      await _zonedScheduleWithFallback(
        service: service,
        id: nid,
        title: act.title,
        body: bodyText,
        when: tz.TZDateTime.from(shifted, tz.local),
        details: activityDetails,
        matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
        payload: 'task|${act.id}',
      );
    } catch (e, st) {
      reportError('NotificationService', e, st);
    }
    nid++;
  }
  return nid;
}

Future<void> _showFocusSessionComplete(
  NotificationService service, {
  required String sessionTitle,
  required String body,
  int? plannedMinutes,
}) async {
  if (!NotificationService._notificationsSupported) return;
  await service._ready;
  final settings = service._lastSettings ?? AppSettings.defaults;
  if (!settings.focusCompleteNotifEnabled) return;

  final l10n = ActiveL10n.current;
  final focusChannelId = buildNotificationChannelId(
    NotificationCategory.focus,
    settings.focusSound,
    customVersion: settings.customFocusSound?.channelVersion ?? 1,
  );
  final playSound = settings.focusSound != NotificationSoundOption.silent;
  final titleText = plannedMinutes != null && plannedMinutes > 0
      ? l10n.notifFocusEndedTitleMin(plannedMinutes)
      : l10n.notifFocusEndedTitle;

  await service._plugin.show(
    NotificationService.focusCompleteNotificationId,
    titleText,
    body.trim().isEmpty ? sessionTitle : '$sessionTitle — $body',
    NotificationDetails(
      android: AndroidNotificationDetails(
        focusChannelId,
        l10n.notifFocusEndedChannel,
        importance: Importance.high,
        priority: Priority.high,
        playSound: playSound,
        sound: settings.focusSound == NotificationSoundOption.custom
            ? null
            : _androidSoundFor(settings.focusSound),
        enableVibration: true,
        actions: <AndroidNotificationAction>[
          AndroidNotificationAction(
            NotificationActions.focusStartBreak,
            l10n.notifActionBreak5,
            showsUserInterface: true,
            cancelNotification: true,
          ),
          AndroidNotificationAction(
            NotificationActions.focusOpenReflection,
            l10n.notifActionWriteNote,
            showsUserInterface: true,
            cancelNotification: true,
          ),
        ],
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: playSound,
      ),
    ),
    payload: 'focus|complete',
  );
}
