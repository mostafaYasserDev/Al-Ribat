import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/errors/error_reporter.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';
import 'app_settings_model.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._box);

  final Box<String> _box;
  static const _key = 'settings';

  @override
  Future<AppSettings> load() async {
    final raw = _box.get(_key);
    if (raw == null) return AppSettings.defaults;
    try {
      return AppSettingsModel.fromJson(raw);
    } catch (e, st) {
      reportError('SettingsRepositoryImpl.load', e, st);
      return AppSettings.defaults;
    }
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    await _box.put(_key, AppSettingsModel.fromEntity(settings).toJson());
  }
}
