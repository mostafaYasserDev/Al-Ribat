import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/focus/data/work_session_item_model.dart';
import 'package:al_ribat/features/focus/domain/active_focus_state.dart';
import 'package:al_ribat/features/prayer/data/prayer_check_in_store.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/reflections/data/reflection_entry_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

/// Unified synchronization layer between Al-Ribat (Flutter) and all native
/// Android home-screen widgets (Wave 1: Day Timeline, Next Prayer Countdown,
/// 5-Prayer Check-In Strip, Interactive Today Tasks).
///
/// Design principles:
/// - Passes the user's selected font family (`fontFamily` + `customFontPath`)
///   so native Canvas rendering matches the app typography dynamically.
/// - Passes all localized strings via [ActiveL10n] (zero hardcoded Arabic in Kotlin).
/// - Uses millisecond epoch timestamps so Android `Chronometer` ticks live with
///   zero background battery drain.
class HomeWidgetSyncService {
  HomeWidgetSyncService._();

  static const String _bgTaskTogglesKey = 'ribat_bg_task_toggles_v1';

  static const List<String> allProviders = <String>[
    'DayTimelineWidgetProvider',
    'NextPrayerWidgetProvider',
    'PrayerStripWidgetProvider',
    'HabitsWidgetProvider',
    'FocusOrbWidgetProvider',
    'DailyRingsWidgetProvider',
    'ActivePhaseHeroWidgetProvider',
    'ConsistencyGridWidgetProvider',
    'ReflectionWidgetProvider',
    'ProjectSpotlightWidgetProvider',
  ];

  static String _qualifiedAndroidName(String provider) {
    if (provider == 'HabitsWidgetProvider') {
      return 'com.mostafayasser.alribat.$provider';
    }
    return 'com.mostafayasser.alribat.widgets.$provider';
  }

  static Future<void> _updateAndroidWidget(String provider) {
    return HomeWidget.updateWidget(
      name: provider,
      qualifiedAndroidName: _qualifiedAndroidName(provider),
    );
  }

