import 'dart:convert';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/data/groq_client.dart';
import 'package:al_ribat/features/ai_assistant/data/local_llm_client.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_message.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_provider_config.dart';
import '../domain/brain_dump_item.dart';

enum SmartTriageErrorCode {
  notConfigured,
  requestFailed,
  emptyResponse,
}

class SmartTriageException implements Exception {
  const SmartTriageException(this.code);
  final SmartTriageErrorCode code;

  @override
  String toString() => 'SmartTriageException(${code.name})';
}

/// Result of AI-only smart triage.
typedef TriageResult = ({
  List<TriageSuggestion> suggestions,
  bool usedAi,
  AiProviderType providerType,
});

/// Fast offline Arabic analyzer + optional RibatAI deep triage that turns messy
/// brain-dump paragraphs into structured tasks, contacts, and reflections.
abstract final class SmartTriageService {
  static final _splitPattern = RegExp(r'[\n،,;؛]+');
  static final _thinkTagPattern = RegExp(
    r'<think>[\s\S]*?(?:</think>|$)',
    caseSensitive: false,
    multiLine: true,
  );

  static const _contactKeywords = [
    'اكلم',
    'أكلم',
    'كلم',
    'تكلم',
    'اتصل',
    'أتصل',
    'تتصل',
    'تواصل',
    'راسل',
    'تراسل',
    'أرسل',
    'ارسل',
    'ترسل',
    'ابعت',
    'تبعت',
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

  static const _dailyKeywords = [
    'كل يوم',
    'يومياً',
    'يوميا',
    'يومي',
  ];

  static const _weeklyKeywords = [
    'كل أسبوع',
    'كل اسبوع',
    'أسبوعياً',
    'اسبوعيا',
    'كل جمعة',
    'كل سبت',
    'كل أحد',
    'كل احد',
    'كل اثنين',
    'كل ثلاثاء',
    'كل أربعاء',
    'كل اربعاء',
    'كل خميس',
  ];

  static const _tomorrowKeywords = [
    'بكرة',
    'بكره',
    'غداً',
    'غدا',
  ];

  static const _clauseStartVerbs = [
    'اكلم',
    'أكلم',
    'كلم',
    'تكلم',
    'اتصل',
    'أتصل',
    'تتصل',
    'تواصل',
    'راسل',
    'تراسل',
    'أرسل',
    'ارسل',
    'ترسل',
    'ابعت',
    'تبعت',
    'اقرأ',
    'اقرا',
    'أقرأ',
    'تقرا',
    'تقرأ',
    'اسمع',
    'استمع',
    'أستمع',
    'تسمع',
    'شاهد',
    'اتفرج',
    'تفرج',
    'اشتري',
    'أشتري',
    'تشتري',
    'جيب',
    'ادفع',
    'سدد',
    'اكتب',
    'أكتب',
    'تكتب',
    'ابحث',
    'أبحث',
    'ذاكر',
    'اعمل',
    'أعمل',
    'العب',
    'ألعب',
    'نام',
    'صمم',
    'برمج',
    'رتب',
    'نظف',
    'روح',
    'اذهب',
    'فكرة',
    'فكره',
    'خاطرة',
    'خاطره',
    'تأمل',
  ];

  static final _elongationRegex = RegExp(r'(.)\1{2,}');
  static final _transitionRegex = RegExp(
    r'\s+(?:و(?:متنساش|ماتنساش|لا تنسى|ما تنساش|بعدين|كمان|برضو|لما تصحى|لما تقوم)|متنساش|ماتنساش|لا تنسى|ما تنساش|وبعدين|ثم)\s+',
    unicode: true,
  );

  static final _clauseStartRegex = RegExp(
    '(?:^|\\s)(?:و)?(${_clauseStartVerbs.map(RegExp.escape).join('|')})(?=\\s|\$)',
    unicode: true,
  );

  static String _normalizeElongation(String input) =>
      input.replaceAllMapped(_elongationRegex, (m) => m.group(1)!);

  /// Splits unpunctuated Arabic sentences like "اقرا كتاب اسمع فيلم وكلم صديق"
  /// or colloquial chains like "ناااام ولما تصحى كل ومتنساش تتصل بعمار بعد الاكل"
  /// into individual actionable items while stripping leading conjunction "و".
  static List<String> _smartSplitArabic(String rawText) {
    final normalized = _normalizeElongation(rawText);
    final rough = normalized
        .split(_splitPattern)
        .expand((seg) => seg.split(_transitionRegex))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty);

    final out = <String>[];
    for (final segment in rough) {
      final matches = _clauseStartRegex.allMatches(segment).toList();
      if (matches.length <= 1) {
        out.add(segment);
        continue;
      }

      var lastStart = 0;
      for (var i = 0; i < matches.length; i++) {
        final m = matches[i];
        final verbStart = m.start;
        if (i > 0 && verbStart > lastStart) {
          final part = segment.substring(lastStart, verbStart).trim();
          if (part.isNotEmpty) out.add(part);
          lastStart = verbStart;
        }
      }
      final tail = segment.substring(lastStart).trim();
      if (tail.isNotEmpty) out.add(tail);
    }

    return out
        .map((e) {
          final cleaned = e.trim();
          for (final v in _clauseStartVerbs) {
            if (cleaned.startsWith('و$v ') || cleaned == 'و$v') {
              return cleaned.substring(1).trim();
            }
          }
          return cleaned;
        })
        .where((e) => e.isNotEmpty)
        .toList();
  }

