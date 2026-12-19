import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../domain/project_share_package.dart';
import 'project_metadata_service.dart';

enum CloudShareErrorCode {
  unavailable,
  signInRequired,
  invalidCode,
  notFound,
  permissionDenied,
  networkError,
}

class CloudShareException implements Exception {
  const CloudShareException(this.code);
  final CloudShareErrorCode code;

  @override
  String toString() => 'CloudShareException(${code.name})';
}

class CloudSharedProject {
  const CloudSharedProject({
    required this.shortCode,
    required this.package,
    required this.version,
    required this.installCount,
    required this.ownerUid,
    this.updatedAt,
  });

  final String shortCode;
  final ProjectSharePackage package;
  final int version;
  final int installCount;
  final String ownerUid;
  final DateTime? updatedAt;
}

class CloudProjectShareService {
  const CloudProjectShareService._();

  static const String _collection = 'shared_projects';
  static const String _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static final Random _secureRandom = Random.secure();

  static bool get isAvailable {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static FirebaseFirestore get _firestore {
    if (!isAvailable) {
      throw const CloudShareException(CloudShareErrorCode.unavailable);
    }
    return FirebaseFirestore.instance;
  }

  static User get _currentUser {
    if (!isAvailable) {
      throw const CloudShareException(CloudShareErrorCode.unavailable);
    }
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw const CloudShareException(CloudShareErrorCode.signInRequired);
    }
    return user;
  }

  /// Generates a cryptographically random `RBT-XXXXXX` short code.
  static String generateShortCode() {
    final chars = List<String>.generate(
      6,
      (_) => _alphabet[_secureRandom.nextInt(_alphabet.length)],
    ).join();
    return 'RBT-$chars';
  }

  /// Publishes [package] to Firestore under a new `RBT-XXXXXX` short code, or
  /// updates [existingShortCode] if owned by the current signed-in user.
  static Future<CloudSharedProject> publishOrUpdate(
    ProjectSharePackage package, {
    String? existingShortCode,
  }) async {
    final user = _currentUser;
    final col = _firestore.collection(_collection);
    final payload = package.toJsonString(pretty: false);

    if (payload.length > ProjectSharePackage.maxRawJsonBytes) {
      throw const ShareValidationException(
        ShareValidationErrorCode.payloadTooLarge,
      );
    }

    try {
      if (existingShortCode != null &&
          ProjectShareCodec.isValidShortCode(existingShortCode)) {
        final code = existingShortCode.trim().toUpperCase();
        final docRef = col.doc(code);
        final snap = await docRef.get();
        if (snap.exists && snap.data()?['ownerUid'] == user.uid) {
          final currentVersion = (snap.data()?['version'] as int?) ?? 1;
          final currentInstalls = (snap.data()?['installCount'] as int?) ?? 0;
          final nextVersion = currentVersion + 1;
          await docRef.update({
            'version': nextVersion,
            'updatedAt': FieldValue.serverTimestamp(),
            'projectName': package.projectName,
            'authorName': package.authorName,
            'tasksCount': package.tasks.length,
            'groupsCount': package.groups.length,
            'payload': payload,
          });
          await ProjectGroupsService.saveShareMeta(
            package.projectName,
            ProjectShareMeta(
              shortCode: code,
              isOwner: true,
              version: nextVersion,
            ),
          );
          return CloudSharedProject(
            shortCode: code,
            package: package,
            version: nextVersion,
            installCount: currentInstalls,
            ownerUid: user.uid,
            updatedAt: DateTime.now().toUtc(),
          );
        }
      }

      // Generate a unique short code (collision-checked).
      String code = '';
      for (var attempt = 0; attempt < 5; attempt++) {
        final candidate = generateShortCode();
        final existing = await col.doc(candidate).get();
        if (!existing.exists) {
          code = candidate;
          break;
        }
      }
      if (code.isEmpty) {
        throw const CloudShareException(CloudShareErrorCode.networkError);
      }

      await col.doc(code).set({
        'shortCode': code,
        'schemaVersion': ProjectSharePackage.currentSchemaVersion,
        'ownerUid': user.uid,
        'version': 1,
        'installCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'projectName': package.projectName,
        'authorName': package.authorName,
        'tasksCount': package.tasks.length,
        'groupsCount': package.groups.length,
        'payload': payload,
      });

      await ProjectGroupsService.saveShareMeta(
        package.projectName,
        ProjectShareMeta(
          shortCode: code,
          isOwner: true,
          version: 1,
        ),
      );

      return CloudSharedProject(
        shortCode: code,
        package: package,
        version: 1,
        installCount: 0,
        ownerUid: user.uid,
        updatedAt: DateTime.now().toUtc(),
      );
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const CloudShareException(CloudShareErrorCode.permissionDenied);
      }
      throw const CloudShareException(CloudShareErrorCode.networkError);
    }
  }

  /// Fetches and strictly validates a shared project by its `RBT-XXXXXX` code.
  static Future<CloudSharedProject> fetchByShortCode(String rawCode) async {
    final normalized = rawCode.trim().toUpperCase();
    if (!ProjectShareCodec.isValidShortCode(normalized)) {
      throw const CloudShareException(CloudShareErrorCode.invalidCode);
    }
    try {
      final doc =
          await _firestore.collection(_collection).doc(normalized).get();
      if (!doc.exists) {
        throw const CloudShareException(CloudShareErrorCode.notFound);
      }
      final data = doc.data();
      final payload = data?['payload'];
      if (payload is! String) {
        throw const ShareValidationException(
          ShareValidationErrorCode.invalidFormat,
        );
      }

      // Every cloud payload MUST pass the exact same strict validator as local files.
      final package = ProjectShareCodec.decodeFromJsonString(payload);
      final ts = data?['updatedAt'];
      return CloudSharedProject(
        shortCode: normalized,
        package: package,
        version: (data?['version'] as int?) ?? 1,
        installCount: (data?['installCount'] as int?) ?? 0,
        ownerUid: (data?['ownerUid'] as String?) ?? '',
        updatedAt: ts is Timestamp ? ts.toDate().toUtc() : null,
      );
    } on CloudShareException {
      rethrow;
    } on ShareValidationException {
      rethrow;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const CloudShareException(CloudShareErrorCode.permissionDenied);
      }
      throw const CloudShareException(CloudShareErrorCode.networkError);
    }
  }

  /// Best-effort anonymous counter increment when a recipient installs a plan.
  static Future<void> incrementInstallCount(String shortCode) async {
    if (!isAvailable || !ProjectShareCodec.isValidShortCode(shortCode)) return;
    try {
      await _firestore
          .collection(_collection)
          .doc(shortCode.trim().toUpperCase())
          .update({'installCount': FieldValue.increment(1)});
    } catch (_) {
      // Non-critical telemetry; ignore silently when offline.
    }
  }

  /// Checks whether a newer version exists for an installed cloud-shared project.
  static Future<CloudSharedProject?> checkForUpdate(String projectName) async {
    if (!isAvailable) return null;
    final meta = ProjectGroupsService.getShareMeta(projectName);
    if (meta == null || meta.isOwner) return null;
    try {
      final latest = await fetchByShortCode(meta.shortCode);
      return latest.version > meta.version ? latest : null;
    } catch (_) {
      return null;
    }
  }
}
