import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/services/focus_foreground_service.dart';
import 'package:al_ribat/services/home_widget_sync_service.dart';
import 'package:al_ribat/services/motivation_quotes.dart';
import 'package:al_ribat/services/review_prompt_service.dart';
import '../domain/active_focus_state.dart';
import '../domain/work_session_item.dart';

final activeFocusProvider =
    NotifierProvider<ActiveFocusNotifier, ActiveFocusState?>(
  ActiveFocusNotifier.new,
);

final lastCompletedSessionProvider =
    StateProvider<WorkSessionItem?>((ref) => null);

class ActiveFocusNotifier extends Notifier<ActiveFocusState?> {
  Timer? _ticker;
  DateTime? _ignoreBackgroundSyncUntil;
  DateTime? _targetEndAt;
  DateTime? _segmentStartedAt;
  int _accumulatedElapsedSec = 0;
  bool _isCompleting = false;
  bool _disposed = false;

  bool get _isIgnoringBackgroundTicks =>
      _ignoreBackgroundSyncUntil != null &&
      DateTime.now().isBefore(_ignoreBackgroundSyncUntil!);

  @override
  ActiveFocusState? build() {
    _disposed = false;
    _checkExistingForegroundSession();
    FlutterForegroundTask.addTaskDataCallback(_onForegroundTaskData);
    ref.onDispose(() {
      _disposed = true;
      _ticker?.cancel();
      FlutterForegroundTask.removeTaskDataCallback(_onForegroundTaskData);
    });
    return null;
  }

  Future<void> _checkExistingForegroundSession() async {
    try {
      final pending = await FocusForegroundService.consumePendingCompletion();
      if (_disposed) return;
      if (pending != null && state == null) {
        final startedMs = pending['startedMs'] as int? ??
            DateTime.now().millisecondsSinceEpoch;
        final endedMs =
            pending['endedMs'] as int? ?? DateTime.now().millisecondsSinceEpoch;
        final elapsedSec =
            ((endedMs - startedMs) / 1000).round().clamp(1, 86400);
        final session = await _saveSessionRecord(
          title:
              pending['title'] as String? ?? ActiveL10n.current.fgDefaultTitle,
          plannedMinutes: pending['plannedMin'] as int? ?? 25,
          startedAt: DateTime.fromMillisecondsSinceEpoch(startedMs),
          elapsedSeconds: elapsedSec,
          completed: true,
          linkedActivityId: pending['linkedActivityId'] as String?,
          linkedActivityTitle: pending['linkedActivityTitle'] as String?,
          mode: pending['mode'] as String?,
        );
        if (_disposed) return;
        ref.read(lastCompletedSessionProvider.notifier).state = session;
        return;
      }

      final remain = await FocusForegroundService.remainingSecondsIfAny();
      final isPaused = await FocusForegroundService.isPausedAsync();
      if (_disposed) return;
      if (remain != null && remain > 0) {
        final meta = await FocusForegroundService.readFullSessionMeta();
        if (_disposed || state != null) {
          return; // Disposed or user started new session.
        }
        final title =
            meta?['title'] as String? ?? ActiveL10n.current.fgDefaultTitle;
        final planned = meta?['plannedMin'] as int? ?? 25;
        final plannedSec = meta?['plannedSec'] as int? ?? (planned * 60);
        final startedMs =
            meta?['startedMs'] as int? ?? DateTime.now().millisecondsSinceEpoch;
        final modeName = meta?['mode'] as String?;
        final mode = FocusSessionMode.values.firstWhere(
          (m) => m.name == modeName,
          orElse: () => FocusSessionMode.customTimer,
        );
        final elapsed = (plannedSec - remain).clamp(0, 86400);

        _accumulatedElapsedSec = elapsed;
        _segmentStartedAt = isPaused ? null : DateTime.now();
        _targetEndAt =
            isPaused ? null : DateTime.now().add(Duration(seconds: remain));

        state = ActiveFocusState(
          title: title,
          plannedMinutes: planned,
          plannedSeconds: plannedSec,
          startedAt: DateTime.fromMillisecondsSinceEpoch(startedMs),
          remainingSeconds: remain,
          elapsedSeconds: elapsed,
          isPaused: isPaused,
          mode: mode,
          linkedActivityId: meta?['linkedActivityId'] as String?,
          linkedActivityTitle: meta?['linkedActivityTitle'] as String?,
          projectName: meta?['projectName'] as String?,
        );

        if (!isPaused) {
          _startInternalTicker();
        }
      }
    } catch (e, st) {
      reportError('ActiveFocusNotifier.checkExistingForegroundSession', e, st);
    }
  }

