import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/features/ai_assistant/data/ai_conversation_hive_repo.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_chat_session.dart';
import 'package:al_ribat/features/settings/data/app_settings_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/backup/local_auto_backup_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

enum BackupRestoreMode { replace, merge }

class BackupSummary {
  const BackupSummary({
    required this.version,
    required this.activitiesCount,
    required this.reflectionsCount,
    required this.workSessionsCount,
    required this.projectsCount,
    this.exportedAt,
  });

  final int version;
  final DateTime? exportedAt;
  final int activitiesCount;
  final int reflectionsCount;
  final int workSessionsCount;
  final int projectsCount;
}

class BackupExportService {
  /// Maximum accepted backup file size (25 MiB) to guard against OOM payloads.
  static const int maxBackupBytes = 25 * 1024 * 1024;

  /// Maximum accepted items per backup collection.
  static const int maxItemsPerCollection = 50000;

  static Future<String> buildJsonString() => _buildBackupJson();

  static Future<bool> exportInteractive() => _exportBackupInteractive();

  static Future<String?> pickBackupJson() => _pickBackupJson();

  static BackupSummary inspectJsonString(String raw) => _inspectBackupJson(raw);

  static Future<bool> importInteractive({
    BackupRestoreMode mode = BackupRestoreMode.replace,
  }) =>
      _importBackupInteractive(mode: mode);

  static Future<void> restoreFromJsonString(
    String raw, {
    BackupRestoreMode mode = BackupRestoreMode.replace,
  }) =>
      _restoreBackupFromJson(raw, mode: mode);
}

Future<String> _buildBackupJson() async {
  final meta = Hive.box<String>('meta_box');
  final activitiesBox = Hive.box<String>('activities_box');
  final reflBox = Hive.box<String>('reflections_box');
  final workBox = Hive.box<String>('work_sessions_box');

  final projectMeta = <String, String>{};
  for (final key in meta.keys) {
    final k = key.toString();
    if (k.startsWith('proj_groups_meta_') || k.startsWith('proj_info_')) {
      final val = meta.get(key);
      if (val != null) projectMeta[k] = val;
    }
  }

  String? sanitizedAiConfig;
  final rawAiConfig = meta.get('ai_provider_config_v1');
  if (rawAiConfig != null && rawAiConfig.isNotEmpty) {
    try {
      final decoded = jsonDecode(rawAiConfig);
      if (decoded is Map<String, dynamic>) {
        decoded.remove('groqApiKey');
        sanitizedAiConfig = jsonEncode(decoded);
      }
    } catch (e, st) {
      reportError('BackupExportService.aiConfig', e, st);
    }
  }
  final aiSessions = AiConversationHiveRepo(meta)
      .loadSessions()
      .map((s) => s.toJson())
      .toList();

  final payload = <String, dynamic>{
    'version': 2,
    'exportedAt': DateTime.now().toUtc().toIso8601String(),
    'settingsJson': meta.get('settings'),
    'streakCount': meta.get('streak_count'),
    'streakLastDate': meta.get('streak_last_date'),
    'projectMeta': projectMeta,
    'activities': activitiesBox.values.toList(),
    'reflections': reflBox.values.toList(),
    'workSessions': workBox.values.toList(),
    if (sanitizedAiConfig != null) 'aiProviderConfig': sanitizedAiConfig,
    if (meta.get('ai_permissions_cloud_v1') != null)
      'aiCloudPermissions': meta.get('ai_permissions_cloud_v1'),
    if (meta.get('ai_permissions_local_v1') != null)
      'aiLocalPermissions': meta.get('ai_permissions_local_v1'),
    if (meta.get('ai_user_style_profile_v1') != null)
      'aiUserStyleProfile': meta.get('ai_user_style_profile_v1'),
    if (meta.get('ai_active_session_id_v1') != null)
      'aiActiveSessionId': meta.get('ai_active_session_id_v1'),
    if (aiSessions.isNotEmpty) 'aiSessions': aiSessions,
    if (meta.get('brain_dump_v1') != null)
      'brainDump': meta.get('brain_dump_v1'),
    if (meta.get('prayer_checkins_v1') != null)
      'prayerCheckIns': meta.get('prayer_checkins_v1'),
  };
  return const JsonEncoder.withIndent('  ').convert(payload);
}

