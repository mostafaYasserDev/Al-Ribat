import 'notification_preferences.dart';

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

enum AppFontFamily {
  thmanyah('ثمانية'),
  tajawal('تجوّل'),
  cairo('كايرو'),
  ibmPlexSansArabic('IBM Plex Arabic'),
  rubik('Rubik'),
  custom('خط مخصص');

  const AppFontFamily(this.arabicLabel);
  final String arabicLabel;
}

enum AppTextScale {
  compact('صغير', 0.90),
  normal('عادي', 1.00),
  comfortable('مريح', 1.10),
  large('كبير', 1.20);

  const AppTextScale(this.arabicLabel, this.factor);
  final String arabicLabel;
  final double factor;
}

enum AppNumeralSystem {
  western('123 غربية'),
  arabicIndic('١٢٣ مشرقية');

  const AppNumeralSystem(this.arabicLabel);
  final String arabicLabel;
}

enum AppLanguage {
  system('تلقائي', null),
  ar('العربية', 'ar'),
  en('English', 'en'),
  id('Bahasa Indonesia', 'id'),
  tr('Türkçe', 'tr'),
  fr('Français', 'fr'),
  ur('اردو', 'ur');

  const AppLanguage(this.nativeLabel, this.localeCode);
  final String nativeLabel;
  final String? localeCode;
}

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
    this.fontFamily = AppFontFamily.thmanyah,
    this.customFontPath,
    this.customFontName,
    this.textScale = AppTextScale.normal,
    this.numeralSystem = AppNumeralSystem.western,
    this.showHijriDate = true,
    this.language = AppLanguage.ar,
    this.showProjectTasksOnHome = false,
    this.projectHomeVisibility = const {},
    this.prayerEntryNotifEnabled = true,
    this.prayerSound = NotificationSoundOption.calm,
    this.customPrayerSound,
    this.focusCompleteNotifEnabled = true,
    this.focusSound = NotificationSoundOption.chime,
    this.customFocusSound,
    this.taskRemindersEnabled = true,
    this.taskSound = NotificationSoundOption.breeze,
    this.customTaskSound,
    this.muteTasksDuringPrayerWindow = true,
    this.morningSummaryEnabled = true,
    this.morningSummaryMode = SummaryTimingMode.afterPrayer,
    this.morningSummaryOffsetMinutes = 25,
    this.morningSummaryHour = 7,
    this.morningSummaryMinute = 30,
    this.eveningSummaryEnabled = true,
    this.eveningSummaryMode = SummaryTimingMode.afterPrayer,
    this.eveningSummaryOffsetMinutes = 30,
    this.eveningSummaryHour = 21,
    this.eveningSummaryMinute = 30,
    this.quietHoursEnabled = false,
    this.quietStartHour = 23,
    this.quietEndHour = 5,
    this.diagnosticLoggingEnabled = false,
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
  final AppFontFamily fontFamily;
  final String? customFontPath;
  final String? customFontName;
  final AppTextScale textScale;
  final AppNumeralSystem numeralSystem;
  final bool showHijriDate;
  final AppLanguage language;

  /// Whether project-linked tasks appear on the Home screen by default.
  /// Defaults to `false` so project tasks stay inside Projects only.
  final bool showProjectTasksOnHome;

  /// Optional per-project overrides for Home visibility keyed by trimmed project name.
  final Map<String, bool> projectHomeVisibility;

  // --- Notification & Sound Preferences (v3) ---
  final bool prayerEntryNotifEnabled;
  final NotificationSoundOption prayerSound;
  final CustomNotificationSound? customPrayerSound;
  final bool focusCompleteNotifEnabled;
  final NotificationSoundOption focusSound;
  final CustomNotificationSound? customFocusSound;
  final bool taskRemindersEnabled;
  final NotificationSoundOption taskSound;
  final CustomNotificationSound? customTaskSound;
  final bool muteTasksDuringPrayerWindow;
  final bool morningSummaryEnabled;
  final SummaryTimingMode morningSummaryMode;
  final int morningSummaryOffsetMinutes;
  final int morningSummaryHour;
  final int morningSummaryMinute;
  final bool eveningSummaryEnabled;
  final SummaryTimingMode eveningSummaryMode;
  final int eveningSummaryOffsetMinutes;
  final int eveningSummaryHour;
  final int eveningSummaryMinute;
  final bool quietHoursEnabled;
  final int quietStartHour;
  final int quietEndHour;
  final bool diagnosticLoggingEnabled;

  /// Returns whether tasks belonging to [projectName] should be visible on Home.
  /// General tasks (`null` or blank projectName) are always visible.
  bool isProjectVisibleOnHome(String? projectName) {
    final clean = projectName?.trim();
    if (clean == null || clean.isEmpty) return true;
    return projectHomeVisibility[clean] ?? showProjectTasksOnHome;
  }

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
    AppFontFamily? fontFamily,
    String? customFontPath,
    String? customFontName,
    bool clearCustomFont = false,
    AppTextScale? textScale,
    AppNumeralSystem? numeralSystem,
    bool? showHijriDate,
    AppLanguage? language,
    bool? showProjectTasksOnHome,
    Map<String, bool>? projectHomeVisibility,
    bool? prayerEntryNotifEnabled,
    NotificationSoundOption? prayerSound,
    CustomNotificationSound? customPrayerSound,
    bool clearCustomPrayerSound = false,
    bool? focusCompleteNotifEnabled,
    NotificationSoundOption? focusSound,
    CustomNotificationSound? customFocusSound,
    bool clearCustomFocusSound = false,
    bool? taskRemindersEnabled,
    NotificationSoundOption? taskSound,
    CustomNotificationSound? customTaskSound,
    bool clearCustomTaskSound = false,
    bool? muteTasksDuringPrayerWindow,
    bool? morningSummaryEnabled,
    SummaryTimingMode? morningSummaryMode,
    int? morningSummaryOffsetMinutes,
    int? morningSummaryHour,
    int? morningSummaryMinute,
    bool? eveningSummaryEnabled,
    SummaryTimingMode? eveningSummaryMode,
    int? eveningSummaryOffsetMinutes,
    int? eveningSummaryHour,
    int? eveningSummaryMinute,
    bool? quietHoursEnabled,
    int? quietStartHour,
    int? quietEndHour,
    bool? diagnosticLoggingEnabled,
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
      fontFamily: fontFamily ?? this.fontFamily,
      customFontPath:
          clearCustomFont ? null : (customFontPath ?? this.customFontPath),
      customFontName:
          clearCustomFont ? null : (customFontName ?? this.customFontName),
      textScale: textScale ?? this.textScale,
      numeralSystem: numeralSystem ?? this.numeralSystem,
      showHijriDate: showHijriDate ?? this.showHijriDate,
      language: language ?? this.language,
      showProjectTasksOnHome:
          showProjectTasksOnHome ?? this.showProjectTasksOnHome,
      projectHomeVisibility:
          projectHomeVisibility ?? this.projectHomeVisibility,
      prayerEntryNotifEnabled:
          prayerEntryNotifEnabled ?? this.prayerEntryNotifEnabled,
      prayerSound: prayerSound ?? this.prayerSound,
      customPrayerSound: clearCustomPrayerSound
          ? null
          : (customPrayerSound ?? this.customPrayerSound),
      focusCompleteNotifEnabled:
          focusCompleteNotifEnabled ?? this.focusCompleteNotifEnabled,
      focusSound: focusSound ?? this.focusSound,
      customFocusSound: clearCustomFocusSound
          ? null
          : (customFocusSound ?? this.customFocusSound),
      taskRemindersEnabled: taskRemindersEnabled ?? this.taskRemindersEnabled,
      taskSound: taskSound ?? this.taskSound,
      customTaskSound: clearCustomTaskSound
          ? null
          : (customTaskSound ?? this.customTaskSound),
      muteTasksDuringPrayerWindow:
          muteTasksDuringPrayerWindow ?? this.muteTasksDuringPrayerWindow,
      morningSummaryEnabled:
          morningSummaryEnabled ?? this.morningSummaryEnabled,
      morningSummaryMode: morningSummaryMode ?? this.morningSummaryMode,
      morningSummaryOffsetMinutes:
          morningSummaryOffsetMinutes ?? this.morningSummaryOffsetMinutes,
      morningSummaryHour: morningSummaryHour ?? this.morningSummaryHour,
      morningSummaryMinute: morningSummaryMinute ?? this.morningSummaryMinute,
      eveningSummaryEnabled:
          eveningSummaryEnabled ?? this.eveningSummaryEnabled,
      eveningSummaryMode: eveningSummaryMode ?? this.eveningSummaryMode,
      eveningSummaryOffsetMinutes:
          eveningSummaryOffsetMinutes ?? this.eveningSummaryOffsetMinutes,
      eveningSummaryHour: eveningSummaryHour ?? this.eveningSummaryHour,
      eveningSummaryMinute: eveningSummaryMinute ?? this.eveningSummaryMinute,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietStartHour: quietStartHour ?? this.quietStartHour,
      quietEndHour: quietEndHour ?? this.quietEndHour,
      diagnosticLoggingEnabled:
          diagnosticLoggingEnabled ?? this.diagnosticLoggingEnabled,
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
    fontFamily: AppFontFamily.thmanyah,
    customFontPath: null,
    customFontName: null,
    textScale: AppTextScale.normal,
    numeralSystem: AppNumeralSystem.western,
    showHijriDate: true,
    language: AppLanguage.system,
    showProjectTasksOnHome: false,
    projectHomeVisibility: {},
    prayerEntryNotifEnabled: true,
    prayerSound: NotificationSoundOption.calm,
    customPrayerSound: null,
    focusCompleteNotifEnabled: true,
    focusSound: NotificationSoundOption.chime,
    customFocusSound: null,
    taskRemindersEnabled: true,
    taskSound: NotificationSoundOption.breeze,
    customTaskSound: null,
    muteTasksDuringPrayerWindow: true,
    morningSummaryEnabled: true,
    morningSummaryMode: SummaryTimingMode.afterPrayer,
    morningSummaryOffsetMinutes: 25,
    morningSummaryHour: 7,
    morningSummaryMinute: 30,
    eveningSummaryEnabled: true,
    eveningSummaryMode: SummaryTimingMode.afterPrayer,
    eveningSummaryOffsetMinutes: 30,
    eveningSummaryHour: 21,
    eveningSummaryMinute: 30,
    quietHoursEnabled: false,
    quietStartHour: 23,
    quietEndHour: 5,
    diagnosticLoggingEnabled: false,
  );
}
