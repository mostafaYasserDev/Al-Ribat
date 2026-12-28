import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'project_models.dart';

enum ShareImportConflictMode {
  createCopy,
  mergeIntoExisting,
}

enum ShareValidationErrorCode {
  emptyInput,
  payloadTooLarge,
  invalidPrefix,
  invalidEncoding,
  corruptedChecksum,
  invalidFormat,
  unsupportedVersion,
  tooManyGroups,
  tooManyTasks,
  invalidField,
}

class ShareValidationException implements Exception {
  const ShareValidationException(this.code, [this.detail]);

  final ShareValidationErrorCode code;
  final String? detail;

  @override
  String toString() =>
      'ShareValidationException(${code.name}${detail != null ? ': $detail' : ''})';
}

class SharedGroupEntry {
  const SharedGroupEntry({
    required this.name,
    this.description,
  });

  final String name;
  final String? description;

  Map<String, dynamic> toJson() => {
        'name': name,
        if (description != null && description!.isNotEmpty)
          'description': description,
      };
}

class SharedTaskEntry {
  const SharedTaskEntry({
    required this.title,
    this.description,
    this.groupName,
    this.repetition = ActivityRepetition.daily,
    this.repeatDays = const [],
    this.type = ActivityType.independent,
    this.linkedPrayer,
    this.isMeasurable = false,
    this.targetGoal,
    this.goalUnit,
    this.orderIndex = 0,
    this.colorHex,
    this.iconName,
  });

  final String title;
  final String? description;
  final String? groupName;
  final ActivityRepetition repetition;
  final List<int> repeatDays;
  final ActivityType type;
  final PrayerPhase? linkedPrayer;
  final bool isMeasurable;
  final double? targetGoal;
  final String? goalUnit;
  final int orderIndex;
  final String? colorHex;
  final String? iconName;

  /// Canonical key used for deduplication when merging into an existing project.
  String get dedupKey =>
      '${(groupName ?? '').trim().toLowerCase()}::${title.trim().toLowerCase()}';

  Map<String, dynamic> toJson() => {
        'title': title,
        if (description != null && description!.isNotEmpty)
          'description': description,
        if (groupName != null && groupName!.isNotEmpty) 'groupName': groupName,
        'repetition': repetition.name,
        if (repeatDays.isNotEmpty) 'repeatDays': repeatDays,
        'type': type.name,
        if (linkedPrayer != null) 'linkedPrayer': linkedPrayer!.name,
        if (isMeasurable) 'isMeasurable': true,
        if (isMeasurable && targetGoal != null) 'targetGoal': targetGoal,
        if (isMeasurable && goalUnit != null && goalUnit!.isNotEmpty)
          'goalUnit': goalUnit,
        'orderIndex': orderIndex,
        if (colorHex != null) 'colorHex': colorHex,
        if (iconName != null) 'iconName': iconName,
      };

  /// Converts this shared template task into a fresh [ActivityItem] for the
  /// recipient with NO personal history, NO notifications, and (for `once`
  /// tasks) the target date set to [installDateStr] (`yyyy-MM-dd`).
  ActivityItem toActivityItem({
    required String id,
    required String projectName,
    required DateTime now,
    required String installDateStr,
  }) {
    return ActivityItem(
      id: id,
      title: title,
      description: description,
      projectName: projectName,
      groupName: groupName,
      repetition: repetition,
      repeatDays: repeatDays,
      targetDate: repetition == ActivityRepetition.once ? installDateStr : null,
      endDate: null,
      type: type,
      linkedPrayer: linkedPrayer,
      notificationsEnabled: false,
      reminderHour: null,
      reminderMinute: null,
      isMeasurable: isMeasurable,
      targetGoal: isMeasurable ? targetGoal : null,
      goalUnit: isMeasurable ? goalUnit : null,
      createdAt: now,
      history: const [],
      historyDates: const {},
      skippedDates: const {},
      orderIndex: orderIndex,
      colorHex: colorHex,
      iconName: iconName,
    );
  }
}

class ProjectSharePackage {
  const ProjectSharePackage({
    this.schemaVersion = currentSchemaVersion,
    required this.exportedAt,
    this.authorName,
    this.note,
    required this.projectName,
    this.projectDescription,
    this.iconName,
    this.colorHex,
    this.groups = const [],
    this.tasks = const [],
  });

