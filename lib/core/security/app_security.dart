import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AppSecurity {
  static const String _pinHashKey = 'app_pin_hash';
  static const String _legacyPinKey = 'app_pin';
  static const String _legacySalt = 'al_ribat_secure_pin_salt_2026';
  static const String _failedAttemptsKey = 'app_pin_failed_attempts';
  static const String _lockoutUntilKey = 'app_pin_lockout_until_ms';
  static const int _iterations = 10000;
  static const int maxAttemptsBeforeLockout = 5;
  static const int lockoutDurationSeconds = 30;

  static String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static String _legacyHashPin(String pin) {
    final bytes = utf8.encode('$_legacySalt:$pin');
    return sha256.convert(bytes).toString();
  }

  static String _deriveHash(String pin, String salt) {
    final hmac = Hmac(sha256, utf8.encode(salt));
    List<int> block = utf8.encode(pin);
    for (var i = 0; i < _iterations; i++) {
      block = hmac.convert(block).bytes;
    }
    return block.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static String hashPin(String pin, {String? salt}) {
    final effectiveSalt = salt ?? _generateSalt();
    return 'v2:$effectiveSalt:${_deriveHash(pin, effectiveSalt)}';
  }

  static bool hasPinSet() {
    final box = Hive.box<String>('meta_box');
    final hash = box.get(_pinHashKey);
    if (hash != null && hash.isNotEmpty) return true;
    final legacy = box.get(_legacyPinKey);
    return legacy != null && legacy.isNotEmpty;
  }

  static bool verifyPin(String enteredPin) {
    final box = Hive.box<String>('meta_box');
    final stored = box.get(_pinHashKey);
    if (stored != null && stored.isNotEmpty) {
      if (stored.startsWith('v2:')) {
        final parts = stored.split(':');
        if (parts.length == 3) {
          return parts[2] == _deriveHash(enteredPin, parts[1]);
        }
        return false;
      }
      // Migrate legacy v1 static-salt hash on successful verification.
      if (stored == _legacyHashPin(enteredPin)) {
        box.put(_pinHashKey, hashPin(enteredPin));
        return true;
      }
      return false;
    }
    // Check legacy plaintext migration
    final legacy = box.get(_legacyPinKey);
    if (legacy != null && legacy.isNotEmpty) {
      if (legacy == enteredPin) {
        box.put(_pinHashKey, hashPin(enteredPin));
        box.delete(_legacyPinKey);
        return true;
      }
    }
    return false;
  }

  static Future<void> setPin(String pin) async {
    final box = Hive.box<String>('meta_box');
    final hashed = hashPin(pin);
    await box.put(_pinHashKey, hashed);
    await box.delete(_legacyPinKey);
    await resetFailedAttempts();
  }

  static Future<void> removePin() async {
    final box = Hive.box<String>('meta_box');
    await box.delete(_pinHashKey);
    await box.delete(_legacyPinKey);
    await resetFailedAttempts();
  }

  static int getFailedAttempts() {
    if (!Hive.isBoxOpen('meta_box')) return 0;
    return int.tryParse(
            Hive.box<String>('meta_box').get(_failedAttemptsKey) ?? '') ??
        0;
  }

  static int getRemainingLockoutSeconds() {
    if (!Hive.isBoxOpen('meta_box')) return 0;
    final raw = Hive.box<String>('meta_box').get(_lockoutUntilKey);
    final untilMs = int.tryParse(raw ?? '');
    if (untilMs == null) return 0;
    final diffMs = untilMs - DateTime.now().millisecondsSinceEpoch;
    if (diffMs <= 0) return 0;
    return (diffMs / 1000).ceil();
  }

  static Future<int> recordFailedAttempt() async {
    if (!Hive.isBoxOpen('meta_box')) return 0;
    final box = Hive.box<String>('meta_box');
    final next = getFailedAttempts() + 1;
    if (next >= maxAttemptsBeforeLockout) {
      final untilMs =
          DateTime.now().millisecondsSinceEpoch + lockoutDurationSeconds * 1000;
      await box.put(_failedAttemptsKey, '0');
      await box.put(_lockoutUntilKey, untilMs.toString());
      return lockoutDurationSeconds;
    }
    await box.put(_failedAttemptsKey, next.toString());
    return 0;
  }

  static Future<void> resetFailedAttempts() async {
    if (!Hive.isBoxOpen('meta_box')) return;
    final box = Hive.box<String>('meta_box');
    await box.delete(_failedAttemptsKey);
    await box.delete(_lockoutUntilKey);
  }
}
