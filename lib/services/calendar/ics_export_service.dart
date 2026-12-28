import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/activity_schedule.dart';
import '../../core/constants/prayer_phase.dart';
import '../../core/security/app_security.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';

class CalendarEventSpec {
  const CalendarEventSpec({
    required this.uid,
    required this.summary,
    required this.description,
    required this.start,
    required this.end,
    this.rrule,
  });

  final String uid;
  final String summary;
  final String description;
  final DateTime start;
  final DateTime end;
  final String? rrule;
}

/// Generates standard RFC 5545 `.ics` calendar files for prayer times and
/// scheduled activities (works with Apple Calendar, Google Calendar, Outlook).
abstract final class IcsExportService {
  static String _localizedPrayerName(PrayerPhase phase) {
    final l10n = ActiveL10n.current;
    return switch (phase) {
      PrayerPhase.fajr => l10n.prayerFajr,
      PrayerPhase.dhuhr => l10n.prayerDhuhr,
      PrayerPhase.asr => l10n.prayerAsr,
      PrayerPhase.maghrib => l10n.prayerMaghrib,
      PrayerPhase.isha => l10n.prayerIsha,
    };
  }

  static List<CalendarEventSpec> buildEventsForSchedule({
    required PrayerSchedule schedule,
    required List<ActivityItem> activities,
    required AppSettings settings,
    DateTime? date,
    bool includeTomorrowPrayers = false,
  }) {
    final targetDate = date ?? DateTime.now();
    final events = <CalendarEventSpec>[];
    final slotDuration = Duration(minutes: settings.prayerSlotDurationMinutes);

    final prayerDays = <List<PrayerTime>>[
      schedule.today,
      if (includeTomorrowPrayers) [schedule.tomorrowFajr],
    ];
    for (final prayers in prayerDays) {
      for (final p in prayers) {
        final name = _localizedPrayerName(p.phase);
        events.add(
          CalendarEventSpec(
            uid:
                'alribat-prayer-${_dateKey(p.time)}-${p.phase.name}@alribat.app',
            summary: ActiveL10n.current.icsPrayerSummary(name),
            description: ActiveL10n.current.icsPrayerDesc(name),
            start: p.time,
            end: p.time.add(slotDuration),
          ),
        );
      }
    }

    final dayKey = _dateKey(targetDate);
    for (final act in activities) {
      if (!activityVisibleOnDate(act, targetDate) || act.isSkippedOn(dayKey)) {
        continue;
      }
      final start =
          _resolveActivityTime(act, schedule.today, targetDate, settings);
      if (start == null) continue;
      events.add(
        CalendarEventSpec(
          uid: 'alribat-act-${_dateKey(targetDate)}-${act.id}@alribat.app',
          summary: act.title,
          description: act.description ?? ActiveL10n.current.icsActivityDesc,
          start: start,
          end: start.add(const Duration(minutes: 30)),
        ),
      );
    }

    return events;
  }

  /// Builds events across [days] (1, 7, or 30), using RFC 5545 `RRULE` for
  /// daily/weekly recurring activities and prayer times for today (+ tomorrow
  /// when available in [schedule]).
  static List<CalendarEventSpec> buildEventsForIcs({
    required PrayerSchedule schedule,
    required List<ActivityItem> activities,
    required AppSettings settings,
    int days = 7,
    DateTime? startDate,
  }) {
    final safeDays = days.clamp(1, 30);
    final baseDate = startDate ?? DateTime.now();
    final events = <CalendarEventSpec>[];
    final slotDuration = Duration(minutes: settings.prayerSlotDurationMinutes);

    final prayerDays = <List<PrayerTime>>[
      schedule.today,
      if (safeDays >= 2) [schedule.tomorrowFajr],
    ];
    final repeatPrayers = safeDays > 2 ? 'FREQ=DAILY;COUNT=$safeDays' : null;
    for (var i = 0; i < prayerDays.length; i++) {
      // If repeating daily from today, only emit today's prayer block once.
      if (repeatPrayers != null && i > 0) break;
      for (final p in prayerDays[i]) {
        final name = _localizedPrayerName(p.phase);
        events.add(
          CalendarEventSpec(
            uid:
                'alribat-prayer-${_dateKey(p.time)}-${p.phase.name}@alribat.app',
            summary: ActiveL10n.current.icsPrayerSummary(name),
            description: ActiveL10n.current.icsPrayerDesc(name),
            start: p.time,
            end: p.time.add(slotDuration),
            rrule: repeatPrayers,
          ),
        );
      }
    }

    final emittedRecurringIds = <String>{};
    for (var offset = 0; offset < safeDays; offset++) {
      final d = DateTime(baseDate.year, baseDate.month, baseDate.day + offset);
      final dayKey = _dateKey(d);
      final dayPrayers = offset == 1
          ? [
              schedule.tomorrowFajr,
              ...schedule.today.where((p) => p.phase != PrayerPhase.fajr),
            ]
          : schedule.today;
      for (final act in activities) {
        if (!activityVisibleOnDate(act, d) || act.isSkippedOn(dayKey)) {
          continue;
        }
        if (emittedRecurringIds.contains(act.id)) continue;
        final start = _resolveActivityTime(act, dayPrayers, d, settings);
        if (start == null) continue;
        String? rrule;
        if (safeDays > 1 && act.repetition == ActivityRepetition.daily) {
          rrule = 'FREQ=DAILY;COUNT=$safeDays';
          emittedRecurringIds.add(act.id);
        } else if (safeDays >= 7 &&
            act.repetition == ActivityRepetition.weekly) {
          final count = (safeDays / 7).ceil();
          rrule = 'FREQ=WEEKLY;COUNT=$count';
          emittedRecurringIds.add(act.id);
        }
        events.add(
          CalendarEventSpec(
            uid: 'alribat-act-${_dateKey(d)}-${act.id}@alribat.app',
            summary: act.title,
            description: act.description ?? ActiveL10n.current.icsActivityDesc,
            start: start,
            end: start.add(const Duration(minutes: 30)),
            rrule: rrule,
          ),
        );
      }
    }
    return events;
  }

