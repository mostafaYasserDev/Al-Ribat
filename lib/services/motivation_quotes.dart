import 'dart:math';

import 'package:al_ribat/features/settings/domain/app_settings.dart';

/// Short Arabic lines for habit reminders (deterministic pick by [seed]).
class MotivationQuotes {
  static List<String> get builtInLines => _lines;
  static const _lines = <String>[
    'خطوة صغيرة اليوم تبني عادة الغد.',
    'ثباتك أثمن من اندفاعك؛ واصل بهدوء.',
    'النية الصافية تجعل العمل أخف.',
    'لا تؤجل ما يقوّي روحك دقيقة واحدة.',
    'من جدّ وجد، ومن زرع حصد.',
    'بارك الله في وقتك؛ ابدأ الآن.',
    'العادة الحسنة صدقة على نفسك كل يوم.',
    'ما خاب من استعان بالله ثم بسعيه.',
    'قليل دائم خير من كثير منقطع.',
    'الاستمرارية تصنع المعجزات.',
    'بادر قبل أن تغادر.',
  ];

  static const _emptyLines = <String>[
    'وقتك الآن ثمين، استثمره في إضافة نشاط ينفعك.',
    'لحظات الفراغ فرصة لزرع عادة جديدة مفيدة.',
    'لا تترك يومك يمر دون إنجاز، أضف نشاطاً الآن!',
    'ما رأيك في إضافة عادة صغيرة تغير مسار يومك؟',
    'استثمر هدوء هذه اللحظة في تحديد هدف بسيط.',
    'الصفحة بيضاء، أنت من يقرر ما سيكتب فيها اليوم.',
    'لا بأس بوقت مستقطع، لكن اجعل ما بعده إضافة مثمرة.',
  ];

  static String pickFor(String seed) {
    final hash = seed.hashCode.abs();
    return _lines[hash % _lines.length];
  }

  static String randomLine() {
    return _lines[Random().nextInt(_lines.length)];
  }

  static String randomEmptyLine() {
    return _emptyLines[Random().nextInt(_emptyLines.length)];
  }

  /// Resolves a quote respecting the user's [AppSettings] (pinned or rotating
  /// through custom quotes, falling back to built-in suggestions).
  static String resolveForSettings(AppSettings settings, {String? seed}) {
    if (settings.quoteDisplayMode == QuoteDisplayMode.pinned) {
      final pinned = settings.pinnedQuote?.trim() ?? '';
      if (pinned.isNotEmpty) return pinned;
    }
    final pool =
        settings.customQuotes.isNotEmpty ? settings.customQuotes : _lines;
    if (seed != null) {
      return pool[seed.hashCode.abs() % pool.length];
    }
    return pool[Random().nextInt(pool.length)];
  }
}
