import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/features/activities/data/activity_item_model.dart';
import 'package:al_ribat/features/activities/data/activity_repository_impl.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/data/ai_settings_hive_repo.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_provider_config.dart';
import 'package:al_ribat/features/focus/data/work_session_item_model.dart';
import 'package:al_ribat/features/focus/data/work_session_repository_impl.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/reflections/data/reflection_entry_model.dart';
import 'package:al_ribat/features/reflections/data/reflection_repository_impl.dart';
import 'package:al_ribat/features/reflections/domain/reflection_entry.dart';
import 'package:al_ribat/features/settings/data/settings_repository_impl.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/backup_export_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  late Directory tempDir;
  late Box<String> metaBox;
  late Box<String> activitiesBox;
  late Box<String> reflectionsBox;
  late Box<String> workBox;
  late Box<String> secretsBox;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = await Directory.systemTemp.createTemp('al_ribat_critical_');
    Hive.init(tempDir.path);
    metaBox = await Hive.openBox<String>('meta_box');
    activitiesBox = await Hive.openBox<String>('activities_box');
    reflectionsBox = await Hive.openBox<String>('reflections_box');
    workBox = await Hive.openBox<String>('work_sessions_box');
    secretsBox = await Hive.openBox<String>(
      'ai_secrets_box',
      encryptionCipher: HiveAesCipher(Hive.generateSecureKey()),
    );
  });

  setUp(() async {
    await metaBox.clear();
    await activitiesBox.clear();
    await reflectionsBox.clear();
    await workBox.clear();
    await secretsBox.clear();
  });

  tearDownAll(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('repositories skip corrupted JSON records instead of crashing loadAll',
      () async {
    final now = DateTime(2026, 11, 28, 12, 0);
    await activitiesBox.put(
      'valid_a',
      ActivityItemModel.fromEntity(
        ActivityItem(id: 'valid_a', title: 'نشاط سليم', createdAt: now),
      ).toJson(),
    );
    await activitiesBox.put('corrupt_a', '{invalid json');

    await reflectionsBox.put(
      'valid_r',
      ReflectionEntryModel.fromEntity(
        ReflectionEntry(id: 'valid_r', text: 'تأمل سليم', createdAt: now),
      ).toJson(),
    );
    await reflectionsBox.put('corrupt_r', 'not-json');

    await workBox.put(
      'valid_w',
      WorkSessionItemModel.fromEntity(
        WorkSessionItem(
          id: 'valid_w',
          name: 'جلسة سليمة',
          plannedMinutes: 25,
          startedAt: now,
          endedAt: now.add(const Duration(minutes: 25)),
        ),
      ).toJson(),
    );
    await workBox.put('corrupt_w', '{bad');

    await metaBox.put('settings', '{broken-settings');

    final acts = await ActivityRepositoryImpl(activitiesBox).loadAll();
    expect(acts.map((e) => e.id), ['valid_a']);

    final refls = await ReflectionRepositoryImpl(reflectionsBox).loadAll();
    expect(refls.map((e) => e.id), ['valid_r']);

    final sessions = await WorkSessionRepositoryImpl(workBox).loadAll();
    expect(sessions.map((e) => e.id), ['valid_w']);

    final settings = await SettingsRepositoryImpl(metaBox).load();
    expect(settings.themeMode, AppSettings.defaults.themeMode);
  });

  test('v1 backup restore does not wipe existing data when a record is invalid',
      () async {
    await activitiesBox.put(
      'existing',
      jsonEncode({'id': 'existing', 'title': 'Keep Me'}),
    );

    await expectLater(
      BackupExportService.restoreFromJsonString(
        jsonEncode({
          'version': 1,
          'tasks': [
            jsonEncode({'title': 'Missing ID'}),
          ],
          'habits': [],
          'reflections': [],
          'workSessions': [],
        }),
        mode: BackupRestoreMode.replace,
      ),
      throwsFormatException,
    );

    expect(activitiesBox.get('existing'), isNotNull);
  });

  test('AiSettingsHiveRepo isolates groqApiKey into encrypted secrets box',
      () async {
    final repo = AiSettingsHiveRepo(metaBox, secretsBox: secretsBox);
    await repo.saveConfig(
      const AiProviderConfig(
        type: AiProviderType.groqCloud,
        groqApiKey: 'gsk_secret_12345',
      ),
    );

    final rawMeta = metaBox.get('ai_provider_config_v1')!;
    expect(rawMeta, isNot(contains('gsk_secret_12345')));

    final loaded = repo.loadConfig();
    expect(loaded.groqApiKey, 'gsk_secret_12345');
  });
}