  static bool get _isSupported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Merges any optimistic task check-off taps recorded by the Android widget
  /// while the app was closed into Hive via [activityRepo].
  static Future<int> mergePendingTaskToggles(
    ActivityRepository activityRepo,
  ) async {
    if (!_isSupported) return 0;
    try {
      var applied = 0;

      // 1. Merge any instant prayer confirmations/unchecks recorded from widgets.
      // Only remove entries from the native queue AFTER they are committed.
      final rawPrayers =
          await HomeWidget.getWidgetData<String>('nativePendingPrayers');
      if (rawPrayers != null && rawPrayers.isNotEmpty) {
        final failedPrayers = <String>[];
        try {
          final decoded = jsonDecode(rawPrayers);
          if (decoded is List) {
            for (final item in decoded.whereType<String>()) {
              final parts = item.split('|');
              if (parts.length < 2) continue;
              final phase = PrayerPhase.fromName(parts[1]);
              if (phase == null) continue;
              final parsedDate = DateTime.tryParse(parts[0]);
              if (parsedDate == null) continue;
              final prayed = parts.length >= 3 ? parts[2] == '1' : true;
              try {
                await PrayerCheckInStore.setPrayed(phase, parsedDate, prayed);
                applied++;
              } catch (e, st) {
                failedPrayers.add(item);
                reportError('HomeWidgetSyncService.savePendingPrayer', e, st);
              }
            }
          }
        } catch (e, st) {
          reportError('HomeWidgetSyncService.decodePendingPrayers', e, st);
        }
        await HomeWidget.saveWidgetData<String>(
          'nativePendingPrayers',
          failedPrayers.isEmpty ? '' : jsonEncode(failedPrayers),
        );
      }

      // 2. Merge any instant task check-offs recorded from the Today Tasks widget.
      // Only clear queues AFTER Hive commits succeed; preserve any failed entries.
      final rawTasks =
          await HomeWidget.getWidgetData<String>('nativePendingTasks');
      final nativePending = <String>[];
      if (rawTasks != null && rawTasks.isNotEmpty) {
        try {
          final decoded = jsonDecode(rawTasks);
          if (decoded is List) {
            nativePending.addAll(decoded.whereType<String>());
          }
        } catch (e, st) {
          reportError('HomeWidgetSyncService.decodePendingTasks', e, st);
        }
      }

      final sp = await SharedPreferences.getInstance();
      await sp.reload();
      final legacyPending = sp.getStringList(_bgTaskTogglesKey) ?? const [];
      final pending = <String>[...nativePending, ...legacyPending];

      if (pending.isEmpty) {
        if (rawTasks != null && rawTasks.isNotEmpty) {
          await HomeWidget.saveWidgetData<String>('nativePendingTasks', '');
        }
        if (legacyPending.isNotEmpty) {
          await sp.remove(_bgTaskTogglesKey);
        }
        return applied;
      }

      final activities = await activityRepo.loadAll();
      final byId = {for (final a in activities) a.id: a};
      final failedNative = <String>[];
      final failedLegacy = <String>[];

      for (var i = 0; i < pending.length; i++) {
        final entry = pending[i];
        final isNative = i < nativePending.length;
        final parts = entry.split('|');
        if (parts.length != 3) continue;
        final dayKey = parts[0];
        final taskId = parts[1];
        final wantDone = parts[2] == '1';
        final existing = byId[taskId];
        if (existing == null) continue;
        if (existing.isDoneOn(dayKey) == wantDone) continue;

        final updatedDates = Set<String>.from(existing.historyDates);
        final updatedSkips = Set<String>.from(existing.skippedDates);
        final updatedHistory = existing.history
            .where((r) => r.date != dayKey)
            .toList(growable: true);

        if (wantDone) {
          updatedDates.add(dayKey);
          updatedSkips.remove(dayKey);
          updatedHistory.add(
            ActivityRecord(
              date: dayKey,
              isSkipped: false,
              progress: existing.isMeasurable ? (existing.targetGoal ?? 1) : 1,
            ),
          );
        } else {
          updatedDates.remove(dayKey);
        }

        final updated = existing.copyWith(
          historyDates: updatedDates,
          skippedDates: updatedSkips,
          history: updatedHistory,
        );
        try {
          await activityRepo.save(updated);
          byId[taskId] = updated;
          applied++;
        } catch (e, st) {
          if (isNative) {
            failedNative.add(entry);
          } else {
            failedLegacy.add(entry);
          }
          reportError('HomeWidgetSyncService.savePendingTask', e, st);
        }
      }

      if (rawTasks != null && rawTasks.isNotEmpty) {
        await HomeWidget.saveWidgetData<String>(
          'nativePendingTasks',
          failedNative.isEmpty ? '' : jsonEncode(failedNative),
        );
      }
      if (legacyPending.isNotEmpty) {
        if (failedLegacy.isEmpty) {
          await sp.remove(_bgTaskTogglesKey);
        } else {
          await sp.setStringList(_bgTaskTogglesKey, failedLegacy);
        }
      }

      return applied;
    } catch (e, st) {
      reportError('HomeWidgetSyncService.mergePendingTaskToggles', e, st);
      return 0;
    }
  }

  /// Updates only the live Focus Orb widget when a session starts/pauses/ends.
  static Future<void> syncFocusState(ActiveFocusState? focus) async {
    if (!_isSupported) return;
    try {
      await _saveFocusPayload(focus);
      if (Platform.isAndroid) {
        await _updateAndroidWidget('FocusOrbWidgetProvider');
        await _updateAndroidWidget('DailyRingsWidgetProvider');
      }
    } catch (e, st) {
      reportError('HomeWidgetSyncService.syncFocusState', e, st);
    }
  }

  static Future<void> _saveFocusPayload(ActiveFocusState? focus) async {
    final l10n = ActiveL10n.current;
    final hasSession = focus != null;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final endEpochMs = hasSession ? nowMs + (focus.remainingSeconds * 1000) : 0;
    final totalSec = hasSession ? focus.plannedSeconds : 1;
    final progress = hasSession
        ? ((totalSec - focus.remainingSeconds) / totalSec).clamp(0.0, 1.0)
        : 0.0;

    await HomeWidget.saveWidgetData<bool>('focusActive', hasSession);
    await HomeWidget.saveWidgetData<bool>(
      'focusPaused',
      focus?.isPaused ?? false,
    );
    await HomeWidget.saveWidgetData<String>('focusTitle', focus?.title ?? '');
    await HomeWidget.saveWidgetData<int>('focusEndEpochMs', endEpochMs);
    await HomeWidget.saveWidgetData<int>(
      'focusRemainingSec',
      focus?.remainingSeconds ?? 0,
    );
    await HomeWidget.saveWidgetData<double>('focusProgress', progress);
    await HomeWidget.saveWidgetData<String>(
      'labelFocusTitle',
      l10n.widgetFocusTitle,
    );
    await HomeWidget.saveWidgetData<String>(
      'labelFocusStart25',
      l10n.widgetFocusStart25,
    );
    await HomeWidget.saveWidgetData<String>(
      'labelFocusRunning',
      l10n.widgetFocusRunning,
    );
    await HomeWidget.saveWidgetData<String>(
      'labelFocusPaused',
      l10n.widgetFocusPaused,
    );
  }

