import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:al_ribat/services/diagnostic_log_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('ribat_diag_test_');
    Hive.init(tempDir.path);
    await Hive.openBox<String>('meta_box');
  });

  tearDownAll(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  setUp(() async {
    await Hive.box<String>('meta_box').clear();
    DiagnosticLogService.setEnabled(false);
  });

  test('does not record anything when disabled', () {
    DiagnosticLogService.record('ctx', StateError('secret error'));
    expect(DiagnosticLogService.entryCount(), 0);
  });

  test('sanitizes emails, API keys, Bearer tokens, and user home paths', () {
    DiagnosticLogService.setEnabled(true);
    DiagnosticLogService.record(
      'SyncService',
      'user@example.com failed with Bearer abc123.def456 key gsk_1234567890abcdef at /home/mostafa/file.json',
    );
    final export = DiagnosticLogService.buildExportText();
    expect(export, isNot(contains('user@example.com')));
    expect(export, isNot(contains('abc123.def456')));
    expect(export, isNot(contains('gsk_1234567890abcdef')));
    expect(export, isNot(contains('/home/mostafa')));
    expect(export, contains('[REDACTED_EMAIL]'));
    expect(export, contains('Bearer [REDACTED]'));
    expect(export, contains('[REDACTED_KEY]'));
    expect(export, contains('/home/[USER]'));
  });

  test('caps stored logs at maxEntries ring buffer and clears cleanly',
      () async {
    DiagnosticLogService.setEnabled(true);
    for (var i = 0; i < DiagnosticLogService.maxEntries + 25; i++) {
      DiagnosticLogService.record('loop', 'err_$i');
    }
    expect(DiagnosticLogService.entryCount(), DiagnosticLogService.maxEntries);
    final export = DiagnosticLogService.buildExportText();
    expect(export, isNot(contains('err_0\n')));
    expect(export, contains('err_${DiagnosticLogService.maxEntries + 24}'));

    await DiagnosticLogService.clear();
    expect(DiagnosticLogService.entryCount(), 0);
  });
}