  static const int currentSchemaVersion = 1;
  static const String codePrefix = 'RIBAT-1:';
  static const String fileExtension = 'ribat';
  static const String mimeType = 'application/vnd.alribat.project';

  // Defense-in-depth security caps
  static const int maxRawJsonBytes = 512 * 1024; // 512 KB
  static const int maxCompressedCodeChars = 64 * 1024; // 64 KB
  static const int maxQrPayloadChars =
      950; // Crisp, scannable Telegram-style QR
  static const int maxGroups = 50;
  static const int maxTasks = 200;
  static const int maxNameLength = 100;
  static const int maxDescriptionLength = 1000;
  static const int maxAuthorLength = 60;
  static const int maxNoteLength = 300;
  static const int maxGoalUnitLength = 30;
  static const double maxTargetGoal = 1000000.0;

  final int schemaVersion;
  final DateTime exportedAt;
  final String? authorName;
  final String? note;
  final String projectName;
  final String? projectDescription;
  final String? iconName;
  final String? colorHex;
  final List<SharedGroupEntry> groups;
  final List<SharedTaskEntry> tasks;

  /// Builds a privacy-stripped [ProjectSharePackage] from an existing project.
  ///
  /// Personal data (`id`, `history`, `historyDates`, `skippedDates`,
  /// `notificationsEnabled`, `reminderHour`, `reminderMinute`, `targetDate`,
  /// `endDate`) is intentionally never included.
  factory ProjectSharePackage.fromProject({
    required String projectName,
    ProjectDetailsInfo? projectInfo,
    required List<ProjectGroupInfo> groups,
    required List<ActivityItem> tasks,
    Set<String>? includedGroups,
    bool includeGeneralTasks = true,
    String? authorName,
    String? note,
    DateTime? exportedAt,
  }) {
    final cleanProjectName =
        ProjectShareSanitizer.sanitizeSingleLine(projectName, maxNameLength) ??
            'Project';

    final filteredGroups = groups.where((g) {
      if (includedGroups == null) return true;
      return includedGroups.contains(g.name);
    }).toList();

    final sharedGroups = <SharedGroupEntry>[];
    final seenGroupNames = <String>{};
    for (final g in filteredGroups.take(maxGroups)) {
      final name =
          ProjectShareSanitizer.sanitizeSingleLine(g.name, maxNameLength);
      if (name == null || !seenGroupNames.add(name)) continue;
      sharedGroups.add(
        SharedGroupEntry(
          name: name,
          description: ProjectShareSanitizer.sanitizeMultiLine(
            g.description,
            maxDescriptionLength,
          ),
        ),
      );
    }

    final sharedTasks = <SharedTaskEntry>[];
    for (final t in tasks) {
      if (sharedTasks.length >= maxTasks) break;
      final rawGroup = t.groupName?.trim();
      final isGeneral = rawGroup == null || rawGroup.isEmpty;
      if (isGeneral && !includeGeneralTasks) continue;
      if (!isGeneral &&
          includedGroups != null &&
          !includedGroups.contains(rawGroup)) {
        continue;
      }

      final cleanTitle =
          ProjectShareSanitizer.sanitizeSingleLine(t.title, maxNameLength);
      if (cleanTitle == null) continue;

      final cleanGroup = isGeneral
          ? null
          : ProjectShareSanitizer.sanitizeSingleLine(rawGroup, maxNameLength);

      if (cleanGroup != null && seenGroupNames.add(cleanGroup)) {
        if (sharedGroups.length < maxGroups) {
          sharedGroups.add(SharedGroupEntry(name: cleanGroup));
        }
      }

      final validGoal = t.isMeasurable &&
              t.targetGoal != null &&
              t.targetGoal!.isFinite &&
              t.targetGoal! > 0 &&
              t.targetGoal! <= maxTargetGoal
          ? t.targetGoal
          : null;

      sharedTasks.add(
        SharedTaskEntry(
          title: cleanTitle,
          description: ProjectShareSanitizer.sanitizeMultiLine(
            t.description,
            maxDescriptionLength,
          ),
          groupName: cleanGroup,
          repetition: t.repetition,
          repeatDays: ProjectShareSanitizer.sanitizeRepeatDays(
            t.repeatDays,
            t.repetition,
          ),
          type: t.linkedPrayer == null ? ActivityType.independent : t.type,
          linkedPrayer: t.linkedPrayer,
          isMeasurable: t.isMeasurable && validGoal != null,
          targetGoal: validGoal,
          goalUnit: t.isMeasurable
              ? ProjectShareSanitizer.sanitizeSingleLine(
                  t.goalUnit,
                  maxGoalUnitLength,
                )
              : null,
          orderIndex: t.orderIndex.clamp(0, 10000),
          colorHex: ProjectShareSanitizer.sanitizeColorHex(t.colorHex),
          iconName: ProjectShareSanitizer.sanitizeIconName(t.iconName),
        ),
      );
    }

    return ProjectSharePackage(
      schemaVersion: currentSchemaVersion,
      exportedAt: (exportedAt ?? DateTime.now()).toUtc(),
      authorName:
          ProjectShareSanitizer.sanitizeSingleLine(authorName, maxAuthorLength),
      note: ProjectShareSanitizer.sanitizeMultiLine(note, maxNoteLength),
      projectName: cleanProjectName,
      projectDescription: ProjectShareSanitizer.sanitizeMultiLine(
        projectInfo?.description,
        maxDescriptionLength,
      ),
      iconName: ProjectShareSanitizer.sanitizeIconName(projectInfo?.iconName),
      colorHex: ProjectShareSanitizer.sanitizeColorHex(projectInfo?.colorHex),
      groups: sharedGroups,
      tasks: sharedTasks,
    );
  }