  /// Syncs the complete widget payload and requests refresh for all 10 widgets.
  static Future<void> syncAll({
    required List<ActivityItem> activities,
    PrayerSchedule? schedule,
    AppSettings? settings,
    ActiveFocusState? activeFocus,
  }) async {
    if (!_isSupported) return;
    try {
      final now = DateTime.now();
      final dayKey = DateFormat('yyyy-MM-dd').format(now);
      final l10n = ActiveL10n.current;
      final localeCode = l10n.localeName;
      final isRtl = localeCode == 'ar' || localeCode == 'ur';

      final dueToday =
          activities.where((a) => activityVisibleOnDate(a, now)).toList();
      final totalHabits = dueToday.length;
      final completedHabits = dueToday.where((a) => a.isDoneOn(dayKey)).length;

      final habitsListLegacy = dueToday
          .map((a) => '${a.isDoneOn(dayKey) ? "[x]" : "[ ]"} ${a.title}')
          .join('\n');

      String dateDisplay;
      try {
        dateDisplay = DateFormat('EEEE · d MMMM', localeCode).format(now);
      } catch (_) {
        dateDisplay = DateFormat('yyyy/MM/dd').format(now);
      }

      // Typography (respects whatever font the user selected inside the app)
      final fontFamily = settings?.fontFamily ?? AppFontFamily.thmanyah;
      final customFontPath = settings?.customFontPath ?? '';
      await HomeWidget.saveWidgetData<String>('fontFamily', fontFamily.name);
      await HomeWidget.saveWidgetData<String>('customFontPath', customFontPath);
      await HomeWidget.saveWidgetData<bool>('isRtl', isRtl);
      await HomeWidget.saveWidgetData<String>('localeCode', localeCode);
      await HomeWidget.saveWidgetData<String>('dayKey', dayKey);
      await HomeWidget.saveWidgetData<String>('dateDisplay', dateDisplay);

      // Legacy keys kept intact for backward compatibility
      await HomeWidget.saveWidgetData<int>('totalHabits', totalHabits);
      await HomeWidget.saveWidgetData<int>('completedHabits', completedHabits);
      await HomeWidget.saveWidgetData<String>('currentDate', dateDisplay);
      await HomeWidget.saveWidgetData<String>('habitsList', habitsListLegacy);

      // Localized labels (zero hardcoded UI Arabic in native XML/Kotlin)
      await HomeWidget.saveWidgetData<String>(
        'labelDayMapTitle',
        l10n.widgetDayMapTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelPrayersTitle',
        l10n.widgetPrayersTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelPrayersSubtitle',
        l10n.widgetPrayersSubtitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelTasksTitle',
        l10n.widgetTasksTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelTasksEmpty',
        l10n.widgetTasksEmpty,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelNowBadge',
        l10n.widgetNowBadge,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelNoTasksLinked',
        l10n.widgetNoTasksLinked,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelNextPrayer',
        l10n.widgetNextPrayerLabel,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelRemainingPrefix',
        l10n.widgetRemainingPrefix,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelRingsTitle',
        l10n.widgetRingsTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelRingsPrayers',
        l10n.widgetRingsPrayers,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelRingsTasks',
        l10n.widgetRingsTasks,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelRingsFocus',
        l10n.widgetRingsFocus,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelRingsMinShort',
        l10n.widgetRingsMinShort,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelHeroPriority',
        l10n.widgetHeroPriority,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelHeroStartFocus',
        l10n.widgetHeroStartFocus,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelHeroDone',
        l10n.widgetHeroDone,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelHeroAllClear',
        l10n.widgetHeroAllClear,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelGridTitle',
        l10n.widgetGridTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelGridSubtitle',
        l10n.widgetGridSubtitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelReflectionTitle',
        l10n.widgetReflectionTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelReflectionMotto',
        l10n.widgetReflectionMotto,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelReflectionWrite',
        l10n.widgetReflectionWrite,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelProjectEmptyTitle',
        l10n.widgetProjectEmptyTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelProjectEmptySub',
        l10n.widgetProjectEmptySub,
      );
      await HomeWidget.saveWidgetData<String>(
        'labelProjectContinue',
        l10n.widgetProjectContinue,
      );

      // Focus Orb payload (#4)
      await _saveFocusPayload(activeFocus);

      // Prayer timeline & active phase
      if (schedule != null && schedule.today.isNotEmpty) {
        final todayPrayers = schedule.today;
        final activePrayer = _resolveActivePrayer(todayPrayers, now);
        final nextPrayer = _resolveNextPrayer(
          todayPrayers,
          schedule.tomorrowFajr,
          now,
        );
        final palette = _phasePalette(activePrayer?.phase ?? PrayerPhase.fajr);
        final activeName = activePrayer != null
            ? _localizedPhaseName(activePrayer.phase, l10n)
            : _localizedPhaseName(PrayerPhase.fajr, l10n);
        final nextName = _localizedPhaseName(nextPrayer.phase, l10n);

        final phaseStartMs = activePrayer?.time.millisecondsSinceEpoch ??
            schedule.yesterdayIsha?.time.millisecondsSinceEpoch ??
            now.millisecondsSinceEpoch;
        final phaseEndMs = nextPrayer.time.millisecondsSinceEpoch;

        final timeFmt = DateFormat('h:mm', localeCode);
        final nextTimeLabel = _formatTime(nextPrayer.time, localeCode);

        final prayedMap = PrayerCheckInStore.readAllFromHive()[dayKey] ?? {};
        var prayedCount = 0;

        final prayersPayload = <Map<String, dynamic>>[];
        for (final p in todayPrayers) {
          final isPrayed = prayedMap.contains(p.phase.name);
          if (isPrayed) prayedCount++;
          final isActive = activePrayer?.phase == p.phase;
          final isPast = p.time.isBefore(now) && !isActive;

          final linked = dueToday
              .where((a) => a.linkedPrayer == p.phase)
              .toList(growable: false);
          final doneLinked = linked.where((a) => a.isDoneOn(dayKey)).length;
          final summary = linked.isEmpty
              ? l10n.widgetNoTasksLinked
              : linked.take(2).map((a) => a.title).join(' · ');

          prayersPayload.add({
            'phase': p.phase.name,
            'name': _localizedPhaseName(p.phase, l10n),
            'timeLabel': timeFmt.format(p.time),
            'epochMs': p.time.millisecondsSinceEpoch,
            'isPrayed': isPrayed,
            'isActive': isActive,
            'isPast': isPast,
            'tasksSummary': summary,
            'doneTasks': doneLinked,
            'totalTasks': linked.length,
          });
        }

        await HomeWidget.saveWidgetData<String>(
          'activePhase',
          activePrayer?.phase.name ?? PrayerPhase.fajr.name,
        );
        await HomeWidget.saveWidgetData<String>(
          'activePhaseTitle',
          l10n.homeRibatAfterPrayer(activeName),
        );
        await HomeWidget.saveWidgetData<String>('accentHex', palette.$1);
        await HomeWidget.saveWidgetData<String>('deepHex', palette.$2);
        await HomeWidget.saveWidgetData<String>('softHex', palette.$3);
        await HomeWidget.saveWidgetData<String>('nextPrayerName', nextName);
        await HomeWidget.saveWidgetData<String>(
          'nextPrayerTimeLabel',
          nextTimeLabel,
        );
        await HomeWidget.saveWidgetData<int>('nextPrayerEpochMs', phaseEndMs);
        await HomeWidget.saveWidgetData<int>('phaseStartMs', phaseStartMs);
        await HomeWidget.saveWidgetData<int>('phaseEndMs', phaseEndMs);
        await HomeWidget.saveWidgetData<int>('prayedCount', prayedCount);
        await HomeWidget.saveWidgetData<int>('totalPrayers', 5);
        await HomeWidget.saveWidgetData<String>(
          'prayersJson',
          jsonEncode(prayersPayload),
        );
      }

      // Tasks payload (prioritize undone first, cap to 6 for crisp home-screen scan)
      final orderedTasks = [...dueToday]..sort((a, b) {
          final da = a.isDoneOn(dayKey) ? 1 : 0;
          final db = b.isDoneOn(dayKey) ? 1 : 0;
          if (da != db) return da - db;
          return a.orderIndex.compareTo(b.orderIndex);
        });

      final tasksPayload = orderedTasks.take(6).map((a) {
        final phaseLabel = a.linkedPrayer != null
            ? _localizedPhaseName(a.linkedPrayer!, l10n)
            : '';
        return {
          'id': a.id,
          'title': a.title,
          'phaseLabel': phaseLabel,
          'isDone': a.isDoneOn(dayKey),
        };
      }).toList(growable: false);

      await HomeWidget.saveWidgetData<String>(
        'tasksJson',
        jsonEncode(tasksPayload),
      );

      // Active Phase Hero top task (#6)
      final activePhaseName = schedule != null && schedule.today.isNotEmpty
          ? _resolveActivePrayer(schedule.today, now)?.phase
          : null;
      final heroTask = orderedTasks.firstWhere(
        (a) => !a.isDoneOn(dayKey) && a.linkedPrayer == activePhaseName,
        orElse: () => orderedTasks.firstWhere(
          (a) => !a.isDoneOn(dayKey),
          orElse: () => ActivityItem(
            id: '',
            title: l10n.widgetHeroAllClear,
            createdAt: now,
          ),
        ),
      );
      await HomeWidget.saveWidgetData<String>('heroTaskId', heroTask.id);
      await HomeWidget.saveWidgetData<String>('heroTaskTitle', heroTask.title);

      // Today's focus minutes (#5 Daily Rings)
      final focusMinutesToday = readTodayFocusMinutes(now);
      await HomeWidget.saveWidgetData<int>(
        'focusMinutesToday',
        focusMinutesToday,
      );

      // 28-day consistency grid (#7)
      final prayedAll = PrayerCheckInStore.readAllFromHive();
      final gridLevels = <double>[];
      var totalScore = 0.0;
      for (var i = 27; i >= 0; i--) {
        final d = DateTime(now.year, now.month, now.day - i);
        final key = DateFormat('yyyy-MM-dd').format(d);
        final pScore = ((prayedAll[key]?.length ?? 0) / 5.0).clamp(0.0, 1.0);
        final dueList =
            activities.where((a) => activityVisibleOnDate(a, d)).toList();
        final due = dueList.length;
        final done = due == 0
            ? 0.0
            : (dueList.where((a) => a.isDoneOn(key)).length / due)
                .clamp(0.0, 1.0);
        final combined = (pScore * 0.55 + done * 0.45).clamp(0.0, 1.0);
        gridLevels.add(double.parse(combined.toStringAsFixed(2)));
        totalScore += combined;
      }
      final consistencyPercent = ((totalScore / 28.0) * 100).round();
      await HomeWidget.saveWidgetData<String>(
        'gridLevelsJson',
        jsonEncode(gridLevels),
      );
      await HomeWidget.saveWidgetData<int>(
        'consistencyPercent',
        consistencyPercent,
      );

      // Daily Reflection / Pinned Quote (#8)
      final reflData = _readFeaturedReflection(l10n.widgetReflectionFallback);
      await HomeWidget.saveWidgetData<String>('reflectionText', reflData.$1);
      await HomeWidget.saveWidgetData<String>('reflectionDate', reflData.$2);

      // Project Spotlight (#9)
      final projectData = _readSpotlightProject(activities, dayKey);
      await HomeWidget.saveWidgetData<bool>('hasProject', projectData.$1);
      await HomeWidget.saveWidgetData<String>('projectName', projectData.$2);
      await HomeWidget.saveWidgetData<String>(
          'projectNextTask', projectData.$3);
      await HomeWidget.saveWidgetData<int>('projectDone', projectData.$4);
      await HomeWidget.saveWidgetData<int>('projectTotal', projectData.$5);
      await HomeWidget.saveWidgetData<int>('projectPercent', projectData.$6);

      if (Platform.isAndroid) {
        for (final provider in allProviders) {
          await _updateAndroidWidget(provider);
        }
      } else if (Platform.isIOS) {
        await HomeWidget.updateWidget(iOSName: 'HabitsWidget');
      }
    } catch (e, st) {
      reportError('HomeWidgetSyncService.syncAll', e, st);
    }
  }

