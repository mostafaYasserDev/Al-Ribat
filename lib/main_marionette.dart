import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
// QA-only entrypoint; kept in dev_dependencies so release builds stay clean.
// ignore: depend_on_referenced_packages
import 'package:marionette_flutter/marionette_flutter.dart';

import 'main.dart' as app;

/// Debug/QA entrypoint with Marionette UI automation binding enabled.
/// Run with: `flutter run -d linux -t lib/main_marionette.dart --no-pub`
Future<void> main() async {
  if (kDebugMode) {
    MarionetteBinding.ensureInitialized();
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
  await app.launchAlRibatApp();
}
