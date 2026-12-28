import 'dart:io';

import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/data/model_download_manager.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_local_model_spec.dart';
import 'package:al_ribat/features/stats/application/scoped_stats.dart';
import 'package:al_ribat/features/stats/application/stats_helpers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  Directory? tempDir;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = await Directory.systemTemp.createTemp('al_ribat_deep_test_');
    Hive.init(tempDir!.path);
    await Hive.openBox<String>('meta_box');
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir != null && tempDir!.existsSync()) {
      await tempDir!.delete(recursive: true);
    }
  });

  test('AppSecurity full PIN lifecycle: set, verify, wrong, remove', () async {
    expect(AppSecurity.hasPinSet(), isFalse);
    await AppSecurity.setPin('4829');
    expect(AppSecurity.hasPinSet(), isTrue);
    expect(AppSecurity.verifyPin('4829'), isTrue);
    expect(AppSecurity.verifyPin('0000'), isFalse);

    await AppSecurity.removePin();
    expect(AppSecurity.hasPinSet(), isFalse);
  });

  test('ModelDownloadManager rejects non-GGUF and tiny files', () async {
    final mgr = ModelDownloadManager(baseDirProvider: () async => tempDir!);
    final spec = LocalModelSpec.catalog.first;

    final badMagic = File('${tempDir!.path}/bad.gguf');
    await badMagic.writeAsBytes(List<int>.filled(2048, 0x41));
    expect(await mgr.isValidGgufFile(badMagic, spec), isFalse);

    final tooSmall = File('${tempDir!.path}/tiny.gguf');
    await tooSmall.writeAsBytes([0x47, 0x47, 0x55, 0x46, 0x03, 0x00]);
    expect(await mgr.isValidGgufFile(tooSmall, spec), isFalse);
  });

  test('buildActivityStats deduplicates duplicate history records per date',
      () {
    final ref = DateTime(2026, 6, 10);
    final dateStr = statsDateKeyFormat.format(ref);
    final act = ActivityItem(
      id: 'dup1',
      title: 'Read Quran',
      repetition: ActivityRepetition.daily,
      createdAt: DateTime(2026, 6, 1),
      historyDates: {dateStr},
      history: [
        ActivityRecord(date: dateStr, progress: 1.0),
        ActivityRecord(date: dateStr, progress: 1.0),
      ],
    );
    final stats = buildActivityStats(act, referenceDate: ref);
    expect(stats.weeklyCompleted, 1);
    expect(stats.monthlyCompleted, 1);
    expect(stats.totalCompletedAllTime, 1);
  });

  test('computeWeeklyDueAndDone excludes skipped days and respects open tasks',
      () {
    final ref = DateTime(2026, 6, 10); // Wednesday
    final weekStart = DateTime(2026, 6, 6); // Saturday
    final satStr = statsDateKeyFormat.format(weekStart);

    final act = ActivityItem(
      id: 'skip1',
      title: 'Walk',
      repetition: ActivityRepetition.daily,
      createdAt: DateTime(2026, 6, 1),
      skippedDates: {satStr},
      historyDates: {statsDateKeyFormat.format(ref)},
    );
    final res = computeWeeklyDueAndDone(
      act,
      weekStart: weekStart,
      today: ref,
    );
    // Sat..Wed = 5 days, minus 1 skipped = 4 due, 1 done.
    expect(res.due, 4);
    expect(res.done, 1);
  });
}
