import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/backup/local_auto_backup_service.dart';
import 'package:al_ribat/services/diagnostic_log_service.dart';

final settingsProvider = AsyncNotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() async {
    final loaded = await ref.watch(settingsRepositoryProvider).load();
    DiagnosticLogService.setEnabled(loaded.diagnosticLoggingEnabled);
    return loaded;
  }

  Future<void> updateSettings(AppSettings settings) async {
    final prev = state.valueOrNull;
    state = await AsyncValue.guard(() async {
      await ref.read(settingsRepositoryProvider).saveSettings(settings);
      DiagnosticLogService.setEnabled(settings.diagnosticLoggingEnabled);
      return settings;
    });
    if (prev == null ||
        prev.autoLocalBackupEnabled != settings.autoLocalBackupEnabled ||
        prev.autoLocalBackupPath != settings.autoLocalBackupPath) {
      unawaited(LocalAutoBackupService.applySettings(settings));
    }
  }
}
