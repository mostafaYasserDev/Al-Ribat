import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:al_ribat/core/errors/error_reporter.dart';
import '../domain/prayer_phase.dart';

/// Stores daily "Did you pray?" check-in confirmations in `meta_box` with a
/// lightweight `SharedPreferences` bridge so background notification actions
/// (`onDidReceiveBackgroundNotificationResponse`) can record confirmations
/// safely without opening Hive in a background isolate.
class PrayerCheckInStore {
  PrayerCheckInStore._();

  static const String metaBoxKey = 'prayer_checkins_v1';
  static const String _bgPendingKey = 'ribat_bg_prayer_checkins_v1';
  static const int _retentionDays = 45;

  static String dateKey(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  /// Reads all stored check-ins from `meta_box` (date -> set of phase names).
  static Map<String, Set<String>> readAllFromHive() {
    if (!Hive.isBoxOpen('meta_box')) return {};
    final raw = Hive.box<String>('meta_box').get(metaBoxKey);
    return _decodeMap(raw);
  }

  /// Returns `true` if [phase] is marked as prayed on [date].
  static bool isPrayedOn(PrayerPhase phase, DateTime date) {
    final all = readAllFromHive();
    return all[dateKey(date)]?.contains(phase.name) ?? false;
  }

  /// Returns the count of recorded prayers on [date] (`0..5`).
  static int prayedCountOn(DateTime date) {
    final all = readAllFromHive();
    return all[dateKey(date)]?.length ?? 0;
  }

  /// Records a prayer confirmation directly in `meta_box` (foreground/UI).
  static Future<void> markPrayed(PrayerPhase phase, DateTime date) async {
    if (!Hive.isBoxOpen('meta_box')) {
      await recordBackgroundCheckIn(phase.name, dateKey(date));
      return;
    }
    final all = readAllFromHive();
    final key = dateKey(date);
    final set = all.putIfAbsent(key, () => <String>{});
    set.add(phase.name);
    await _persistToHive(all);
  }

  /// Toggles a prayer confirmation in `meta_box`.
  static Future<void> setPrayed(
    PrayerPhase phase,
    DateTime date,
    bool prayed,
  ) async {
    if (!Hive.isBoxOpen('meta_box')) return;
    final all = readAllFromHive();
    final key = dateKey(date);
    final set = all.putIfAbsent(key, () => <String>{});
    if (prayed) {
      set.add(phase.name);
    } else {
      set.remove(phase.name);
      if (set.isEmpty) all.remove(key);
    }
    await _persistToHive(all);
  }

  /// Safe to call from `@pragma('vm:entry-point')` background notification
  /// handlers where Hive is not initialized.
  static Future<void> recordBackgroundCheckIn(
    String phaseName,
    String dayKey,
  ) async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.reload();
      final list = sp.getStringList(_bgPendingKey)?.toList() ?? <String>[];
      final entry = '$dayKey|$phaseName';
      if (!list.contains(entry)) {
        list.add(entry);
        await sp.setStringList(_bgPendingKey, list);
      }
    } catch (e, st) {
      reportError('PrayerCheckInStore.recordBackgroundCheckIn', e, st);
    }
  }

  /// Merges any confirmations recorded in the background isolate into Hive.
  static Future<int> mergeBackgroundPending() async {
    if (!Hive.isBoxOpen('meta_box')) return 0;
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.reload();
      final pending = sp.getStringList(_bgPendingKey);
      if (pending == null || pending.isEmpty) return 0;
      final all = readAllFromHive();
      var merged = 0;
      for (final item in pending) {
        final parts = item.split('|');
        if (parts.length != 2) continue;
        final day = parts[0];
        final phase = parts[1];
        if (PrayerPhase.fromName(phase) == null) continue;
        final set = all.putIfAbsent(day, () => <String>{});
        if (set.add(phase)) merged++;
      }
      await _persistToHive(all);
      await sp.remove(_bgPendingKey);
      return merged;
    } catch (e, st) {
      reportError('PrayerCheckInStore.mergeBackgroundPending', e, st);
      return 0;
    }
  }

  static Future<void> _persistToHive(Map<String, Set<String>> all) async {
    // Prune entries older than retention window to keep meta_box compact.
    final now = DateTime.now();
    final cutoff = DateTime(now.year, now.month, now.day - _retentionDays);
    final cutoffKey = dateKey(cutoff);
    final pruned = <String, List<String>>{};
    all.forEach((day, phases) {
      if (day.compareTo(cutoffKey) >= 0 && phases.isNotEmpty) {
        pruned[day] = phases.toList()..sort();
      }
    });
    await Hive.box<String>('meta_box').put(metaBoxKey, jsonEncode(pruned));
  }

  static Map<String, Set<String>> _decodeMap(String? raw) {
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      final out = <String, Set<String>>{};
      decoded.forEach((key, value) {
        if (key is String && value is List) {
          out[key] = value.whereType<String>().toSet();
        }
      });
      return out;
    } catch (_) {
      return {};
    }
  }
}
