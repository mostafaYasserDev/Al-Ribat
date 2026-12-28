import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../domain/project_share_package.dart';
import 'project_share_codec.dart';
import '../presentation/widgets/import_project_sheet.dart';

/// Listens for `.ribat` files opened from outside the app (Telegram, WhatsApp,
/// Files) via the native `com.mostafayasser.alribat/incoming_file` channel.
///
/// All incoming content is strictly validated through [ProjectShareCodec]
/// before ever being displayed in [ImportProjectSheet].
class IncomingProjectFileService {
  IncomingProjectFileService._();

  static const MethodChannel _channel =
      MethodChannel('com.mostafayasser.alribat/incoming_file');

  static bool get _isSupportedPlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  static void attach(BuildContext Function() contextGetter) {
    if (!_isSupportedPlatform) return;

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onIncomingFile') {
        final ctx = contextGetter();
        if (ctx.mounted) {
          await _handlePayload(ctx, call.arguments);
        }
      }
    });

    _consumePending(contextGetter);
  }

  static void detach() {
    if (!_isSupportedPlatform) return;
    _channel.setMethodCallHandler(null);
  }

  static Future<void> _consumePending(
    BuildContext Function() contextGetter,
  ) async {
    try {
      final result = await _channel.invokeMethod<dynamic>('consumePendingFile');
      if (result == null) return;
      final ctx = contextGetter();
      if (ctx.mounted) {
        await _handlePayload(ctx, result);
      }
    } catch (_) {
      // Safely ignore on platforms without the native handler registered.
    }
  }

  static Future<void> _handlePayload(
    BuildContext context,
    dynamic rawArgs,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (rawArgs is! Map) {
      appSnack(context, l10n.projImportErrInvalid);
      return;
    }

    final error = rawArgs['error'];
    if (error is String) {
      appSnack(
        context,
        error == 'too_large'
            ? l10n.projImportErrTooLarge
            : l10n.projImportErrInvalid,
      );
      return;
    }

    final content = rawArgs['content'];
    if (content is! String || content.trim().isEmpty) {
      appSnack(context, l10n.projImportErrEmpty);
      return;
    }

    try {
      final pkg = await ProjectShareCodec.decodeAny(content);
      if (context.mounted) {
        await ImportProjectSheet.open(context, initialPackage: pkg);
      }
    } on ShareValidationException catch (e) {
      if (!context.mounted) return;
      final msg = switch (e.code) {
        ShareValidationErrorCode.emptyInput => l10n.projImportErrEmpty,
        ShareValidationErrorCode.payloadTooLarge => l10n.projImportErrTooLarge,
        ShareValidationErrorCode.unsupportedVersion =>
          l10n.projImportErrVersion,
        ShareValidationErrorCode.corruptedChecksum =>
          l10n.projImportErrChecksum,
        ShareValidationErrorCode.tooManyGroups ||
        ShareValidationErrorCode.tooManyTasks =>
          l10n.projImportErrTooMany,
        _ => l10n.projImportErrInvalid,
      };
      appSnack(context, msg);
    } catch (_) {
      if (context.mounted) {
        appSnack(context, l10n.projImportErrInvalid);
      }
    }
  }
}
