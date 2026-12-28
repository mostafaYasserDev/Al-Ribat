import 'package:flutter/foundation.dart';

/// Optional log sink used by QA entrypoints (e.g. Marionette `PrintLogCollector`)
/// to capture reported errors without changing release behavior.
void Function(String message)? errorLogSink;

/// نقطة واحدة لتسجيل الأخطاء التقنية أثناء التطوير.
///
/// لا تُعرض هذه التفاصيل للمستخدم أبداً؛ الواجهة تستخدم [AppFailure.userMessage].
void reportError(String context, Object error, [StackTrace? stack]) {
  final line = '[$context] $error';
  if (kDebugMode) {
    debugPrint(line);
  }
  errorLogSink?.call(line);
  if (stack != null) {
    final stackText = stack.toString();
    if (kDebugMode) {
      debugPrint(stackText);
    }
    errorLogSink?.call(stackText);
  }
}