Future<bool> _exportBackupInteractive() async {
  final json = await BackupExportService.buildJsonString();
  final name = 'al_ribat_backup_${DateTime.now().millisecondsSinceEpoch}.json';

  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    File? tempFile;
    try {
      final dir = await getTemporaryDirectory();
      final path = '${dir.path}/$name';
      tempFile = File(path);
      await tempFile.writeAsString(json, flush: true);
      final res = await AppSecurity.runExternalFlow(
        () => Share.shareXFiles([XFile(path)], subject: name),
      );
      return res.status != ShareResultStatus.dismissed;
    } catch (e, st) {
      reportError('BackupExportService', e, st);
    } finally {
      if (tempFile != null) {
        try {
          if (await tempFile.exists()) {
            await tempFile.delete();
          }
        } catch (e, st) {
          reportError('BackupExportService.deleteTempExport', e, st);
        }
      }
    }
  }

  try {
    final path = await AppSecurity.runExternalFlow(
      () => FilePicker.platform.saveFile(
        dialogTitle: ActiveL10n.current.backupSaveDialog,
        fileName: name,
        type: FileType.custom,
        allowedExtensions: const ['json'],
      ),
    );
    if (path == null) return false;
    final p = path.toLowerCase().endsWith('.json') ? path : '$path.json';
    await File(p).writeAsString(json, flush: true);
    return true;
  } catch (e, st) {
    reportError('BackupExportService', e, st);
    rethrow;
  }
}

Future<String?> _pickBackupJson() async {
  final picked = await FilePicker.platform.pickFiles(
    dialogTitle: ActiveL10n.current.backupPickDialog,
    type: FileType.custom,
    allowedExtensions: const ['json'],
    withData: true,
  );
  if (picked == null || picked.files.isEmpty) {
    return null;
  }
  final file = picked.files.single;
  if (file.size > BackupExportService.maxBackupBytes) {
    throw FormatException(ActiveL10n.current.backupInvalidSchema);
  }
  String? raw = file.bytes == null ? null : utf8.decode(file.bytes!);
  final path = file.path;
  if ((raw == null || raw.trim().isEmpty) && path != null) {
    final ioFile = File(path);
    if (await ioFile.length() > BackupExportService.maxBackupBytes) {
      throw FormatException(ActiveL10n.current.backupInvalidSchema);
    }
    raw = await ioFile.readAsString();
  }
  if (raw == null || raw.trim().isEmpty) {
    throw FormatException(ActiveL10n.current.backupEmptyFile);
  }
  return raw;
}

int _utf8ByteLength(String s, {int? stopAfter}) {
  var bytes = 0;
  for (var i = 0; i < s.length; i++) {
    final unit = s.codeUnitAt(i);
    if (unit < 0x80) {
      bytes += 1;
    } else if (unit < 0x800) {
      bytes += 2;
    } else if (unit >= 0xD800 &&
        unit <= 0xDBFF &&
        i + 1 < s.length &&
        s.codeUnitAt(i + 1) >= 0xDC00 &&
        s.codeUnitAt(i + 1) <= 0xDFFF) {
      bytes += 4;
      i++;
    } else {
      bytes += 3;
    }
    if (stopAfter != null && bytes > stopAfter) return bytes;
  }
  return bytes;
}

