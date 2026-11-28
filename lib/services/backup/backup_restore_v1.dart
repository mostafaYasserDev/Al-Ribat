part of '../backup_export_service.dart';

({
  Map<String, String> activities,
  Map<String, String> reflections,
  Map<String, String> workSessions,
}) _parseBackupV1(Map<String, dynamic> decoded) {
  final activities = <String, String>{
    ..._parseBackupV1Tasks(decoded),
    ..._parseBackupV1Habits(decoded),
  };

  final reflections = _asBackupStringList(
    decoded['reflections'] ?? [],
    key: 'reflections',
  );
  final workSessions = _asBackupStringList(
    decoded['workSessions'] ?? [],
    key: 'workSessions',
  );

  return (
    activities: activities,
    reflections: _indexByEntityId(reflections),
    workSessions: _indexByEntityId(workSessions),
  );
}
