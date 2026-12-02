enum AppThemeMode { dark, light, system }

enum PrayerCalculationMethod {
  muslimWorldLeague,
  egyptian,
  karachi,
  ummAlQura,
  dubai,
}

enum AsrMadhab { shafi, hanafi }

/// Automatic: GPS. Manual: coordinates from location search (geocoding).
enum PrayerLocationMode { automatic, manual }

enum QuoteDisplayMode { rotating, pinned }

class AppSettings {
  const AppSettings({
    required this.themeMode,
    required this.prayerMethod,
    required this.notificationsEnabled,
    required this.focusModeEnabled,
    required this.focusLeadMinutes,
    required this.prayerSlotDurationMinutes,
    required this.prayerLocationMode,
    this.asrMadhab = AsrMadhab.shafi,
    this.phasePromptsEnabled = true,
    this.biometricLockEnabled = true,
    this.autoLockTimeoutSeconds = 15,
    this.autoLocalBackupEnabled = false,
    this.autoLocalBackupPath,
    this.manualLatitude,
    this.manualLongitude,
    this.manualLocationLabel,
    this.customQuotes = const [],
    this.quoteDisplayMode = QuoteDisplayMode.rotating,
    this.pinnedQuote,
    this.showHomeQuoteBanner = false,
  });

  final AppThemeMode themeMode;
  final PrayerCalculationMethod prayerMethod;
  final AsrMadhab asrMadhab;
  final bool notificationsEnabled;
  final bool focusModeEnabled;
  final bool phasePromptsEnabled;
  final int focusLeadMinutes;

  /// Estimated duration of prayer (default one third of an hour = 20 minutes).
  final int prayerSlotDurationMinutes;

  final PrayerLocationMode prayerLocationMode;
  final bool biometricLockEnabled;
  final int autoLockTimeoutSeconds;
  final bool autoLocalBackupEnabled;
  final String? autoLocalBackupPath;
  final double? manualLatitude;
  final double? manualLongitude;
  final String? manualLocationLabel;
  final List<String> customQuotes;
  final QuoteDisplayMode quoteDisplayMode;
  final String? pinnedQuote;
  final bool showHomeQuoteBanner;

  AppSettings copyWith({
    AppThemeMode? themeMode,
    PrayerCalculationMethod? prayerMethod,
    AsrMadhab? asrMadhab,
    bool? notificationsEnabled,
    bool? focusModeEnabled,
    bool? phasePromptsEnabled,
    int? focusLeadMinutes,
    int? prayerSlotDurationMinutes,
    PrayerLocationMode? prayerLocationMode,
    bool? biometricLockEnabled,
    int? autoLockTimeoutSeconds,
    bool? autoLocalBackupEnabled,
    String? autoLocalBackupPath,
    bool clearAutoLocalBackupPath = false,
    double? manualLatitude,
    double? manualLongitude,
    String? manualLocationLabel,
    bool clearManualLocation = false,
    List<String>? customQuotes,
    QuoteDisplayMode? quoteDisplayMode,
    String? pinnedQuote,
    bool clearPinnedQuote = false,
    bool? showHomeQuoteBanner,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      prayerMethod: prayerMethod ?? this.prayerMethod,
      asrMadhab: asrMadhab ?? this.asrMadhab,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      focusModeEnabled: focusModeEnabled ?? this.focusModeEnabled,
      phasePromptsEnabled: phasePromptsEnabled ?? this.phasePromptsEnabled,
      focusLeadMinutes: focusLeadMinutes ?? this.focusLeadMinutes,
      prayerSlotDurationMinutes:
          prayerSlotDurationMinutes ?? this.prayerSlotDurationMinutes,
      prayerLocationMode: prayerLocationMode ?? this.prayerLocationMode,
      biometricLockEnabled: biometricLockEnabled ?? this.biometricLockEnabled,
      autoLockTimeoutSeconds:
          autoLockTimeoutSeconds ?? this.autoLockTimeoutSeconds,
      autoLocalBackupEnabled:
          autoLocalBackupEnabled ?? this.autoLocalBackupEnabled,
      autoLocalBackupPath: clearAutoLocalBackupPath
          ? null
          : (autoLocalBackupPath ?? this.autoLocalBackupPath),
      manualLatitude:
          clearManualLocation ? null : (manualLatitude ?? this.manualLatitude),
      manualLongitude: clearManualLocation
          ? null
          : (manualLongitude ?? this.manualLongitude),
      manualLocationLabel: clearManualLocation
          ? null
          : (manualLocationLabel ?? this.manualLocationLabel),
      customQuotes: customQuotes ?? this.customQuotes,
      quoteDisplayMode: quoteDisplayMode ?? this.quoteDisplayMode,
      pinnedQuote: clearPinnedQuote ? null : (pinnedQuote ?? this.pinnedQuote),
      showHomeQuoteBanner: showHomeQuoteBanner ?? this.showHomeQuoteBanner,
    );
  }

  static const defaults = AppSettings(
    themeMode: AppThemeMode.light,
    prayerMethod: PrayerCalculationMethod.muslimWorldLeague,
    asrMadhab: AsrMadhab.shafi,
    notificationsEnabled: false,
    focusModeEnabled: true,
    phasePromptsEnabled: true,
    focusLeadMinutes: 15,
    prayerSlotDurationMinutes: 20,
    prayerLocationMode: PrayerLocationMode.automatic,
    biometricLockEnabled: true,
    autoLockTimeoutSeconds: 15,
    autoLocalBackupEnabled: false,
    autoLocalBackupPath: null,
    manualLatitude: null,
    manualLongitude: null,
    manualLocationLabel: null,
    customQuotes: [],
    quoteDisplayMode: QuoteDisplayMode.rotating,
    pinnedQuote: null,
    showHomeQuoteBanner: false,
  );
}