BackupSummary _inspectBackupJson(String raw) {
  if (raw.length > BackupExportService.maxBackupBytes ||
      _utf8ByteLength(raw, stopAfter: BackupExportService.maxBackupBytes) >
          BackupExportService.maxBackupBytes) {
    throw FormatException(ActiveL10n.current.backupInvalidSchema);
  }
  final decoded = jsonDecode(raw);
  if (decoded is! Map<String, dynamic>) {
    throw FormatException(ActiveL10n.current.backupInvalidSchema);
  }
  final v = decoded['version'];
  if (v != 1 && v != 2) {
    throw FormatException(ActiveL10n.current.backupUnsupportedVersion);
  }
  final exportedAt = decoded['exportedAt'] is String
      ? DateTime.tryParse(decoded['exportedAt'] as String)
      : null;

  int activitiesCount = 0;
  if (v == 1) {
    final tasks = decoded['tasks'];
    final habits = decoded['habits'];
    activitiesCount = (tasks is List ? tasks.length : 0) +
        (habits is List ? habits.length : 0);
  } else {
    final activities = decoded['activities'];
    activitiesCount = activities is List ? activities.length : 0;
  }

  final reflections = decoded['reflections'];
  final workSessions = decoded['workSessions'];
  final projectMeta = decoded['projectMeta'];
  final projectKeys = projectMeta is Map
      ? projectMeta.keys
          .map((k) => k.toString())
          .where((k) => k.startsWith('proj_info_'))
          .length
      : 0;

  return BackupSummary(
    version: v as int,
    exportedAt: exportedAt,
    activitiesCount: activitiesCount,
    reflectionsCount: reflections is List ? reflections.length : 0,
    workSessionsCount: workSessions is List ? workSessions.length : 0,
    projectsCount: projectKeys,
  );
}

Future<bool> _importBackupInteractive({
  BackupRestoreMode mode = BackupRestoreMode.replace,
}) async {
  final raw = await _pickBackupJson();
  if (raw == null) return false;
  await BackupExportService.restoreFromJsonString(raw, mode: mode);
  return true;
}

Future<void> _restoreBackupFromJson(
  String raw, {
  BackupRestoreMode mode = BackupRestoreMode.replace,
}) async {
  if (raw.length > BackupExportService.maxBackupBytes ||
      _utf8ByteLength(raw, stopAfter: BackupExportService.maxBackupBytes) >
          BackupExportService.maxBackupBytes) {
    throw FormatException(ActiveL10n.current.backupInvalidSchema);
  }
  final decoded = jsonDecode(raw);
  if (decoded is! Map<String, dynamic>) {
    throw FormatException(ActiveL10n.current.backupInvalidSchema);
  }
  await _restoreBackupFromMap(decoded, mode: mode);
}

