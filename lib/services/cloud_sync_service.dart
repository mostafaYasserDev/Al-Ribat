import 'dart:convert';

import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'backup_export_service.dart';
import 'google/google_account_service.dart';
import 'google/google_drive_backup_service.dart';

/// واجهة موحّدة لخدمات المزامنة السحابية (Google Drive appDataFolder أساساً،
/// مع إبقاء Firestore كخيار قراءة احتياطي مؤقت للنسخ القديمة).
class CloudSyncService {
  static String get notConfiguredMessage =>
      ActiveL10n.current.syncFirebaseNotConfigured;

  static bool get isFirebaseAvailable => _firebaseAvailable();
  static FirebaseAuth? get _auth => _authInstance();
  static FirebaseFirestore? get _firestore => _firestoreInstance();
  static User? get currentUser => _auth?.currentUser;

  static Stream<User?> get authStateChanges =>
      GoogleAccountService.authStateChanges;

  static Future<UserCredential?> signInWithGoogle() => _signIn();
  static Future<void> signOut() => _signOut();
  static Future<void> uploadBackup() => _uploadBackup();
  static Future<void> downloadBackup({
    BackupRestoreMode mode = BackupRestoreMode.replace,
  }) =>
      _downloadBackup(mode: mode);
}

bool _firebaseAvailable() {
  try {
    return Firebase.apps.isNotEmpty;
  } catch (_) {
    return false;
  }
}

FirebaseAuth? _authInstance() {
  if (!_firebaseAvailable()) return null;
  try {
    return FirebaseAuth.instance;
  } catch (_) {
    return null;
  }
}

FirebaseFirestore? _firestoreInstance() {
  if (!_firebaseAvailable()) return null;
  try {
    return FirebaseFirestore.instance;
  } catch (_) {
    return null;
  }
}

Future<UserCredential?> _signIn() => GoogleAccountService.signIn();

Future<void> _signOut() => GoogleAccountService.signOut();

Future<User> _signedInUser() {
  final auth = _authInstance();
  if (auth == null) {
    throw ValidationFailure(CloudSyncService.notConfiguredMessage);
  }
  final user = auth.currentUser;
  if (user == null) {
    throw ValidationFailure(ActiveL10n.current.syncSignInRequired);
  }
  return Future.value(user);
}

Future<void> _uploadBackup() async {
  await _signedInUser();
  await GoogleDriveBackupService.uploadBackup();
}

Future<void> _downloadBackup({
  BackupRestoreMode mode = BackupRestoreMode.replace,
}) async {
  final user = await _signedInUser();
  final restoredFromDrive =
      await GoogleDriveBackupService.downloadBackup(mode: mode);
  if (restoredFromDrive) return;

  // Read-only legacy Firestore fallback for older backups (planned for removal).
  final firestore = CloudSyncService._firestore;
  if (firestore != null) {
    final doc = await firestore.collection('users').doc(user.uid).get();
    final backup = doc.data()?['backup'];
    if (backup != null) {
      final json = const JsonEncoder().convert(backup);
      await BackupExportService.restoreFromJsonString(json, mode: mode);
      return;
    }
  }

  throw ValidationFailure(ActiveL10n.current.syncNoCloudBackup);
}
