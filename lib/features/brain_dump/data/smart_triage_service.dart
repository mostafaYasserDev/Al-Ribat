import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import '../domain/brain_dump_item.dart';

/// Fast offline Arabic analyzer that splits raw brain-dump text into structured
/// tasks, contacts/follow-ups, and reflections without requiring an API key.
abstract final class SmartTriageService {
  static final _splitPattern = RegExp(r'[\n،,;؛]+');

  static const _contactKeywords = [
    'اكلم',
    'أكلم',
    'كلم',
    'اتصل',
    'أتصل',
    'تواصل',
    'راسل',
    'أرسل',
    'ارسل',
    'ابعت',
    'مكالمة',
    'موعد مع',
    'رد على',
  ];

  static const _thoughtKeywords = [
    'فكرة',
    'فكره',
    'خاطرة',
    'خاطره',
    'تأمل',
    'آية',
    'اية',
    'حاسس',
    'أشعر',
    'اشعر',
    'متضايق',
    'الحمد لله',
    'درس',
  ];

  static List<TriageSuggestion> analyzeOffline(String rawText) {
    final chunks = rawText
        .split(_splitPattern)
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return chunks.map(_classifyChunk).toList();
  }

  static TriageSuggestion _classifyChunk(String chunk) {
    final lower = chunk.toLowerCase();
    final prayer = _detectPrayer(lower);
    final isBefore = lower.contains('قبل');
    final activityType = prayer == null
        ? ActivityType.independent
        : (isBefore ? ActivityType.beforePrayer : ActivityType.afterPrayer);

    if (_matchesAny(lower, _thoughtKeywords)) {
      return TriageSuggestion(
        title: chunk,
        kind: BrainDumpKind.thought,
        linkedPrayer: prayer,
        activityType: activityType,
      );
    }

    if (_matchesAny(lower, _contactKeywords)) {
      return TriageSuggestion(
        title: chunk,
        kind: BrainDumpKind.contact,
        linkedPrayer: prayer,
        activityType: activityType,
      );
    }

    return TriageSuggestion(
      title: chunk,
      kind: BrainDumpKind.task,
      linkedPrayer: prayer,
      activityType: activityType,
    );
  }

  static PrayerPhase? _detectPrayer(String text) {
    if (text.contains('فجر')) return PrayerPhase.fajr;
    if (text.contains('ظهر')) return PrayerPhase.dhuhr;
    if (text.contains('عصر')) return PrayerPhase.asr;
    if (text.contains('مغرب')) return PrayerPhase.maghrib;
    if (text.contains('عشاء') || text.contains('عشا')) {
      return PrayerPhase.isha;
    }
    return null;
  }

  static bool _matchesAny(String value, List<String> keywords) {
    for (final k in keywords) {
      if (value.contains(k)) return true;
    }
    return false;
  }
}
