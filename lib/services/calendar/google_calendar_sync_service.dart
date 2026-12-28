import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/timezone.dart' as tz;

import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import '../google/google_account_service.dart';
import 'ics_export_service.dart';

/// Syncs prayer blocks and scheduled activities into a dedicated secondary
/// Google Calendar (`الرباط — أوقات الصلاة`) using incremental OAuth scopes.
abstract final class GoogleCalendarSyncService {
  /// Least-privilege scope: only creates and manages calendars owned by Al-Ribat.
  static const _scope = 'https://www.googleapis.com/auth/calendar.app.created';
  static const _calendarMarker = '[alribat-calendar-v1]';
  static String get _calendarTitle => ActiveL10n.current.gcalTitle;
  static const calendarIdKey = 'google_calendar_id';
  static const syncMapKey = 'google_calendar_sync_map';
  static const lastSyncAtKey = 'google_calendar_last_sync_at';
  static const autoSyncEnabledKey = 'google_calendar_auto_sync';

  static DateTime? get lastSyncedAt {
    if (!Hive.isBoxOpen('meta_box')) return null;
    final raw = Hive.box<String>('meta_box').get(lastSyncAtKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  static bool get isAutoSyncEnabled {
    if (!Hive.isBoxOpen('meta_box')) return false;
    return Hive.box<String>('meta_box').get(autoSyncEnabledKey) == 'true';
  }

  static Future<void> setAutoSyncEnabled(bool enabled) async {
    if (!Hive.isBoxOpen('meta_box')) return;
    await Hive.box<String>('meta_box')
        .put(autoSyncEnabledKey, enabled ? 'true' : 'false');
  }

  @visibleForTesting
  static String formatDayKey(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  @visibleForTesting
  static List<String> findStaleUids({
    required Iterable<String> trackedUids,
    required Set<String> activeUids,
    required List<DateTime> syncedDates,
  }) {
    final prefixes =
        syncedDates.map((d) => 'alribat-act-${formatDayKey(d)}-').toList();
    return trackedUids
        .where(
          (uid) => prefixes.any(uid.startsWith) && !activeUids.contains(uid),
        )
        .toList();
  }

  static Future<String> ensureAlRibatCalendar() async {
    final box =
        Hive.isBoxOpen('meta_box') ? Hive.box<String>('meta_box') : null;
    final cachedId = box?.get(calendarIdKey);
    if (cachedId != null && cachedId.isNotEmpty) {
      final check = await GoogleAccountService.authorizedRequest(
        method: 'GET',
        uri: Uri.https(
          'www.googleapis.com',
          '/calendar/v3/calendars/${Uri.encodeComponent(cachedId)}',
        ),
        scopes: const [_scope],
      );
      if (check.statusCode >= 200 && check.statusCode < 300) {
        return cachedId;
      }
    }

    // Look for an existing Al-Ribat calendar before creating a new one
    // (match by language-independent marker first, then summary).
    String? pageToken;
    for (var page = 0; page < 10; page++) {
      final listUri = Uri.https(
        'www.googleapis.com',
        '/calendar/v3/users/me/calendarList',
        pageToken == null ? null : {'pageToken': pageToken},
      );
      final listResp = await GoogleAccountService.authorizedRequest(
        method: 'GET',
        uri: listUri,
        scopes: const [_scope],
      );
      if (listResp.statusCode < 200 || listResp.statusCode >= 300) break;
      final decoded = jsonDecode(listResp.body);
      final items = decoded is Map ? decoded['items'] : null;
      if (items is List) {
        for (final item in items) {
          if (item is Map) {
            final desc = item['description']?.toString() ?? '';
            final summary = item['summary']?.toString() ?? '';
            if (desc.contains(_calendarMarker) || summary == _calendarTitle) {
              final id = item['id']?.toString();
              if (id != null && id.isNotEmpty) {
                await box?.put(calendarIdKey, id);
                return id;
              }
            }
          }
        }
      }
      pageToken = decoded is Map ? decoded['nextPageToken']?.toString() : null;
      if (pageToken == null || pageToken.isEmpty) break;
    }

    final createResp = await GoogleAccountService.authorizedRequest(
      method: 'POST',
      uri: Uri.https('www.googleapis.com', '/calendar/v3/calendars'),
      scopes: const [_scope],
      extraHeaders: const {'Content-Type': 'application/json; charset=utf-8'},
      bodyBytes: utf8.encode(
        jsonEncode({
          'summary': _calendarTitle,
          'description': '${ActiveL10n.current.gcalDesc}\n$_calendarMarker',
          'timeZone': tz.local.name,
        }),
      ),
    );
    if (createResp.statusCode < 200 || createResp.statusCode >= 300) {
      throw Exception(
        ActiveL10n.current.gcalCreateFailed(createResp.statusCode),
      );
    }
    final created = jsonDecode(createResp.body) as Map<String, dynamic>;
    final newId = created['id']?.toString() ?? '';
    if (newId.isEmpty) {
      throw Exception(ActiveL10n.current.gcalMissingId);
    }
    await box?.put(calendarIdKey, newId);
    return newId;
  }

  static Future<({int syncedEvents})> syncTodaySchedule({
    required PrayerSchedule schedule,
    required List<ActivityItem> activities,
    required AppSettings settings,
  }) async {
    final calendarId = await ensureAlRibatCalendar();
    final box =
        Hive.isBoxOpen('meta_box') ? Hive.box<String>('meta_box') : null;
    final syncMap = _loadSyncMap(box);

    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final events = <CalendarEventSpec>[
      ...IcsExportService.buildEventsForSchedule(
        schedule: schedule,
        activities: activities,
        settings: settings,
        date: now,
        includeTomorrowPrayers: true,
      ),
      ...IcsExportService.buildEventsForSchedule(
        schedule: schedule,
        activities: activities,
        settings: settings,
        date: tomorrow,
        includeTomorrowPrayers: false,
      ).where((e) => e.uid.startsWith('alribat-act-')),
    ];

    var synced = 0;
    final activeUids = <String>{for (final ev in events) ev.uid};
    for (final ev in events) {
      final body = jsonEncode({
        'status': 'confirmed',
        'summary': ev.summary,
        'description': ev.description,
        'start': {
          'dateTime': ev.start.toUtc().toIso8601String(),
          'timeZone': tz.local.name,
        },
        'end': {
          'dateTime': ev.end.toUtc().toIso8601String(),
          'timeZone': tz.local.name,
        },
      });

      final existingId = syncMap[ev.uid];
      if (existingId != null && existingId.isNotEmpty) {
        final patch = await GoogleAccountService.authorizedRequest(
          method: 'PUT',
          uri: Uri.https(
            'www.googleapis.com',
            '/calendar/v3/calendars/${Uri.encodeComponent(calendarId)}/events/${Uri.encodeComponent(existingId)}',
          ),
          scopes: const [_scope],
          extraHeaders: const {
            'Content-Type': 'application/json; charset=utf-8'
          },
          bodyBytes: utf8.encode(body),
        );
        if (patch.statusCode >= 200 && patch.statusCode < 300) {
          synced++;
          continue;
        }
        // Only fall back to creating a new event if the existing one was deleted.
        if (patch.statusCode != 404 && patch.statusCode != 410) {
          continue;
        }
      }

      final insert = await GoogleAccountService.authorizedRequest(
        method: 'POST',
        uri: Uri.https(
          'www.googleapis.com',
          '/calendar/v3/calendars/${Uri.encodeComponent(calendarId)}/events',
        ),
        scopes: const [_scope],
        extraHeaders: const {'Content-Type': 'application/json; charset=utf-8'},
        bodyBytes: utf8.encode(body),
      );
      if (insert.statusCode >= 200 && insert.statusCode < 300) {
        final created = jsonDecode(insert.body) as Map<String, dynamic>;
        final eventId = created['id']?.toString();
        if (eventId != null && eventId.isNotEmpty) {
          syncMap[ev.uid] = eventId;
        }
        synced++;
      }
    }

    // Delete orphaned events from synced days that were deleted or skipped in Al-Ribat.
    final syncedDates = <DateTime>[now, tomorrow];
    final staleUids = findStaleUids(
      trackedUids: syncMap.keys,
      activeUids: activeUids,
      syncedDates: syncedDates,
    );
    for (final uid in staleUids) {
      final staleId = syncMap[uid];
      if (staleId != null && staleId.isNotEmpty) {
        try {
          await GoogleAccountService.authorizedRequest(
            method: 'DELETE',
            uri: Uri.https(
              'www.googleapis.com',
              '/calendar/v3/calendars/${Uri.encodeComponent(calendarId)}/events/${Uri.encodeComponent(staleId)}',
            ),
            scopes: const [_scope],
          );
        } catch (_) {}
      }
      syncMap.remove(uid);
    }

    await box?.put(syncMapKey, jsonEncode(syncMap));
    if (events.isNotEmpty && synced == 0) {
      throw ValidationFailure(
        ActiveL10n.current.gcalSyncFailed,
      );
    }
    await box?.put(lastSyncAtKey, DateTime.now().toIso8601String());
    return (syncedEvents: synced);
  }

  static Map<String, String> _loadSyncMap(Box<String>? box) {
    final raw = box?.get(syncMapKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }
}