Future<void> _restoreBackupFromMap(
  Map<String, dynamic> decoded, {
  BackupRestoreMode mode = BackupRestoreMode.replace,
}) async {
  final v = decoded['version'];
  if (v != 1 && v != 2) {
    throw FormatException(ActiveL10n.current.backupUnsupportedVersion);
  }

  final settingsRaw = decoded['settingsJson'];
  if (settingsRaw != null && settingsRaw is! String) {
    throw const FormatException('settingsJson must be a String or null.');
  }

  final projectMetaRaw = decoded['projectMeta'];
  final projectMeta = <String, String>{};
  if (projectMetaRaw != null) {
    if (projectMetaRaw is! Map) {
      throw const FormatException('projectMeta must be a JSON object.');
    }
    for (final entry in projectMetaRaw.entries) {
      if (entry.value is String) {
        projectMeta[entry.key.toString()] = entry.value as String;
      }
    }
  }

  final parsed = v == 1 ? _parseBackupV1(decoded) : _parseBackupV2(decoded);

  // Pre-parse settings and AI sessions BEFORE mutating any Hive box so invalid
  // payloads fail cleanly without wiping existing user data.
  var restoredSettings = settingsRaw != null
      ? AppSettingsModel.fromJson(settingsRaw)
      : AppSettings.defaults;
  // Clear customFontPath if the referenced file does not exist on this device.
  String? sanitizedSettingsRaw = settingsRaw;
  if (restoredSettings.customFontPath != null &&
      restoredSettings.customFontPath!.isNotEmpty &&
      !kIsWeb &&
      !File(restoredSettings.customFontPath!).existsSync()) {
    restoredSettings = restoredSettings.copyWith(
      fontFamily: AppFontFamily.thmanyah,
      clearCustomFont: true,
    );
    sanitizedSettingsRaw =
        AppSettingsModel.fromEntity(restoredSettings).toJson();
  }
  final aiSessionsRaw = decoded['aiSessions'];
  final parsedAiSessions = aiSessionsRaw is List
      ? aiSessionsRaw
          .whereType<Map<String, dynamic>>()
          .map(AiChatSession.fromJson)
          .toList()
      : null;

  final meta = Hive.box<String>('meta_box');
  final activitiesBox = Hive.box<String>('activities_box');
  final reflBox = Hive.box<String>('reflections_box');
  final workBox = Hive.box<String>('work_sessions_box');

  // Snapshot current state for rollback if any Hive write fails mid-restore.
  final prevActivities = Map<dynamic, String>.from(activitiesBox.toMap());
  final prevRefl = Map<dynamic, String>.from(reflBox.toMap());
  final prevWork = Map<dynamic, String>.from(workBox.toMap());
  final prevMeta = Map<dynamic, String>.from(meta.toMap());

  LocalAutoBackupService.setSuspended(true);
  try {
    try {
      if (mode == BackupRestoreMode.replace) {
        await activitiesBox.clear();
        await reflBox.clear();
        await workBox.clear();
        final metaKeysToDelete = meta.keys.where((k) {
          final s = k.toString();
          return s.startsWith('proj_groups_meta_') ||
              s.startsWith('proj_info_');
        }).toList();
        for (final k in metaKeysToDelete) {
          await meta.delete(k);
        }
      }

      if (mode == BackupRestoreMode.replace) {
        if (parsed.activities.isNotEmpty) {
          await activitiesBox.putAll(parsed.activities);
        }
        if (parsed.reflections.isNotEmpty) {
          await reflBox.putAll(parsed.reflections);
        }
        if (parsed.workSessions.isNotEmpty) {
          await workBox.putAll(parsed.workSessions);
        }
      } else {
        // True merge mode: never overwrite newer local completion history.
        if (parsed.activities.isNotEmpty) {
          final mergedActivities = <String, String>{};
          for (final entry in parsed.activities.entries) {
            final existingRaw = activitiesBox.get(entry.key);
            if (existingRaw == null) {
              mergedActivities[entry.key] = entry.value;
            } else {
              mergedActivities[entry.key] =
                  _mergeActivityJson(existingRaw, entry.value);
            }
          }
          await activitiesBox.putAll(mergedActivities);
        }
        if (parsed.reflections.isNotEmpty) {
          final mergedReflections = <String, String>{};
          for (final entry in parsed.reflections.entries) {
            if (!reflBox.containsKey(entry.key)) {
              mergedReflections[entry.key] = entry.value;
            }
          }
          if (mergedReflections.isNotEmpty) {
            await reflBox.putAll(mergedReflections);
          }
        }
        if (parsed.workSessions.isNotEmpty) {
          final mergedSessions = <String, String>{};
          for (final entry in parsed.workSessions.entries) {
            if (!workBox.containsKey(entry.key)) {
              mergedSessions[entry.key] = entry.value;
            }
          }
          if (mergedSessions.isNotEmpty) {
            await workBox.putAll(mergedSessions);
          }
        }
      }

      if (projectMeta.isNotEmpty) {
        if (mode == BackupRestoreMode.replace) {
          await meta.putAll(projectMeta);
        } else {
          for (final entry in projectMeta.entries) {
            if (entry.key.startsWith('proj_info_')) {
              if (!meta.containsKey(entry.key)) {
                await meta.put(entry.key, entry.value);
              }
            } else if (entry.key.startsWith('proj_groups_meta_')) {
              final existingRaw = meta.get(entry.key);
              if (existingRaw == null) {
                await meta.put(entry.key, entry.value);
              } else {
                try {
                  final existingList = (jsonDecode(existingRaw) as List)
                      .cast<Map<String, dynamic>>();
                  final incomingList = (jsonDecode(entry.value) as List)
                      .cast<Map<String, dynamic>>();
                  final existingNames =
                      existingList.map((e) => e['name']).toSet();
                  final merged = [
                    ...existingList,
                    for (final inc in incomingList)
                      if (!existingNames.contains(inc['name'])) inc,
                  ];
                  await meta.put(entry.key, jsonEncode(merged));
                } catch (_) {
                  await meta.put(entry.key, entry.value);
                }
              }
            }
          }
        }
      }

      final brainDumpRaw = decoded['brainDump'];
      if (mode == BackupRestoreMode.replace) {
        if (brainDumpRaw is String && brainDumpRaw.isNotEmpty) {
          await meta.put('brain_dump_v1', brainDumpRaw);
        } else {
          await meta.delete('brain_dump_v1');
        }
      } else if (brainDumpRaw is String && brainDumpRaw.isNotEmpty) {
        final existingRaw = meta.get('brain_dump_v1');
        if (existingRaw == null || existingRaw.isEmpty) {
          await meta.put('brain_dump_v1', brainDumpRaw);
        } else {
          try {
            final existingList =
                (jsonDecode(existingRaw) as List).cast<Map<String, dynamic>>();
            final incomingList =
                (jsonDecode(brainDumpRaw) as List).cast<Map<String, dynamic>>();
            final existingIds = existingList.map((e) => e['id']).toSet();
            final merged = [
              ...existingList,
              for (final inc in incomingList)
                if (!existingIds.contains(inc['id'])) inc,
            ];
            await meta.put('brain_dump_v1', jsonEncode(merged));
          } catch (e, st) {
            reportError('BackupExportService.mergeBrainDump', e, st);
          }
        }
      }

      final prayerCheckInsRaw = decoded['prayerCheckIns'];
      if (mode == BackupRestoreMode.replace) {
        if (prayerCheckInsRaw is String && prayerCheckInsRaw.isNotEmpty) {
          await meta.put('prayer_checkins_v1', prayerCheckInsRaw);
        } else {
          await meta.delete('prayer_checkins_v1');
        }
      } else if (prayerCheckInsRaw is String && prayerCheckInsRaw.isNotEmpty) {
        final existingRaw = meta.get('prayer_checkins_v1');
        if (existingRaw == null || existingRaw.isEmpty) {
          await meta.put('prayer_checkins_v1', prayerCheckInsRaw);
        } else {
          try {
            final existingMap = jsonDecode(existingRaw);
            final incomingMap = jsonDecode(prayerCheckInsRaw);
            if (existingMap is Map && incomingMap is Map) {
              final merged = <String, Set<String>>{};
              for (final map in [existingMap, incomingMap]) {
                map.forEach((k, v) {
                  if (k is String && v is List) {
                    merged
                        .putIfAbsent(k, () => <String>{})
                        .addAll(v.whereType<String>());
                  }
                });
              }
              final encoded = <String, List<String>>{
                for (final e in merged.entries)
                  e.key: (e.value.toList()..sort())
              };
              await meta.put('prayer_checkins_v1', jsonEncode(encoded));
            }
          } catch (e, st) {
            reportError('BackupExportService.mergePrayerCheckIns', e, st);
          }
        }
      }

      if (mode == BackupRestoreMode.replace) {
        if (sanitizedSettingsRaw == null) {
          await meta.delete('settings');
        } else {
          await meta.put('settings', sanitizedSettingsRaw);
        }

        final streakCount = decoded['streakCount'];
        if (streakCount is String && streakCount.isNotEmpty) {
          await meta.put('streak_count', streakCount);
        } else {
          await meta.delete('streak_count');
        }

        final streakLastDate = decoded['streakLastDate'];
        if (streakLastDate is String && streakLastDate.isNotEmpty) {
          await meta.put('streak_last_date', streakLastDate);
        } else {
          await meta.delete('streak_last_date');
        }

        final aiConfig = decoded['aiProviderConfig'];
        if (aiConfig is String && aiConfig.isNotEmpty) {
          await meta.put('ai_provider_config_v1', aiConfig);
        } else {
          await meta.delete('ai_provider_config_v1');
        }
        final aiCloudPerms = decoded['aiCloudPermissions'];
        if (aiCloudPerms is String && aiCloudPerms.isNotEmpty) {
          await meta.put('ai_permissions_cloud_v1', aiCloudPerms);
        } else {
          await meta.delete('ai_permissions_cloud_v1');
        }
        final aiLocalPerms = decoded['aiLocalPermissions'];
        if (aiLocalPerms is String && aiLocalPerms.isNotEmpty) {
          await meta.put('ai_permissions_local_v1', aiLocalPerms);
        } else {
          await meta.delete('ai_permissions_local_v1');
        }
        final aiStyleProfile = decoded['aiUserStyleProfile'];
        if (aiStyleProfile is String && aiStyleProfile.isNotEmpty) {
          await meta.put('ai_user_style_profile_v1', aiStyleProfile);
        } else {
          await meta.delete('ai_user_style_profile_v1');
        }
        final aiActiveSessionId = decoded['aiActiveSessionId'];
        if (aiActiveSessionId is String && aiActiveSessionId.isNotEmpty) {
          await meta.put('ai_active_session_id_v1', aiActiveSessionId);
        } else {
          await meta.delete('ai_active_session_id_v1');
        }
        await AiConversationHiveRepo(meta)
            .saveSessions(parsedAiSessions ?? const []);
      } else {
        // Merge mode: preserve existing settings if present; keep highest streak.
        if (meta.get('settings') == null && sanitizedSettingsRaw != null) {
          await meta.put('settings', sanitizedSettingsRaw);
        }
        final aiStyleProfile = decoded['aiUserStyleProfile'];
        if (meta.get('ai_user_style_profile_v1') == null &&
            aiStyleProfile is String &&
            aiStyleProfile.isNotEmpty) {
          await meta.put('ai_user_style_profile_v1', aiStyleProfile);
        }
        final aiActiveSessionId = decoded['aiActiveSessionId'];
        if (meta.get('ai_active_session_id_v1') == null &&
            aiActiveSessionId is String &&
            aiActiveSessionId.isNotEmpty) {
          await meta.put('ai_active_session_id_v1', aiActiveSessionId);
        }
        if (parsedAiSessions != null) {
          final repo = AiConversationHiveRepo(meta);
          final existing = repo.loadSessions();
          final byId = {for (final s in existing) s.id: s};
          for (final s in parsedAiSessions) {
            byId.putIfAbsent(s.id, () => s);
          }
          final merged = byId.values.toList()
            ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          await repo.saveSessions(merged);
        }
        final importedCount =
            int.tryParse(decoded['streakCount']?.toString() ?? '') ?? 0;
        final currentCount = int.tryParse(meta.get('streak_count') ?? '') ?? 0;
        if (importedCount > currentCount) {
          await meta.put('streak_count', importedCount.toString());
          final streakLastDate = decoded['streakLastDate'];
          if (streakLastDate is String && streakLastDate.isNotEmpty) {
            await meta.put('streak_last_date', streakLastDate);
          }
        }
      }
    } catch (e, st) {
      reportError('BackupExportService.restoreRollback', e, st);
      Future<void> restoreBox(
        Box<String> box,
        Map<dynamic, String> snapshot,
        String label,
      ) async {
        try {
          await box.clear();
          if (snapshot.isNotEmpty) await box.putAll(snapshot);
        } catch (rbErr, rbSt) {
          reportError('BackupExportService.rollback.$label', rbErr, rbSt);
        }
      }

      await restoreBox(activitiesBox, prevActivities, 'activities');
      await restoreBox(reflBox, prevRefl, 'reflections');
      await restoreBox(workBox, prevWork, 'workSessions');
      await restoreBox(meta, prevMeta, 'meta');
      rethrow;
    }

    try {
      await LocalAutoBackupService.applySettings(restoredSettings);
    } catch (e, st) {
      reportError('BackupExportService.autoBackupSync', e, st);
    }
  } finally {
    LocalAutoBackupService.setSuspended(false);
  }
}

