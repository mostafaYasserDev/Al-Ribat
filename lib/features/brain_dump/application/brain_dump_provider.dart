import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import '../domain/brain_dump_item.dart';

final brainDumpProvider =
    NotifierProvider<BrainDumpNotifier, List<BrainDumpItem>>(
  BrainDumpNotifier.new,
);

class BrainDumpNotifier extends Notifier<List<BrainDumpItem>> {
  static const _storageKey = 'brain_dump_v1';
  static const _corruptBackupKey = 'brain_dump_v1_corrupt_backup';

  @override
  List<BrainDumpItem> build() {
    if (!Hive.isBoxOpen('meta_box')) return const [];
    final box = Hive.box<String>('meta_box');
    final raw = box.get(_storageKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => BrainDumpItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e, st) {
      reportError('BrainDumpNotifier.build', e, st);
      if (box.get(_corruptBackupKey) == null) {
        box.put(_corruptBackupKey, raw);
      }
      return const [];
    }
  }

  Future<void> _persist(List<BrainDumpItem> items) async {
    state = items;
    if (!Hive.isBoxOpen('meta_box')) return;
    await Hive.box<String>('meta_box').put(
      _storageKey,
      jsonEncode(items.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> addDump(String rawText) async {
    final clean = rawText.trim();
    if (clean.isEmpty) return;
    final item = BrainDumpItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      rawText: clean,
      createdAt: DateTime.now(),
    );
    await _persist([item, ...state]);
  }

  Future<void> updateDump(String id, String newText) async {
    final clean = newText.trim();
    if (clean.isEmpty) return;
    await _persist([
      for (final item in state)
        if (item.id == id)
          BrainDumpItem(
            id: item.id,
            rawText: clean,
            createdAt: item.createdAt,
          )
        else
          item,
    ]);
  }

  Future<void> restoreDump(BrainDumpItem item) async {
    if (state.any((e) => e.id == item.id)) return;
    final next = [item, ...state]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    await _persist(next);
  }

  Future<void> removeDump(String id) async {
    await _persist(state.where((e) => e.id != id).toList());
  }

  Future<void> clearAllDumps() async {
    await _persist(const []);
  }

  Future<void> applySuggestions(
    List<TriageSuggestion> suggestions, {
    String? removeDumpId,
  }) async {
    final now = DateTime.now();
    final todayStr = DateFormat('yyyy-MM-dd').format(now);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final tomorrowStr = DateFormat('yyyy-MM-dd').format(tomorrow);

    final activitiesNotifier = ref.read(activitiesProvider.notifier);

    final toAdd = <ActivityItem>[];
    var seq = 0;
    for (final s in suggestions) {
      final title = s.title.trim();
      if (title.isEmpty) continue;
      seq++;
      final targetDate = s.repetition == ActivityRepetition.once
          ? (s.isTomorrow ? tomorrowStr : todayStr)
          : null;
      final repeatDays = s.repetition == ActivityRepetition.weekly
          ? (s.repeatDays.isNotEmpty ? s.repeatDays : [now.weekday])
          : const <int>[];
      final startDate = s.isTomorrow
          ? DateTime(tomorrow.year, tomorrow.month, tomorrow.day)
          : now;

      toAdd.add(
        ActivityItem(
          id: '${DateTime.now().microsecondsSinceEpoch}_$seq',
          title: title,
          repetition: s.repetition,
          targetDate: targetDate,
          repeatDays: repeatDays,
          type: s.linkedPrayer != null
              ? s.activityType
              : ActivityType.independent,
          linkedPrayer: s.linkedPrayer,
          projectName: s.projectName,
          createdAt: startDate,
        ),
      );
    }

    if (toAdd.isNotEmpty) {
      await activitiesNotifier.addMultipleActivities(toAdd);
    }

    if (removeDumpId != null) {
      await removeDump(removeDumpId);
    }
  }
}
