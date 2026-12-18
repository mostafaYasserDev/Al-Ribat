// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Ribat';

  @override
  String get appTagline => 'Stay anchored between prayers';

  @override
  String get navProjects => 'Projects';

  @override
  String get navFocus => 'Focus';

  @override
  String get navToday => 'Today';

  @override
  String get navReflections => 'Journal';

  @override
  String get navSettings => 'Settings';

  @override
  String get navAddActivity => 'Add';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionSelectAll => 'Select all';

  @override
  String get actionClearAll => 'Clear';

  @override
  String get actionSearch => 'Search...';

  @override
  String get actionDone => 'Done';

  @override
  String get actionClose => 'Close';

  @override
  String get homeYesterday => 'Yesterday';

  @override
  String get homeTomorrow => 'Tomorrow';

  @override
  String get homeReturnToToday => 'Back to Today';

  @override
  String get homePreviousDay => 'Previous day';

  @override
  String get homeNextDay => 'Next day';

  @override
  String homePastArchiveDays(int days) {
    return 'Past log · ${days}d ago';
  }

  @override
  String homeFuturePlanDays(int days) {
    return 'Upcoming · in ${days}d';
  }

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get brainDumpTitle => 'Mind Clear';

  @override
  String get brainDumpInbox => 'Inbox';

  @override
  String get brainDumpQuickCapture => 'Quick Capture';

  @override
  String get brainDumpAction => 'Capture';

  @override
  String get projectsTitle => 'Projects';

  @override
  String get projectsEmptyTitle => 'No projects yet';

  @override
  String get projectsEmptySubtitle =>
      'Break your bigger goals into calm, clear steps\nyou can move forward every day.';

  @override
  String get projectsTemplatesButton => 'Templates';

  @override
  String get projectsNewButton => 'New Project';

  @override
  String get projectsGeneralTasks => 'General Tasks';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearanceSection => 'Appearance';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeSystem => 'Auto';

  @override
  String get settingsTypographyTitle => 'Language, Fonts & Display';

  @override
  String get settingsLanguageLabel => 'App Language';

  @override
  String get settingsLanguageSystem => 'Follow device';

  @override
  String get settingsFontLabel => 'Font Family';

  @override
  String get settingsTextSizeLabel => 'Text Size';

  @override
  String get settingsNumeralsLabel => 'Numerals';

  @override
  String get settingsNumeralsHint => 'Applies to clocks, dates, and counters';

  @override
  String get settingsShowHijri => 'Show Hijri Date';

  @override
  String get settingsShowHijriHint => 'Shown subtly under the date on Home';

  @override
  String get settingsLivePreview => 'Live Preview';

  @override
  String settingsPreviewSample(String time) {
    return 'Ribat — stay steady with your daily wird $time';
  }

  @override
  String get fontTajawal => 'Tajawal';

  @override
  String get fontCairo => 'Cairo';

  @override
  String get fontIbmPlex => 'IBM Plex Arabic';

  @override
  String get fontThmanyah => 'Thmanyah';

  @override
  String get fontCustom => 'Custom Font';

  @override
  String get scaleCompact => 'Small';

  @override
  String get scaleNormal => 'Default';

  @override
  String get scaleComfortable => 'Comfort';

  @override
  String get scaleLarge => 'Large';
}
