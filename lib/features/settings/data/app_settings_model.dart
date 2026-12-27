import 'dart:convert';

import '../domain/app_settings.dart';
import '../domain/notification_preferences.dart';

T _parseEnum<T extends Enum>(List<T> values, String? name, T fallback) {
  if (name == null) return fallback;
  for (final v in values) {
    if (v.name == name) return v;
  }
  return fallback;
}

Map<String, bool> _parseBoolMap(dynamic raw) {
  if (raw is! Map) return const {};
  final out = <String, bool>{};
  raw.forEach((k, v) {
    if (k is String && k.trim().isNotEmpty && v is bool) {
      out[k.trim()] = v;
    }
  });
  return out;
}

class AppSettingsModel extends AppSettings {
  const AppSettingsModel({
    required super.themeMode,
    required super.prayerMethod,
    required super.notificationsEnabled,
    required super.focusModeEnabled,
    required super.focusLeadMinutes,
    required super.prayerSlotDurationMinutes,
    required super.prayerLocationMode,
    super.asrMadhab = AsrMadhab.shafi,
    super.phasePromptsEnabled = true,
    super.biometricLockEnabled = true,
    super.autoLockTimeoutSeconds = 15,
    super.autoLocalBackupEnabled = false,
    super.autoLocalBackupPath,
    super.manualLatitude,
    super.manualLongitude,
    super.manualLocationLabel,
    super.customQuotes = const [],
    super.quoteDisplayMode = QuoteDisplayMode.rotating,
    super.pinnedQuote,
    super.showHomeQuoteBanner = false,
    super.fontFamily = AppFontFamily.thmanyah,
    super.customFontPath,
    super.customFontName,
    super.textScale = AppTextScale.normal,
    super.numeralSystem = AppNumeralSystem.western,
    super.showHijriDate = true,
    super.language = AppLanguage.ar,
    super.showProjectTasksOnHome = false,
    super.projectHomeVisibility = const {},
    super.prayerEntryNotifEnabled = true,
    super.prayerSound = NotificationSoundOption.calm,
    super.customPrayerSound,
    super.focusCompleteNotifEnabled = true,
    super.focusSound = NotificationSoundOption.chime,
    super.customFocusSound,
    super.taskRemindersEnabled = true,
    super.taskSound = NotificationSoundOption.breeze,
    super.customTaskSound,
    super.muteTasksDuringPrayerWindow = true,
    super.morningSummaryEnabled = true,
    super.morningSummaryMode = SummaryTimingMode.afterPrayer,
    super.morningSummaryOffsetMinutes = 25,
    super.morningSummaryHour = 7,
    super.morningSummaryMinute = 30,
    super.eveningSummaryEnabled = true,
    super.eveningSummaryMode = SummaryTimingMode.afterPrayer,
    super.eveningSummaryOffsetMinutes = 30,
    super.eveningSummaryHour = 21,
    super.eveningSummaryMinute = 30,
    super.quietHoursEnabled = false,
    super.quietStartHour = 23,
    super.quietEndHour = 5,
    super.diagnosticLoggingEnabled = false,
  });