  /// Returns actual focus minutes logged on [now]'s calendar day.
  static int readTodayFocusMinutes(DateTime now) {
    if (!Hive.isBoxOpen('work_sessions_box')) return 0;
    try {
      final box = Hive.box<String>('work_sessions_box');
      var minutes = 0;
      for (final raw in box.values) {
        final item = WorkSessionItemModel.fromJson(raw);
        if (item.startedAt.year == now.year &&
            item.startedAt.month == now.month &&
            item.startedAt.day == now.day) {
          final dur = item.endedAt.difference(item.startedAt).inMinutes;
          if (dur > 0) minutes += dur;
        }
      }
      return minutes;
    } catch (_) {
      return 0;
    }
  }

  static (String, String) _readFeaturedReflection(String fallback) {
    if (!Hive.isBoxOpen('reflections_box')) {
      return (fallback, DateFormat('d MMM').format(DateTime.now()));
    }
    try {
      final box = Hive.box<String>('reflections_box');
      if (box.isEmpty) {
        return (fallback, DateFormat('d MMM').format(DateTime.now()));
      }
      final entries = <ReflectionEntryModel>[];
      for (final raw in box.values) {
        entries.add(ReflectionEntryModel.fromJson(raw));
      }
      entries.sort((a, b) {
        if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
        return b.createdAt.compareTo(a.createdAt);
      });
      final top = entries.first;
      final cleanText = top.text.trim().isNotEmpty ? top.text.trim() : fallback;
      final dateLabel = DateFormat('d MMM').format(top.createdAt);
      return (cleanText, dateLabel);
    } catch (_) {
      return (fallback, DateFormat('d MMM').format(DateTime.now()));
    }
  }

