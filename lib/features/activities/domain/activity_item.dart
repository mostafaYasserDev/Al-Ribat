import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';

enum ActivityRepetition { once, daily, weekly, monthly, open }

enum ActivityType { beforePrayer, afterPrayer, independent }

class ActivityRecord {
  const ActivityRecord({
    required this.date,
    this.isSkipped = false,
    this.progress = 0.0,
  });

  final String date; // yyyy-MM-dd
  final bool isSkipped;
  final double progress;

  factory ActivityRecord.fromJson(Map<String, dynamic> json) {
    return ActivityRecord(
      date: json['date'] as String,
      isSkipped: json['isSkipped'] as bool? ?? false,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'isSkipped': isSkipped,
      'progress': progress,
    };
  }
}

class ActivityItem {
  const ActivityItem({
    required this.id,
    required this.title,
    this.description,
    this.repetition = ActivityRepetition.daily,
    this.repeatDays = const [],
    this.targetDate,
    this.type = ActivityType.independent,
    this.linkedPrayer,
    this.notificationsEnabled = false,
    this.reminderHour,
    this.reminderMinute,
    this.isMeasurable = false,
    this.targetGoal,
    this.goalUnit,
    required this.createdAt,
    this.history = const [],
    this.historyDates = const {},
    this.skippedDates = const {},
    this.endDate,
    this.orderIndex = 0,
    this.colorHex,
    this.iconName,
    this.projectName,
    this.groupName,
  });

  final String id;
  final String title;
  final String? description;
  final String? projectName;
  final String? groupName;

  final ActivityRepetition repetition;
  final List<int> repeatDays; // Weekdays for weekly, Month days for monthly
  final String? targetDate; // yyyy-MM-dd for 'once'
  final String? endDate;

  final ActivityType type;
  final PrayerPhase? linkedPrayer;

  final bool notificationsEnabled;
  final int? reminderHour;
  final int? reminderMinute;

  final bool isMeasurable;
  final double? targetGoal;
  final String? goalUnit;

  final DateTime createdAt;
  final List<ActivityRecord> history;
  final Set<String> historyDates;
  final Set<String> skippedDates;

  final int orderIndex;
  final String? colorHex;
  final String? iconName;

  bool get isSingleCompletion =>
      repetition == ActivityRepetition.once ||
      repetition == ActivityRepetition.open;

  // Query helpers
  bool isDoneOn(String date) {
    return isSingleCompletion
        ? historyDates.isNotEmpty
        : historyDates.contains(date);
  }

  bool isSkippedOn(String date) {
    return skippedDates.contains(date);
  }

  double getProgressOn(String date) {
    if (isSingleCompletion) {
      if (!isMeasurable) {
        return historyDates.isNotEmpty ? 1.0 : 0.0;
      }
      return history
          .where((r) => !r.isSkipped)
          .fold<double>(0.0, (sum, r) => sum + r.progress);
    }
    final r = history.where((r) => r.date == date).firstOrNull;
    if (r == null) return 0.0;
    if (r.isSkipped) return 0.0;
    if (!isMeasurable) return 1.0;
    return r.progress;
  }

  ActivityItem copyWith({
    String? id,
    String? title,
    String? description,
    bool clearDescription = false,
    ActivityRepetition? repetition,
    List<int>? repeatDays,
    String? targetDate,
    bool clearTargetDate = false,
    String? endDate,
    bool clearEndDate = false,
    ActivityType? type,
    PrayerPhase? linkedPrayer,
    bool clearLinkedPrayer = false,
    bool? notificationsEnabled,
    int? reminderHour,
    bool clearReminderHour = false,
    int? reminderMinute,
    bool clearReminderMinute = false,
    bool? isMeasurable,
    double? targetGoal,
    bool clearTargetGoal = false,
    String? goalUnit,
    bool clearGoalUnit = false,
    DateTime? createdAt,
    List<ActivityRecord>? history,
    Set<String>? historyDates,
    Set<String>? skippedDates,
    int? orderIndex,
    String? colorHex,
    bool clearColorHex = false,
    String? iconName,
    bool clearIconName = false,
    String? projectName,
    bool clearProjectName = false,
    String? groupName,
    bool clearGroupName = false,
  }) {
    return ActivityItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: clearDescription ? null : (description ?? this.description),
      repetition: repetition ?? this.repetition,
      repeatDays: repeatDays ?? this.repeatDays,
      targetDate: clearTargetDate ? null : (targetDate ?? this.targetDate),
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      type: type ?? this.type,
      linkedPrayer:
          clearLinkedPrayer ? null : (linkedPrayer ?? this.linkedPrayer),
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderHour:
          clearReminderHour ? null : (reminderHour ?? this.reminderHour),
      reminderMinute:
          clearReminderMinute ? null : (reminderMinute ?? this.reminderMinute),
      isMeasurable: isMeasurable ?? this.isMeasurable,
      targetGoal: clearTargetGoal ? null : (targetGoal ?? this.targetGoal),
      goalUnit: clearGoalUnit ? null : (goalUnit ?? this.goalUnit),
      createdAt: createdAt ?? this.createdAt,
      history: history ?? this.history,
      historyDates: historyDates ?? this.historyDates,
      skippedDates: skippedDates ?? this.skippedDates,
      orderIndex: orderIndex ?? this.orderIndex,
      colorHex: clearColorHex ? null : (colorHex ?? this.colorHex),
      iconName: clearIconName ? null : (iconName ?? this.iconName),
      projectName: clearProjectName ? null : (projectName ?? this.projectName),
      groupName: clearGroupName ? null : (groupName ?? this.groupName),
    );
  }
}