({
  Map<String, String> activities,
  Map<String, String> reflections,
  Map<String, String> workSessions,
}) _parseBackupV1(Map<String, dynamic> decoded) {
  final activities = <String, String>{
    ..._parseBackupV1Tasks(decoded),
    ..._parseBackupV1Habits(decoded),
  };

  final reflections = _asBackupStringList(
    decoded['reflections'] ?? [],
    key: 'reflections',
  );
  final workSessions = _asBackupStringList(
    decoded['workSessions'] ?? [],
    key: 'workSessions',
  );

  return (
    activities: activities,
    reflections: _indexByEntityId(reflections),
    workSessions: _indexByEntityId(workSessions),
  );
}

Map<String, String> _parseBackupV1Tasks(Map<String, dynamic> decoded) {
  final out = <String, String>{};
  final tasks = _asBackupStringList(decoded['tasks'] ?? [], key: 'tasks');
  for (final tStr in tasks) {
    final t = jsonDecode(tStr) as Map<String, dynamic>;
    final id = t['id']?.toString();
    if (id == null || id.isEmpty) {
      throw const FormatException('Backup item is missing required field: id.');
    }
    final act = {
      'id': id,
      'title': t['title'],
      'description': t['description'],
      'repetition': 'once',
      'targetDate': t['date'],
      'type': t['type'] ?? 'independent',
      'linkedPrayer': t['linkedPrayer'],
      'notificationsEnabled': t['notificationsEnabled'] ?? false,
      'reminderHour': t['reminderHour'],
      'reminderMinute': t['reminderMinute'],
      'isMeasurable': false,
      'createdAt': t['createdAt'],
      'history': t['isCompleted'] == true
          ? [
              {'date': t['date'], 'isSkipped': false, 'progress': 1.0},
            ]
          : [],
      'historyDates': t['isCompleted'] == true ? [t['date']] : [],
      'orderIndex': t['orderIndex'] ?? 0,
      'skippedDates': <String>[],
    };
    out[id] = jsonEncode(act);
  }
  return out;
}