  static (bool, String, String, int, int, int) _readSpotlightProject(
    List<ActivityItem> activities,
    String dayKey,
  ) {
    final grouped = <String, List<ActivityItem>>{};
    for (final a in activities) {
      final name = a.projectName?.trim() ?? '';
      if (name.isEmpty) continue;
      grouped.putIfAbsent(name, () => <ActivityItem>[]).add(a);
    }
    if (grouped.isEmpty) {
      return (false, '', '', 0, 0, 0);
    }
    final sorted = grouped.entries.toList()
      ..sort((a, b) => b.value.length.compareTo(a.value.length));
    final pick = sorted.first;
    final total = pick.value.length;
    final done = pick.value.where((a) => a.isDoneOn(dayKey)).length;
    final percent = total == 0 ? 0 : ((done / total) * 100).round();
    final nextTask = pick.value
            .where((a) => !a.isDoneOn(dayKey))
            .map((a) => a.title)
            .firstOrNull ??
        pick.value.first.title;
    return (true, pick.key, nextTask, done, total, percent);
  }

  static PrayerTime? _resolveActivePrayer(
    List<PrayerTime> today,
    DateTime now,
  ) {
    PrayerTime? active;
    for (final p in today) {
      if (!p.time.isAfter(now)) {
        active = p;
      }
    }
    return active;
  }

