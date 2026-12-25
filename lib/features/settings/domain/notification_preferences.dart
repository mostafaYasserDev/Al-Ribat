/// Built-in and custom sound choices for Al-Ribat notification categories.
enum NotificationSoundOption {
  /// Warm soft fifth (`ribat_calm.ogg`). Default for prayer alerts.
  calm,

  /// Clear glass bell (`ribat_chime.ogg`). Default for focus completion.
  chime,

  /// Short gentle UI tap (`ribat_breeze.ogg`). Default for tasks & summaries.
  breeze,

  /// Deeper resonant meditation bowl (`ribat_resonant.ogg`). Optional prayer tone.
  resonant,

  /// Device default notification sound.
  system,

  /// Silent notification (vibration may still apply).
  silent,

  /// User-picked audio file stored via MediaStore / app storage.
  custom;

  /// Raw Android resource name without extension, or `null` when none applies.
  String? get rawResourceName => switch (this) {
        NotificationSoundOption.calm => 'ribat_calm',
        NotificationSoundOption.chime => 'ribat_chime',
        NotificationSoundOption.breeze => 'ribat_breeze',
        NotificationSoundOption.resonant => 'ribat_resonant',
        NotificationSoundOption.system => null,
        NotificationSoundOption.silent => null,
        NotificationSoundOption.custom => null,
      };
}

/// Logical notification category used for per-category sound & channel routing.
enum NotificationCategory {
  prayer,
  focus,
  task,
  summary,
}

/// How morning/evening daily summaries are anchored in time.
enum SummaryTimingMode {
  /// Anchored relative to Fajr (morning) or Isha (evening).
  afterPrayer,

  /// Fired at a fixed wall-clock hour/minute chosen by the user.
  fixedTime,
}

/// Configuration for a custom sound picked from the user's device.
class CustomNotificationSound {
  const CustomNotificationSound({
    required this.uri,
    required this.displayName,
    required this.channelVersion,
  });

  /// Content URI (Android MediaStore) or local file path.
  final String uri;
  final String displayName;

  /// Monotonically incremented whenever the user picks a new file so Android 8+
  /// creates a fresh NotificationChannel with the updated sound URI.
  final int channelVersion;

  Map<String, dynamic> toJson() => {
        'uri': uri,
        'displayName': displayName,
        'channelVersion': channelVersion,
      };

  static CustomNotificationSound? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    final uri = raw['uri'];
    final name = raw['displayName'];
    final ver = raw['channelVersion'];
    if (uri is! String || uri.trim().isEmpty) return null;
    return CustomNotificationSound(
      uri: uri,
      displayName: (name is String && name.trim().isNotEmpty)
          ? name.trim()
          : 'custom_sound',
      channelVersion: ver is int && ver > 0 ? ver : 1,
    );
  }
}

/// Builds a stable, Android-8+-compliant channel ID for a category & sound.
String buildNotificationChannelId(
  NotificationCategory category,
  NotificationSoundOption sound, {
  int customVersion = 1,
}) {
  final suffix = sound == NotificationSoundOption.custom
      ? 'custom_v$customVersion'
      : sound.name;
  return 'ribat_${category.name}_$suffix';
}

/// Deterministic daily copy index to rotate notification wording and prevent
/// banner blindness (inspired by Duolingo's copy rotation, kept respectful).
int dailyCopyVariantIndex({
  required DateTime date,
  required int slotSeed,
  required int variantCount,
}) {
  if (variantCount <= 1) return 0;
  final dayKey = date.year * 372 + date.month * 31 + date.day;
  return (dayKey + slotSeed).abs() % variantCount;
}