Map<String, String> _parseBackupV1Habits(Map<String, dynamic> decoded) {
  final out = <String, String>{};
  final habits = _asBackupStringList(decoded['habits'] ?? [], key: 'habits');
  for (final hStr in habits) {
    final h = jsonDecode(hStr) as Map<String, dynamic>;
    final id = h['id']?.toString();
    if (id == null || id.isEmpty) {
      throw const FormatException('Backup item is missing required field: id.');
    }
    final history = h['history'] as List<dynamic>?;
    final act = {
      'id': id,
      'title': h['title'],
      'description': h['description'],
      'repetition': 'daily',
      'type': 'independent',
      'linkedPrayer': h['anchorPrayer'],
      'notificationsEnabled': h['notificationsEnabled'] ?? false,
      'reminderHour': h['reminderHour'],
      'reminderMinute': h['reminderMinute'],
      'isMeasurable': h['isMeasurable'] ?? false,
      'targetGoal': h['targetGoal'],
      'goalUnit': h['goalUnit'],
      'createdAt': h['createdAt'],
      'history': h['history'] ?? [],
      'historyDates': history?.map((e) => (e as Map)['date']).toList() ?? [],
      'orderIndex': h['orderIndex'] ?? 0,
      'skippedDates': h['skippedDates'] ?? <String>[],
    };
    out[id] = jsonEncode(act);
  }
  return out;
}