  factory AppSettingsModel.fromEntity(AppSettings settings) {
    return AppSettingsModel(
      themeMode: settings.themeMode,
      prayerMethod: settings.prayerMethod,
      asrMadhab: settings.asrMadhab,
      notificationsEnabled: settings.notificationsEnabled,
      focusModeEnabled: settings.focusModeEnabled,
      phasePromptsEnabled: settings.phasePromptsEnabled,
      focusLeadMinutes: settings.focusLeadMinutes,
      prayerSlotDurationMinutes: settings.prayerSlotDurationMinutes,
      prayerLocationMode: settings.prayerLocationMode,
      biometricLockEnabled: settings.biometricLockEnabled,
      autoLockTimeoutSeconds: settings.autoLockTimeoutSeconds,
      autoLocalBackupEnabled: settings.autoLocalBackupEnabled,
      autoLocalBackupPath: settings.autoLocalBackupPath,
      manualLatitude: settings.manualLatitude,
      manualLongitude: settings.manualLongitude,
      manualLocationLabel: settings.manualLocationLabel,
      customQuotes: settings.customQuotes,
      quoteDisplayMode: settings.quoteDisplayMode,
      pinnedQuote: settings.pinnedQuote,
      showHomeQuoteBanner: settings.showHomeQuoteBanner,
      fontFamily: settings.fontFamily,
      customFontPath: settings.customFontPath,
      customFontName: settings.customFontName,
      textScale: settings.textScale,
      numeralSystem: settings.numeralSystem,
      showHijriDate: settings.showHijriDate,
      language: settings.language,
      showProjectTasksOnHome: settings.showProjectTasksOnHome,
      projectHomeVisibility: settings.projectHomeVisibility,
      prayerEntryNotifEnabled: settings.prayerEntryNotifEnabled,
      prayerSound: settings.prayerSound,
      customPrayerSound: settings.customPrayerSound,
      focusCompleteNotifEnabled: settings.focusCompleteNotifEnabled,
      focusSound: settings.focusSound,
      customFocusSound: settings.customFocusSound,
      taskRemindersEnabled: settings.taskRemindersEnabled,
      taskSound: settings.taskSound,
      customTaskSound: settings.customTaskSound,
      muteTasksDuringPrayerWindow: settings.muteTasksDuringPrayerWindow,
      morningSummaryEnabled: settings.morningSummaryEnabled,
      morningSummaryMode: settings.morningSummaryMode,
      morningSummaryOffsetMinutes: settings.morningSummaryOffsetMinutes,
      morningSummaryHour: settings.morningSummaryHour,
      morningSummaryMinute: settings.morningSummaryMinute,
      eveningSummaryEnabled: settings.eveningSummaryEnabled,
      eveningSummaryMode: settings.eveningSummaryMode,
      eveningSummaryOffsetMinutes: settings.eveningSummaryOffsetMinutes,
      eveningSummaryHour: settings.eveningSummaryHour,
      eveningSummaryMinute: settings.eveningSummaryMinute,
      quietHoursEnabled: settings.quietHoursEnabled,
      quietStartHour: settings.quietStartHour,
      quietEndHour: settings.quietEndHour,
      diagnosticLoggingEnabled: settings.diagnosticLoggingEnabled,
    );
  }