  static List<TriageSuggestion> analyzeOffline(
    String rawText, {
    List<String> knownProjects = const [],
  }) {
    final chunks = _smartSplitArabic(rawText);

    return chunks
        .map((chunk) => _classifyChunk(chunk, knownProjects: knownProjects))
        .toList();
  }

  /// Runs smart triage strictly using the configured AI provider (Cloud Groq
  /// or on-device local LLM). Throws [SmartTriageException] when AI is not
  /// configured, fails, times out, or returns an empty response — never falls
  /// back silently to heuristic offline guessing.
  static Future<TriageResult> analyzeSmart({
    required String rawText,
    required AiProviderConfig config,
    required GroqClient groqClient,
    required LocalLlmClient localClient,
    List<String> knownProjects = const [],
  }) async {
    if (!config.isConfigured) {
      throw const SmartTriageException(SmartTriageErrorCode.notConfigured);
    }

    try {
      final aiSuggestions = await _tryAnalyzeWithAi(
        rawText: rawText,
        config: config,
        groqClient: groqClient,
        localClient: localClient,
        knownProjects: knownProjects,
      ).timeout(const Duration(seconds: 20));

      if (aiSuggestions.isEmpty) {
        throw const SmartTriageException(SmartTriageErrorCode.emptyResponse);
      }

      return (
        suggestions: aiSuggestions,
        usedAi: true,
        providerType: config.type,
      );
    } on SmartTriageException {
      rethrow;
    } catch (e, st) {
      reportError('SmartTriageService.analyzeSmart.failed', e, st);
      throw const SmartTriageException(SmartTriageErrorCode.requestFailed);
    }
  }

  static Future<List<TriageSuggestion>> _tryAnalyzeWithAi({
    required String rawText,
    required AiProviderConfig config,
    required GroqClient groqClient,
    required LocalLlmClient localClient,
    List<String> knownProjects = const [],
  }) async {
    final projectsHint = knownProjects.isEmpty
        ? 'لا توجد مشاريع حالياً.'
        : 'المشاريع المتاحة: ${knownProjects.join('، ')}';

    final prompt = '''
حلل النص التالي المستخرج من تفريغ ذهن المستخدم وأعد فقط مصفوفة JSON صالحة (دون أي نص إضافي) بهذا الشكل:
[{"title":"عنوان مختصر واضح","kind":"task|contact|thought","prayer":"fajr|dhuhr|asr|maghrib|isha|null","activityType":"beforePrayer|afterPrayer|independent","repetition":"once|daily|weekly|open","isTomorrow":false,"project":"اسم المشروع أو null"}]

$projectsHint
النص:
$rawText
''';

    final userMsg = AiMessage(
      id: 'triage_${DateTime.now().millisecondsSinceEpoch}',
      role: AiRole.user,
      content: prompt,
      createdAt: DateTime.now(),
    );

    final stream = switch (config.type) {
      AiProviderType.groqCloud => groqClient.streamChat(
          apiKey: config.groqApiKey!,
          model: config.groqModel,
          systemPrompt:
              'أنت مساعد تنظيم عربي دقيق. تُرجع مصفوفة JSON صالحة فقط.',
          history: [userMsg],
        ),
      AiProviderType.localLlm => localClient.streamChat(
          modelPath: config.localModelPath!,
          systemPrompt:
              'أنت مساعد تنظيم عربي دقيق. تُرجع مصفوفة JSON صالحة فقط.',
          history: [userMsg],
        ),
    };

    final buffer = StringBuffer();
    await for (final chunk in stream) {
      buffer.write(chunk);
    }

    final cleaned = buffer.toString().replaceAll(_thinkTagPattern, '');
    return _parseAiJson(cleaned, knownProjects);
  }

