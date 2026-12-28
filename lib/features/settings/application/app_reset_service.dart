import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_providers.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/calendar/google_calendar_sync_service.dart';
import 'package:al_ribat/services/focus_foreground_service.dart';

final appResetServiceProvider = Provider<AppResetService>(
  (ref) => AppResetService(ref),
);

/// Coordinates destructive data-only and full factory resets outside the UI layer.
class AppResetService {
  AppResetService(
    this._ref, {
    Future<Directory> Function()? supportDirProvider,
  }) : _supportDirProvider =
            supportDirProvider ?? getApplicationSupportDirectory;

  final Ref _ref;
  final Future<Directory> Function() _supportDirProvider;

  static bool isDataOnlyMetaKey(String k) {
    return k == 'brain_dump_v1' ||
        k == 'prayer_checkins_v1' ||
        k == 'streak_count' ||
        k == 'streak_last_date' ||
        k.startsWith('proj_groups_meta_') ||
        k.startsWith('proj_info_') ||
        k.startsWith('ai_chat_') ||
        k == 'ai_active_session_id_v1' ||
        k == 'ai_user_style_profile_v1' ||
        k == 'ai_dismissed_alerts_v1' ||
        k == GoogleCalendarSyncService.syncMapKey ||
        k == GoogleCalendarSyncService.calendarIdKey ||
        k == GoogleCalendarSyncService.lastSyncAtKey ||
        k == GoogleCalendarSyncService.autoSyncEnabledKey;
  }

  Future<void> reset({required bool isFactory}) async {
    await _ref.read(activeFocusProvider.notifier).cancelSession();
    if (FocusForegroundService.isAndroidForegroundSupported) {
      await FocusForegroundService.cancelCompletely();
    }
    if (Hive.isBoxOpen('activities_box')) {
      await Hive.box<String>('activities_box').clear();
    }
    if (Hive.isBoxOpen('reflections_box')) {
      await Hive.box<String>('reflections_box').clear();
    }
    if (Hive.isBoxOpen('work_sessions_box')) {
      await Hive.box<String>('work_sessions_box').clear();
    }

    final meta = _ref.read(metaBoxProvider);
    if (isFactory) {
      await meta.clear();
      if (Hive.isBoxOpen('ai_secrets_box')) {
        await Hive.box<String>('ai_secrets_box').clear();
      }
      try {
        await _ref.read(localLlmClientProvider).dispose();
        final baseDir = await _supportDirProvider();
        final modelsDir = Directory('${baseDir.path}/ai_models');
        if (await modelsDir.exists()) {
          await modelsDir.delete(recursive: true);
        }
      } catch (e, st) {
        reportError('AppResetService.cleanupAiModels', e, st);
      }
      await AppSecurity.removePin();
      final sp = await SharedPreferences.getInstance();
      await sp.clear();
      await _ref
          .read(settingsProvider.notifier)
          .updateSettings(AppSettings.defaults);
    } else {
      final keysToDelete =
          meta.keys.whereType<String>().where(isDataOnlyMetaKey).toList();
      await meta.deleteAll(keysToDelete);
    }
  }
}