  Map<String, dynamic> _contentMap() => {
        'schemaVersion': schemaVersion,
        'project': {
          'name': projectName,
          if (projectDescription != null && projectDescription!.isNotEmpty)
            'description': projectDescription,
          if (iconName != null) 'iconName': iconName,
          if (colorHex != null) 'colorHex': colorHex,
          'groups': groups.map((g) => g.toJson()).toList(),
        },
        'tasks': tasks.map((t) => t.toJson()).toList(),
      };

  String computeChecksum() {
    final canonical = jsonEncode(_contentMap());
    return sha256.convert(utf8.encode(canonical)).toString();
  }

  /// Ultra-compact JSON representation specifically for QR codes: omits
  /// `author`, `note`, `exportedAt`, `checksum`, and default task fields
  /// (`repetition == daily`, `type == independent`, `orderIndex == i`).
  /// Remains 100% compatible with [ProjectShareCodec.decodeFromJsonString].
  String toCompactQrJsonString() {
    final compactTasks = <Map<String, dynamic>>[];
    for (var i = 0; i < tasks.length; i++) {
      final t = tasks[i];
      compactTasks.add({
        'title': t.title,
        if (t.description != null && t.description!.isNotEmpty)
          'description': t.description,
        if (t.groupName != null && t.groupName!.isNotEmpty)
          'groupName': t.groupName,
        if (t.repetition != ActivityRepetition.daily)
          'repetition': t.repetition.name,
        if (t.repeatDays.isNotEmpty) 'repeatDays': t.repeatDays,
        if (t.type != ActivityType.independent) 'type': t.type.name,
        if (t.linkedPrayer != null) 'linkedPrayer': t.linkedPrayer!.name,
        if (t.isMeasurable) 'isMeasurable': true,
        if (t.isMeasurable && t.targetGoal != null) 'targetGoal': t.targetGoal,
        if (t.isMeasurable && t.goalUnit != null && t.goalUnit!.isNotEmpty)
          'goalUnit': t.goalUnit,
        if (t.orderIndex != i) 'orderIndex': t.orderIndex,
        if (t.colorHex != null) 'colorHex': t.colorHex,
        if (t.iconName != null) 'iconName': t.iconName,
      });
    }

    return jsonEncode({
      'schemaVersion': schemaVersion,
      'project': {
        'name': projectName,
        if (projectDescription != null && projectDescription!.isNotEmpty)
          'description': projectDescription,
        if (iconName != null) 'iconName': iconName,
        if (colorHex != null) 'colorHex': colorHex,
        'groups': groups.map((g) => g.toJson()).toList(),
      },
      'tasks': compactTasks,
    });
  }

