import 'dart:convert';

import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../domain/ai_permissions.dart';
import '../domain/ai_provider_config.dart';

class AiSettingsHiveRepo {
  AiSettingsHiveRepo(this._box, {Box<String>? secretsBox})
      : _secretsBox = secretsBox;

  final Box<String> _box;
  final Box<String>? _secretsBox;

  static const _configKey = 'ai_provider_config_v1';
  static const _apiKeySecretKey = 'ai_groq_api_key_v1';
  static const _legacyPermissionsKey = 'ai_permissions_v1';
  static const _cloudPermissionsKey = 'ai_permissions_cloud_v1';
  static const _localPermissionsKey = 'ai_permissions_local_v1';

  Box<String>? get _resolvedSecretsBox {
    if (_secretsBox != null) return _secretsBox;
    return Hive.isBoxOpen('ai_secrets_box')
        ? Hive.box<String>('ai_secrets_box')
        : null;
  }

  AiProviderConfig loadConfig() {
    final raw = _box.get(_configKey);
    if (raw == null || raw.isEmpty) return const AiProviderConfig();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        var config = AiProviderConfig.fromJson(decoded);
        final secrets = _resolvedSecretsBox;
        if (secrets != null) {
          final secretKey = secrets.get(_apiKeySecretKey);
          if (secretKey != null && secretKey.isNotEmpty) {
            config = config.copyWith(groqApiKey: secretKey);
          } else if (config.groqApiKey != null &&
              config.groqApiKey!.isNotEmpty) {
            // Migrate plaintext key from meta_box into encrypted ai_secrets_box.
            secrets.put(_apiKeySecretKey, config.groqApiKey!).then((_) {
              final scrubbed = config.toJson()..remove('groqApiKey');
              return _box.put(_configKey, jsonEncode(scrubbed));
            }).catchError((Object e, StackTrace st) {
              reportError('AiSettingsHiveRepo.migrateKey', e, st);
            });
          }
        }
        return config;
      }
    } catch (e, st) {
      reportError('AiSettingsHiveRepo.decode', e, st);
    }
    return const AiProviderConfig();
  }

  Future<void> saveConfig(AiProviderConfig config) async {
    final secrets = _resolvedSecretsBox;
    final json = config.toJson();
    final key = config.groqApiKey?.trim();
    if (secrets != null) {
      if (key == null || key.isEmpty) {
        await secrets.delete(_apiKeySecretKey);
      } else {
        await secrets.put(_apiKeySecretKey, key);
      }
    } else if (key != null && key.isNotEmpty) {
      throw ValidationFailure(
        ActiveL10n.current.aiSecureStorageError,
      );
    }
    // Never write groqApiKey into unencrypted meta_box.
    json.remove('groqApiKey');
    await _box.put(_configKey, jsonEncode(json));
  }

  AiPermissions loadPermissions(
      [AiProviderType type = AiProviderType.groqCloud]) {
    final key = type == AiProviderType.localLlm
        ? _localPermissionsKey
        : _cloudPermissionsKey;
    final raw = _box.get(key) ?? _box.get(_legacyPermissionsKey);
    if (raw == null || raw.isEmpty) {
      return type == AiProviderType.localLlm
          ? const AiPermissions(
              allowReflections: false,
              allowReflectionSummary: true,
            )
          : const AiPermissions();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AiPermissions.fromJson(decoded);
      }
    } catch (e, st) {
      reportError('AiSettingsHiveRepo.decode', e, st);
    }
    return const AiPermissions();
  }

  Future<void> savePermissions(
    AiPermissions permissions, [
    AiProviderType type = AiProviderType.groqCloud,
  ]) async {
    final key = type == AiProviderType.localLlm
        ? _localPermissionsKey
        : _cloudPermissionsKey;
    await _box.put(key, jsonEncode(permissions.toJson()));
  }
}