  static PrayerTime _resolveNextPrayer(
    List<PrayerTime> today,
    PrayerTime tomorrowFajr,
    DateTime now,
  ) {
    for (final p in today) {
      if (p.time.isAfter(now)) return p;
    }
    return tomorrowFajr;
  }

  static String _formatTime(DateTime time, String localeCode) {
    try {
      return DateFormat.jm(localeCode).format(time);
    } catch (_) {
      return DateFormat('HH:mm').format(time);
    }
  }

  static String _localizedPhaseName(PrayerPhase phase, AppLocalizations l10n) {
    final code = l10n.localeName;
    if (code == 'ar' || code == 'ur') {
      return phase.arabicName;
    }
    return phase.englishName;
  }

  /// (accent, deep, soft) hex palette matching Al-Ribat's prayer phase accents.
  static (String, String, String) _phasePalette(PrayerPhase phase) {
    return switch (phase) {
      PrayerPhase.fajr => ('#0F9D76', '#0A4A3E', '#34D399'),
      PrayerPhase.dhuhr => ('#D98A1A', '#5E3B08', '#FBBF24'),
      PrayerPhase.asr => ('#C9643B', '#562512', '#FB923C'),
      PrayerPhase.maghrib => ('#B84A62', '#4F1A26', '#FB7185'),
      PrayerPhase.isha => ('#4F67D8', '#1B265C', '#818CF8'),
    };
  }
}
