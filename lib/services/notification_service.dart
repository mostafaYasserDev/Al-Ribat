import 'dart:io';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/timezone.dart' as tz;

import '../core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'motivation_quotes.dart';

class NotificationService {
  static const _activityChannelId = 'activity_reminders_v2';
  static const _prayerChannelId = 'prayer_reminders_v2';
  static const _phaseChannelId = 'phase_prompts_v2';
  static const _focusChannelId = 'focus_complete_v2';
  static const _focusCompleteNotificationId = 971002;

  NotificationService() {
    _ready = _initializeNotifications(this);
  }

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  late final Future<void> _ready;
  Future<void> _activityScheduleQueue = Future<void>.value();

  /// التنبيهات مدعومة على المنصّات المحمولة فقط؛ معاينة سطح المكتب تتجاهلها
  /// بهدوء حتى تبقى الشاشات قابلة للعرض والتجربة.
  static bool get _notificationsSupported =>
      Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

  Future<void> ensureNotificationPermission() =>
      _ensureNotificationPermission(this);

  Future<void> schedulePrayerNotifications(
    List<PrayerTime> prayers,
    AppSettings settings, {
    PrayerTime? tomorrowFajr,
    List<PrayerTime>? additionalPrayers,
  }) =>
      _schedulePrayerNotifications(
        this,
        prayers,
        settings,
        tomorrowFajr: tomorrowFajr,
        additionalPrayers: additionalPrayers,
      );

  Future<void> scheduleActivityNotifications(
    List<ActivityItem> activities,
    AppSettings settings,
  ) {
    final next = _activityScheduleQueue.then(
      (_) => _scheduleActivityNotifications(this, activities, settings),
    );
    _activityScheduleQueue = next.catchError((_) {});
    return next;
  }

  Future<void> showFocusSessionComplete({
    required String sessionTitle,
    required String body,
  }) =>
      _showFocusSessionComplete(
        this,
        sessionTitle: sessionTitle,
        body: body,
      );

  static const int _proactiveAiNotificationId = 99001;
  static const int _modelDownloadNotificationId = 99002;
  static const String _modelDownloadChannelId = 'ai_model_download_v1';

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
            presentAlert: true, presentSound: true),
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
  await service._plugin.initialize(settings);

  if (Platform.isAndroid) {
    final androidPlugin = service._plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(
        AndroidNotificationChannel(
          NotificationService._activityChannelId,
          ActiveL10n.current.notifActsChannel,
          description: ActiveL10n.current.notifActsChannelDesc,
          importance: Importance.max,
          playSound: true,
          enableVibration: true,
        ),
      );
      await androidPlugin.createNotificationChannel(
        AndroidNotificationChannel(
          NotificationService._prayerChannelId,
          ActiveL10n.current.notifPrePrayerChannel,
          description: ActiveL10n.current.notifPrePrayerChannelDesc,
          importance: Importance.high,
          playSound: true,
          enableVibration: true,
        ),
      );
      await androidPlugin.createNotificationChannel(
        AndroidNotificationChannel(
          NotificationService._phaseChannelId,
          ActiveL10n.current.notifPostPrayerChannel,
          description: ActiveL10n.current.notifPostPrayerChannelDesc,
          importance: Importance.defaultImportance,
        ),
      );
    }
  }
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
      tz.local, now.year, now.month, now.day + 1, hour, minute);
}

Future<void> _zonedScheduleWithFallback({
  required NotificationService service,
  required int id,
  required String title,
  required String body,
  required tz.TZDateTime when,
  required NotificationDetails details,
  DateTimeComponents? matchDateTimeComponents,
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
    await _cancelPendingWhere(service, (id) => id >= 1 && id < 200);
    return;
  }
  await _ensureNotificationPermission(service);

  await _cancelPendingWhere(
    service,
    (id) => id >= 1 && id < 200,
  );

  final combinedPrayers = <PrayerTime>[
    ...prayers,
    if (tomorrowFajr != null) tomorrowFajr,
    ...?additionalPrayers,
  ];

  // Deduplicate by identical phase and day
  final seen = <String>{};
  final uniquePrayers = <PrayerTime>[];
  for (final p in combinedPrayers) {
    final key = '${p.phase.name}_${p.time.year}_${p.time.month}_${p.time.day}';
    if (seen.add(key)) {
      uniquePrayers.add(p);
    }
  }

  for (var i = 0; i < uniquePrayers.length && i < 99; i++) {
    final p = uniquePrayers[i];
    final scheduled = p.time.subtract(
      Duration(minutes: settings.focusLeadMinutes),
    );
    final afterPrayerPrompt = p.time.add(
      Duration(minutes: settings.prayerSlotDurationMinutes),
    );
    if (scheduled.isBefore(DateTime.now()) &&
        afterPrayerPrompt.isBefore(DateTime.now())) {
      continue;
    }

    if (settings.focusModeEnabled) {
      await _schedulePrayerLead(service, p, i, settings, scheduled);
    }
    if (settings.phasePromptsEnabled) {
      await _schedulePhasePrompt(service, p, i, afterPrayerPrompt);
    }
  }
}