  @visibleForTesting
  void handleForegroundTaskDataForTest(Object data) =>
      _onForegroundTaskData(data);

  void _onForegroundTaskData(Object data) {
    if (data is! Map) return;
    final type = data['type'] as String?;
    if (type == 'focus_tick') {
      if (_isIgnoringBackgroundTicks) return;
      final s = data['remainSec'] as int?;
      if (s != null && state != null && !state!.isPaused) {
        state = state!.copyWith(
          remainingSeconds: s,
          elapsedSeconds: (state!.plannedSeconds - s).clamp(0, 86400),
          isPaused: false,
        );
      }
    } else if (type == 'focus_paused_tick') {
      if (_isIgnoringBackgroundTicks) return;
      final s = data['remainSec'] as int?;
      if (s != null && state != null && state!.isPaused) {
        state = state!.copyWith(remainingSeconds: s, isPaused: true);
      }
    } else if (type == 'focus_paused') {
      _freezeElapsed();
      _targetEndAt = null;
      state = state?.copyWith(isPaused: true);
      _ticker?.cancel();
    } else if (type == 'focus_resumed') {
      final s = data['remainSec'] as int? ?? state?.remainingSeconds ?? 0;
      _segmentStartedAt = DateTime.now();
      _targetEndAt = DateTime.now().add(Duration(seconds: s));
      state = state?.copyWith(
        remainingSeconds: s,
        isPaused: false,
      );
      _startInternalTicker();
    } else if (type == 'focus_done') {
      final current = state;
      if (current == null || current.isBreak) return;
      if (current.mode == FocusSessionMode.pomodoro) {
        final finishedWork = current.copyWith(
          elapsedSeconds: current.plannedSeconds,
          remainingSeconds: 0,
        );
        _savePomodoroWorkAndStartBreak(finishedWork);
        return;
      }
      final title = data['title'] as String? ?? current.title;
      _completeSession(title);
    } else if (type == 'focus_cancelled') {
      _ticker?.cancel();
      _targetEndAt = null;
      _segmentStartedAt = null;
      _accumulatedElapsedSec = 0;
      state = null;
    } else if (type == 'focus_save_partial') {
      _handleSavePartialFromForeground(data);
    }
  }

  Future<void> _handleSavePartialFromForeground(Map data) async {
    if (_isCompleting || _disposed) return;
    _isCompleting = true;
    try {
      final current = state;
      final title = data['title'] as String? ??
          (current?.title ?? ActiveL10n.current.fgDefaultTitle);
      final plannedRaw = data['plannedMin'];
      final planned =
          plannedRaw is int ? plannedRaw : (current?.plannedMinutes ?? 25);
      final startedRaw = data['startedMs'];
      final startedMs = startedRaw is int
          ? startedRaw
          : (current?.startedAt.millisecondsSinceEpoch ??
              DateTime.now().millisecondsSinceEpoch);
      final bgElapsedRaw = data['elapsedSec'];
      final elapsedSec = current != null
          ? _currentElapsedSeconds()
          : (bgElapsedRaw is int ? bgElapsedRaw : null);
      final linkedActId =
          current?.linkedActivityId ?? data['linkedActivityId'] as String?;
      final linkedActTitle = current?.linkedActivityTitle ??
          data['linkedActivityTitle'] as String?;
      final modeName = current?.mode.name ?? data['mode'] as String?;

      _ticker?.cancel();
      _targetEndAt = null;
      _segmentStartedAt = null;
      _accumulatedElapsedSec = 0;
      state = null;
      unawaited(HomeWidgetSyncService.syncFocusState(null));

      final session = await _saveSessionRecord(
        title: title,
        plannedMinutes: planned,
        startedAt: DateTime.fromMillisecondsSinceEpoch(startedMs),
        elapsedSeconds: elapsedSec,
        completed: false,
        linkedActivityId: linkedActId,
        linkedActivityTitle: linkedActTitle,
        mode: modeName,
      );
      if (_disposed) return;
      ref.read(lastCompletedSessionProvider.notifier).state = session;
    } finally {
      _isCompleting = false;
    }
  }

