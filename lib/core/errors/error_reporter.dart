import 'package:flutter/foundation.dart';

import 'package:al_ribat/services/diagnostic_log_service.dart';

/// Optional log sink used by QA entrypoints (e.g. Marionette `PrintLogCollector`)
/// to capture reported errors without changing release behavior.
void Function(String message)? errorLogSink;

/// نقطة واحدة لتسجيل الأخطاء التقنية أثناء التطوير.
///
/// لا تُعرض هذه التفاصيل للمستخدم أبداً؛ الواجهة تستخدم [AppFailure.userMessage].
void reportError(String context, Object error, [StackTrace? stack]) {
  final line = '[$context] $error';
  debugPrint(line);
  errorLogSink?.call(line);
  if (stack != null) {
    final stackText = stack.toString();
    debugPrint(stackText);
    errorLogSink?.call(stackText);
  }
  DiagnosticLogService.record(context, error, stack);
}