Future<void> _schedulePrayerLead(
  NotificationService service,
  PrayerTime p,
  int i,
  AppSettings settings,
  DateTime scheduled,
) async {
  if (!scheduled.isAfter(DateTime.now())) return;
  try {
    await _zonedScheduleWithFallback(
      service: service,
      id: i + 1,
      title: ActiveL10n.current.notifPrePrayerTitle(p.phase.arabicName),
      body: settings.focusModeEnabled
          ? ActiveL10n.current.notifPrePrayerQuietBody
          : ActiveL10n.current.notifPrePrayerReadyBody,
      when: tz.TZDateTime.from(scheduled, tz.local),
      details: NotificationDetails(
        android: AndroidNotificationDetails(
          NotificationService._prayerChannelId,
          ActiveL10n.current.notifPrePrayerChannel,
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  } catch (e, st) {
    reportError('NotificationService', e, st);
  }
}

Future<void> _schedulePhasePrompt(
  NotificationService service,
  PrayerTime p,
  int i,
  DateTime afterPrayerPrompt,
) async {
  if (!afterPrayerPrompt.isAfter(DateTime.now())) return;
  try {
    await _zonedScheduleWithFallback(
      service: service,
      id: 100 + i,
      title: ActiveL10n.current.notifPostPrayerTitle(p.phase.arabicName),
      body: ActiveL10n.current.notifPostPrayerBody,
      when: tz.TZDateTime.from(afterPrayerPrompt, tz.local),
      details: NotificationDetails(
        android: AndroidNotificationDetails(
          NotificationService._phaseChannelId,
          ActiveL10n.current.notifPostPrayerChannel,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: false,
        ),
      ),
    );
  } catch (e, st) {
    reportError('NotificationService', e, st);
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

  if (!settings.notificationsEnabled) {
    return;
  }
  await _ensureNotificationPermission(service);

  var nid = 2000;
  final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());

  for (final act in activities) {
    if (!act.notificationsEnabled ||
        act.reminderHour == null ||
        act.reminderMinute == null) {
      continue;
    }

    final quote = MotivationQuotes.pickFor(act.id);
    final bodyText =
        '${act.description?.trim().isNotEmpty == true ? '${act.description} — ' : ''}$quote';

    final activityDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationService._activityChannelId,
        ActiveL10n.current.notifActsChannel,
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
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
      );
    } else if (act.repetition == ActivityRepetition.daily) {
      nid = await _scheduleDailyActivity(
        service,
        act,
        nid,
        bodyText,
        activityDetails,
        todayStr,
      );
    } else if (act.repetition == ActivityRepetition.once) {
      nid = await _scheduleOnceActivity(
        service,
        act,
        nid,
        bodyText,
        activityDetails,
        todayStr,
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
    try {
      await _zonedScheduleWithFallback(
        service: service,
        id: nid,
        title: ActiveL10n.current.notifActivityDueTitle(act.title),
        body: bodyText,
        when: when,
        details: activityDetails,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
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
  try {
    await _zonedScheduleWithFallback(
      service: service,
      id: nid,
      title: ActiveL10n.current.notifActivityDueTitle(act.title),
      body: bodyText,
      when: when,
      details: activityDetails,
      matchDateTimeComponents: DateTimeComponents.time,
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
    try {
      await _zonedScheduleWithFallback(
        service: service,
        id: nid,
        title: ActiveL10n.current.notifActivityDueTitle(act.title),
        body: bodyText,
        when: when,
        details: activityDetails,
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
    try {
      await _zonedScheduleWithFallback(
        service: service,
        id: nid,
        title: ActiveL10n.current.notifActivityDueTitle(act.title),
        body: bodyText,
        when: when,
        details: activityDetails,
        matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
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
}) async {
  if (!NotificationService._notificationsSupported) return;
  await service._ready;
  await service._plugin.show(
    NotificationService._focusCompleteNotificationId,
    ActiveL10n.current.notifFocusEndedTitle,
    '$sessionTitle\n$body',
    NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationService._focusChannelId,
        ActiveL10n.current.notifFocusEndedChannel,
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    ),
  );
}