  int _currentElapsedSeconds([DateTime? now]) {
    final refNow = now ?? DateTime.now();
    final seg = _segmentStartedAt == null
        ? 0
        : refNow.difference(_segmentStartedAt!).inSeconds.clamp(0, 86400);
    return (_accumulatedElapsedSec + seg).clamp(0, 86400);
  }

  void _freezeElapsed() {
    _accumulatedElapsedSec = _currentElapsedSeconds();
    _segmentStartedAt = null;
  }

  Future<void> startSession({
    required String title,
    required int plannedMinutes,
    int? plannedSeconds,
    FocusSessionMode mode = FocusSessionMode.customTimer,
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? projectName,
  }) async {
    _ticker?.cancel();
    _isCompleting = false;
    final now = DateTime.now();
    final totalSeconds =
        (plannedSeconds ?? (plannedMinutes * 60)).clamp(1, 86400);
    final effectiveMinutes = (totalSeconds / 60).ceil();

    _accumulatedElapsedSec = 0;
    _segmentStartedAt = now;
    _targetEndAt = now.add(Duration(seconds: totalSeconds));

    state = ActiveFocusState(
      title: title.trim().isEmpty
          ? ActiveL10n.current.fgDefaultTitle
          : title.trim(),
      plannedMinutes: effectiveMinutes,
      plannedSeconds: totalSeconds,
      startedAt: now,
      remainingSeconds: totalSeconds,
      elapsedSeconds: 0,
      isPaused: false,
      mode: mode,
      linkedActivityId: linkedActivityId,
      linkedActivityTitle: linkedActivityTitle,
      projectName: projectName,
    );

    if (FocusForegroundService.isAndroidForegroundSupported &&
        mode != FocusSessionMode.openStopwatch) {
      try {
        await FocusForegroundService.startCountdown(
          title: state!.title,
          plannedMinutes: effectiveMinutes,
          plannedSeconds: totalSeconds,
          mode: mode.name,
          linkedActivityId: linkedActivityId,
          linkedActivityTitle: linkedActivityTitle,
          projectName: projectName,
        );
      } catch (e, st) {
        reportError('ActiveFocusNotifier.startCountdown', e, st);
      }
    }

    _startInternalTicker();
    unawaited(HomeWidgetSyncService.syncFocusState(state));
  }

  Future<void> startUntilPrayer({
    required String title,
    required DateTime nextPrayerTime,
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? projectName,
  }) async {
    final now = DateTime.now();
    var diffSeconds = nextPrayerTime.difference(now).inSeconds;
    if (diffSeconds < 15) {
      diffSeconds = 15;
    }
    if (diffSeconds > 720 * 60) {
      diffSeconds = 720 * 60;
    }
    final plannedMin = (diffSeconds / 60).ceil().clamp(1, 720);

    await startSession(
      title: title.isEmpty ? ActiveL10n.current.focusModeRibat : title,
      plannedMinutes: plannedMin,
      plannedSeconds: diffSeconds,
      mode: FocusSessionMode.untilPrayer,
      linkedActivityId: linkedActivityId,
      linkedActivityTitle: linkedActivityTitle,
      projectName: projectName,
    );
  }

