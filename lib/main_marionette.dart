import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
// QA-only entrypoint; kept in dev_dependencies so release builds stay clean.
// ignore: depend_on_referenced_packages
import 'package:marionette_flutter/marionette_flutter.dart';

import 'core/errors/error_reporter.dart';
import 'main.dart' as app;

/// Debug/QA entrypoint with Marionette UI automation binding and log collection enabled.
/// Run with: `flutter run -d linux -t lib/main_marionette.dart --no-pub`
Future<void> main() async {
  if (kDebugMode) {
    final collector = PrintLogCollector();
    errorLogSink = collector.addLog;
    final originalDebugPrint = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null && message.isNotEmpty) {
        collector.addLog(message);
      }
      originalDebugPrint(message, wrapWidth: wrapWidth);
    };
    MarionetteBinding.ensureInitialized(
      MarionetteConfiguration(logCollector: collector),
    );
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
  await app.launchAlRibatApp();
}
