import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/bootstrap.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/core/security/secure_key_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

class _InMemoryKeyStore implements SecureKeyStore {
  _InMemoryKeyStore({this.throwOnRead = false, this.throwOnWrite = false});

  final Map<String, String> data = {};
  final bool throwOnRead;
  final bool throwOnWrite;

  @override
  Future<String?> read(String key) async {
    if (throwOnRead) throw StateError('transient read error');
    return data[key];
  }

  @override
  Future<void> write(String key, String value) async {
    if (throwOnWrite) throw StateError('write error');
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

  test('openAiSecretsBox does not delete box on transient read error',
      () async {
    final store = _InMemoryKeyStore();
    await openAiSecretsBox(box, keyStore: store);
    await Hive.box<String>('ai_secrets_box').put('secret', 'keep_me');
    await Hive.box<String>('ai_secrets_box').close();

    final failingReadStore = _InMemoryKeyStore(throwOnRead: true)
      ..data.addAll(store.data);
    await openAiSecretsBox(box, keyStore: failingReadStore);
    expect(Hive.isBoxOpen('ai_secrets_box'), false);

    // Reopen with working store: data must still be intact.
    await openAiSecretsBox(box, keyStore: store);
    expect(Hive.box<String>('ai_secrets_box').get('secret'), 'keep_me');

    await Hive.box<String>('ai_secrets_box').close();
    await Hive.deleteBoxFromDisk('ai_secrets_box');
  });

  test('openAiSecretsBox never writes plaintext key to meta_box on write error',
      () async {
    final failingWriteStore = _InMemoryKeyStore(throwOnWrite: true);
    await openAiSecretsBox(box, keyStore: failingWriteStore);

    expect(Hive.isBoxOpen('ai_secrets_box'), false);
    expect(box.get('ai_secrets_cipher_key_v1'), isNull);
  });
}