  Future<void> startPomodoro({
    required String title,
    int workMinutes = 25,
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? projectName,
  }) async {
    await startSession(
      title: title.isEmpty ? ActiveL10n.current.focusModePomodoro : title,
      plannedMinutes: workMinutes,
      mode: FocusSessionMode.pomodoro,
      linkedActivityId: linkedActivityId,
      linkedActivityTitle: linkedActivityTitle,
      projectName: projectName,
    );
  }

  Future<void> startOpenStopwatch({
    required String title,
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? projectName,
  }) async {
    _ticker?.cancel();
    _isCompleting = false;
    if (FocusForegroundService.isAndroidForegroundSupported) {
      await FocusForegroundService.cancelCompletely();
    }
    if (_disposed) return;
    final now = DateTime.now();
    _accumulatedElapsedSec = 0;
    _segmentStartedAt = now;
    _targetEndAt = null;

    state = ActiveFocusState(
      title: title.trim().isEmpty
          ? ActiveL10n.current.focusModeOpen
          : title.trim(),
      plannedMinutes: 0,
      startedAt: now,
      remainingSeconds: 0,
      elapsedSeconds: 0,
      isPaused: false,
      mode: FocusSessionMode.openStopwatch,
      linkedActivityId: linkedActivityId,
      linkedActivityTitle: linkedActivityTitle,
      projectName: projectName,
    );

    _startInternalTicker();
    unawaited(HomeWidgetSyncService.syncFocusState(state));
  }