  /// Returns a compact copy omitting optional `authorName` and `note` so QR
  /// codes stay small, clean, and easy to scan even with long notes.
  ProjectSharePackage withoutPersonalMeta() => ProjectSharePackage(
        schemaVersion: schemaVersion,
        exportedAt: DateTime.utc(
          exportedAt.year,
          exportedAt.month,
          exportedAt.day,
        ),
        projectName: projectName,
        projectDescription: projectDescription,
        iconName: iconName,
        colorHex: colorHex,
        groups: groups,
        tasks: tasks,
      );

  Map<String, dynamic> toJson() => {
        'schemaVersion': schemaVersion,
        'exportedAt': exportedAt.toUtc().toIso8601String(),
        if (authorName != null && authorName!.isNotEmpty) 'author': authorName,
        if (note != null && note!.isNotEmpty) 'note': note,
        'project': {
          'name': projectName,
          if (projectDescription != null && projectDescription!.isNotEmpty)
            'description': projectDescription,
          if (iconName != null) 'iconName': iconName,
          if (colorHex != null) 'colorHex': colorHex,
          'groups': groups.map((g) => g.toJson()).toList(),
        },
        'tasks': tasks.map((t) => t.toJson()).toList(),
        'checksum': computeChecksum(),
      };

  String toJsonString({bool pretty = true}) => pretty
      ? const JsonEncoder.withIndent('  ').convert(toJson())
      : jsonEncode(toJson());
}

/// Pure-Dart input sanitizers for shared project domain models.
abstract final class ProjectShareSanitizer {
  static final RegExp _hexColorRegex = RegExp(r'^#[0-9A-Fa-f]{6}$');
  static final RegExp _iconNameRegex = RegExp(r'^[a-z0-9_]{1,40}$');
  // ASCII control chars (except tab/newline handled separately) + Trojan-Source bidi overrides.
  static final RegExp _dangerousControlChars = RegExp(
    r'[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F\u202A-\u202E\u2066-\u2069]',
  );
  static final RegExp _whitespaceRun = RegExp(r'\s+');

  /// Truncates [s] to at most [maxLength] UTF-16 code units without splitting
  /// a surrogate pair (e.g., emoji).
  static String safeTruncate(String s, int maxLength) {
    if (s.length <= maxLength) return s;
    var end = maxLength;
    final lastUnit = s.codeUnitAt(end - 1);
    if (lastUnit >= 0xD800 && lastUnit <= 0xDBFF) {
      end--;
    }
    return s.substring(0, end);
  }

  static String? sanitizeSingleLine(String? input, int maxLength) {
    if (input == null) return null;
    final cleaned = input
        .replaceAll(_dangerousControlChars, '')
        .replaceAll(RegExp(r'[\r\n\t]+'), ' ')
        .replaceAll(_whitespaceRun, ' ')
        .trim();
    if (cleaned.isEmpty) return null;
    return safeTruncate(cleaned, maxLength).trim();
  }

  static String? sanitizeMultiLine(String? input, int maxLength) {
    if (input == null) return null;
    final cleaned = input
        .replaceAll(_dangerousControlChars, '')
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .trim();
    if (cleaned.isEmpty) return null;
    return safeTruncate(cleaned, maxLength).trim();
  }

  static String? sanitizeColorHex(String? hex) {
    if (hex == null) return null;
    final trimmed = hex.trim();
    return _hexColorRegex.hasMatch(trimmed) ? trimmed.toUpperCase() : null;
  }

  static String? sanitizeIconName(String? name) {
    if (name == null) return null;
    final trimmed = name.trim();
    return _iconNameRegex.hasMatch(trimmed) ? trimmed : null;
  }

  static List<int> sanitizeRepeatDays(
    List<int> days,
    ActivityRepetition repetition,
  ) {
    if (repetition == ActivityRepetition.weekly) {
      final set = <int>{};
      for (final d in days) {
        if (d >= 1 && d <= 7) set.add(d);
      }
      final list = set.toList()..sort();
      return list;
    }
    if (repetition == ActivityRepetition.monthly) {
      final set = <int>{};
      for (final d in days) {
        if (d >= 1 && d <= 31) set.add(d);
      }
      final list = set.toList()..sort();
      return list;
    }
    return const [];
  }
}
