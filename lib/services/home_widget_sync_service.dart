import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/prayer/data/prayer_check_in_store.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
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

  static const List<String> wave1Providers = <String>[
    'DayTimelineWidgetProvider',
    'NextPrayerWidgetProvider',
    'PrayerStripWidgetProvider',
    'HabitsWidgetProvider',
  ];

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

      // 1. Merge any instant prayer confirmations recorded from the Prayer Strip / Day Map widgets
      final rawPrayers =
          await HomeWidget.getWidgetData<String>('nativePendingPrayers');
      if (rawPrayers != null && rawPrayers.isNotEmpty) {
        final decoded = jsonDecode(rawPrayers);
        if (decoded is List) {
          for (final item in decoded.whereType<String>()) {
            final parts = item.split('|');
            if (parts.length != 2) continue;
            final phase = PrayerPhase.fromName(parts[1]);
            if (phase == null) continue;
            final parsedDate = DateTime.tryParse(parts[0]);
            if (parsedDate == null) continue;
            await PrayerCheckInStore.markPrayed(phase, parsedDate);
            applied++;
          }
        }
        await HomeWidget.saveWidgetData<String>('nativePendingPrayers', '');
      }

      // 2. Merge any instant task check-offs recorded from the Today Tasks widget
      final rawTasks =
          await HomeWidget.getWidgetData<String>('nativePendingTasks');
      final pending = <String>[];
      if (rawTasks != null && rawTasks.isNotEmpty) {
        final decoded = jsonDecode(rawTasks);
        if (decoded is List) {
          pending.addAll(decoded.whereType<String>());
        }
        await HomeWidget.saveWidgetData<String>('nativePendingTasks', '');
      }

      final sp = await SharedPreferences.getInstance();
      await sp.reload();
      final legacyPending = sp.getStringList(_bgTaskTogglesKey);
      if (legacyPending != null && legacyPending.isNotEmpty) {
        pending.addAll(legacyPending);
        await sp.remove(_bgTaskTogglesKey);
      }

      if (pending.isEmpty) return applied;

      final activities = await activityRepo.loadAll();
      final byId = {for (final a in activities) a.id: a};

      for (final entry in pending) {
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
        await activityRepo.save(updated);
        byId[taskId] = updated;
        applied++;
      }

      return applied;
    } catch (e, st) {
      reportError('HomeWidgetSyncService.mergePendingTaskToggles', e, st);
      return 0;
    }
  }

  /// Syncs the complete widget payload and requests refresh for all Wave 1 widgets.
  static Future<void> syncAll({
    required List<ActivityItem> activities,
    PrayerSchedule? schedule,
    AppSettings? settings,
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

      if (Platform.isAndroid) {
        for (final provider in wave1Providers) {
          await HomeWidget.updateWidget(name: provider);
        }
      } else if (Platform.isIOS) {
        await HomeWidget.updateWidget(iOSName: 'HabitsWidget');
      }
    } catch (e, st) {
      reportError('HomeWidgetSyncService.syncAll', e, st);
    }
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
