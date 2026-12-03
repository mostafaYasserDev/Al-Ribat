import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';

enum BrainDumpKind { task, contact, thought }

class BrainDumpItem {
  const BrainDumpItem({
    required this.id,
    required this.rawText,
    required this.createdAt,
  });

  final String id;
  final String rawText;
  final DateTime createdAt;

  factory BrainDumpItem.fromJson(Map<String, dynamic> json) {
    return BrainDumpItem(
      id: json['id'] as String,
      rawText: json['rawText'] as String,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'rawText': rawText,
        'createdAt': createdAt.toIso8601String(),
      };
}

class TriageSuggestion {
  const TriageSuggestion({
    required this.title,
    required this.kind,
    this.linkedPrayer,
    this.activityType = ActivityType.independent,
    this.repetition = ActivityRepetition.once,
    this.repeatDays = const [],
    this.isTomorrow = false,
    this.projectName,
  });

  final String title;
  final BrainDumpKind kind;
  final PrayerPhase? linkedPrayer;
  final ActivityType activityType;
  final ActivityRepetition repetition;
  final List<int> repeatDays;
  final bool isTomorrow;
  final String? projectName;

  TriageSuggestion copyWith({
    String? title,
    BrainDumpKind? kind,
    PrayerPhase? linkedPrayer,
    bool clearLinkedPrayer = false,
    ActivityType? activityType,
    ActivityRepetition? repetition,
    List<int>? repeatDays,
    bool? isTomorrow,
    String? projectName,
    bool clearProjectName = false,
  }) {
    return TriageSuggestion(
      title: title ?? this.title,
      kind: kind ?? this.kind,
      linkedPrayer:
          clearLinkedPrayer ? null : (linkedPrayer ?? this.linkedPrayer),
      activityType: activityType ?? this.activityType,
      repetition: repetition ?? this.repetition,
      repeatDays: repeatDays ?? this.repeatDays,
      isTomorrow: isTomorrow ?? this.isTomorrow,
      projectName: clearProjectName ? null : (projectName ?? this.projectName),
    );
  }
}
