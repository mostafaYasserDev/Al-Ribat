import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/backup/local_auto_backup_service.dart';

final settingsProvider = AsyncNotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() async {
    return ref.watch(settingsRepositoryProvider).load();
  }

  Future<void> updateSettings(AppSettings settings) async {
    final prev = state.valueOrNull;
    try {
      await ref.read(settingsRepositoryProvider).saveSettings(settings);
      state = AsyncData(settings);
      if (prev == null ||
          prev.autoLocalBackupEnabled != settings.autoLocalBackupEnabled ||
          prev.autoLocalBackupPath != settings.autoLocalBackupPath) {
        unawaited(LocalAutoBackupService.applySettings(settings));
      }
    } catch (e, st) {
      // Preserve the last known valid settings in memory so a single disk
      // write error never drops the entire app back to AppSettings.defaults.
      if (prev == null) {
        state = AsyncError(e, st);
      }
      rethrow;
    }
  }
}
