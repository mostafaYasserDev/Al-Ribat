import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/settings/domain/support_links.dart';
import '../domain/project_share_package.dart';
import 'project_share_codec.dart';
import 'project_metadata_service.dart';

class ProjectShareInstallResult {
  const ProjectShareInstallResult({
    required this.projectName,
    required this.createdNewProject,
    required this.addedTaskIds,
    required this.addedGroupNames,
    required this.skippedDuplicates,
  });

  final String projectName;
  final bool createdNewProject;
  final List<String> addedTaskIds;
  final List<String> addedGroupNames;
  final int skippedDuplicates;
}

class ProjectShareService {
  const ProjectShareService._();

  static final Random _secureRandom = Random.secure();

  /// Generates a collision-resistant local ID for imported activities.
  static String _generateActivityId() {
    final ts = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final rand = List<String>.generate(
      8,
      (_) => _secureRandom.nextInt(16).toRadixString(16),
    ).join();
    return 'shared_${ts}_$rand';
  }

  /// Formats a [DateTime] as calendar date string `yyyy-MM-dd`.
  static String formatDateKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Captures the widget under [boundaryKey] as a crisp PNG QR card and opens
  /// the OS share sheet so users can send it on Telegram/WhatsApp or print it.
  static Future<void> shareQrCardAsImage({
    required GlobalKey boundaryKey,
    required String projectName,
  }) async {
    final renderObject = boundaryKey.currentContext?.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidFormat,
      );
    }

    final ui.Image image = await renderObject.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (byteData == null) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidEncoding,
      );
    }

    final dir = await getTemporaryDirectory();
    final safeBase = ProjectShareCodec.sanitizeFileName(projectName)
        .replaceAll('.${ProjectSharePackage.fileExtension}', '');
    final file = File('${dir.path}/${safeBase}_qr.png');
    await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);

    final inviteText = ActiveL10n.current.projectShareInviteMessage(
      projectName,
      SupportLinks.playStoreUrlWithSource('ribat_template'),
    );
    await Share.shareXFiles(
      [XFile(file.path, mimeType: 'image/png')],
      subject: projectName,
      text: inviteText,
    );
  }

  /// Writes [package] to a sanitized temporary `.ribat.json` file and opens
  /// the OS share sheet.
  static Future<void> shareAsFile(ProjectSharePackage package) async {
    final dir = await getTemporaryDirectory();
    final safeName = ProjectShareCodec.sanitizeFileName(package.projectName);
    final file = File('${dir.path}/$safeName');
    await file.writeAsString(package.toJsonString(pretty: true), flush: true);

    final inviteText = ActiveL10n.current.projectShareInviteMessage(
      package.projectName,
      SupportLinks.playStoreUrlWithSource('ribat_template'),
    );
    await Share.shareXFiles(
      [XFile(file.path, mimeType: ProjectSharePackage.mimeType)],
      subject: package.projectName,
      text: inviteText,
    );
  }

  /// Opens a file picker restricted to `.ribat` files, enforces the 512 KB cap
  /// BEFORE reading the entire file into memory, and validates strictly.
  ///
  /// Returns `null` if the user canceled the picker.
  static Future<ProjectSharePackage?> pickAndDecodeFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const [ProjectSharePackage.fileExtension],
      withData: false,
    );
    if (result == null || result.files.isEmpty) return null;

    final picked = result.files.first;
    final path = picked.path;
    if (path == null || path.isEmpty) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidFormat,
      );
    }

    final file = File(path);
    final stat = await file.stat();
    if (stat.size <= 0) {
      throw const ShareValidationException(
        ShareValidationErrorCode.emptyInput,
      );
    }
    if (stat.size > ProjectSharePackage.maxRawJsonBytes) {
      throw const ShareValidationException(
        ShareValidationErrorCode.payloadTooLarge,
      );
    }

    final bytes = await file.readAsBytes();
    if (bytes.length > ProjectSharePackage.maxRawJsonBytes) {
      throw const ShareValidationException(
        ShareValidationErrorCode.payloadTooLarge,
      );
    }

    final String raw;
    try {
      raw = utf8.decode(bytes);
    } catch (_) {
      throw const ShareValidationException(
        ShareValidationErrorCode.invalidEncoding,
      );
    }

    return ProjectShareCodec.decodeAny(raw);
  }

  /// Installs a validated [ProjectSharePackage] into local Hive storage.
  ///
  /// Supports:
  /// - [ShareImportConflictMode.createCopy]: always creates a new project
  ///   (auto-suffixing `(2)`, `(3)` if a project with the same name exists).
  /// - [ShareImportConflictMode.mergeIntoExisting]: merges only non-duplicate
  ///   groups & tasks into the existing project of [targetProjectName].
  static Future<ProjectShareInstallResult> installPackage({
    required WidgetRef ref,
    required ProjectSharePackage package,
    required String targetProjectName,
    required Set<int> selectedTaskIndices,
    required ShareImportConflictMode conflictMode,
    DateTime? installDate,
  }) async {
    final now = DateTime.now();
    final effectiveDate = installDate ?? now;
    final installDateStr = formatDateKey(effectiveDate);

    final existingNames = ProjectGroupsService.getAllProjectNames().toSet();
    final existingActivities = await ref.read(activitiesProvider.future);
    for (final act in existingActivities) {
      final p = act.projectName?.trim();
      if (p != null && p.isNotEmpty) existingNames.add(p);
    }

    final trimmedDesired = ProjectShareCodec.sanitizeSingleLine(
          targetProjectName,
          ProjectSharePackage.maxNameLength,
        ) ??
        package.projectName;

    final nameExists = existingNames
        .any((n) => n.trim().toLowerCase() == trimmedDesired.toLowerCase());

    final bool merge =
        nameExists && conflictMode == ShareImportConflictMode.mergeIntoExisting;

    final String finalProjectName;
    if (merge) {
      finalProjectName = existingNames.firstWhere(
        (n) => n.trim().toLowerCase() == trimmedDesired.toLowerCase(),
      );
    } else if (nameExists) {
      finalProjectName = ProjectShareCodec.computeUniqueProjectName(
          trimmedDesired, existingNames);
    } else {
      finalProjectName = trimmedDesired;
    }

    if (!merge) {
      await ProjectGroupsService.saveProjectInfo(
        finalProjectName,
        description: package.projectDescription,
        iconName: package.iconName,
        colorHex: package.colorHex,
      );
    }

    // Build existing group & task dedup sets for merge mode.
    final existingGroups = merge
        ? ProjectGroupsService.getGroups(finalProjectName)
            .map((g) => g.name.trim())
            .toSet()
        : <String>{};

    final existingTaskKeys = merge
        ? existingActivities
            .where((a) => (a.projectName ?? '').trim() == finalProjectName)
            .map(
              (a) =>
                  '${(a.groupName ?? '').trim().toLowerCase()}::${a.title.trim().toLowerCase()}',
            )
            .toSet()
        : <String>{};

    final addedGroupNames = <String>[];
    final selectedGroups = <String>{};
    for (var i = 0; i < package.tasks.length; i++) {
      if (!selectedTaskIndices.contains(i)) continue;
      final g = package.tasks[i].groupName;
      if (g != null && g.isNotEmpty) selectedGroups.add(g);
    }

    for (final g in package.groups) {
      // Save groups that are either used by selected tasks or when creating a new project.
      if (merge && !selectedGroups.contains(g.name)) continue;
      if (existingGroups.add(g.name)) {
        await ProjectGroupsService.saveGroup(
          finalProjectName,
          g.name,
          g.description,
        );
        addedGroupNames.add(g.name);
      }
    }
    for (final gName in selectedGroups) {
      if (existingGroups.add(gName)) {
        await ProjectGroupsService.saveGroup(finalProjectName, gName, null);
        addedGroupNames.add(gName);
      }
    }

    final notifier = ref.read(activitiesProvider.notifier);
    final addedTaskIds = <String>[];
    final itemsToAdd = <ActivityItem>[];
    var skippedDuplicates = 0;

    for (var i = 0; i < package.tasks.length; i++) {
      if (!selectedTaskIndices.contains(i)) continue;
      final entry = package.tasks[i];
      if (merge && !existingTaskKeys.add(entry.dedupKey)) {
        skippedDuplicates++;
        continue;
      }

      final id = _generateActivityId();
      itemsToAdd.add(
        entry.toActivityItem(
          id: id,
          projectName: finalProjectName,
          now: now,
          installDateStr: installDateStr,
        ),
      );
      addedTaskIds.add(id);
    }

    if (itemsToAdd.isNotEmpty) {
      await notifier.addMultipleActivities(itemsToAdd);
    }

    ref.read(projectsMetadataRevisionProvider.notifier).state++;

    return ProjectShareInstallResult(
      projectName: finalProjectName,
      createdNewProject: !merge,
      addedTaskIds: addedTaskIds,
      addedGroupNames: addedGroupNames,
      skippedDuplicates: skippedDuplicates,
    );
  }

  /// Reverts a previous [installPackage] operation (used by the Undo snackbar).
  static Future<void> rollbackInstall({
    required WidgetRef ref,
    required ProjectShareInstallResult result,
  }) async {
    final notifier = ref.read(activitiesProvider.notifier);
    if (result.addedTaskIds.isNotEmpty) {
      await notifier.deleteMultipleActivities(result.addedTaskIds);
    }
    if (result.createdNewProject) {
      await ProjectGroupsService.deleteProjectMeta(result.projectName);
    } else {
      for (final g in result.addedGroupNames) {
        await ProjectGroupsService.deleteGroup(result.projectName, g);
      }
    }
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
  }
}
