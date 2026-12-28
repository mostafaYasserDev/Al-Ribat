import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import '../domain/project_share_package.dart';

/// Security-hardened encoder, decoder, and sanitizer for shared projects.
class ProjectShareCodec {
  const ProjectShareCodec._();

  static final RegExp _hexColorRegex = RegExp(r'^#[0-9A-Fa-f]{6}$');
  static final RegExp _iconNameRegex = RegExp(r'^[a-z0-9_]{1,40}$');
  // ASCII control chars (except tab/newline handled separately) + Trojan-Source bidi overrides.
  static final RegExp _dangerousControlChars = RegExp(
    r'[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F\u202A-\u202E\u2066-\u2069]',
  );
  static final RegExp _whitespaceRun = RegExp(r'\s+');
  static final RegExp _unsafeFileNameChars = RegExp(r'[^\w\u0600-\u06FF\-]+');

  static final Map<String, ActivityRepetition> _repetitionByName = {
    for (final v in ActivityRepetition.values) v.name: v,
  };
  static final Map<String, ActivityType> _typeByName = {
    for (final v in ActivityType.values) v.name: v,
  };
  static final Map<String, PrayerPhase> _prayerByName = {
    for (final v in PrayerPhase.values) v.name: v,
  };

  // Non-backtracking regex matching strictly allowed base64url chars after prefix.
  static final RegExp _embeddedCodeRegex = RegExp(r'RIBAT-1:[A-Za-z0-9\-_]+');

  // Strict short code format: RBT-XXXXXX (excludes confusing 0/O/1/I chars).
  static final RegExp _shortCodeRegex =
      RegExp(r'\bRBT-[A-HJ-NP-Z2-9]{6}\b', caseSensitive: false);

  /// Extracts a cloud short code (`RBT-XXXXXX`) from raw pasted text or a
  /// Telegram/WhatsApp message. Returns normalized uppercase code or `null`.
  static String? extractShortCode(String rawInput) {
    final match = _shortCodeRegex.firstMatch(rawInput.trim());
    return match?.group(0)?.toUpperCase();
  }

  /// Returns `true` when [code] strictly matches `RBT-XXXXXX`.
  static bool isValidShortCode(String code) {
    final upper = code.trim().toUpperCase();
    return upper.length == 10 && _shortCodeRegex.stringMatch(upper) == upper;
  }

  /// Extracts a `RIBAT-1:...` share code from raw text, including formatted
  /// Telegram / WhatsApp messages wrapped in triple backticks.
  static String? extractCodeFromMessage(String rawInput) {
    final match = _embeddedCodeRegex.firstMatch(rawInput);
    return match?.group(0);
  }

  /// Formats a shareable message optimized for Telegram & WhatsApp using
  /// standalone triple-backtick code fences (tap-to-copy on Telegram,
  /// monospace block on WhatsApp).
  static String formatShareMessage({
    required ProjectSharePackage package,
    required String code,
    required String headerLine,
    required String statsLine,
    required String ctaLine,
    String? authorLine,
  }) {
    final buffer = StringBuffer()..writeln('📌 $headerLine');
    if (authorLine != null && authorLine.trim().isNotEmpty) {
      buffer.writeln('👤 $authorLine');
    }
    if (package.note != null && package.note!.trim().isNotEmpty) {
      buffer.writeln('📝 ${package.note!.trim()}');
    }
    buffer
      ..writeln('📦 $statsLine')
      ..writeln()
      ..writeln(ctaLine)
      ..writeln('```')
      ..writeln(code)
      ..write('```');
    return buffer.toString();
  }

  /// Encodes [package] into an ultra-compact `RIBAT-1:...` string ideal for
  /// crisp, low-density QR codes (omits optional meta and default values).
  static String encodeCompactForQr(ProjectSharePackage package) {
    final rawBytes = utf8.encode(package.toCompactQrJsonString());
    final compressed = gzip.encode(rawBytes);
    final b64 = base64UrlEncode(compressed).replaceAll('=', '');
    return '${ProjectSharePackage.codePrefix}$b64';
  }

  /// Encodes [package] into a compact `RIBAT-1:<base64url(gzip(json))>` string.
  static String encodeToCode(ProjectSharePackage package) {
    final rawBytes = utf8.encode(package.toJsonString(pretty: false));
    final compressed = gzip.encode(rawBytes);
    final b64 = base64UrlEncode(compressed).replaceAll('=', '');
    return '${ProjectSharePackage.codePrefix}$b64';
  }

