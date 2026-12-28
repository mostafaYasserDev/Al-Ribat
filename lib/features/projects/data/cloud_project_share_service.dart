import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../domain/project_share_package.dart';
import 'project_share_codec.dart';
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
    this.isPublic = false,
    this.category = 'faithAndKnowledge',
    this.updatedAt,
  });

  final String shortCode;
  final ProjectSharePackage package;
  final int version;
  final int installCount;
  final String ownerUid;
  final bool isPublic;
  final String category;
  final DateTime? updatedAt;
}

class CommunityTemplatesPage {
  const CommunityTemplatesPage({
    required this.items,
    this.lastDocument,
    required this.hasMore,
  });

  final List<CloudSharedProject> items;
  final DocumentSnapshot<Map<String, dynamic>>? lastDocument;
  final bool hasMore;
}

class CloudProjectShareService {
  const CloudProjectShareService._();

  static const String _collection = 'shared_projects';
  static const String _reportsCollection = 'shared_projects_reports';
  static const Set<String> allowedCategories = {
    'faithAndKnowledge',
    'techAndWork',
    'lifeAndWellness',
  };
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
    bool isPublic = false,
    String category = 'faithAndKnowledge',
  }) async {
    final user = _currentUser;
    final col = _firestore.collection(_collection);
    final payload = package.toJsonString(pretty: false);
    final safeCategory =
        allowedCategories.contains(category) ? category : 'faithAndKnowledge';

    if (utf8.encode(payload).length > ProjectSharePackage.maxRawJsonBytes) {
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
            'isPublic': isPublic,
            'category': safeCategory,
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
            isPublic: isPublic,
            category: safeCategory,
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
        'isPublic': isPublic,
        'hidden': false,
        'category': safeCategory,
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
        isPublic: isPublic,
        category: safeCategory,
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
        isPublic: (data?['isPublic'] as bool?) ?? false,
        category: (data?['category'] as String?) ?? 'faithAndKnowledge',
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

  /// Fetches a paginated list of public Community Hub templates sorted by
  /// install count. Every payload passes strict [ProjectShareCodec] validation;
  /// any malformed doc is skipped safely.
  static Future<CommunityTemplatesPage> fetchCommunityTemplates({
    String? category,
    int limit = 20,
    DocumentSnapshot<Map<String, dynamic>>? startAfter,
  }) async {
    final safeLimit = limit.clamp(1, 30);
    Query<Map<String, dynamic>> query = _firestore
        .collection(_collection)
        .where('isPublic', isEqualTo: true)
        .where('hidden', isEqualTo: false);

    if (category != null && allowedCategories.contains(category)) {
      query = query.where('category', isEqualTo: category);
    }

    query = query.orderBy('installCount', descending: true).limit(safeLimit);
    if (startAfter != null) {
      query = query.startAfterDocument(startAfter);
    }

    try {
      final snap = await query.get();
      final items = <CloudSharedProject>[];
      for (final doc in snap.docs) {
        final data = doc.data();
        final payload = data['payload'];
        if (payload is! String) continue;
        try {
          final package = ProjectShareCodec.decodeFromJsonString(payload);
          final ts = data['updatedAt'];
          items.add(
            CloudSharedProject(
              shortCode: doc.id,
              package: package,
              version: (data['version'] as int?) ?? 1,
              installCount: (data['installCount'] as int?) ?? 0,
              ownerUid: (data['ownerUid'] as String?) ?? '',
              isPublic: true,
              category: (data['category'] as String?) ?? 'faithAndKnowledge',
              updatedAt: ts is Timestamp ? ts.toDate().toUtc() : null,
            ),
          );
        } catch (_) {
          // Skip invalid or tampered docs safely.
        }
      }
      return CommunityTemplatesPage(
        items: items,
        lastDocument: snap.docs.isNotEmpty ? snap.docs.last : null,
        hasMore: snap.docs.length >= safeLimit,
      );
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const CloudShareException(CloudShareErrorCode.permissionDenied);
      }
      throw const CloudShareException(CloudShareErrorCode.networkError);
    }
  }

  /// Toggles public listing in the Community Hub for an owner's project.
  static Future<void> setPublicListing(
    String shortCode, {
    required bool isPublic,
    required String category,
  }) async {
    final user = _currentUser;
    final code = shortCode.trim().toUpperCase();
    if (!ProjectShareCodec.isValidShortCode(code)) {
      throw const CloudShareException(CloudShareErrorCode.invalidCode);
    }
    final safeCategory =
        allowedCategories.contains(category) ? category : 'faithAndKnowledge';
    try {
      final docRef = _firestore.collection(_collection).doc(code);
      final snap = await docRef.get();
      if (!snap.exists) {
        throw const CloudShareException(CloudShareErrorCode.notFound);
      }
      if (snap.data()?['ownerUid'] != user.uid) {
        throw const CloudShareException(CloudShareErrorCode.permissionDenied);
      }
      await docRef.update({
        'isPublic': isPublic,
        'category': safeCategory,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } on CloudShareException {
      rethrow;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const CloudShareException(CloudShareErrorCode.permissionDenied);
      }
      throw const CloudShareException(CloudShareErrorCode.networkError);
    }
  }

  /// Submits a moderation report against a shared template.
  static Future<void> reportTemplate(
    String shortCode, {
    required String reason,
  }) async {
    final user = _currentUser;
    final code = shortCode.trim().toUpperCase();
    if (!ProjectShareCodec.isValidShortCode(code)) {
      throw const CloudShareException(CloudShareErrorCode.invalidCode);
    }
    final cleanReason =
        ProjectShareCodec.sanitizeSingleLine(reason, 300) ?? 'inappropriate';
    try {
      await _firestore.collection(_reportsCollection).add({
        'shortCode': code,
        'reporterUid': user.uid,
        'reason': cleanReason,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const CloudShareException(CloudShareErrorCode.permissionDenied);
      }
      throw const CloudShareException(CloudShareErrorCode.networkError);
    }
  }
}
