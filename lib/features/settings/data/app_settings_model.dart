import 'dart:convert';

import '../domain/app_settings.dart';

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
    });
  }
}