  /// Decodes either a raw `.ribat.json` string, a `RIBAT-1:...` code, or a
  /// formatted Telegram/WhatsApp message containing an embedded code.
  static Future<ProjectSharePackage> decodeAny(String rawInput) async {
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      throw const ShareValidationException(ShareValidationErrorCode.emptyInput);
    }
    if (trimmed.startsWith(ProjectSharePackage.codePrefix)) {
      return decodeFromCode(trimmed);
    }
    if (trimmed.startsWith('{')) {
      return decodeFromJsonString(trimmed);
    }
    final embedded = extractCodeFromMessage(trimmed);
    if (embedded != null) {
      return decodeFromCode(embedded);
    }
    return decodeFromJsonString(trimmed);
  }

  /// Safely decodes a `RIBAT-1:...` string with strict anti-zip-bomb limits.
  static Future<ProjectSharePackage> decodeFromCode(String code) async {
    final trimmed = code.trim();
    if (trimmed.isEmpty) {
      throw const ShareValidationException(ShareValidationErrorCode.emptyInput);
    }
    if (trimmed.length > ProjectSharePackage.maxCompressedCodeChars) {
      throw const ShareValidationException(
        ShareValidationErrorCode.payloadTooLarge,
        'compressed code exceeds limit',
      );
    }
    if (!trimmed.startsWith(ProjectSharePackage.codePrefix)) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidPrefix,
      );
    }

    final payload = trimmed.substring(ProjectSharePackage.codePrefix.length);
    if (payload.isEmpty) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidEncoding,
      );
    }

    final padded = base64Url.normalize(payload);
    final List<int> compressedBytes;
    try {
      compressedBytes = base64Url.decode(padded);
    } catch (_) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidEncoding,
      );
    }

    // Stream-decompress with a hard byte cap to defeat zip-bomb attacks.
    final out = BytesBuilder(copy: false);
    try {
      await for (final chunk
          in gzip.decoder.bind(Stream<List<int>>.value(compressedBytes))) {
        if (out.length + chunk.length > ProjectSharePackage.maxRawJsonBytes) {
          throw const ShareValidationException(
            ShareValidationErrorCode.payloadTooLarge,
            'decompressed payload exceeds limit',
          );
        }
        out.add(chunk);
      }
    } on ShareValidationException {
      rethrow;
    } catch (_) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidEncoding,
      );
    }

    final String jsonString;
    try {
      jsonString = utf8.decode(out.takeBytes());
    } catch (_) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidEncoding,
      );
    }

    return decodeFromJsonString(jsonString);
  }

  /// Strictly validates, sanitizes, and parses a raw `.ribat.json` string.
  static ProjectSharePackage decodeFromJsonString(String rawJson) {
    final byteLen = utf8.encode(rawJson).length;
    if (byteLen == 0) {
      throw const ShareValidationException(ShareValidationErrorCode.emptyInput);
    }
    if (byteLen > ProjectSharePackage.maxRawJsonBytes) {
      throw const ShareValidationException(
        ShareValidationErrorCode.payloadTooLarge,
        'json exceeds 512KB',
      );
    }

    final dynamic decoded;
    try {
      decoded = jsonDecode(rawJson);
    } catch (_) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidFormat,
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidFormat,
      );
    }

    final version = decoded['schemaVersion'];
    if (version is! int ||
        version != ProjectSharePackage.currentSchemaVersion) {
      throw const ShareValidationException(
        ShareValidationErrorCode.unsupportedVersion,
      );
    }

    final projectRaw = decoded['project'];
    if (projectRaw is! Map<String, dynamic>) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidFormat,
        'missing project object',
      );
    }

    final projectName = sanitizeSingleLine(
      projectRaw['name'] is String ? projectRaw['name'] as String : null,
      ProjectSharePackage.maxNameLength,
    );
    if (projectName == null) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidField,
        'project.name',
      );
    }

    final projectDescription = sanitizeMultiLine(
      projectRaw['description'] is String
          ? projectRaw['description'] as String
          : null,
      ProjectSharePackage.maxDescriptionLength,
    );
    final iconName = sanitizeIconName(
      projectRaw['iconName'] is String
          ? projectRaw['iconName'] as String
          : null,
    );
    final colorHex = sanitizeColorHex(
      projectRaw['colorHex'] is String
          ? projectRaw['colorHex'] as String
          : null,
    );

    final groupsRaw = projectRaw['groups'];
    if (groupsRaw != null && groupsRaw is! List) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidField,
        'project.groups',
      );
    }
    final groupList = (groupsRaw as List?) ?? const [];
    if (groupList.length > ProjectSharePackage.maxGroups) {
      throw const ShareValidationException(
        ShareValidationErrorCode.tooManyGroups,
      );
    }

    final groups = <SharedGroupEntry>[];
    final seenGroups = <String>{};
    for (final g in groupList) {
      if (g is! Map<String, dynamic>) {
        throw const ShareValidationException(
          ShareValidationErrorCode.invalidField,
          'group entry',
        );
      }
      final name = sanitizeSingleLine(
        g['name'] is String ? g['name'] as String : null,
        ProjectSharePackage.maxNameLength,
      );
      if (name == null || !seenGroups.add(name)) continue;
      groups.add(
        SharedGroupEntry(
          name: name,
          description: sanitizeMultiLine(
            g['description'] is String ? g['description'] as String : null,
            ProjectSharePackage.maxDescriptionLength,
          ),
        ),
      );
    }

    final tasksRaw = decoded['tasks'];
    if (tasksRaw != null && tasksRaw is! List) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidField,
        'tasks',
      );
    }
    final taskList = (tasksRaw as List?) ?? const [];
    if (taskList.length > ProjectSharePackage.maxTasks) {
      throw const ShareValidationException(
        ShareValidationErrorCode.tooManyTasks,
      );
    }

    final tasks = <SharedTaskEntry>[];
    for (var i = 0; i < taskList.length; i++) {
      final t = taskList[i];
      if (t is! Map<String, dynamic>) {
        throw const ShareValidationException(
          ShareValidationErrorCode.invalidField,
          'task entry',
        );
      }
      final title = sanitizeSingleLine(
        t['title'] is String ? t['title'] as String : null,
        ProjectSharePackage.maxNameLength,
      );
      if (title == null) {
        throw const ShareValidationException(
          ShareValidationErrorCode.invalidField,
          'task.title',
        );
      }

      final groupName = sanitizeSingleLine(
        t['groupName'] is String ? t['groupName'] as String : null,
        ProjectSharePackage.maxNameLength,
      );

      final repStr =
          t['repetition'] is String ? t['repetition'] as String : null;
      final repetition = _repetitionByName[repStr] ?? ActivityRepetition.daily;

      final typeStr = t['type'] is String ? t['type'] as String : null;
      final type = _typeByName[typeStr] ?? ActivityType.independent;

      final prayerStr =
          t['linkedPrayer'] is String ? t['linkedPrayer'] as String : null;
      final linkedPrayer =
          type == ActivityType.independent ? null : _prayerByName[prayerStr];

      final rawDays = t['repeatDays'];
      final repeatDays = rawDays is List
          ? sanitizeRepeatDays(
              rawDays.whereType<int>().toList(),
              repetition,
            )
          : const <int>[];

      final rawMeasurable =
          t['isMeasurable'] is bool && t['isMeasurable'] as bool;
      final rawGoal = t['targetGoal'];
      double? targetGoal;
      if (rawMeasurable && rawGoal is num) {
        final d = rawGoal.toDouble();
        if (d.isFinite && d > 0 && d <= ProjectSharePackage.maxTargetGoal) {
          targetGoal = d;
        }
      }
      final isMeasurable = rawMeasurable && targetGoal != null;
      final goalUnit = isMeasurable
          ? sanitizeSingleLine(
              t['goalUnit'] is String ? t['goalUnit'] as String : null,
              ProjectSharePackage.maxGoalUnitLength,
            )
          : null;

      final rawOrder = t['orderIndex'];
      final orderIndex = rawOrder is int ? rawOrder.clamp(0, 10000) : i;

      tasks.add(
        SharedTaskEntry(
          title: title,
          description: sanitizeMultiLine(
            t['description'] is String ? t['description'] as String : null,
            ProjectSharePackage.maxDescriptionLength,
          ),
          groupName: groupName,
          repetition: repetition,
          repeatDays: repeatDays,
          type: linkedPrayer == null ? ActivityType.independent : type,
          linkedPrayer: linkedPrayer,
          isMeasurable: isMeasurable,
          targetGoal: targetGoal,
          goalUnit: goalUnit,
          orderIndex: orderIndex,
          colorHex: sanitizeColorHex(
            t['colorHex'] is String ? t['colorHex'] as String : null,
          ),
          iconName: sanitizeIconName(
            t['iconName'] is String ? t['iconName'] as String : null,
          ),
        ),
      );
    }

    final exportedAtRaw = decoded['exportedAt'];
    final exportedAt = exportedAtRaw is String
        ? (DateTime.tryParse(exportedAtRaw)?.toUtc() ?? DateTime.now().toUtc())
        : DateTime.now().toUtc();

    final authorName = sanitizeSingleLine(
      decoded['author'] is String ? decoded['author'] as String : null,
      ProjectSharePackage.maxAuthorLength,
    );
    final note = sanitizeMultiLine(
      decoded['note'] is String ? decoded['note'] as String : null,
      ProjectSharePackage.maxNoteLength,
    );

    final package = ProjectSharePackage(
      schemaVersion: version,
      exportedAt: exportedAt,
      authorName: authorName,
      note: note,
      projectName: projectName,
      projectDescription: projectDescription,
      iconName: iconName,
      colorHex: colorHex,
      groups: groups,
      tasks: tasks,
    );

    // Optional integrity check when checksum is provided (catches accidental truncation/tampering).
    final checksumRaw = decoded['checksum'];
    if (checksumRaw is String && checksumRaw.isNotEmpty) {
      if (checksumRaw != package.computeChecksum()) {
        throw const ShareValidationException(
          ShareValidationErrorCode.corruptedChecksum,
        );
      }
    }

    return package;
  }

  static String _safeTruncate(String s, int maxLength) =>
      ProjectShareSanitizer.safeTruncate(s, maxLength);

  static String? sanitizeSingleLine(String? input, int maxLength) {
    if (input == null) return null;
    final cleaned = input
        .replaceAll(_dangerousControlChars, '')
        .replaceAll('\r', ' ')
        .replaceAll('\n', ' ')
        .replaceAll('\t', ' ')
        .replaceAll(_whitespaceRun, ' ')
        .trim();
    if (cleaned.isEmpty) return null;
    return _safeTruncate(cleaned, maxLength);
  }

  static String? sanitizeMultiLine(String? input, int maxLength) {
    if (input == null) return null;
    final cleaned = input
        .replaceAll(_dangerousControlChars, '')
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .trim();
    if (cleaned.isEmpty) return null;
    return _safeTruncate(cleaned, maxLength);
  }

  static String? sanitizeColorHex(String? hex) {
    if (hex == null) return null;
    final clean = hex.trim();
    if (!_hexColorRegex.hasMatch(clean)) return null;
    return clean.toUpperCase();
  }

  static String? sanitizeIconName(String? name) {
    if (name == null) return null;
    final clean = name.trim();
    if (!_iconNameRegex.hasMatch(clean)) return null;
    return clean;
  }

  static List<int> sanitizeRepeatDays(
    List<int> days,
    ActivityRepetition repetition,
  ) {
    if (repetition == ActivityRepetition.weekly) {
      final set = days.where((d) => d >= 1 && d <= 7).toSet();
      final list = set.toList()..sort();
      return list;
    }
    if (repetition == ActivityRepetition.monthly) {
      final set = days.where((d) => d >= 1 && d <= 31).toSet();
      final list = set.toList()..sort();
      return list;
    }
    return const [];
  }

  /// Prevents path traversal when creating a temporary `.ribat.json` filename.
  static String sanitizeFileName(String projectName) {
    final base = projectName
        .replaceAll('..', '')
        .replaceAll('/', '')
        .replaceAll('\\', '')
        .replaceAll(_unsafeFileNameChars, '_')
        .replaceAll(RegExp(r'_+'), '_')
        .trim();
    final clipped = _safeTruncate(base, 40);
    final safe = clipped.isEmpty ? 'project' : clipped;
    return '$safe.${ProjectSharePackage.fileExtension}';
  }

  /// Computes a non-conflicting project name like `My Project (2)`.
  static String computeUniqueProjectName(
    String desiredName,
    Set<String> existingNames,
  ) {
    final clean = desiredName.trim();
    final lowerExisting =
        existingNames.map((e) => e.trim().toLowerCase()).toSet();
    if (!lowerExisting.contains(clean.toLowerCase())) {
      return clean;
    }
    var counter = 2;
    while (lowerExisting.contains('$clean ($counter)'.toLowerCase())) {
      counter++;
    }
    return '$clean ($counter)';
  }
}
