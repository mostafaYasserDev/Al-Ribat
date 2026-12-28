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
  static const String _lockoutCountKey = 'app_pin_lockout_count';
  static const int _iterations = 10000;
  static const int maxAttemptsBeforeLockout = 5;
  static const int lockoutDurationSeconds = 30;
  static const List<int> _lockoutLadderSeconds = [30, 60, 120, 300, 900];

  static int _externalFlowDepth = 0;
  static DateTime? _externalFlowStartedAt;

  /// True while a user-initiated external OS activity (file picker, share sheet,
  /// OAuth sign-in, permission dialog) is in progress so AppLockWrapper does not
  /// immediately re-lock mid-action.
  static bool get isInExternalFlow {
    if (_externalFlowDepth <= 0) return false;
    final started = _externalFlowStartedAt;
    if (started != null &&
        DateTime.now().difference(started) > const Duration(minutes: 2)) {
      _externalFlowDepth = 0;
      _externalFlowStartedAt = null;
      return false;
    }
    return true;
  }

  /// Wraps a user-initiated external OS flow to suppress auto-lock on return.
  static Future<T> runExternalFlow<T>(Future<T> Function() action) async {
    _externalFlowDepth++;
    _externalFlowStartedAt ??= DateTime.now();
    try {
      return await action();
    } finally {
      _externalFlowDepth = (_externalFlowDepth - 1).clamp(0, 1000);
      if (_externalFlowDepth == 0) {
        _externalFlowStartedAt = null;
      }
    }
  }

  static String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static String _legacyHashPin(String pin) {
    final bytes = utf8.encode('$_legacySalt:$pin');
    return sha256.convert(bytes).toString();
  }

  static String _deriveV2Hash(String pin, String salt) {
    final hmac = Hmac(sha256, utf8.encode(salt));
    List<int> block = utf8.encode(pin);
    for (var i = 0; i < _iterations; i++) {
      block = hmac.convert(block).bytes;
    }
    return block.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Standard PBKDF2-HMAC-SHA256 (RFC 2898) key derivation (32-byte output).
  static String _derivePbkdf2Hash(String pin, String salt) {
    final hmac = Hmac(sha256, utf8.encode(pin));
    final saltBytes = utf8.encode(salt);
    // Single 32-byte block (block index = 1, big-endian).
    final blockInput = <int>[...saltBytes, 0, 0, 0, 1];
    var u = hmac.convert(blockInput).bytes;
    final result = List<int>.from(u);
    for (var i = 1; i < _iterations; i++) {
      u = hmac.convert(u).bytes;
      for (var j = 0; j < result.length; j++) {
        result[j] ^= u[j];
      }
    }
    return result.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  static String hashPin(String pin, {String? salt}) {
    final effectiveSalt = salt ?? _generateSalt();
    return 'v3:$effectiveSalt:${_derivePbkdf2Hash(pin, effectiveSalt)}';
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
      if (stored.startsWith('v3:')) {
        final parts = stored.split(':');
        if (parts.length == 3) {
          return _constantTimeEquals(
            parts[2],
            _derivePbkdf2Hash(enteredPin, parts[1]),
          );
        }
        return false;
      }
      if (stored.startsWith('v2:')) {
        final parts = stored.split(':');
        if (parts.length == 3 &&
            _constantTimeEquals(
              parts[2],
              _deriveV2Hash(enteredPin, parts[1]),
            )) {
          // Migrate legacy v2 hash to PBKDF2 v3 on successful verification.
          box.put(_pinHashKey, hashPin(enteredPin));
          return true;
        }
        return false;
      }
      // Migrate legacy v1 static-salt hash on successful verification.
      if (_constantTimeEquals(stored, _legacyHashPin(enteredPin))) {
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
      final prevLockouts = int.tryParse(box.get(_lockoutCountKey) ?? '') ?? 0;
      final durationSec = _lockoutLadderSeconds[
          prevLockouts.clamp(0, _lockoutLadderSeconds.length - 1)];
      final untilMs =
          DateTime.now().millisecondsSinceEpoch + durationSec * 1000;
      await box.put(_failedAttemptsKey, '0');
      await box.put(_lockoutCountKey, (prevLockouts + 1).toString());
      await box.put(_lockoutUntilKey, untilMs.toString());
      return durationSec;
    }
    await box.put(_failedAttemptsKey, next.toString());
    return 0;
  }

  static Future<void> resetFailedAttempts() async {
    if (!Hive.isBoxOpen('meta_box')) return;
    final box = Hive.box<String>('meta_box');
    await box.delete(_failedAttemptsKey);
    await box.delete(_lockoutUntilKey);
    await box.delete(_lockoutCountKey);
  }
}
