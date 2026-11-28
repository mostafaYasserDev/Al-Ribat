part of '../backup_export_service.dart';

Map<String, String> _parseBackupV1Habits(Map<String, dynamic> decoded) {
  final out = <String, String>{};
  final habits = _asBackupStringList(decoded['habits'] ?? [], key: 'habits');
  for (final hStr in habits) {
    final h = jsonDecode(hStr) as Map<String, dynamic>;
    final id = h['id']?.toString();
    if (id == null || id.isEmpty) {
      throw const FormatException('عنصر النسخة الاحتياطية يفتقد حقل id.');
    }
    final history = h['history'] as List<dynamic>?;
    final act = {
      'id': id,
      'title': h['title'],
      'description': h['description'],
      'repetition': 'daily',
      'type': 'independent',
      'linkedPrayer': h['anchorPrayer'],
      'notificationsEnabled': h['notificationsEnabled'] ?? false,
      'reminderHour': h['reminderHour'],
      'reminderMinute': h['reminderMinute'],
      'isMeasurable': h['isMeasurable'] ?? false,
      'targetGoal': h['targetGoal'],
      'goalUnit': h['goalUnit'],
      'createdAt': h['createdAt'],
      'history': h['history'] ?? [],
      'historyDates': history?.map((e) => (e as Map)['date']).toList() ?? [],
      'orderIndex': h['orderIndex'] ?? 0,
      'skippedDates': h['skippedDates'] ?? <String>[],
    };
    out[id] = jsonEncode(act);
  }
  return out;
}
