import 'dart:convert';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../services/backup/local_auto_backup_service.dart';
import 'errors/error_reporter.dart';
import 'security/secure_key_store.dart';

Future<void> bootstrap() async {
  await Hive.initFlutter();
  final metaBox = await Hive.openBox<String>('meta_box');
  await Hive.openBox<String>('reflections_box');
  await Hive.openBox<String>('activities_box');
  await Hive.openBox<String>('work_sessions_box');
  await openAiSecretsBox(metaBox);
  await initializeDateFormatting('ar');
  tzDataInit();
  await _configureTimezone();
}

/// Non-critical startup tasks deferred until after the first frame renders.
Future<void> bootstrapDeferred() async {
  await LocalAutoBackupService.initFromSettings();
}

Future<void> openAiSecretsBox(
  Box<String> metaBox, {
  SecureKeyStore? keyStore,
}) async {
  const keyName = 'ai_secrets_cipher_key_v1';
  final store = keyStore ?? FlutterSecureKeyStore();

  String? encodedKey;
  var readFailed = false;
  try {
    encodedKey = await store.read(keyName);
  } catch (e, st) {
    readFailed = true;
    reportError('openAiSecretsBox.read', e, st);
  }

  final legacyKey = metaBox.get(keyName);
  if (readFailed && (legacyKey == null || legacyKey.isEmpty)) {
    // Do not generate a replacement key or delete ai_secrets_box on transient
    // secure-storage read failures; leave the box closed so secrets remain intact.
    return;
  }

  if ((encodedKey == null || encodedKey.isEmpty) &&
      legacyKey != null &&
      legacyKey.isNotEmpty) {
    encodedKey = legacyKey;
    try {
      await store.write(keyName, encodedKey);
      await metaBox.delete(keyName);
    } catch (e, st) {
      reportError('openAiSecretsBox.migrate', e, st);
    }
  } else if (encodedKey != null && encodedKey.isNotEmpty && legacyKey != null) {
    // Clean up legacy plaintext key if secure store already has it.
    await metaBox.delete(keyName);
  }

  List<int>? keyBytes;
  if (encodedKey != null && encodedKey.isNotEmpty) {
    try {
      final decoded = base64Url.decode(encodedKey);
      if (decoded.length == 32) {
        keyBytes = decoded;
      }
    } catch (e, st) {
      reportError('openAiSecretsBox.decodeKey', e, st);
    }
  }

  if (keyBytes == null) {
    // If the encrypted box already exists on disk, never silently generate a
    // new key (which would fail to decrypt and trigger box deletion).
    final boxExists = await Hive.boxExists('ai_secrets_box');
    if (boxExists) {
      reportError(
        'openAiSecretsBox.missingKeyForExistingBox',
        StateError('Secure key missing/invalid while ai_secrets_box exists'),
        StackTrace.current,
      );
      return;
    }
    keyBytes = Hive.generateSecureKey();
    final encoded = base64UrlEncode(keyBytes);
    try {
      await store.write(keyName, encoded);
    } catch (e, st) {
      // Never fall back to storing the encryption key in plaintext in meta_box.
      reportError('openAiSecretsBox.write', e, st);
      return;
    }
  }

  try {
    await Hive.openBox<String>(
      'ai_secrets_box',
      encryptionCipher: HiveAesCipher(keyBytes),
    );
  } catch (e, st) {
    reportError('openAiSecretsBox.openRetry', e, st);
    // Retry once for transient file-lock contention before considering corruption.
    await Future<void>.delayed(const Duration(milliseconds: 120));
    try {
      await Hive.openBox<String>(
        'ai_secrets_box',
        encryptionCipher: HiveAesCipher(keyBytes),
      );
    } catch (retryErr, retrySt) {
      reportError('openAiSecretsBox.openFailed', retryErr, retrySt);
      // Only wipe and recreate if Hive explicitly reports cipher/format corruption.
      final msg = retryErr.toString().toLowerCase();
      final isLockOrIo = msg.contains('lock') ||
          msg.contains('permission') ||
          msg.contains('resource temporarily unavailable') ||
          msg.contains('being used by another process');
      if (retryErr is! HiveError || isLockOrIo) {
        return;
      }
      final freshKey = Hive.generateSecureKey();
      final encoded = base64UrlEncode(freshKey);
      try {
        await store.write(keyName, encoded);
      } catch (writeErr, writeSt) {
        reportError('openAiSecretsBox.writeFresh', writeErr, writeSt);
        return;
      }
      await Hive.deleteBoxFromDisk('ai_secrets_box');
      await Hive.openBox<String>(
        'ai_secrets_box',
        encryptionCipher: HiveAesCipher(freshKey),
      );
    }
  }
}

void tzDataInit() {
  tzdata.initializeTimeZones();
}

/// IANA `Etc/GMT` names use inverted signs vs «UTC±N». See `tzdata` `etcetera`.
String? _etcGmtIdForOffset(Duration offset) {
  final totalMinutes = offset.inMinutes;
  if (totalMinutes % 60 == 0) {
    final h = totalMinutes ~/ 60;
    if (h == 0) return 'Etc/UTC';
    final sign = h > 0 ? '-' : '+';
    final absH = h.abs();
    return 'Etc/GMT$sign$absH';
  }
  // Common half-hour / 45-minute offset zones (avoid falling back to UTC).
  return switch (totalMinutes) {
    330 => 'Asia/Kolkata',
    345 => 'Asia/Kathmandu',
    210 => 'Asia/Tehran',
    270 => 'Asia/Kabul',
    390 => 'Asia/Yangon',
    570 => 'Australia/Adelaide',
    -210 => 'America/St_Johns',
    _ => null,
  };
}

Future<void> _configureTimezone() async {
  bool tryLocation(String name) {
    try {
      tz.setLocalLocation(tz.getLocation(name));
      return true;
    } catch (_) {
      return false;
    }
  }

  try {
    final name = await FlutterTimezone.getLocalTimezone();
    if (name.isNotEmpty) {
      if (tryLocation(name)) return;
      final normalized = name.replaceAll(' ', '_');
      if (normalized != name && tryLocation(normalized)) return;
    }
  } catch (e, st) {
    reportError('bootstrap.configureTimezone', e, st);
  }

  final etcId = _etcGmtIdForOffset(DateTime.now().timeZoneOffset);
  if (etcId != null && tryLocation(etcId)) return;

  tz.setLocalLocation(tz.UTC);
}
