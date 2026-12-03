import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/features/brain_dump/data/smart_triage_service.dart';
import 'package:al_ribat/features/brain_dump/domain/brain_dump_item.dart';
import 'package:al_ribat/features/activities/application/activities_notifier.dart';
import 'package:al_ribat/features/activities/data/activity_item_model.dart';
import 'package:al_ribat/features/activities/data/activity_repository_impl.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_tool_executor.dart';
import 'package:al_ribat/features/ai_assistant/data/ai_conversation_hive_repo.dart';
import 'package:al_ribat/features/ai_assistant/data/ai_settings_hive_repo.dart';
import 'package:al_ribat/features/ai_assistant/data/groq_client.dart';
import 'package:al_ribat/features/ai_assistant/data/model_download_manager.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_chat_session.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_local_model_spec.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_message.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_provider_config.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_tool_call.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:al_ribat/features/focus/data/work_session_item_model.dart';
import 'package:al_ribat/features/focus/data/work_session_repository_impl.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/prayer/domain/location_prayer_defaults.dart';
import 'package:al_ribat/features/projects/data/project_metadata_service.dart';
import 'package:al_ribat/services/motivation_quotes.dart';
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

  test('GroqClient.buildRequestMessages sends most recent 16 messages', () {
    final now = DateTime(2026, 11, 28, 12, 0);
    final history = List.generate(
      25,
      (i) => AiMessage(
        id: 'm_$i',
        role: i.isEven ? AiRole.user : AiRole.assistant,
        content: 'msg_$i',
        createdAt: now.add(Duration(minutes: i)),
      ),
    );

    final msgs = GroqClient.buildRequestMessages(
      systemPrompt: 'sys',
      history: history,
    );
    // 1 system + 16 most recent messages (msg_9..msg_24)
    expect(msgs.length, 17);
    expect(msgs.first['role'], 'system');
    expect(msgs[1]['content'], 'msg_9');
    expect(msgs.last['content'], 'msg_24');
  });

  test(
      'ModelDownloadManager.isValidGgufFile rejects invalid or truncated files',
      () async {
    final manager = ModelDownloadManager(baseDirProvider: () async => tempDir);
    final spec = LocalModelSpec.catalog.first;

    final htmlErrorFile = File('${tempDir.path}/bad.gguf')
      ..writeAsStringSync('<html>404 Not Found</html>');
    expect(await manager.isValidGgufFile(htmlErrorFile, spec), false);

    final tinyGgufFile = File('${tempDir.path}/tiny.gguf')
      ..writeAsBytesSync([0x47, 0x47, 0x55, 0x46, 0x01, 0x02]);
    expect(await manager.isValidGgufFile(tinyGgufFile, spec), false);
  });

  test(
      'AiToolExecutor requires exact title for delete and rejects ambiguous edit',
      () async {
    final now = DateTime(2026, 11, 28, 12, 0);
    await activitiesBox.put(
      'a1',
      ActivityItemModel.fromEntity(
        ActivityItem(id: 'a1', title: 'قراءة القرآن', createdAt: now),
      ).toJson(),
    );
    await activitiesBox.put(
      'a2',
      ActivityItemModel.fromEntity(
        ActivityItem(id: 'a2', title: 'قراءة كتاب', createdAt: now),
      ).toJson(),
    );

    final container = ProviderContainer();
    addTearDown(container.dispose);
    await container.read(activitiesProvider.future);

    late Ref capturedRef;
    final probe = Provider((ref) {
      capturedRef = ref;
      return null;
    });
    container.read(probe);

    const executor = AiToolExecutor();

    // Partial title delete must fail
    await expectLater(
      executor.execute(
        capturedRef,
        const DeleteActivityToolCall(targetTitle: 'قراءة'),
      ),
      throwsA(isA<ValidationFailure>()),
    );

    // Ambiguous partial title edit must fail
    await expectLater(
      executor.execute(
        capturedRef,
        const EditActivityToolCall(targetTitle: 'قراءة', newTitle: 'مراجعة'),
      ),
      throwsA(isA<ValidationFailure>()),
    );
  });

  test('AppTheme caches lightTheme and darkTheme instances', () {
    expect(identical(AppTheme.lightTheme, AppTheme.lightTheme), true);
    expect(identical(AppTheme.darkTheme, AppTheme.darkTheme), true);
  });

  test('ActiveFocusNotifier ignores late focus_tick right after pauseSession',
      () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(activeFocusProvider.notifier);
    await notifier.startSession(title: 'اختبار التركيز', plannedMinutes: 10);
    expect(container.read(activeFocusProvider)?.isPaused, false);

    await notifier.pauseSession();
    expect(container.read(activeFocusProvider)?.isPaused, true);

    // Simulate late in-flight focus_tick from background isolate
    notifier.handleForegroundTaskDataForTest(
      <String, dynamic>{'type': 'focus_tick', 'remainSec': 595},
    );
    expect(container.read(activeFocusProvider)?.isPaused, true);

    await notifier.resumeSession();
    expect(container.read(activeFocusProvider)?.isPaused, false);

    // Simulate late in-flight focus_paused_tick from background isolate
    notifier.handleForegroundTaskDataForTest(
      <String, dynamic>{'type': 'focus_paused_tick', 'remainSec': 595},
    );
    expect(container.read(activeFocusProvider)?.isPaused, false);

    await notifier.cancelSession();
  });

  test('ModelDownloadManager.getPartialBytes reports saved .part file size',
      () async {
    final dlDir = await Directory.systemTemp.createTemp('al_ribat_dl_part_');
    addTearDown(() async {
      if (await dlDir.exists()) await dlDir.delete(recursive: true);
    });
    final manager = ModelDownloadManager(baseDirProvider: () async => dlDir);
    final spec = LocalModelSpec.catalog.first;

    expect(await manager.getPartialBytes(spec), 0);
    final modelsDir = Directory('${dlDir.path}/ai_models')..createSync();
    File('${modelsDir.path}/${spec.fileName}.part')
        .writeAsBytesSync([1, 2, 3, 4, 5]);
    expect(await manager.getPartialBytes(spec), 5);
  });

  test('AiConversationHiveRepo migrates v1 sessions to per-session keys',
      () async {
    final meta = Hive.box<String>('meta_box');
    final now = DateTime.now();
    final legacySession = AiChatSession(
      id: 's1',
      title: 'جلسة قديمة',
      updatedAt: now,
      messages: [
        AiMessage(
          id: 'm1',
          role: AiRole.user,
          content: 'مرحباً',
          createdAt: now,
        ),
      ],
    );
    await meta.put(
      'ai_chat_sessions_v1',
      jsonEncode([legacySession.toJson()]),
    );

    final repo = AiConversationHiveRepo(meta);
    final loaded = repo.loadSessions();

    expect(loaded.length, 1);
    expect(loaded.first.id, 's1');
    expect(meta.get('ai_chat_sessions_v1'), isNull);
    expect(meta.get('ai_chat_session_index_v2'), isNotNull);
    expect(meta.get('ai_chat_session_v2_s1'), isNotNull);
  });

  test('BackupExportService exports and restores AI sessions without API key',
      () async {
    final meta = Hive.box<String>('meta_box');
    final repo = AiConversationHiveRepo(meta);
    final now = DateTime.now();
    await repo.saveSessions([
      AiChatSession(
        id: 'chat_1',
        title: 'محادثة اختبار',
        updatedAt: now,
        messages: [
          AiMessage(
            id: 'msg_1',
            role: AiRole.user,
            content: 'خطط لي يومي',
            createdAt: now,
          ),
        ],
      ),
    ]);
    await meta.put(
      'ai_provider_config_v1',
      jsonEncode({'groqApiKey': 'secret-should-not-export'}),
    );

    final jsonStr = await BackupExportService.buildJsonString();
    expect(jsonStr.contains('secret-should-not-export'), false);
    expect(jsonStr.contains('محادثة اختبار'), true);

    await repo.clear();
    expect(repo.loadSessions(), isEmpty);

    await BackupExportService.restoreFromJsonString(
      jsonStr,
      mode: BackupRestoreMode.replace,
    );
    final restored = repo.loadSessions();
    expect(restored.length, 1);
    expect(restored.first.title, 'محادثة اختبار');
  });

  test('ActivityItem.copyWith clears projectName and groupName when requested',
      () {
    final item = ActivityItem(
      id: 'act_clear_test',
      title: 'مهمة مشروع',
      repetition: ActivityRepetition.daily,
      type: ActivityType.independent,
      createdAt: DateTime(2026, 12, 1),
      projectName: 'مشروعي',
      groupName: 'مجموعة ١',
    );
    final cleared = item.copyWith(clearProjectName: true, clearGroupName: true);
    expect(cleared.projectName, isNull);
    expect(cleared.groupName, isNull);
  });

  test('AiProviderConfig.copyWith clears localModel when requested', () {
    const cfg = AiProviderConfig(
      type: AiProviderType.localLlm,
      localModelId: 'qwen',
      localModelPath: '/tmp/qwen.gguf',
    );
    final cleared = cfg.copyWith(
      type: AiProviderType.groqCloud,
      clearLocalModel: true,
    );
    expect(cleared.localModelId, isNull);
    expect(cleared.localModelPath, isNull);
    expect(cleared.isConfigured, false);
  });

  test('LocationPrayerDefaults.infer maps regions to official methods', () {
    expect(
      LocationPrayerDefaults.infer(latitude: 30.0444, longitude: 31.2357)
          .method,
      PrayerCalculationMethod.egyptian,
    );
    expect(
      LocationPrayerDefaults.infer(latitude: 24.7136, longitude: 46.6753)
          .method,
      PrayerCalculationMethod.ummAlQura,
    );
    expect(
      LocationPrayerDefaults.infer(latitude: 25.2048, longitude: 55.2708)
          .method,
      PrayerCalculationMethod.dubai,
    );
    expect(
      LocationPrayerDefaults.infer(latitude: 24.8607, longitude: 67.0011)
          .method,
      PrayerCalculationMethod.karachi,
    );
  });

  test('ActiveFocusNotifier ignores focus_done when state is already null',
      () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(activeFocusProvider.notifier);
    notifier.handleForegroundTaskDataForTest({'type': 'focus_done'});
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(container.read(lastCompletedSessionProvider), isNull);
  });

  test('MotivationQuotes.resolveForSettings respects pinned and custom quotes',
      () {
    final pinned = AppSettings.defaults.copyWith(
      quoteDisplayMode: QuoteDisplayMode.pinned,
      pinnedQuote: 'جملة مثبتة خاصة',
      customQuotes: ['جملة ١', 'جملة ٢'],
    );
    expect(MotivationQuotes.resolveForSettings(pinned), 'جملة مثبتة خاصة');

    final rotatingCustom = AppSettings.defaults.copyWith(
      quoteDisplayMode: QuoteDisplayMode.rotating,
      customQuotes: ['جملة مخصصة وحيدة'],
    );
    expect(
      MotivationQuotes.resolveForSettings(rotatingCustom, seed: 'abc'),
      'جملة مخصصة وحيدة',
    );
  });

  test('ProjectGroupsService.saveGroupsOrder persists reordered groups',
      () async {
    await ProjectGroupsService.saveGroup('مشروع ترتيب', 'أولاً', null);
    await ProjectGroupsService.saveGroup('مشروع ترتيب', 'ثانياً', null);
    await ProjectGroupsService.saveGroupsOrder(
      'مشروع ترتيب',
      ['ثانياً', 'أولاً'],
    );
    final groups = ProjectGroupsService.getGroups('مشروع ترتيب');
    expect(groups.map((g) => g.name).toList(), ['ثانياً', 'أولاً']);
  });

  test('SmartTriageService classifies tasks, contacts, and thoughts offline',
      () {
    final results = SmartTriageService.analyzeOffline(
      'اكلم أحمد على العصر بكرة، فكرة فيديو جديد، مراجعة جزء عم كل يوم',
      knownProjects: const ['حفظ القرآن'],
    );
    expect(results.length, 3);
    expect(results[0].kind, BrainDumpKind.contact);
    expect(results[0].linkedPrayer, PrayerPhase.asr);
    expect(results[0].isTomorrow, true);
    expect(results[1].kind, BrainDumpKind.thought);
    expect(results[2].kind, BrainDumpKind.task);
    expect(results[2].repetition, ActivityRepetition.daily);

    final withProj = SmartTriageService.analyzeOffline(
      'مراجعة سورة البقرة حفظ القرآن',
      knownProjects: const ['حفظ القرآن'],
    );
    expect(withProj.first.projectName, 'حفظ القرآن');

    final friday = SmartTriageService.analyzeOffline('قراءة الكهف كل جمعة');
    expect(friday.first.repetition, ActivityRepetition.weekly);
    expect(friday.first.repeatDays, [DateTime.friday]);
  });

  test('LocationPrayerDefaults.infer handles Dammam and Antalya accurately',
      () {
    final dammam = LocationPrayerDefaults.infer(
      latitude: 26.4207,
      longitude: 50.0888,
    );
    expect(dammam.method, PrayerCalculationMethod.ummAlQura);

    final antalya = LocationPrayerDefaults.infer(
      latitude: 36.8969,
      longitude: 30.7133,
    );
    expect(antalya.method, PrayerCalculationMethod.muslimWorldLeague);
    expect(antalya.madhab, AsrMadhab.hanafi);
  });

  test('ProjectGroupsService renameProjectMeta and deleteProjectMeta clean up',
      () async {
    await ProjectGroupsService.saveGroup('مشروع قديم', 'جانب أ', null);
    await ProjectGroupsService.saveProjectInfo(
      'مشروع قديم',
      description: 'وصف',
    );
    await ProjectGroupsService.renameProjectMeta('مشروع قديم', 'مشروع جديد');
    expect(ProjectGroupsService.getGroups('مشروع قديم'), isEmpty);
    expect(ProjectGroupsService.getGroups('مشروع جديد').length, 1);
    expect(
        ProjectGroupsService.getProjectInfo('مشروع جديد')?.description, 'وصف');

    await ProjectGroupsService.deleteProjectMeta('مشروع جديد');
    expect(ProjectGroupsService.getGroups('مشروع جديد'), isEmpty);
    expect(ProjectGroupsService.getProjectInfo('مشروع جديد'), isNull);
  });

  test('BackupExportService exports and restores brain_dump_v1', () async {
    final meta = Hive.box<String>('meta_box');
    await meta.put(
      'brain_dump_v1',
      jsonEncode([
        {
          'id': 'bd_1',
          'rawText': 'فكرة سريعة',
          'createdAt': '2026-12-03T10:00:00.000',
        },
      ]),
    );
    final jsonStr = await BackupExportService.buildJsonString();
    expect(jsonStr.contains('فكرة سريعة'), true);

    await meta.delete('brain_dump_v1');
    await BackupExportService.restoreFromJsonString(
      jsonStr,
      mode: BackupRestoreMode.replace,
    );
    expect(meta.get('brain_dump_v1')?.contains('فكرة سريعة'), true);
  });

  test(
      'BackupExportService preserves existing data when settings JSON is invalid',
      () async {
    final activitiesBox = Hive.box<String>('activities_box');
    await activitiesBox.put('keep_act', '{"id":"keep_act","title":"نشاط مهم"}');

    final badBackup = jsonEncode({
      'schemaVersion': 2,
      'activities': <String, String>{},
      'reflections': <String, String>{},
      'workSessions': <String, String>{},
      'settings': '{not valid json',
    });

    await expectLater(
      BackupExportService.restoreFromJsonString(
        badBackup,
        mode: BackupRestoreMode.replace,
      ),
      throwsA(anything),
    );
    expect(activitiesBox.get('keep_act'), isNotNull);
  });
}