({
  Map<String, String> activities,
  Map<String, String> reflections,
  Map<String, String> workSessions,
}) _parseBackupV2(Map<String, dynamic> decoded) {
  final activities = _asBackupStringList(
    decoded['activities'] ?? [],
    key: 'activities',
  );
  final reflections = _asBackupStringList(
    decoded['reflections'] ?? [],
    key: 'reflections',
  );
  final workSessions = _asBackupStringList(
    decoded['workSessions'] ?? [],
    key: 'workSessions',
  );

  return (
    activities: _indexByEntityId(activities),
    reflections: _indexByEntityId(reflections),
    workSessions: _indexByEntityId(workSessions),
  );
}

Map<String, String> _indexByEntityId(List<String> items) {
  final out = <String, String>{};
  for (final jsonStr in items) {
    final decoded = jsonDecode(jsonStr);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Backup item must be a JSON object.');
    }
    final id = decoded['id'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('Backup item is missing required field: id.');
    }
    out[id] = jsonStr;
  }
  return out;
}

/// Losslessly merges two serialized `ActivityItem` JSON records, preserving
/// the union of completion/skip history instead of overwriting newer records.
String _mergeActivityJson(String existingRaw, String incomingRaw) {
  try {
    final existing = jsonDecode(existingRaw) as Map<String, dynamic>;
    final incoming = jsonDecode(incomingRaw) as Map<String, dynamic>;

    final doneDates = <String>{
      ...?((existing['historyDates'] as List<dynamic>?)?.whereType<String>()),
      ...?((incoming['historyDates'] as List<dynamic>?)?.whereType<String>()),
    };
    final skippedDates = <String>{
      ...?((existing['skippedDates'] as List<dynamic>?)?.whereType<String>()),
      ...?((incoming['skippedDates'] as List<dynamic>?)?.whereType<String>()),
    }..removeAll(doneDates);

    final byDate = <String, Map<String, dynamic>>{};
    for (final rawList in [existing['history'], incoming['history']]) {
      if (rawList is! List) continue;
      for (final item in rawList) {
        if (item is! Map) continue;
        final rec = Map<String, dynamic>.from(item);
        final date = rec['date']?.toString();
        if (date == null || date.isEmpty) continue;
        final prev = byDate[date];
        if (prev == null) {
          byDate[date] = rec;
        } else {
          final prevSkipped = prev['isSkipped'] == true;
          final recSkipped = rec['isSkipped'] == true;
          final prevProg = (prev['progress'] as num?)?.toDouble() ?? 0.0;
          final recProg = (rec['progress'] as num?)?.toDouble() ?? 0.0;
          if ((prevSkipped && !recSkipped) || recProg > prevProg) {
            byDate[date] = rec;
          }
        }
      }
    }

    final merged = Map<String, dynamic>.from(existing)
      ..['historyDates'] = (doneDates.toList()..sort())
      ..['skippedDates'] = (skippedDates.toList()..sort())
      ..['history'] = (byDate.values.toList()
        ..sort(
          (a, b) => (a['date']?.toString() ?? '')
              .compareTo(b['date']?.toString() ?? ''),
        ));
    return jsonEncode(merged);
  } catch (_) {
    return existingRaw;
  }
}

List<String> _asBackupStringList(Object? source, {required String key}) {
  if (source is! List) {
    throw FormatException('$key must be a JSON list.');
  }
  if (source.length > BackupExportService.maxItemsPerCollection) {
    throw FormatException('$key exceeds maximum allowed item count.');
  }
  final out = <String>[];
  for (final item in source) {
    if (item is String) {
      out.add(item);
    } else if (item is Map || item is List) {
      out.add(jsonEncode(item));
    } else {
      throw FormatException('$key contains an unsupported item.');
    }
  }
  return out;
}
