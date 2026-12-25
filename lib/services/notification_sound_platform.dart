import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/features/settings/domain/notification_preferences.dart';

/// Thin platform bridge for Android notification sound preview and reliable
/// `MediaStore.Audio.Notifications` custom sound channel registration.
class NotificationSoundPlatform {
  NotificationSoundPlatform._();

  static const _channel =
      MethodChannel('com.mostafayasser.alribat/sound_channel');

  static bool get isSupported => !kIsWeb && Platform.isAndroid;

  static Future<void> preview({
    required NotificationSoundOption option,
    String? customUri,
  }) async {
    if (!isSupported || option == NotificationSoundOption.silent) return;
    try {
      await _channel.invokeMethod<bool>('previewSound', {
        'rawName': option.rawResourceName,
        'uri': option == NotificationSoundOption.custom ? customUri : null,
        'isSystem': option == NotificationSoundOption.system,
      });
    } catch (e, st) {
      reportError('NotificationSoundPlatform.preview', e, st);
    }
  }

  static Future<void> stopPreview() async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<bool>('stopPreview');
    } catch (_) {}
  }

  /// Imports a user-picked audio file into Android `MediaStore.Audio.Notifications`
  /// and creates/updates the corresponding NotificationChannel. Returns the
  /// persistent content URI string on success, or `null` on failure.
  static Future<String?> importCustomSoundAndCreateChannel({
    required String sourcePath,
    required NotificationCategory category,
    required String displayName,
    required String channelId,
    required String channelName,
    String? oldChannelId,
    int importance = 4, // NotificationManager.IMPORTANCE_HIGH
  }) async {
    if (!isSupported) return sourcePath;
    try {
      return await _channel.invokeMethod<String>('importCustomSound', {
        'sourcePath': sourcePath,
        'category': category.name,
        'displayName': displayName,
        'channelId': channelId,
        'channelName': channelName,
        'oldChannelId': oldChannelId,
        'importance': importance,
      });
    } catch (e, st) {
      reportError(
        'NotificationSoundPlatform.importCustomSoundAndCreateChannel',
        e,
        st,
      );
      return null;
    }
  }

  static Future<void> ensureSoundChannel({
    required String channelId,
    required String channelName,
    required NotificationSoundOption option,
    String? customUri,
    String? oldChannelId,
    int importance = 4,
  }) async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<bool>('createSoundChannel', {
        'channelId': channelId,
        'channelName': channelName,
        'oldChannelId': oldChannelId,
        'rawName': option.rawResourceName,
        'uri': option == NotificationSoundOption.custom ? customUri : null,
        'isSilent': option == NotificationSoundOption.silent,
        'importance': importance,
      });
    } catch (e, st) {
      reportError('NotificationSoundPlatform.ensureSoundChannel', e, st);
    }
  }
}