  factory AppSettingsModel.fromJson(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    const defaults = AppSettings.defaults;
    return AppSettingsModel(
      themeMode: _parseEnum(
        AppThemeMode.values,
        json['themeMode'] as String?,
        defaults.themeMode,
      ),
      prayerMethod: _parseEnum(
        PrayerCalculationMethod.values,
        json['prayerMethod'] as String?,
        defaults.prayerMethod,
      ),
      asrMadhab: _parseEnum(
        AsrMadhab.values,
        json['asrMadhab'] as String?,
        defaults.asrMadhab,
      ),
      notificationsEnabled: json['notificationsEnabled'] as bool? ??
          defaults.notificationsEnabled,
      focusModeEnabled:
          json['focusModeEnabled'] as bool? ?? defaults.focusModeEnabled,
      phasePromptsEnabled:
          json['phasePromptsEnabled'] as bool? ?? defaults.phasePromptsEnabled,
      focusLeadMinutes:
          json['focusLeadMinutes'] as int? ?? defaults.focusLeadMinutes,
      prayerSlotDurationMinutes: json['prayerSlotDurationMinutes'] as int? ??
          defaults.prayerSlotDurationMinutes,
      prayerLocationMode: _parseEnum(
        PrayerLocationMode.values,
        json['prayerLocationMode'] as String?,
        defaults.prayerLocationMode,
      ),
      biometricLockEnabled: json['biometricLockEnabled'] as bool? ??
          defaults.biometricLockEnabled,
      autoLockTimeoutSeconds: json['autoLockTimeoutSeconds'] as int? ??
          defaults.autoLockTimeoutSeconds,
      autoLocalBackupEnabled: json['autoLocalBackupEnabled'] as bool? ??
          defaults.autoLocalBackupEnabled,
      autoLocalBackupPath: json['autoLocalBackupPath'] as String?,
      manualLatitude: (json['manualLatitude'] as num?)?.toDouble(),
      manualLongitude: (json['manualLongitude'] as num?)?.toDouble(),
      manualLocationLabel: json['manualLocationLabel'] as String?,
      customQuotes: (json['customQuotes'] as List?)
              ?.whereType<String>()
              .where((s) => s.trim().isNotEmpty)
              .toList() ??
          defaults.customQuotes,
      quoteDisplayMode: _parseEnum(
        QuoteDisplayMode.values,
        json['quoteDisplayMode'] as String?,
        defaults.quoteDisplayMode,
      ),
      pinnedQuote: json['pinnedQuote'] as String?,
      showHomeQuoteBanner:
          json['showHomeQuoteBanner'] as bool? ?? defaults.showHomeQuoteBanner,
      fontFamily: _parseEnum(
        AppFontFamily.values,
        json['fontFamily'] as String?,
        defaults.fontFamily,
      ),
      customFontPath: json['customFontPath'] as String?,
      customFontName: json['customFontName'] as String?,
      textScale: _parseEnum(
        AppTextScale.values,
        json['textScale'] as String?,
        defaults.textScale,
      ),
      numeralSystem: _parseEnum(
        AppNumeralSystem.values,
        json['numeralSystem'] as String?,
        defaults.numeralSystem,
      ),
      showHijriDate: json['showHijriDate'] as bool? ?? defaults.showHijriDate,
      language: _parseEnum(
        AppLanguage.values,
        json['language'] as String?,
        defaults.language,
      ),
      showProjectTasksOnHome: json['showProjectTasksOnHome'] as bool? ??
          defaults.showProjectTasksOnHome,
      projectHomeVisibility: _parseBoolMap(json['projectHomeVisibility']),
      prayerEntryNotifEnabled: json['prayerEntryNotifEnabled'] as bool? ??
          defaults.prayerEntryNotifEnabled,
      prayerSound: _parseEnum(
        NotificationSoundOption.values,
        json['prayerSound'] as String?,
        defaults.prayerSound,
      ),
      customPrayerSound:
          CustomNotificationSound.fromJson(json['customPrayerSound']),
      focusCompleteNotifEnabled: json['focusCompleteNotifEnabled'] as bool? ??
          defaults.focusCompleteNotifEnabled,
      focusSound: _parseEnum(
        NotificationSoundOption.values,
        json['focusSound'] as String?,
        defaults.focusSound,
      ),
      customFocusSound:
          CustomNotificationSound.fromJson(json['customFocusSound']),
      taskRemindersEnabled: json['taskRemindersEnabled'] as bool? ??
          defaults.taskRemindersEnabled,
      taskSound: _parseEnum(
        NotificationSoundOption.values,
        json['taskSound'] as String?,
        defaults.taskSound,
      ),
      customTaskSound:
          CustomNotificationSound.fromJson(json['customTaskSound']),
      muteTasksDuringPrayerWindow:
          json['muteTasksDuringPrayerWindow'] as bool? ??
              defaults.muteTasksDuringPrayerWindow,
      morningSummaryEnabled: json['morningSummaryEnabled'] as bool? ??
          defaults.morningSummaryEnabled,
      morningSummaryMode: _parseEnum(
        SummaryTimingMode.values,
        json['morningSummaryMode'] as String?,
        defaults.morningSummaryMode,
      ),
      morningSummaryOffsetMinutes:
          json['morningSummaryOffsetMinutes'] as int? ??
              defaults.morningSummaryOffsetMinutes,
      morningSummaryHour:
          json['morningSummaryHour'] as int? ?? defaults.morningSummaryHour,
      morningSummaryMinute:
          json['morningSummaryMinute'] as int? ?? defaults.morningSummaryMinute,
      eveningSummaryEnabled: json['eveningSummaryEnabled'] as bool? ??
          defaults.eveningSummaryEnabled,
      eveningSummaryMode: _parseEnum(
        SummaryTimingMode.values,
        json['eveningSummaryMode'] as String?,
        defaults.eveningSummaryMode,
      ),
      eveningSummaryOffsetMinutes:
          json['eveningSummaryOffsetMinutes'] as int? ??
              defaults.eveningSummaryOffsetMinutes,
      eveningSummaryHour:
          json['eveningSummaryHour'] as int? ?? defaults.eveningSummaryHour,
      eveningSummaryMinute:
          json['eveningSummaryMinute'] as int? ?? defaults.eveningSummaryMinute,
      quietHoursEnabled:
          json['quietHoursEnabled'] as bool? ?? defaults.quietHoursEnabled,
      quietStartHour: json['quietStartHour'] as int? ?? defaults.quietStartHour,
      quietEndHour: json['quietEndHour'] as int? ?? defaults.quietEndHour,
      diagnosticLoggingEnabled: json['diagnosticLoggingEnabled'] as bool? ??
          defaults.diagnosticLoggingEnabled,
    );
  }

