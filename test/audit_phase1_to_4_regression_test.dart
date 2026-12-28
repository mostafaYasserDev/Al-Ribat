import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_prompt_builder.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_context_snapshot.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_user_style_profile.dart';
import 'package:al_ribat/features/brain_dump/application/brain_dump_provider.dart';
import 'package:al_ribat/features/projects/data/project_share_codec.dart';
import 'package:al_ribat/features/projects/domain/project_share_package.dart';
import 'package:al_ribat/features/reflections/domain/reflection_entry.dart';
import 'package:al_ribat/services/backup_export_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  Directory? tempDir;
  Box<String>? metaBox;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = await Directory.systemTemp.createTemp('al_ribat_audit_reg_');
    Hive.init(tempDir!.path);
    metaBox = await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
    await Hive.openBox<String>('reflections_box');
    await Hive.openBox<String>('work_sessions_box');
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir != null && tempDir!.existsSync()) {
      await tempDir!.delete(recursive: true);
    }
  });

  test('AppSecurity applies exponential lockout backoff and resets cleanly',
      () async {
    var lastLock = 0;
    for (var i = 0; i < AppSecurity.maxAttemptsBeforeLockout; i++) {
      lastLock = await AppSecurity.recordFailedAttempt();
    }
    expect(lastLock, 30);

    for (var i = 0; i < AppSecurity.maxAttemptsBeforeLockout; i++) {
      lastLock = await AppSecurity.recordFailedAttempt();
    }
    expect(lastLock, 60);

    await AppSecurity.resetFailedAttempts();
    expect(AppSecurity.getFailedAttempts(), 0);
    expect(AppSecurity.getRemainingLockoutSeconds(), 0);
  });

  test('ReflectionEntry.copyWith clears nullable prayerPhaseName', () {
    final entry = ReflectionEntry(
      id: 'r1',
      text: 'Test',
      createdAt: DateTime(2026, 1, 1),
      prayerPhaseName: 'fajr',
    );
    final cleared = entry.copyWith(clearPrayerPhaseName: true);
    expect(cleared.prayerPhaseName, isNull);
  });

  test('BrainDumpNotifier backs up corrupt JSON instead of silently wiping it',
      () async {
    await metaBox!.put('brain_dump_v1', '{not valid json');
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final items = container.read(brainDumpProvider);
    expect(items, isEmpty);
    expect(metaBox!.get('brain_dump_v1_corrupt_backup'), '{not valid json');
  });

  test('ProjectSharePackage checksum stays valid with mismatched prayer link',
      () {
    final pkg = ProjectSharePackage.fromProject(
      projectName: 'My Project 🚀' * 5,
      tasks: [
        ActivityItem(
          id: 't1',
          title: 'Task',
          repetition: ActivityRepetition.daily,
          type: ActivityType.afterPrayer,
          linkedPrayer: null,
          createdAt: DateTime(2026, 1, 1),
        ),
      ],
      groups: const [],
    );
    final encoded = jsonEncode(pkg.toJson());
    final decoded = ProjectShareCodec.decodeFromJsonString(encoded);
    expect(decoded.tasks.first.type, ActivityType.independent);

    final fileName = ProjectShareCodec.sanitizeFileName(pkg.projectName);
    expect(fileName.endsWith('.${ProjectSharePackage.fileExtension}'), isTrue);
  });

  test('AiPromptBuilder wraps untrusted context inside user_data delimiters',
      () {
    final prompt = AiPromptBuilder.build(
      snapshot: const AiContextSnapshot(),
      style: const AiUserStyleProfile(),
      localeCode: 'en',
      isLocal: false,
    );
    expect(prompt, contains('<user_data>'));
    expect(prompt, contains('</user_data>'));
  });

  test('BackupExportService rejects non-object entity items during restore',
      () async {
    final badBackup = jsonEncode({
      'version': 2,
      'activities': ['"not-an-object"'],
      'reflections': [],
      'workSessions': [],
    });
    await expectLater(
      BackupExportService.restoreFromJsonString(badBackup),
      throwsFormatException,
    );
  });
}
