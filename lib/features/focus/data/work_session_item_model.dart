import 'dart:convert';

import '../domain/work_session_item.dart';

class WorkSessionItemModel extends WorkSessionItem {
  const WorkSessionItemModel({
    required super.id,
    required super.name,
    required super.plannedMinutes,
    required super.startedAt,
    required super.endedAt,
    super.completed = true,
    super.linkedActivityTitle,
    super.sessionMode,
    super.reflection,
  });

  factory WorkSessionItemModel.fromEntity(WorkSessionItem e) {
    return WorkSessionItemModel(
      id: e.id,
      name: e.name,
      plannedMinutes: e.plannedMinutes,
      startedAt: e.startedAt,
      endedAt: e.endedAt,
      completed: e.completed,
      linkedActivityTitle: e.linkedActivityTitle,
      sessionMode: e.sessionMode,
      reflection: e.reflection,
    );
  }

  factory WorkSessionItemModel.fromJson(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    final startedAt = DateTime.tryParse(json['startedAt']?.toString() ?? '') ??
        DateTime.now();
    final endedAt =
        DateTime.tryParse(json['endedAt']?.toString() ?? '') ?? startedAt;
    return WorkSessionItemModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      plannedMinutes: (json['plannedMinutes'] as num?)?.toInt() ?? 0,
      startedAt: startedAt,
      endedAt: endedAt,
      completed: json['completed'] as bool? ?? true,
      linkedActivityTitle: json['linkedActivityTitle'] as String?,
      sessionMode: json['sessionMode'] as String?,
      reflection: json['reflection'] as String?,
    );
  }

  String toJson() {
    return jsonEncode({
      'id': id,
      'name': name,
      'plannedMinutes': plannedMinutes,
      'startedAt': startedAt.toIso8601String(),
      'endedAt': endedAt.toIso8601String(),
      'completed': completed,
      'linkedActivityTitle': linkedActivityTitle,
      'sessionMode': sessionMode,
      'reflection': reflection,
    });
  }
}