  String toJson() {
    return jsonEncode({
      'themeMode': themeMode.name,
      'prayerMethod': prayerMethod.name,
      'asrMadhab': asrMadhab.name,
      'notificationsEnabled': notificationsEnabled,
      'focusModeEnabled': focusModeEnabled,
      'phasePromptsEnabled': phasePromptsEnabled,
      'focusLeadMinutes': focusLeadMinutes,
      'prayerSlotDurationMinutes': prayerSlotDurationMinutes,
      'prayerLocationMode': prayerLocationMode.name,
      'biometricLockEnabled': biometricLockEnabled,
      'autoLockTimeoutSeconds': autoLockTimeoutSeconds,
      'autoLocalBackupEnabled': autoLocalBackupEnabled,
      'autoLocalBackupPath': autoLocalBackupPath,
      'manualLatitude': manualLatitude,
      'manualLongitude': manualLongitude,
      'manualLocationLabel': manualLocationLabel,
      'customQuotes': customQuotes,
      'quoteDisplayMode': quoteDisplayMode.name,
      'pinnedQuote': pinnedQuote,
      'showHomeQuoteBanner': showHomeQuoteBanner,
      'fontFamily': fontFamily.name,
      'customFontPath': customFontPath,
      'customFontName': customFontName,
      'textScale': textScale.name,
      'numeralSystem': numeralSystem.name,
      'showHijriDate': showHijriDate,
      'language': language.name,
      'showProjectTasksOnHome': showProjectTasksOnHome,
      'projectHomeVisibility': projectHomeVisibility,
      'prayerEntryNotifEnabled': prayerEntryNotifEnabled,
      'prayerSound': prayerSound.name,
      'customPrayerSound': customPrayerSound?.toJson(),
      'focusCompleteNotifEnabled': focusCompleteNotifEnabled,
      'focusSound': focusSound.name,
      'customFocusSound': customFocusSound?.toJson(),
      'taskRemindersEnabled': taskRemindersEnabled,
      'taskSound': taskSound.name,
      'customTaskSound': customTaskSound?.toJson(),
      'muteTasksDuringPrayerWindow': muteTasksDuringPrayerWindow,
      'morningSummaryEnabled': morningSummaryEnabled,
      'morningSummaryMode': morningSummaryMode.name,
      'morningSummaryOffsetMinutes': morningSummaryOffsetMinutes,
      'morningSummaryHour': morningSummaryHour,
      'morningSummaryMinute': morningSummaryMinute,
      'eveningSummaryEnabled': eveningSummaryEnabled,
      'eveningSummaryMode': eveningSummaryMode.name,
      'eveningSummaryOffsetMinutes': eveningSummaryOffsetMinutes,
      'eveningSummaryHour': eveningSummaryHour,
      'eveningSummaryMinute': eveningSummaryMinute,
      'quietHoursEnabled': quietHoursEnabled,
      'quietStartHour': quietStartHour,
      'quietEndHour': quietEndHour,
      'diagnosticLoggingEnabled': diagnosticLoggingEnabled,
    });
  }
}