  static Future<List<TriageSuggestion>> analyzeWithAi({
    required String rawText,
    required AiProviderConfig config,
    required GroqClient groqClient,
    required LocalLlmClient localClient,
    List<String> knownProjects = const [],
  }) async {
    final res = await analyzeSmart(
      rawText: rawText,
      config: config,
      groqClient: groqClient,
      localClient: localClient,
      knownProjects: knownProjects,
    );
    return res.suggestions;
  }

  static List<TriageSuggestion> _parseAiJson(
    String raw,
    List<String> knownProjects,
  ) {
    final start = raw.indexOf('[');
    final end = raw.lastIndexOf(']');
    if (start == -1 || end <= start) return const [];
    final decoded = jsonDecode(raw.substring(start, end + 1));
    if (decoded is! List) return const [];

    final out = <TriageSuggestion>[];
    for (final item in decoded) {
      if (item is! Map) continue;
      final title = (item['title'] as String? ?? '').trim();
      if (title.isEmpty) continue;
      final kindStr = (item['kind'] as String? ?? 'task').toLowerCase();
      final kind = switch (kindStr) {
        'contact' => BrainDumpKind.contact,
        'thought' => BrainDumpKind.thought,
        _ => BrainDumpKind.task,
      };
      final prayerStr = (item['prayer'] as String? ?? '').toLowerCase();
      final prayer = PrayerPhase.values
          .where((p) => p.name.toLowerCase() == prayerStr)
          .firstOrNull;
      final repStr = (item['repetition'] as String? ?? 'once').toLowerCase();
      final rep = switch (repStr) {
        'daily' => ActivityRepetition.daily,
        'weekly' => ActivityRepetition.weekly,
        'open' => ActivityRepetition.open,
        _ => ActivityRepetition.once,
      };
      final typeStr = (item['activityType'] as String? ?? '').toLowerCase();
      final actType = prayer == null
          ? ActivityType.independent
          : (typeStr == 'beforeprayer'
              ? ActivityType.beforePrayer
              : ActivityType.afterPrayer);
      final weekdays = rep == ActivityRepetition.weekly
          ? _extractWeekdays(title.toLowerCase())
          : const <int>[];
      final isTomorrow = item['isTomorrow'] as bool? ?? false;
      final projRaw = (item['project'] as String? ?? '').trim();
      final matchedProj = knownProjects
          .where((p) => p.toLowerCase() == projRaw.toLowerCase())
          .firstOrNull;

      out.add(
        TriageSuggestion(
          title: title,
          kind: kind,
          linkedPrayer: prayer,
          activityType: actType,
          repetition: rep,
          repeatDays: weekdays,
          isTomorrow: isTomorrow,
          projectName: matchedProj,
        ),
      );
    }
    return out;
  }

  static const _weekdayMap = <String, int>{
    'الاثنين': DateTime.monday,
    'الإثنين': DateTime.monday,
    'اثنين': DateTime.monday,
    'الثلاثاء': DateTime.tuesday,
    'ثلاثاء': DateTime.tuesday,
    'الأربعاء': DateTime.wednesday,
    'الاربعاء': DateTime.wednesday,
    'أربعاء': DateTime.wednesday,
    'اربعاء': DateTime.wednesday,
    'الخميس': DateTime.thursday,
    'خميس': DateTime.thursday,
    'الجمعة': DateTime.friday,
    'جمعة': DateTime.friday,
    'جمعه': DateTime.friday,
    'السبت': DateTime.saturday,
    'سبت': DateTime.saturday,
    'الأحد': DateTime.sunday,
    'الاحد': DateTime.sunday,
    'احد': DateTime.sunday,
  };

