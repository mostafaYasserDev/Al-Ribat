import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

import '../domain/project_models.dart';

class ProjectShareMeta {
  const ProjectShareMeta({
    required this.shortCode,
    required this.isOwner,
    required this.version,
  });

  final String shortCode;
  final bool isOwner;
  final int version;

  Map<String, dynamic> toJson() => {
        'shortCode': shortCode,
        'isOwner': isOwner,
        'version': version,
      };

  factory ProjectShareMeta.fromJson(Map<String, dynamic> json) =>
      ProjectShareMeta(
        shortCode: json['shortCode'] as String,
        isOwner: json['isOwner'] as bool? ?? false,
        version: json['version'] as int? ?? 1,
      );
}

class ProjectGroupsService {
  static const _prefix = 'proj_groups_meta_';
  static const _infoPrefix = 'proj_info_';
  static const _shareMetaPrefix = 'proj_share_meta_';

  static Box<String>? _getBox() {
    return Hive.isBoxOpen('meta_box') ? Hive.box<String>('meta_box') : null;
  }

  static List<ProjectGroupInfo> getGroups(String projectName) {
    final box = _getBox();
    if (box == null) return [];
    final raw = box.get('$_prefix$projectName');
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => ProjectGroupInfo.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> saveGroup(
    String projectName,
    String groupName,
    String? description,
  ) async {
    final box = _getBox();
    if (box == null) return;
    final cleanProject = projectName.trim();
    final cleanGroup = groupName.trim();
    if (cleanProject.isEmpty || cleanGroup.isEmpty) return;
    final current = getGroups(cleanProject);
    final idx = current.indexWhere((g) => g.name.trim() == cleanGroup);
    final updated = List<ProjectGroupInfo>.from(current);
    if (idx >= 0) {
      updated[idx] =
          ProjectGroupInfo(name: cleanGroup, description: description);
    } else {
      updated.add(ProjectGroupInfo(name: cleanGroup, description: description));
    }
    await box.put(
      '$_prefix$cleanProject',
      jsonEncode(updated.map((e) => e.toJson()).toList()),
    );
  }

  static Future<void> saveGroupsOrder(
    String projectName,
    List<String> orderedGroupNames,
  ) async {
    final box = _getBox();
    if (box == null) return;
    final current = getGroups(projectName);
    final byName = {for (final g in current) g.name: g};
    final reordered = <ProjectGroupInfo>[
      for (final name in orderedGroupNames)
        byName[name] ?? ProjectGroupInfo(name: name),
    ];
    for (final g in current) {
      if (!orderedGroupNames.contains(g.name)) {
        reordered.add(g);
      }
    }
    await box.put(
      '$_prefix$projectName',
      jsonEncode(reordered.map((e) => e.toJson()).toList()),
    );
  }

  static ProjectDetailsInfo? getProjectInfo(String projectName) {
    final box = _getBox();
    if (box == null) return null;
    final raw = box.get('$_infoPrefix$projectName');
    if (raw == null) return null;
    try {
      return ProjectDetailsInfo.fromJson(
          jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveProjectInfo(
    String projectName, {
    String? description,
    String? iconName,
    String? colorHex,
  }) async {
    final box = _getBox();
    if (box == null) return;
    final info = ProjectDetailsInfo(
      description: description,
      iconName: iconName,
      colorHex: colorHex,
    );
    await box.put('$_infoPrefix$projectName', jsonEncode(info.toJson()));
    if (box.get('$_prefix$projectName') == null) {
      await box.put('$_prefix$projectName', jsonEncode([]));
    }
  }

  static List<String> getAllProjectNames() {
    final box = _getBox();
    if (box == null) return [];
    final names = <String>{};
    for (final k in box.keys.whereType<String>()) {
      if (k.startsWith(_prefix)) {
        names.add(k.substring(_prefix.length));
      } else if (k.startsWith(_infoPrefix)) {
        names.add(k.substring(_infoPrefix.length));
      }
    }
    return names.toList();
  }

  static Future<void> deleteProjectMeta(String projectName) async {
    final box = _getBox();
    if (box == null) return;
    await box.delete('$_prefix$projectName');
    await box.delete('$_infoPrefix$projectName');
    await box.delete('$_shareMetaPrefix$projectName');
  }

  static ProjectShareMeta? getShareMeta(String projectName) {
    final box = _getBox();
    if (box == null) return null;
    final raw = box.get('$_shareMetaPrefix$projectName');
    if (raw == null) return null;
    try {
      return ProjectShareMeta.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveShareMeta(
    String projectName,
    ProjectShareMeta meta,
  ) async {
    final box = _getBox();
    if (box == null) return;
    await box.put('$_shareMetaPrefix$projectName', jsonEncode(meta.toJson()));
  }

  static Future<void> renameProjectMeta(String oldName, String newName) async {
    final box = _getBox();
    final cleanOld = oldName.trim();
    final cleanNew = newName.trim();
    if (box == null || cleanOld.isEmpty || cleanNew.isEmpty) return;
    if (cleanOld == cleanNew) return;
    final oldGroups =
        box.get('$_prefix$cleanOld') ?? box.get('$_prefix$oldName');
    final oldInfo =
        box.get('$_infoPrefix$cleanOld') ?? box.get('$_infoPrefix$oldName');
    if (oldGroups != null) {
      await box.put('$_prefix$cleanNew', oldGroups);
      await box.delete('$_prefix$cleanOld');
      if (oldName != cleanOld) await box.delete('$_prefix$oldName');
    }
    if (oldInfo != null) {
      await box.put('$_infoPrefix$cleanNew', oldInfo);
      await box.delete('$_infoPrefix$cleanOld');
      if (oldName != cleanOld) await box.delete('$_infoPrefix$oldName');
    }
    final oldShareMeta = box.get('$_shareMetaPrefix$cleanOld') ??
        box.get('$_shareMetaPrefix$oldName');
    if (oldShareMeta != null) {
      await box.put('$_shareMetaPrefix$cleanNew', oldShareMeta);
      await box.delete('$_shareMetaPrefix$cleanOld');
      if (oldName != cleanOld) await box.delete('$_shareMetaPrefix$oldName');
    }
  }

  static Future<void> deleteGroup(String projectName, String groupName) async {
    final box = _getBox();
    if (box == null) return;
    final current = getGroups(projectName);
    final updated = current.where((g) => g.name != groupName).toList();
    await box.put(
      '$_prefix$projectName',
      jsonEncode(updated.map((e) => e.toJson()).toList()),
    );
  }

  static Future<void> renameGroup(
    String projectName,
    String oldName,
    String newName,
  ) async {
    final box = _getBox();
    if (box == null) return;
    final cleanOld = oldName.trim();
    final cleanNew = newName.trim();
    if (cleanOld.isEmpty || cleanNew.isEmpty || cleanOld == cleanNew) return;
    final current = getGroups(projectName);
    final seen = <String>{};
    final updated = <ProjectGroupInfo>[];
    for (final g in current) {
      final mappedName = g.name.trim() == cleanOld ? cleanNew : g.name.trim();
      if (seen.add(mappedName)) {
        updated.add(
          ProjectGroupInfo(name: mappedName, description: g.description),
        );
      }
    }
    if (seen.add(cleanNew)) {
      updated.add(ProjectGroupInfo(name: cleanNew));
    }
    await box.put(
      '$_prefix$projectName',
      jsonEncode(updated.map((e) => e.toJson()).toList()),
    );
  }
}
