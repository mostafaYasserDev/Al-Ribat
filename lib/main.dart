import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/app_startup.dart';
import 'core/bootstrap.dart';
import 'core/errors/error_reporter.dart';
import 'services/diagnostic_log_service.dart';
import 'services/focus_foreground_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await launchAlRibatApp();
}

/// Shared app launch sequence after a [WidgetsBinding] has been initialized.
Future<void> launchAlRibatApp() async {
  FlutterForegroundTask.initCommunicationPort();
  await bootstrap();
  final prevFlutterError = FlutterError.onError;
  FlutterError.onError = (details) {
    DiagnosticLogService.record(
      'FlutterError',
      details.exception,
      details.stack,
    );
    if (prevFlutterError != null) {
      prevFlutterError(details);
    } else {
      FlutterError.presentError(details);
    }
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    DiagnosticLogService.record('PlatformDispatcher', error, stack);
    return false;
  };
  runApp(const ProviderScope(child: AlRibatApp()));
  unawaited(_postLaunchInit());
}

Future<void> _postLaunchInit() async {
  await Future.wait([
    _initializeFirebase(),
    bootstrapDeferred(),
    ensureForegroundTaskPluginInitialized(),
  ]);
}

Future<void> _initializeFirebase() async {
  if (!kIsWeb && !(Platform.isAndroid || Platform.isIOS || Platform.isMacOS)) {
    AppStartup.recordFirebaseFailure(
        'Firebase unavailable on desktop Linux/Windows');
    return;
  }
  try {
    await Firebase.initializeApp();
  } catch (error, stack) {
    AppStartup.recordFirebaseFailure(error);
    reportError('Firebase.initializeApp', error, stack);
  }
}