  static bool _matchesWholePhrase(String text, String phrase) {
    final escaped = RegExp.escape(phrase);
    final pattern = RegExp('(^|[\\s،,.!?؛:()])$escaped([\\s،,.!?؛:()]|\$)');
    return pattern.hasMatch(text);
  }

  static List<int> _extractWeekdays(String lower) {
    final days = <int>{};
    for (final entry in _weekdayMap.entries) {
      if (_matchesWholePhrase(lower, entry.key)) {
        days.add(entry.value);
      }
    }
    return days.toList()..sort();
  }

  static String? _matchProject(String lower, List<String> knownProjects) {
    final sorted = knownProjects
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    for (final p in sorted) {
      if (lower.contains(p.toLowerCase())) return p;
    }
    return null;
  }

  static TriageSuggestion _classifyChunk(
    String chunk, {
    List<String> knownProjects = const [],
  }) {
    final lower = chunk.toLowerCase();
    final prayer = _detectPrayer(lower);
    final isBefore = lower.contains('قبل');
    final activityType = prayer == null
        ? ActivityType.independent
        : (isBefore ? ActivityType.beforePrayer : ActivityType.afterPrayer);

    final repeatDays = _extractWeekdays(lower);
    final repetition = _matchesAny(lower, _dailyKeywords)
        ? ActivityRepetition.daily
        : ((_matchesAny(lower, _weeklyKeywords) || repeatDays.isNotEmpty)
            ? ActivityRepetition.weekly
            : ActivityRepetition.once);

    final isTomorrow = _matchesAny(lower, _tomorrowKeywords);
    final matchedProject = _matchProject(lower, knownProjects);

    if (_matchesAny(lower, _thoughtKeywords)) {
      return TriageSuggestion(
        title: chunk,
        kind: BrainDumpKind.thought,
        linkedPrayer: prayer,
        activityType: activityType,
        repetition: repetition,
        repeatDays: repeatDays,
        isTomorrow: isTomorrow,
        projectName: matchedProject,
      );
    }

    if (_matchesAny(lower, _contactKeywords)) {
      return TriageSuggestion(
        title: chunk,
        kind: BrainDumpKind.contact,
        linkedPrayer: prayer,
        activityType: activityType,
        repetition: repetition,
        repeatDays: repeatDays,
        isTomorrow: isTomorrow,
        projectName: matchedProject,
      );
    }

    return TriageSuggestion(
      title: chunk,
      kind: BrainDumpKind.task,
      linkedPrayer: prayer,
      activityType: activityType,
      repetition: repetition,
      repeatDays: repeatDays,
      isTomorrow: isTomorrow,
      projectName: matchedProject,
    );
  }

  static PrayerPhase? _detectPrayer(String text) {
    if (_matchesWholePhrase(text, 'فجر') ||
        _matchesWholePhrase(text, 'الفجر')) {
      return PrayerPhase.fajr;
    }
    if (_matchesWholePhrase(text, 'ظهر') ||
        _matchesWholePhrase(text, 'الظهر')) {
      return PrayerPhase.dhuhr;
    }
    if (_matchesWholePhrase(text, 'عصر') ||
        _matchesWholePhrase(text, 'العصر')) {
      return PrayerPhase.asr;
    }
    if (_matchesWholePhrase(text, 'مغرب') ||
        _matchesWholePhrase(text, 'المغرب')) {
      return PrayerPhase.maghrib;
    }
    if (_matchesWholePhrase(text, 'عشاء') ||
        _matchesWholePhrase(text, 'العشاء') ||
        _matchesWholePhrase(text, 'عشا') ||
        _matchesWholePhrase(text, 'العشا')) {
      return PrayerPhase.isha;
    }
    return null;
  }

  static bool _matchesAny(String value, List<String> keywords) {
    for (final k in keywords) {
      if (_matchesWholePhrase(value, k)) return true;
    }
    return false;
  }
}