  void _startInternalTicker() {
    _ticker?.cancel();
    _segmentStartedAt ??= DateTime.now();
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      final current = state;
      if (current == null || current.isPaused) {
        timer.cancel();
        return;
      }

      final now = DateTime.now();
      final elapsed = _currentElapsedSeconds(now);

      if (current.mode == FocusSessionMode.openStopwatch) {
        state = current.copyWith(
          elapsedSeconds: elapsed,
          plannedMinutes: elapsed ~/ 60,
        );
        return;
      }

      final targetEnd = _targetEndAt;
      final remain = targetEnd != null
          ? (targetEnd.difference(now).inMilliseconds / 1000)
              .ceil()
              .clamp(0, 86400)
          : (current.remainingSeconds - 1).clamp(0, 86400);

      if (remain <= 0) {
        if (current.mode == FocusSessionMode.pomodoro && !current.isBreak) {
          timer.cancel();
          final finishedWork = current.copyWith(
            elapsedSeconds: current.plannedSeconds,
            remainingSeconds: 0,
          );
          _savePomodoroWorkAndStartBreak(finishedWork);
        } else if (current.isBreak) {
          timer.cancel();
          _targetEndAt = null;
          _segmentStartedAt = null;
          _accumulatedElapsedSec = 0;
          state = null;
          unawaited(
            ref
                .read(notificationServiceProvider)
                .showFocusSessionComplete(
                  sessionTitle: ActiveL10n.current.focusBreakOverTitle,
                  body: ActiveL10n.current.focusBreakOverBody,
                )
                .catchError((e, st) {
              reportError('ActiveFocusNotifier.breakComplete', e, st);
            }),
          );
        } else {
          timer.cancel();
          _completeSession(
            current.title,
            elapsedSecondsOverride: current.plannedSeconds,
          );
        }
      } else {
        state = current.copyWith(
          remainingSeconds: remain,
          elapsedSeconds: (current.plannedSeconds - remain).clamp(0, 86400),
        );
      }
    });
  }

  Future<void> pauseSession() async {
    _ticker?.cancel();
    _ignoreBackgroundSyncUntil =
        DateTime.now().add(const Duration(milliseconds: 1600));
    _freezeElapsed();
    _targetEndAt = null;
    final remain = state?.remainingSeconds;
    if (state != null) {
      state = state!.copyWith(isPaused: true);
    }
    if (FocusForegroundService.isAndroidForegroundSupported &&
        state?.mode != FocusSessionMode.openStopwatch) {
      await FocusForegroundService.pauseFromApp(remainSec: remain);
    }
    unawaited(HomeWidgetSyncService.syncFocusState(state));
  }

  Future<void> resumeSession() async {
    _ignoreBackgroundSyncUntil =
        DateTime.now().add(const Duration(milliseconds: 1600));
    final remain = state?.remainingSeconds;
    if (state != null) {
      _segmentStartedAt = DateTime.now();
      _targetEndAt = remain != null && remain > 0
          ? DateTime.now().add(Duration(seconds: remain))
          : null;
      state = state!.copyWith(isPaused: false);
      _startInternalTicker();
    }
    if (FocusForegroundService.isAndroidForegroundSupported &&
        state?.mode != FocusSessionMode.openStopwatch) {
      await FocusForegroundService.resumePaused(remainSec: remain);
    }
    unawaited(HomeWidgetSyncService.syncFocusState(state));
  }

  Future<void> cancelSession() async {
    if (_isCompleting) return;
    _ticker?.cancel();
    _targetEndAt = null;
    _segmentStartedAt = null;
    _accumulatedElapsedSec = 0;
    if (FocusForegroundService.isAndroidForegroundSupported) {
      await FocusForegroundService.cancelCompletely();
    }
    if (_disposed) return;
    state = null;
    unawaited(HomeWidgetSyncService.syncFocusState(null));
  }

  void linkActivity(String id, String title) {
    final current = state;
    if (current == null) return;
    state = current.copyWith(
      linkedActivityId: id,
      linkedActivityTitle: title,
      clearLinkedProject: true,
    );
    if (FocusForegroundService.isAndroidForegroundSupported &&
        current.mode != FocusSessionMode.openStopwatch) {
      unawaited(
        FocusForegroundService.updateLinkedMeta(
          linkedActivityId: id,
          linkedActivityTitle: title,
          clearProject: true,
        ),
      );
    }
  }

  void linkProject(String projectName) {
    final current = state;
    if (current == null) return;
    state = current.copyWith(
      projectName: projectName,
      clearLinkedActivity: true,
    );
    if (FocusForegroundService.isAndroidForegroundSupported &&
        current.mode != FocusSessionMode.openStopwatch) {
      unawaited(
        FocusForegroundService.updateLinkedMeta(
          projectName: projectName,
          clearActivity: true,
        ),
      );
    }
  }

  void clearLinkedActivity() {
    final current = state;
    if (current == null) return;
    state = current.copyWith(
      clearLinkedActivity: true,
      clearLinkedProject: true,
    );
    if (FocusForegroundService.isAndroidForegroundSupported &&
        current.mode != FocusSessionMode.openStopwatch) {
      unawaited(
        FocusForegroundService.updateLinkedMeta(
          clearActivity: true,
          clearProject: true,
        ),
      );
    }
  }

  Future<void> _savePomodoroWorkAndStartBreak(ActiveFocusState work) async {
    if (_isCompleting) return;
    _isCompleting = true;
    try {
      if (FocusForegroundService.isAndroidForegroundSupported) {
        await FocusForegroundService.cancelCompletely();
        await FocusForegroundService.consumePendingCompletion();
      }
      _accumulatedElapsedSec = 0;
      _segmentStartedAt = DateTime.now();
      _targetEndAt = DateTime.now().add(const Duration(minutes: 5));

      state = work.copyWith(
        title: ActiveL10n.current.focusShortBreakTitle,
        isBreak: true,
        pomodoroCycle: work.pomodoroCycle + 1,
        plannedMinutes: 5,
        plannedSeconds: 5 * 60,
        remainingSeconds: 5 * 60,
        elapsedSeconds: 0,
        clearLinkedActivity: true,
      );
      _startInternalTicker();

      final session = await _saveSessionRecord(
        title: work.title,
        plannedMinutes: work.plannedMinutes,
        startedAt: work.startedAt,
        elapsedSeconds: work.elapsedSeconds,
        completed: true,
        linkedActivityId: work.linkedActivityId,
        linkedActivityTitle: work.linkedActivityTitle,
        mode: work.mode.name,
      );

      ref.read(lastCompletedSessionProvider.notifier).state = session;
      try {
        await ref.read(notificationServiceProvider).showFocusSessionComplete(
              sessionTitle: work.title,
              body: ActiveL10n.current.focusShortBreakBody,
              plannedMinutes: work.plannedMinutes,
            );
      } catch (e, st) {
        reportError('ActiveFocusNotifier.showFocusSessionComplete', e, st);
      }
    } finally {
      _isCompleting = false;
    }
  }

  /// Returns true if [activity] is measured in time units (minutes/hours).
  static bool isTimeMeasuredActivity(ActivityItem activity) {
    if (!activity.isMeasurable) return false;
    final unit = (activity.goalUnit ?? '').trim().toLowerCase();
    return unit.isEmpty ||
        unit.contains('دقيق') ||
        unit.contains('دق') ||
        unit.contains('min') ||
        unit == 'د' ||
        unit.contains('ساع') ||
        unit.contains('hour') ||
        unit == 'h' ||
        unit == 'س';
  }

  Future<void> _applyProgressToActivity(
    ActivityItem activity, {
    required int elapsedSeconds,
    required DateTime referenceDate,
  }) async {
    final todayStr = DateFormat('yyyy-MM-dd').format(referenceDate);

    if (!activity.isMeasurable) {
      final isDone = activity.isSingleCompletion
          ? activity.historyDates.isNotEmpty
          : activity.isDoneOn(todayStr);
      if (!isDone) {
        await ref
            .read(activitiesProvider.notifier)
            .toggleDone(activity, todayStr);
      }
      return;
    }

    if (!isTimeMeasuredActivity(activity)) {
      // Non-time units (e.g. pages, parts) should not be corrupted with minutes.
      return;
    }

    final unit = (activity.goalUnit ?? '').trim().toLowerCase();
    final isHours = unit.contains('ساع') ||
        unit.contains('hour') ||
        unit == 'h' ||
        unit == 'س';

    final double addedValue;
    if (isHours) {
      addedValue = double.parse(
        (elapsedSeconds / 3600.0).clamp(0.05, 24.0).toStringAsFixed(2),
      );
    } else {
      addedValue = (elapsedSeconds / 60.0).ceilToDouble().clamp(1, 1440);
    }

    await ref
        .read(activitiesProvider.notifier)
        .addProgress(activity, todayStr, addedValue);
  }

  Future<void> linkActivityToCompletedSession(
    WorkSessionItem session,
    ActivityItem activity,
  ) async {
    final actualSeconds =
        session.endedAt.difference(session.startedAt).inSeconds.clamp(1, 86400);
    await _applyProgressToActivity(
      activity,
      elapsedSeconds: actualSeconds,
      referenceDate: session.endedAt,
    );

    final updated = session.copyWith(linkedActivityTitle: activity.title);
    await ref.read(workSessionsProvider.notifier).updateSession(updated);
  }

  Future<bool> savePartial() async {
    final current = state;
    if (_isCompleting || current == null) return false;
    _isCompleting = true;
    try {
      final elapsed = _currentElapsedSeconds();
      _ticker?.cancel();
      _targetEndAt = null;
      _segmentStartedAt = null;
      _accumulatedElapsedSec = 0;
      state = null;
      unawaited(HomeWidgetSyncService.syncFocusState(null));

      if (FocusForegroundService.isAndroidForegroundSupported) {
        await FocusForegroundService.cancelCompletely();
      }

      // If user stops during a Pomodoro break, don't log the break as work.
      if (current.isBreak) {
        return true;
      }

      final session = await _saveSessionRecord(
        title: current.title,
        plannedMinutes: current.plannedMinutes,
        startedAt: current.startedAt,
        elapsedSeconds: elapsed,
        completed: false,
        linkedActivityId: current.linkedActivityId,
        linkedActivityTitle: current.linkedActivityTitle,
        mode: current.mode.name,
      );

      ref.read(lastCompletedSessionProvider.notifier).state = session;
      return true;
    } finally {
      _isCompleting = false;
    }
  }

  Future<void> _completeSession(
    String titleHint, {
    int? elapsedSecondsOverride,
  }) async {
    final current = state;
    if (_isCompleting || current == null) return;
    _isCompleting = true;
    try {
      final title = current.title.isNotEmpty ? current.title : titleHint;
      final planned = current.plannedMinutes;
      final started = current.startedAt;
      final elapsedSec = elapsedSecondsOverride ??
          (current.elapsedSeconds > 0
              ? current.elapsedSeconds
              : current.plannedSeconds);
      final linkedActId = current.linkedActivityId;
      final linkedActTitle = current.linkedActivityTitle;
      final modeName = current.mode.name;

      _ticker?.cancel();
      _targetEndAt = null;
      _segmentStartedAt = null;
      _accumulatedElapsedSec = 0;
      state = null;
      unawaited(HomeWidgetSyncService.syncFocusState(null));
      if (FocusForegroundService.isAndroidForegroundSupported) {
        await FocusForegroundService.clearAllSessionPrefs();
        await FocusForegroundService.consumePendingCompletion();
        await FlutterForegroundTask.stopService();
      }

      final session = await _saveSessionRecord(
        title: title,
        plannedMinutes: planned,
        startedAt: started,
        elapsedSeconds: elapsedSec,
        completed: true,
        linkedActivityId: linkedActId,
        linkedActivityTitle: linkedActTitle,
        mode: modeName,
      );

      if (_disposed) return;
      ref.read(lastCompletedSessionProvider.notifier).state = session;
      unawaited(ReviewPromptService.recordFocusCompletion());

      final quote = MotivationQuotes.randomLine();
      try {
        await ref.read(notificationServiceProvider).showFocusSessionComplete(
              sessionTitle: title,
              body: quote,
              plannedMinutes: planned,
            );
      } catch (e, st) {
        reportError('ActiveFocusNotifier.showFocusSessionCompleteEnd', e, st);
      }
    } finally {
      _isCompleting = false;
    }
  }

  Future<WorkSessionItem> _saveSessionRecord({
    required String title,
    required int plannedMinutes,
    required DateTime startedAt,
    int? elapsedSeconds,
    required bool completed,
    String? linkedActivityId,
    String? linkedActivityTitle,
    String? mode,
  }) async {
    final now = DateTime.now();
    final rawSec = elapsedSeconds ?? now.difference(startedAt).inSeconds;
    final actualSec = rawSec.clamp(0, 86400);
    final ended = startedAt.add(Duration(seconds: actualSec));

    final session = WorkSessionItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: title,
      plannedMinutes: plannedMinutes,
      startedAt: startedAt,
      endedAt: ended,
      completed: completed,
      linkedActivityTitle: linkedActivityTitle,
      sessionMode: mode,
    );
    await ref.read(workSessionsProvider.notifier).addSession(session);

    if (linkedActivityId != null && actualSec >= 5) {
      try {
        final acts = await ref.read(activitiesProvider.future);
        final act = acts.where((a) => a.id == linkedActivityId).firstOrNull;
        if (act != null) {
          await _applyProgressToActivity(
            act,
            elapsedSeconds: actualSec,
            referenceDate: ended,
          );
        }
      } catch (e, st) {
        reportError('ActiveFocusNotifier.applyProgressToActivity', e, st);
      }
    }

    return session;
  }
}