  static DateTime? _resolveActivityTime(
    ActivityItem act,
    List<PrayerTime> prayers,
    DateTime date,
    AppSettings settings,
  ) {
    if (act.reminderHour != null && act.reminderMinute != null) {
      return DateTime(
        date.year,
        date.month,
        date.day,
        act.reminderHour!,
        act.reminderMinute!,
      );
    }
    if (act.linkedPrayer != null) {
      for (final p in prayers) {
        if (p.phase == act.linkedPrayer) {
          final prayerOnDate = DateTime(
            date.year,
            date.month,
            date.day,
            p.time.hour,
            p.time.minute,
          );
          if (act.type == ActivityType.beforePrayer) {
            return prayerOnDate
                .subtract(Duration(minutes: settings.focusLeadMinutes));
          }
          if (act.type == ActivityType.afterPrayer) {
            return prayerOnDate
                .add(Duration(minutes: settings.prayerSlotDurationMinutes));
          }
          return prayerOnDate;
        }
      }
    }
    return null;
  }

  static String buildIcsContent(List<CalendarEventSpec> events) {
    final buf = StringBuffer()
      ..writeln('BEGIN:VCALENDAR')
      ..writeln('VERSION:2.0')
      ..writeln('PRODID:-//Al-Ribat//Prayer Productivity//AR')
      ..writeln('CALSCALE:GREGORIAN')
      ..writeln('METHOD:PUBLISH');

    final stamp = _formatUtc(DateTime.now().toUtc());
    for (final e in events) {
      buf
        ..writeln('BEGIN:VEVENT')
        ..writeln('UID:${e.uid}')
        ..writeln('DTSTAMP:$stamp')
        ..writeln('DTSTART:${_formatUtc(e.start.toUtc())}')
        ..writeln('DTEND:${_formatUtc(e.end.toUtc())}')
        ..writeln('SUMMARY:${_escape(e.summary)}')
        ..writeln('DESCRIPTION:${_escape(e.description)}');
      if (e.rrule != null && e.rrule!.isNotEmpty) {
        buf.writeln('RRULE:${e.rrule}');
      }
      buf.writeln('END:VEVENT');
    }
    buf.writeln('END:VCALENDAR');
    return buf.toString();
  }

  static Future<bool> exportInteractive({
    required PrayerSchedule schedule,
    required List<ActivityItem> activities,
    required AppSettings settings,
    int days = 7,
  }) async {
    final events = buildEventsForIcs(
      schedule: schedule,
      activities: activities,
      settings: settings,
      days: days,
    );
    final ics = buildIcsContent(events);
    const fileName = 'al_ribat_schedule.ics';

    if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
      final dir = await getTemporaryDirectory();
      final path = '${dir.path}/$fileName';
      await File(path).writeAsString(ics, flush: true);
      await AppSecurity.runExternalFlow(
        () => Share.shareXFiles(
          [XFile(path)],
          subject: ActiveL10n.current.icsShareSubject,
        ),
      );
      return true;
    }

    final dest = await AppSecurity.runExternalFlow(
      () => FilePicker.platform.saveFile(
        dialogTitle: ActiveL10n.current.icsSaveTitle,
        fileName: fileName,
        type: FileType.custom,
        allowedExtensions: const ['ics'],
      ),
    );
    if (dest == null) return false;
    final outPath = dest.toLowerCase().endsWith('.ics') ? dest : '$dest.ics';
    await File(outPath).writeAsString(ics, flush: true);
    return true;
  }

  static String _dateKey(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  static String _formatUtc(DateTime utc) {
    final y = utc.year.toString().padLeft(4, '0');
    final m = utc.month.toString().padLeft(2, '0');
    final d = utc.day.toString().padLeft(2, '0');
    final hh = utc.hour.toString().padLeft(2, '0');
    final mm = utc.minute.toString().padLeft(2, '0');
    final ss = utc.second.toString().padLeft(2, '0');
    return '$y$m${d}T$hh$mm${ss}Z';
  }

  static String _escape(String text) => text
      .replaceAll('\\', '\\\\')
      .replaceAll('\n', '\\n')
      .replaceAll(',', '\\,')
      .replaceAll(';', '\\;');
}
