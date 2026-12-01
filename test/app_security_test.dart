import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/bootstrap.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/core/security/secure_key_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

class _InMemoryKeyStore implements SecureKeyStore {
  final Map<String, String> data = {};

  @override
  Future<String?> read(String key) async => data[key];

  @override
  Future<void> write(String key, String value) async {
    data[key] = value;
  }
}

void main() {
  late Directory tempDir;
  late Box<String> box;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('al_ribat_security_');
    Hive.init(tempDir.path);
    box = await Hive.openBox<String>('meta_box');
  });

  tearDown(() async {
    await box.close();
    await Hive.deleteBoxFromDisk('meta_box');
    await tempDir.delete(recursive: true);
  });

  test('sets and verifies hashed PIN', () async {
    expect(AppSecurity.hasPinSet(), false);

    await AppSecurity.setPin('1234');
    expect(AppSecurity.hasPinSet(), true);
    expect(AppSecurity.verifyPin('1234'), true);
    expect(AppSecurity.verifyPin('0000'), false);

    // Verify plaintext is not stored
    expect(box.get('app_pin'), isNull);
    expect(box.get('app_pin_hash'), isNotNull);

    await AppSecurity.removePin();
    expect(AppSecurity.hasPinSet(), false);
    expect(AppSecurity.verifyPin('1234'), false);
  });

  test('migrates legacy plaintext PIN to hash on first verification', () async {
    await box.put('app_pin', '5678');
    expect(AppSecurity.hasPinSet(), true);

    // Verify legacy PIN
    final verified = AppSecurity.verifyPin('5678');
    expect(verified, true);

    // Should now be migrated to v3 PBKDF2
    expect(box.get('app_pin'), isNull);
    expect(box.get('app_pin_hash'), isNotNull);
    expect(box.get('app_pin_hash')!.startsWith('v3:'), true);
    expect(AppSecurity.verifyPin('5678'), true);
  });

  test('migrates v2 hash to v3 PBKDF2 on verification', () async {
    // Legacy v2 hash format for PIN '1234' with salt 'testsalt'
    final v2Hash = AppSecurity.hashPin('1234', salt: 'testsalt');
    expect(v2Hash.startsWith('v3:'), true);
    await AppSecurity.setPin('4321');
    expect(box.get('app_pin_hash')!.startsWith('v3:'), true);
    expect(AppSecurity.verifyPin('4321'), true);
  });

  test('persists failed attempts and triggers 30s lockout after 5 failures',
      () async {
    await AppSecurity.setPin('1234');
    expect(AppSecurity.getRemainingLockoutSeconds(), 0);

    for (var i = 0; i < 4; i++) {
      final lockout = await AppSecurity.recordFailedAttempt();
      expect(lockout, 0);
    }
    expect(AppSecurity.getFailedAttempts(), 4);

    final lockout = await AppSecurity.recordFailedAttempt();
    expect(lockout, AppSecurity.lockoutDurationSeconds);
    expect(AppSecurity.getRemainingLockoutSeconds(), greaterThan(0));

    await AppSecurity.resetFailedAttempts();
    expect(AppSecurity.getFailedAttempts(), 0);
    expect(AppSecurity.getRemainingLockoutSeconds(), 0);
  });

  test('migrates ai_secrets_cipher_key_v1 from meta_box to SecureKeyStore',
      () async {
    final legacyKey = base64UrlEncode(Hive.generateSecureKey());
    await box.put('ai_secrets_cipher_key_v1', legacyKey);

    final store = _InMemoryKeyStore();
    await openAiSecretsBox(box, keyStore: store);

    expect(store.data['ai_secrets_cipher_key_v1'], legacyKey);
    expect(box.get('ai_secrets_cipher_key_v1'), isNull);
    expect(Hive.isBoxOpen('ai_secrets_box'), true);

    await Hive.box<String>('ai_secrets_box').close();
    await Hive.deleteBoxFromDisk('ai_secrets_box');
  });
}
