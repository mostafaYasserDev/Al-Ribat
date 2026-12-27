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
  String get fontRubik => 'Rubik';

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

  @override
  String get settingsSectionPersonalization => 'Personalization';

  @override
  String get settingsSectionPrayer => 'Prayer & Alerts';

  @override
  String get settingsHubPersonalizationSub =>
      'Language, font, quotes, and project visibility';

  @override
  String get settingsHubPrayerAlertsSub =>
      'Location, calculation method, and alerts';

  @override
  String get settingsSectionAi => 'AI Assistant';

  @override
  String get settingsSectionDataSecurity => 'Data & Security';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get settingsAppearanceTitle => 'Appearance & Fonts';

  @override
  String get settingsQuotesTitle => 'Daily Quotes';

  @override
  String get settingsQuotesSubtitle => 'Curated and custom reminders';

  @override
  String get settingsPrayerLocationTitle => 'Prayer & Location';

  @override
  String get settingsNotificationsTitle => 'Notifications & Focus';

  @override
  String get settingsNotificationsSubtitle => 'Adhan alerts and quiet mode';

  @override
  String get settingsAiTitle => 'Ribat AI';

  @override
  String get settingsAiSubtitle => 'Provider setup and privacy controls';

  @override
  String get settingsSyncTitle => 'Sync & Backup';

  @override
  String get settingsSyncSubtitle => 'Google Cloud and JSON backups';

  @override
  String get settingsAppLockTitle => 'App Lock';

  @override
  String get settingsAppLockSubtitle => 'Protect your data with a 4-digit PIN';

  @override
  String get settingsAboutTitle => 'About Ribat';

  @override
  String get settingsAboutSubtitle => 'Version, contact, and privacy policy';

  @override
  String get settingsLocalBackupLabel => 'Ribat — Local Storage';

  @override
  String get settingsLocalBackupHint => 'Local JSON backup available';

  @override
  String get statusEnabled => 'On';

  @override
  String get statusDisabled => 'Off';

  @override
  String get statusActive => 'On';

  @override
  String get statusInactive => 'Off';

  @override
  String get settingsLanguageSubtitleSystem =>
      'Automatically matches your device';

  @override
  String get settingsLanguageSubtitleRtl => 'Right-to-left layout';

  @override
  String get settingsLanguageSubtitleLtr => 'Left-to-right layout';

  @override
  String get settingsFontPickFromDevice =>
      'Import font from device (TTF / OTF)';

  @override
  String get settingsFontPickHint => 'Apply any font file across the whole app';

  @override
  String get settingsFontCustomSaved => 'Custom font saved locally';

  @override
  String get settingsFontRemoved => 'Custom font removed';

  @override
  String get settingsFontError =>
      'Could not load font. Ensure it is TTF or OTF.';

  @override
  String get homeNoPhaseTasksTitle => 'Quiet for this prayer window';

  @override
  String get homeNoPhaseTasksSubtitle =>
      'Add a wird, sunnah, or task to anchor your time.';

  @override
  String get homeAddActivityNow => 'Add activity';

  @override
  String get homeIndependentTasks => 'Anytime Tasks';

  @override
  String get homeAllDone => 'Done';

  @override
  String get homeAdd => 'Add';

  @override
  String get brainDumpSubtitle => 'Write any thought or task freely';

  @override
  String homeRibatAfterPrayer(String prayer) {
    return 'After $prayer';
  }

  @override
  String homeRemainingToPrayer(String remaining, String prayer) {
    return '$remaining until $prayer';
  }

  @override
  String homeUntilAdhanLabel(String prayer) {
    return 'until $prayer';
  }

  @override
  String homeFromToPrayer(String from, String to) {
    return '$from to $to: ';
  }

  @override
  String homeRemainingShort(String remaining) {
    return '$remaining left';
  }

  @override
  String homePrayerWindowTasks(String prayer) {
    return '$prayer Tasks';
  }

  @override
  String homeAddToPrayer(String prayer) {
    return 'Add to $prayer';
  }

  @override
  String get statsTitle => 'Insights';

  @override
  String get focusFullScreen => 'Focus full screen';

  @override
  String get focusHistory => 'Session history';

  @override
  String get reflectionsNew => 'New note';

  @override
  String get locationManual => 'Manual';

  @override
  String get locationAutoGps => 'Auto GPS';

  @override
  String get accountGoogle => 'Google Account';

  @override
  String get accountCloudConnected => 'Cloud sync connected';

  @override
  String get accountTapToConnect => 'Tap to connect Google & sync';

  @override
  String get homeActivityAdded => 'Activity added';

  @override
  String homeActivityAddedForDay(String date) {
    return 'Added for $date';
  }

  @override
  String get homeNoPrayerData => 'Prayer times are unavailable today.';

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get projectsBulkAssignTooltip => 'Organize tasks into projects';

  @override
  String get projectsTemplatesTooltip => 'Starter templates';

  @override
  String projectsCreatedMessage(String name) {
    return 'Project \"$name\" created.';
  }

  @override
  String deleteActivityTitle(String title) {
    return 'Delete \"$title\"';
  }

  @override
  String get deleteActivitySubtitle => 'Choose how to handle this activity:';

  @override
  String get deleteSkipTodayTitle => 'Skip today only';

  @override
  String get deleteSkipTodaySubtitle => 'Hidden today, returns tomorrow';

  @override
  String get deleteEndFutureTitle => 'Stop from today onward';

  @override
  String get deleteEndFutureSubtitle => 'Keeps past history, stops future days';

  @override
  String get deleteForeverTitle => 'Delete permanently';

  @override
  String get deleteForeverSubtitle => 'Remove this activity and all history';

  @override
  String get statsGuideTitle => 'Reading Your Stats';

  @override
  String get statsGuideRingTitle => 'Weekly Commitment Ring';

  @override
  String get statsGuideRingDesc =>
      'Measures what you completed out of everything due this week.';

  @override
  String get statsGuideStreakTitle => 'Streak';

  @override
  String get statsGuideStreakDesc =>
      'Consecutive days of progress; small steady steps last.';

  @override
  String get statsGuideMapTitle => 'Weekly Pulse & Prayer Map';

  @override
  String get statsGuideMapDesc =>
      'Shows your peak days and which prayer window brings the best focus.';

  @override
  String get statsGuideSkipTitle => 'Most Skipped';

  @override
  String get statsGuideSkipDesc =>
      'A gentle cue to simplify this item or move it to a better window.';

  @override
  String get focusMiniPaused => 'Paused · Tap to expand';

  @override
  String get focusMiniActive => 'Focus session running';

  @override
  String get focusZenNoSession => 'No active session';

  @override
  String get focusZenBack => 'Go back';

  @override
  String get focusZenPaused => 'Paused';

  @override
  String get focusZenActive => 'Focus Mode';

  @override
  String focusZenLinked(String title) {
    return 'Linked to: $title';
  }

  @override
  String get focusModeUntilPrayer => 'Until Prayer';

  @override
  String get focusModeTimer => 'Timer';

  @override
  String get focusModeOpen => 'Open focus';

  @override
  String focusModeUntilDesc(String prayer, String time, String remaining) {
    return 'Anchored until $prayer ($time) · $remaining left';
  }

  @override
  String get focusModeUntilFallback =>
      'Automatically counts down to the next prayer';

  @override
  String get focusModeTimerDesc =>
      'Pick a preset or customize hours and minutes';

  @override
  String get focusModeOpenDesc => 'Count up freely with no time limit';

  @override
  String get focusEndTitle => 'End Session';

  @override
  String get focusEndMessage =>
      'Save the minutes completed so far or discard this session?';

  @override
  String get focusEndSave => 'Save & finish';

  @override
  String get focusEndSaveSubtitle => 'Log completed time in your history';

  @override
  String get focusEndDiscard => 'Discard without saving';

  @override
  String get focusEndKeepGoing => 'Keep focusing';

  @override
  String get focusResume => 'Resume';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusFinish => 'End';

  @override
  String get focusHistoryTitle => 'Focus History';

  @override
  String focusHistoryToday(String duration) {
    return 'Today: $duration';
  }

  @override
  String get focusHistoryEmptyTitle => 'No sessions recorded yet';

  @override
  String get focusHistoryEmptySubtitle =>
      'Start your first focus session to see it here.';

  @override
  String focusHistoryDeleted(String name) {
    return 'Deleted session \"$name\".';
  }

  @override
  String focusTileActualPlanned(String actual, String planned) {
    return 'Done: $actual · Planned: $planned';
  }

  @override
  String focusTileDuration(String actual) {
    return 'Duration: $actual';
  }

  @override
  String get focusTileDeleteTooltip => 'Delete session';

  @override
  String get focusCompleteAutoNote => 'Completed a calm focus session';

  @override
  String focusCompleteContextPrefix(String name) {
    return 'Focus: $name';
  }

  @override
  String get focusCompleteTitleTarget => 'Well done! Session completed';

  @override
  String get focusCompleteTitleSaved => 'Session saved';

  @override
  String focusCompleteSummary(String duration, String name) {
    return 'Completed $duration of focus on \"$name\"';
  }

  @override
  String focusCompleteLinkedBadge(String title) {
    return '✓ Linked to: $title';
  }

  @override
  String get focusCompleteLinkButton => 'Link to one of today\'s tasks';

  @override
  String focusCompleteMeasurableNote(String unit) {
    return 'Note: this task tracks $unit; the session will be logged without changing its counter.';
  }

  @override
  String get focusCompleteMoodPrompt => 'How did this session feel? (optional)';

  @override
  String get focusCompleteNoteHint =>
      'Capture a quick reflection or thought...';

  @override
  String get focusCompleteAddReflection => 'Add mood or note (optional)';

  @override
  String get reflectionEditHistoryTitle => 'Edit history';

  @override
  String get reflectionEditHistoryEmpty => 'No previous edits for this entry.';

  @override
  String get reflectionFullViewTitle => 'Full entry';

  @override
  String get reflectionHistoryButton => 'History';

  @override
  String get reflectionDeleteTitle => 'Delete reflection?';

  @override
  String get reflectionDeleteMessage =>
      'This note will be removed from your journal. You can undo right after.';

  @override
  String get reflectionQuickHint => 'Write a thought or reflection…';

  @override
  String get reflectionCardTodayTitle => 'Today\'s reflection';

  @override
  String get reflectionCardNoNotes => 'No text notes added.';

  @override
  String get reflectionCardEdit => 'Edit reflection';

  @override
  String get reflectionCardEndOfDayTitle => 'End-of-day reflection';

  @override
  String reflectionCardStreak(int count) {
    return 'Streak: $count';
  }

  @override
  String get reflectionCardMoodPrompt => 'How are you feeling today?';

  @override
  String get reflectionCardNotesPrompt => 'What stood out or went well today?';

  @override
  String get reflectionCardNotesHint =>
      'Write your wins, gratitude, or what you learned...';

  @override
  String get reflectionCardSave => 'Save reflection';

  @override
  String get reflectionMoodPickerTitle => 'Choose moods';

  @override
  String get reflectionMoodPickerHint => 'Select one or more';

  @override
  String reflectionMoodPickerCount(int selected, int total) {
    return '$selected of $total selected';
  }

  @override
  String get reflectionMoodPickerClear => 'Clear';

  @override
  String get reflectionProjectLinkTitle => 'Link note to project';

  @override
  String get reflectionProjectUnlink => 'Unlink project';

  @override
  String get reflectionProjectLinkedBadge => 'Currently linked ✓';

  @override
  String get projectCreateAction => 'Create';

  @override
  String get projectNameHint => 'Project name (e.g. Quran Goal)…';

  @override
  String get projectDescHint => 'Description or main goal (optional)';

  @override
  String get projectIconColorLabel => 'Icon & Color';

  @override
  String get moodHappy => 'Happy';

  @override
  String get moodCalm => 'Calm';

  @override
  String get moodGrateful => 'Grateful';

  @override
  String get moodExcited => 'Excited';

  @override
  String get moodTired => 'Tired';

  @override
  String get moodStressed => 'Stressed';

  @override
  String get moodSad => 'Sad';

  @override
  String get moodPeaceful => 'At Peace';

  @override
  String get moodReverent => 'Humbled';

  @override
  String get moodOptimistic => 'Hopeful';

  @override
  String get moodDistracted => 'Scattered';

  @override
  String get moodRegretful => 'Remorseful';

  @override
  String get reflectionPrompt1 =>
      'Which blessing are you most grateful to Allah for today?';

  @override
  String get reflectionPrompt2 =>
      'When did you feel the most serenity between prayers?';

  @override
  String get reflectionPrompt3 =>
      'What did you learn today that you want to remember?';

  @override
  String get reflectionPrompt4 =>
      'What du\'a has been on your heart these days?';

  @override
  String get reflectionPrompt5 =>
      'How can you make tomorrow closer to Allah\'s pleasure?';

  @override
  String get reflectionEntryOptionsTitle => 'Reflection options';

  @override
  String get reflectionEntryPin => 'Pin reflection';

  @override
  String get reflectionEntryUnpin => 'Unpin reflection';

  @override
  String get reflectionEntryCopy => 'Copy text';

  @override
  String get reflectionEntryShare => 'Share reflection';

  @override
  String get reflectionEntryCopied => 'Reflection copied.';

  @override
  String get reflectionEntryCopiedForShare => 'Reflection copied for sharing.';

  @override
  String get reflectionEntryMoodLogOnly => 'Mood check-in';

  @override
  String get reflectionEditorNewAutosave => 'New reflection · Auto-save';

  @override
  String reflectionEditorPrayerPrefix(Object phase) {
    return '$phase window';
  }

  @override
  String get reflectionEditorBackTooltip => 'Back and save';

  @override
  String get reflectionEditorPinTooltip => 'Pin to top';

  @override
  String get reflectionEditorHistorySubtitle => 'View previous revisions';

  @override
  String get reflectionEditorDeleteTitle => 'Delete reflection';

  @override
  String get reflectionEditorDeleteSubtitle =>
      'Permanently remove this reflection';

  @override
  String get reflectionEditorDeleted => 'Reflection deleted.';

  @override
  String get reflectionEditorTitleHint => 'Title (optional)';

  @override
  String get reflectionEditorBodyHint => 'Write your reflection calmly…';

  @override
  String reflectionEditorMoodsCount(Object count) {
    return 'Moods ($count)';
  }

  @override
  String get reflectionEditorAddMood => 'Add mood';

  @override
  String get reflectionEditorProjectSelected => 'Project ✓';

  @override
  String get reflectionEditorLinkProject => 'Link project';

  @override
  String get reflectionEditorSaving => 'Saving…';

  @override
  String get reflectionEditorEditing => 'Editing…';

  @override
  String get reflectionEditorSaved => 'Saved';

  @override
  String reflectionEditorWordCount(int count) {
    return '$count words';
  }

  @override
  String get reflectionStarterPrompt1 =>
      'What blessing are you grateful for today?';

  @override
  String get reflectionStarterPrompt2 =>
      'A lesson or thought that stood out today';

  @override
  String get reflectionStarterPrompt3 =>
      'A du\'a or intention in your heart right now';

  @override
  String get reflectionShareTitle => 'Share reflection';

  @override
  String get reflectionShareSubtitle =>
      'Design an elegant card or copy as formatted text';

  @override
  String get reflectionShareStyleCream => 'Warm Paper';

  @override
  String get reflectionShareStyleEmerald => 'Ribat Emerald';

  @override
  String get reflectionShareStyleMidnight => 'Midnight Calm';

  @override
  String get reflectionShareStyleMood => 'Mood Tint';

  @override
  String get reflectionShareStyleMinimal => 'Pure Minimal';

  @override
  String get reflectionShareRatioAuto => 'Auto';

  @override
  String get reflectionShareRatioSquare => 'Square 1:1';

  @override
  String get reflectionShareRatioStory => 'Story 9:16';

  @override
  String get reflectionShareShowTitle => 'Title';

  @override
  String get reflectionShareShowDate => 'Date';

  @override
  String get reflectionShareShowPrayer => 'Prayer';

  @override
  String get reflectionShareShowMood => 'Mood';

  @override
  String get reflectionShareShowProject => 'Project';

  @override
  String get reflectionShareShowBrand => 'Ribat signature';

  @override
  String get reflectionShareAsImageBtn => 'Share as PNG image';

  @override
  String get reflectionShareAsTextBtn => 'Share text';

  @override
  String get reflectionShareCopyTextBtn => 'Copy text';

  @override
  String get reflectionShareImageErr =>
      'Could not generate the card image on this device.';

  @override
  String get reflectionSharePreviewSection => 'Live preview';

  @override
  String get reflectionShareTemplateSection => 'Template & size';

  @override
  String get reflectionSharePrivacySection => 'Show in share';

  @override
  String get reflectionHistoryViewModeTitle => 'View layout';

  @override
  String get reflectionHistorySearchHint =>
      'Search notes, titles, projects, or prayer…';

  @override
  String reflectionHistorySearchCount(Object count) {
    return 'Results: $count';
  }

  @override
  String get reflectionHistoryFilterAll => 'All';

  @override
  String get reflectionHistoryFilterPinned => 'Pinned';

  @override
  String get reflectionHistorySectionOther => 'Others';

  @override
  String get reflectionHistoryNoResults => 'No matching reflections found.';

  @override
  String get reflectionHistoryClearSearch => 'Clear search';

  @override
  String get reflectionHistoryEmptyTitle =>
      'Tap \"Write a reflection\" above to begin';

  @override
  String get reflectionHistoryEmptySubtitle =>
      'A quiet space for your daily reflections anchored to prayer.';

  @override
  String get reflectionViewGrid => 'Grid';

  @override
  String get reflectionViewGridSub => 'Two-column side-by-side cards';

  @override
  String get reflectionViewList => 'List';

  @override
  String get reflectionViewListSub =>
      'Full-width cards for comfortable reading';

  @override
  String get reflectionViewTimeline => 'Timeline';

  @override
  String get reflectionViewTimelineSub => 'Grouped by days and prayer times';

  @override
  String get reflectionViewCompact => 'Compact';

  @override
  String get reflectionViewCompactSub => 'Quick titles in a grouped list';

  @override
  String get reflectionDefaultLabel => 'Reflection';

  @override
  String get dayToday => 'Today';

  @override
  String get dayYesterday => 'Yesterday';

  @override
  String get brainDumpCloseTooltip => 'Close';

  @override
  String get brainDumpTabCapture => 'Quick capture';

  @override
  String get brainDumpTabInbox => 'Inbox';

  @override
  String brainDumpTabInboxCount(Object count) {
    return 'Inbox ($count)';
  }

  @override
  String get brainDumpHint =>
      'Pour out everything on your mind freely…\ne.g. Call Ahmad after Asr, buy a charger tomorrow, new video idea';

  @override
  String get brainDumpEmptyWarning => 'Write what is on your mind first.';

  @override
  String get brainDumpSavedInbox => 'Saved to Inbox.';

  @override
  String get brainDumpTriageEmptyWarning => 'Write at least a word to sort.';

  @override
  String get brainDumpTriageUnclearWarning =>
      'Please write clearer text to sort.';

  @override
  String brainDumpAppliedAll(Object count) {
    return 'Sorted and added $count items ✨';
  }

  @override
  String brainDumpApprovedSingle(Object title) {
    return 'Added \"$title\" ✓';
  }

  @override
  String brainDumpApprovedCount(Object count) {
    return 'Added $count items ✓';
  }

  @override
  String get brainDumpTimeNow => 'Just now';

  @override
  String brainDumpTimeMinsAgo(Object count) {
    return '${count}m ago';
  }

  @override
  String brainDumpTimeHoursAgo(Object count) {
    return '${count}h ago';
  }

  @override
  String get brainDumpBtnSave => 'Save';

  @override
  String get brainDumpBtnAnalyzing => 'Sorting…';

  @override
  String get brainDumpBtnSmartTriageAi => 'Smart sort (AI)';

  @override
  String get brainDumpBtnSmartTriage => 'Smart sort';

  @override
  String brainDumpSuggestionsTitle(Object count) {
    return 'Suggested plan ($count)';
  }

  @override
  String get brainDumpSourceAi => 'AI sorted';

  @override
  String get brainDumpSourceFallback => 'Local (AI unavailable)';

  @override
  String get brainDumpSourceLocal => 'Instant local sort';

  @override
  String get brainDumpBtnApplying => 'Adding…';

  @override
  String brainDumpBtnApplyAll(Object count) {
    return 'Approve & add all ($count)';
  }

  @override
  String get brainDumpInboxEmptyTitle => 'Inbox is empty';

  @override
  String get brainDumpInboxEmptySubtitle =>
      'Anything you save from Quick capture appears here to sort calmly later.';

  @override
  String brainDumpInboxTriageAll(Object count) {
    return 'Sort all together ($count)';
  }

  @override
  String get brainDumpInboxDeleted => 'Item deleted.';

  @override
  String get brainDumpInboxApprove => 'Approve';

  @override
  String get brainDumpInboxTriage => 'Sort';

  @override
  String get brainDumpEditSavedTitle => 'Edit saved note';

  @override
  String get triageNoPrayer => 'No prayer';

  @override
  String get triageNoPrayerLong => 'Unlinked from prayer';

  @override
  String triageBeforePrayer(Object phase) {
    return 'Before $phase';
  }

  @override
  String triageAfterPrayer(Object phase) {
    return 'After $phase';
  }

  @override
  String get triageScheduleDaily => 'Daily';

  @override
  String get triageScheduleWeekly => 'Weekly';

  @override
  String triageScheduleWeeklyCount(Object count) {
    return 'Weekly ($count)';
  }

  @override
  String get triageScheduleWeeklyPick => 'Weekly (pick days)';

  @override
  String get triageScheduleMonthly => 'Monthly';

  @override
  String get triageScheduleOpen => 'Open';

  @override
  String get triageScheduleOpenLong => 'Open (no date)';

  @override
  String get triageScheduleTomorrow => 'Tomorrow';

  @override
  String get triageScheduleTodayOnce => 'Today (once)';

  @override
  String get triageScheduleTomorrowOnce => 'Tomorrow (once)';

  @override
  String get triageProjectLabel => 'Project';

  @override
  String get triageNoProject => 'No project';

  @override
  String get triageCreateProject => 'Create new project';

  @override
  String get triageProjectNameHint => 'Project name…';

  @override
  String get triageEditTextTitle => 'Edit text';

  @override
  String get triageEditTextHint => 'Write text…';

  @override
  String get weekdaySatShort => 'S';

  @override
  String get weekdaySunShort => 'S';

  @override
  String get weekdayMonShort => 'M';

  @override
  String get weekdayTueShort => 'T';

  @override
  String get weekdayWedShort => 'W';

  @override
  String get weekdayThuShort => 'T';

  @override
  String get weekdayFriShort => 'F';

  @override
  String focusStartRibatTitle(Object context) {
    return 'Ribat: $context';
  }

  @override
  String focusStartUntilPrayerTitle(Object prayer) {
    return 'Focus until $prayer';
  }

  @override
  String get focusStartSessionDefault => 'Focus session';

  @override
  String focusStartPomodoroPrefix(Object context) {
    return 'Pomodoro: $context';
  }

  @override
  String get focusStartPomodoroDefault => 'Pomodoro focus';

  @override
  String get focusStartOpenDefault => 'Open focus';

  @override
  String get focusStartButton => 'Start focusing now';

  @override
  String get focusTodaySummaryEmpty => 'No focus sessions yet today';

  @override
  String focusTodaySummaryCount(Object count, Object minutes) {
    return 'Today: $count sessions · ${minutes}m focused';
  }

  @override
  String get focusLinkButtonDefault => 'Link session to a task or project';

  @override
  String focusLinkTasksTab(Object count) {
    return 'Today ($count)';
  }

  @override
  String focusLinkProjectsTab(Object count) {
    return 'Projects ($count)';
  }

  @override
  String get focusLinkNoTasks => 'No tasks scheduled for today';

  @override
  String get focusLinkNoProjects => 'No projects added yet';

  @override
  String focusLinkGoalPrefix(Object target, Object unit) {
    return 'Goal: $target $unit';
  }

  @override
  String get focusLinkGoalTimeHint => ' (auto-tracked time)';

  @override
  String get focusLinkGoalLogHint => ' (logged to history)';

  @override
  String get focusLinkDailyTaskFallback => 'Daily task';

  @override
  String focusLinkProjectCountOne(Object count) {
    return '$count linked task';
  }

  @override
  String focusLinkProjectCountMany(Object count) {
    return '$count linked tasks';
  }

  @override
  String get focusLinkedProjectLabel => 'Linked project';

  @override
  String get focusLinkedTaskLabel => 'Linked task';

  @override
  String get focusUnlinkTooltip => 'Unlink';

  @override
  String get focusPreset15m => '15m';

  @override
  String get focusPreset25mPomo => '25m Pomodoro';

  @override
  String get focusPreset45m => '45m';

  @override
  String get focusPreset1h => '1h';

  @override
  String get focusPreset1h30m => '1h 30m';

  @override
  String get focusPreset2h => '2h';

  @override
  String get focusCustomDurationTitle => 'Set session duration';

  @override
  String get focusUnitHours => 'Hours';

  @override
  String get focusUnitMinutes => 'Minutes';

  @override
  String get focusUnitSeconds => 'Seconds';

  @override
  String get focusApplyDuration => 'Apply duration';

  @override
  String get focusCustomizeDurationBtn => 'Customize hours, minutes & seconds';

  @override
  String get focusHeaderActiveDefault => 'Focus session in progress';

  @override
  String focusHeaderUntilPrayer(Object prayer) {
    return 'Focus until $prayer';
  }

  @override
  String get focusHeaderUntilAdhan => 'Focus until Adhan';

  @override
  String get focusHeaderOpenStopwatch => 'Open stopwatch';

  @override
  String get focusHeaderPomodoroSmart =>
      'Smart Pomodoro (25m focus + 5m break)';

  @override
  String get focusHeaderCustomTimer => 'Custom timer';

  @override
  String get focusSubOpenActive => 'Open time — stay focused until you finish';

  @override
  String get focusSubPausedHint => 'Tap resume to continue';

  @override
  String get focusSubActiveNow => 'Session active now';

  @override
  String focusSubAdhanDuration(Object duration, Object time) {
    return 'Adhan $time · Duration: $duration';
  }

  @override
  String get focusSubOpenIdle => 'Counts elapsed time upwards with no limit';

  @override
  String focusSubSelectedDuration(Object duration) {
    return 'Selected duration: $duration';
  }

  @override
  String focusShortHour(Object n) {
    return '${n}h';
  }

  @override
  String focusShortMinute(Object n) {
    return '${n}m';
  }

  @override
  String focusShortSecond(Object n) {
    return '${n}s';
  }

  @override
  String get statsYourConsistency => 'Consistency';

  @override
  String get statsWeeklyConsistencyTitle => 'Weekly consistency';

  @override
  String get statsNoDueThisWeek => 'No tasks scheduled this week yet';

  @override
  String statsDoneOfDue(Object done, Object due) {
    return 'Completed $done of $due due tasks';
  }

  @override
  String statsStreakDays(Object count) {
    return 'Streak: $count days';
  }

  @override
  String get statsSmartInsightsTitle => 'Smart insights';

  @override
  String statsMostProductiveTime(Object phase) {
    return 'Most blessed & productive window: $phase';
  }

  @override
  String statsMostSkippedHint(Object title) {
    return 'Most skipped: \"$title\" — try lowering the goal or moving its time';
  }

  @override
  String get statsWeeklyPulseTitle => 'Weekly pulse';

  @override
  String get statsWeeklyActivitiesTitle => 'Weekly activities';

  @override
  String statsMonthPrefix(Object count) {
    return 'Month: $count';
  }

  @override
  String get statsFocusMinutesTitle => 'Focus minutes';

  @override
  String statsSessionsCompleted(Object count) {
    return '$count sessions completed';
  }

  @override
  String get statsMonthlyReflectionsTitle => 'Monthly reflections';

  @override
  String get statsMonthlyReflectionsSub => 'Writing & review';

  @override
  String get statsIndependentTitle => 'Open tasks';

  @override
  String get statsIndependentSub => 'Outside prayer windows';

  @override
  String get statsPrayerDistributionTitle => 'Completion by prayer window';

  @override
  String get statsScopeProjects => 'Projects';

  @override
  String get statsScopeActivities => 'Activities';

  @override
  String get statsNoProjectsTitle => 'No projects yet';

  @override
  String get statsNoProjectsSub =>
      'Create a project or link activities to see stats here.';

  @override
  String statsProjectWeeklySummary(Object done, Object due, Object total) {
    return '$total tasks • Done $done of $due this week';
  }

  @override
  String statsProjectMonthlyTotal(Object count) {
    return 'Monthly total: $count completed';
  }

  @override
  String get statsProjectGroupsDistribution => 'Completion by group';

  @override
  String get statsNoActivitiesTitle => 'No activities yet';

  @override
  String get statsNoActivitiesSub =>
      'Add an activity or daily habit to track its details here.';

  @override
  String get statsSearchActivityHint => 'Search by activity name...';

  @override
  String get statsSearchActivityShortHint => 'Search activity…';

  @override
  String get statsNoMatchingActivitiesTitle => 'No matching activities';

  @override
  String get statsNoMatchingActivitiesSub =>
      'Try different words or clear the search box.';

  @override
  String statsActivityWeeklyDone(Object done, Object due) {
    return 'Completed $done of $due this week';
  }

  @override
  String statsTotalCompletedAllTime(Object count) {
    return 'Total completed: $count';
  }

  @override
  String statsTotalSkippedAllTime(Object count) {
    return 'Skipped: $count';
  }

  @override
  String get statsWeeklyNumericProgress => 'Numeric progress this week';

  @override
  String get projectGroupAddTitle => 'Add group or area';

  @override
  String get projectGroupNameLabel => 'Group name *';

  @override
  String get projectGroupNameHint => 'e.g. Engineering, Marketing...';

  @override
  String get projectGroupDescLabel => 'Description (optional)';

  @override
  String get projectGroupDescHint =>
      'e.g. Everything related to development...';

  @override
  String get projectGroupAdding => 'Adding…';

  @override
  String get projectGroupAddBtn => 'Add';

  @override
  String get projectRenameEmptyErr => 'Please enter the new project name.';

  @override
  String get projectRenameDuplicateErr =>
      'Another project already has this name.';

  @override
  String get projectRenameFailedErr =>
      'Could not rename project. Please try again.';

  @override
  String get projectRenameTitle => 'Rename project';

  @override
  String get projectRenameNewLabel => 'New name';

  @override
  String get projectRenameSaving => 'Saving…';

  @override
  String get projectDeleteWithTasksDone => 'Project and all its tasks deleted.';

  @override
  String get projectDeleteKeepTasksDone =>
      'Project deleted; tasks kept as general.';

  @override
  String projectDeleteTitle(Object name) {
    return 'Delete \"$name\"';
  }

  @override
  String get projectDeleteChooseMsg =>
      'Choose what to do with this project\'s tasks:';

  @override
  String get projectDeleteKeepTasksBtn =>
      'Delete project & keep tasks unlinked';

  @override
  String get projectDeleteDeleting => 'Deleting…';

  @override
  String get projectDeleteAllTasksBtn => 'Delete project & all its tasks';

  @override
  String get activityRepOnce => 'Once';

  @override
  String get activityRepOpenLong => 'Open (until completed)';

  @override
  String get activityUndoDone => 'Undo completion';

  @override
  String get activityMarkDone => 'Mark complete';

  @override
  String get activityAddProgress => 'Add progress';

  @override
  String get activityUnskip => 'Undo skip';

  @override
  String get activitySkipToday => 'Skip today';

  @override
  String get activityEdit => 'Edit activity';

  @override
  String get activityDelete => 'Delete activity';

  @override
  String activityDoneSnack(Object title) {
    return 'Completed \"$title\" ✓';
  }

  @override
  String activityUndoneSnack(Object title) {
    return 'Unmarked \"$title\"';
  }

  @override
  String activityProgressAddedSnack(Object title, Object unit, Object value) {
    return 'Added $value $unit to \"$title\"';
  }

  @override
  String activitySkippedTodaySnack(Object title) {
    return 'Skipped \"$title\" for today.';
  }

  @override
  String activityStoppedFutureSnack(Object title) {
    return 'Stopped \"$title\" for future days.';
  }

  @override
  String activityDeletedSnack(Object title) {
    return 'Deleted \"$title\".';
  }

  @override
  String get activityFreeTask => 'Open activity';

  @override
  String get activityNewTitle => 'New activity';

  @override
  String get activityTemplatesBtn => 'Templates';

  @override
  String activityAddPastNotice(Object date) {
    return 'This activity will be added to $date\'s log';
  }

  @override
  String activityAddFutureNotice(Object date) {
    return 'This activity will start on $date';
  }

  @override
  String get activityTitleHint => 'Activity or task name…';

  @override
  String get activityNotesHint => 'Extra notes or intention (optional)';

  @override
  String get activitySectionPrayerTime => 'Prayer & timing';

  @override
  String get activityAfterPrayer => 'After prayer';

  @override
  String get activityBeforePrayer => 'Before prayer';

  @override
  String get activityFreeTimeTitle => 'Open activity time';

  @override
  String get activitySectionRepeat => 'Repeat schedule';

  @override
  String get activitySectionExtra => 'More options';

  @override
  String get activityMeasurableTitle => 'Measurable numeric goal';

  @override
  String get activityMeasurableSub => 'e.g. 20 pages, 15 minutes';

  @override
  String get activityCustomReminderTitle => 'Custom reminder';

  @override
  String get activityCustomReminderTimeTitle => 'Custom reminder time';

  @override
  String activityCustomReminderValue(Object time) {
    return 'At $time  (edit)';
  }

  @override
  String get activityLinkProjectTitle => 'Link to project';

  @override
  String get activityAppearanceTitle => 'Icon & color';

  @override
  String get activityOpenRepeatDesc =>
      'Open task — stays visible daily until you finish it';

  @override
  String activityOnceRepeatDate(Object date) {
    return 'Scheduled for: $date';
  }

  @override
  String get wordBefore => 'Before';

  @override
  String get wordAfter => 'After';

  @override
  String projectRenamedSnack(Object name) {
    return 'Project renamed to \"$name\".';
  }

  @override
  String get projectNotFound => 'Project not found or deleted.';

  @override
  String get projectAddExistingTasks => 'Add existing tasks';

  @override
  String get projectDeleteMenuLabel => 'Delete project';

  @override
  String get projectEmptyGroupsTitle => 'No groups in this project yet';

  @override
  String get projectEmptyGroupsSub =>
      'Add your first group to organize tasks inside';

  @override
  String get projectGeneralTasks => 'General tasks';

  @override
  String get projectGeneralTasksSub => 'Tasks not linked to a specific group';

  @override
  String projectTaskAddedTo(Object target) {
    return 'Task added to $target.';
  }

  @override
  String projectGroupRenamedSnack(Object name) {
    return 'Group renamed to \"$name\"';
  }

  @override
  String get projectGroupDeletedSnack =>
      'Group deleted; tasks moved to General.';

  @override
  String get projectGroupEditTitle => 'Rename group';

  @override
  String get projectGroupNewNameHint => 'New group name…';

  @override
  String get projectGroupDeleteTooltip => 'Delete group (keep tasks)';

  @override
  String get projectAddNewGroupCard => 'Add new group or area';

  @override
  String get bulkAssignPickProjectErr =>
      'Select a project or type a new name first.';

  @override
  String get bulkAssignPickTaskErr => 'Select at least one task to move.';

  @override
  String bulkAssignDoneSnack(Object count, Object project) {
    return 'Moved $count tasks to \"$project\".';
  }

  @override
  String get bulkAssignTitle => 'Assign tasks to project';

  @override
  String get bulkAssignSubtitle =>
      'Select tasks and move them together, keeping history';

  @override
  String get bulkAssignTargetProject => 'Target project';

  @override
  String get bulkAssignNewProject => 'New project';

  @override
  String get bulkAssignNewProjectHint => 'New project name (e.g. Quran Hifz)';

  @override
  String get bulkAssignGroupLabel => 'Group inside project';

  @override
  String get bulkAssignSearchHint => 'Search task or project...';

  @override
  String get bulkAssignClearUnassigned => 'Clear unassigned';

  @override
  String bulkAssignUnassignedCount(Object count) {
    return 'Unassigned ($count)';
  }

  @override
  String get bulkAssignClearAll => 'Clear all';

  @override
  String get bulkAssignSelectAll => 'Select all';

  @override
  String bulkAssignSelectedCount(Object count) {
    return '$count selected';
  }

  @override
  String get bulkAssignEmpty => 'No tasks available to move right now';

  @override
  String get bulkAssignMoving => 'Moving...';

  @override
  String get bulkAssignChooseTasks => 'Select tasks to move';

  @override
  String bulkAssignMoveCount(Object count) {
    return 'Move ($count) to project';
  }

  @override
  String get tplFilterLinkedPrayer => 'Prayer-linked';

  @override
  String get tplFilterMeasurable => 'Measurable';

  @override
  String get tplFilterPeriodic => 'Weekly & Monthly';

  @override
  String get tplTitle => 'Activity templates';

  @override
  String get tplSubtitle =>
      'Pick a ready template to start easily or customize';

  @override
  String get tplSearchHint =>
      'Search wird, sunnah, deep work, charity, sleep...';

  @override
  String get tplNoResults => 'No matching templates found';

  @override
  String get tplFreeTaskBadge => 'Open task';

  @override
  String get tplCatWorship => 'Worship & Dhikr';

  @override
  String get tplCatSelfDev => 'Personal growth';

  @override
  String get tplCatDigitalCalm => 'Digital calm & sleep';

  @override
  String get tplCatHealth => 'Health & fitness';

  @override
  String get tplCatFinance => 'Wealth & charity';

  @override
  String get tplCatDiet => 'Diet & nutrition';

  @override
  String get tplCatRelations => 'Relationships';

  @override
  String get tplCatBodyCare => 'Self-care';

  @override
  String get tplCatQuitHabits => 'Break bad habits';

  @override
  String get tplCatHome => 'Home';

  @override
  String get tplCatLifestyle => 'Lifestyle';

  @override
  String get prayerMethodMwl => 'Muslim World League';

  @override
  String get prayerMethodEgyptian => 'Egyptian General Authority';

  @override
  String get prayerMethodEgyptianShort => 'Egyptian';

  @override
  String get prayerMethodKarachi => 'Univ. of Islamic Sciences, Karachi';

  @override
  String get prayerMethodKarachiShort => 'Karachi';

  @override
  String get prayerMethodUmmAlQura => 'Umm Al-Qura';

  @override
  String get prayerMethodDubai => 'Dubai';

  @override
  String get locGpsDisabled =>
      'GPS is turned off. Enable it or switch to manual mode.';

  @override
  String get locDesktopApprox =>
      'Approximate automatic desktop location enabled.';

  @override
  String get locUnavailableUseManual =>
      'Location service unavailable here; use manual mode.';

  @override
  String get locPermissionDeniedForever =>
      'Location permission permanently denied. Open app settings to enable it.';

  @override
  String get locPermissionDenied => 'Location permission was not granted.';

  @override
  String locUpdatedCoords(Object lat, Object lon) {
    return 'Location updated ($lat, $lon); keeping your method and madhab.';
  }

  @override
  String get locUpdatedSchedule => 'Prayer schedule refreshed.';

  @override
  String get locSearchNotFound =>
      'No location found. Try a city, district, or country.';

  @override
  String get locSearchFailed => 'Could not search location. Please try again.';

  @override
  String locSetSnack(Object label, Object method) {
    return 'Location set: $label • $method';
  }

  @override
  String get locSourceHeader => 'Location source';

  @override
  String get locModeAuto => 'Automatic (GPS)';

  @override
  String get locModeManual => 'Manual';

  @override
  String get locAsrMadhabHeader => 'Asr calculation madhab';

  @override
  String get locMadhabShafi => 'Shafi\'i / Standard';

  @override
  String get locMadhabHanafi => 'Hanafi';

  @override
  String get locMadhabFooter =>
      'Affects Asr prayer time only (slightly later in the Hanafi madhab).';

  @override
  String get locMethodHeader => 'Calculation method';

  @override
  String get locMethodFooter =>
      'Methods differ in the Fajr and Isha twilight angles used in each region.';

  @override
  String locCurrentCoords(Object lat, Object lon) {
    return 'Current coordinates: $lat, $lon';
  }

  @override
  String get locAutoHint =>
      'Prayer times update automatically when location or network is available.';

  @override
  String get locRefreshBtn => 'Refresh';

  @override
  String get locNoCityWarning =>
      'No city selected yet — using default temporarily. Search your city or pick a popular one.';

  @override
  String get locSearchHint => 'Search city or area (e.g. Cairo, Egypt)';

  @override
  String get locSearching => 'Searching…';

  @override
  String get locSearchBtn => 'Search';

  @override
  String get locPopularCitiesBtn => 'Popular cities';

  @override
  String get locPickResultLabel => 'Choose the right result:';

  @override
  String get notifPlatformUnsupported =>
      'Local notifications are supported on Android, iOS, and macOS only.';

  @override
  String get notifPermissionNeeded =>
      'Please allow notifications in system settings to enable alerts.';

  @override
  String get notifSectionTitle => 'Alerts';

  @override
  String get notifEnableTitle => 'Enable notifications';

  @override
  String get notifEnableSubSupported =>
      'Adhan and prayer-linked activity reminders';

  @override
  String get notifEnableSubUnsupported =>
      'Available on Android, iOS, and macOS';

  @override
  String get notifPhasePromptsTitle => 'After-prayer prompts';

  @override
  String get notifPhasePromptsSub =>
      'Gentle nudge to pick your activity after prayer';

  @override
  String get notifExactAlarmTitle => 'Exact alarm permission';

  @override
  String get notifExactAlarmSub => 'Ensures accurate Adhan alerts on Android';

  @override
  String get notifGranted => 'Granted';

  @override
  String get notifNeedsEnable => 'Needs access';

  @override
  String get notifBatteryTitle => 'Battery optimization exemption';

  @override
  String get notifBatterySub =>
      'Stops the system from silencing background alerts';

  @override
  String get notifEnabled => 'Enabled';

  @override
  String get notifDisabled => 'Disabled';

  @override
  String get notifPrepHeader => 'Pre-prayer preparation';

  @override
  String get notifQuietModeTitle => 'Quiet mode before prayer';

  @override
  String get notifQuietModeSub =>
      'Send a calm reminder to prepare mentally before Adhan';

  @override
  String get notifLeadLabel => 'Remind before prayer by';

  @override
  String notifMinutesValue(Object n) {
    return '$n min';
  }

  @override
  String notifMinShort(Object n) {
    return '${n}m';
  }

  @override
  String get notifWindowHeader => 'Prayer window';

  @override
  String get notifSlotDurationTitle => 'Default prayer duration';

  @override
  String get notifSlotDurationFooter =>
      'Used to calculate after-prayer reminders for scheduled tasks (default 20 min).';

  @override
  String get notifReliabilityHeader => 'Background reliability';

  @override
  String get notifBatteryExemptTitle => 'Exclude app from battery saver';

  @override
  String get notifBatteryExemptSub =>
      'Important on Xiaomi, Huawei & Oppo so prayer alerts arrive on time';

  @override
  String get notifBatteryMobileOnly =>
      'Battery saver settings are available on mobile (Android / iOS).';

  @override
  String get notifOpenSettingsFailed =>
      'Could not open app settings. Open them manually from system settings.';

  @override
  String get notifOpenSettingsUnavailable =>
      'Could not open app settings on this device.';

  @override
  String get lockTimeoutImmediate => 'Immediate';

  @override
  String lockTimeoutSec(Object n) {
    return '${n}s';
  }

  @override
  String lockTimeoutMin(Object n) {
    return '${n}m';
  }

  @override
  String lockTooManyAttempts(Object sec) {
    return 'Too many wrong attempts. Wait $sec seconds.';
  }

  @override
  String get lockWrongCurrentPin => 'Current PIN is incorrect.';

  @override
  String get lockEmptyNewPin => 'Enter a new PIN or tap remove lock.';

  @override
  String get lockPinMustBe4Digits => 'PIN must be 4 digits.';

  @override
  String get lockPinMismatch => 'PINs do not match.';

  @override
  String get lockPinSaved => 'PIN saved successfully.';

  @override
  String get lockPinRemoved => 'App lock removed.';

  @override
  String get lockCurrentPinLabel => 'Current PIN';

  @override
  String get lockNewPinLabel => 'New PIN';

  @override
  String get lockNewPasscodeLabel => 'New passcode';

  @override
  String get lockConfirmPinLabel => 'Confirm PIN';

  @override
  String get lockBiometricTitle => 'Unlock with biometrics';

  @override
  String get lockBiometricSub => 'Quick verification when opening the app';

  @override
  String get lockAutoTimeoutLabel => 'Auto-lock timeout after leaving';

  @override
  String get lockUpdatePinBtn => 'Update PIN';

  @override
  String get lockEnablePinBtn => 'Enable lock';

  @override
  String get lockRemovePinBtn => 'Remove lock permanently';

  @override
  String get lockManageTitle => 'Manage app lock';

  @override
  String get lockSetTitle => 'Set passcode';

  @override
  String get lockHeaderSub => '4-digit PIN to protect your privacy';

  @override
  String get lockShowDigits => 'Show digits';

  @override
  String get lockHideDigits => 'Hide digits';

  @override
  String get quotesDuplicateSnack => 'This quote is already in your list.';

  @override
  String get quotesAddedSnack => 'Quote added to your list.';

  @override
  String get quotesPinnedSnack => 'Selected quote pinned.';

  @override
  String get quotesTitle => 'Motivational quotes';

  @override
  String get quotesDisplayHeader => 'Display & rotation';

  @override
  String get quotesShowBannerTitle => 'Show quote banner on Home';

  @override
  String get quotesShowBannerSub =>
      'A calm card at the top of Home reminding you of your goal';

  @override
  String get quotesModeRotating => 'Auto-rotate';

  @override
  String get quotesModePinned => 'Pin a quote';

  @override
  String get quotesAddOwnHeader => 'Add your own quote';

  @override
  String get quotesInputHint => 'Write a quote or edit a suggestion…';

  @override
  String get quotesCustomListHeader => 'Your custom list';

  @override
  String get quotesPinTooltip => 'Pin this quote';

  @override
  String get quotesSuggestionsHeader =>
      'Built-in suggestions (tap to edit or pin)';

  @override
  String get quotesCopyEditTooltip => 'Copy to edit';

  @override
  String get quotesPinShortTooltip => 'Pin';

  @override
  String get aboutAppName => 'Al-Ribat';

  @override
  String get aboutTagline =>
      'Your calm companion for organizing life around prayer';

  @override
  String aboutVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get aboutConceptHeader => 'About the idea';

  @override
  String get aboutConceptBody =>
      'Al-Ribat helps Muslims organize their day and tasks around the five daily prayers instead of rigid clock hours — bringing barakah, calm, and focus to time.';

  @override
  String get aboutFeaturesList =>
      '• Activities anchored to prayer windows\n• Accurate prayer times & custom alerts\n• Focus sessions & smart insights\n• Mood tracking & daily reflections';

  @override
  String get aboutSupportHeader => 'Support & policies';

  @override
  String get aboutFeedbackTitle => 'Feedback & suggestions';

  @override
  String get aboutFeedbackSub => 'Opens the feedback and suggestions page';

  @override
  String get aboutFeedbackOpenErr =>
      'Could not open the feedback form on this device.';

  @override
  String get aboutLinkOpenErr =>
      'Could not open the link. Please try again later.';

  @override
  String get aboutPrivacyTitle => 'Privacy policy';

  @override
  String get aboutTermsTitle => 'Terms of use';

  @override
  String get aboutLastUpdated => 'Last updated: December 2026';

  @override
  String get aboutFeatPrayer =>
      'Organize activities and habits around the five daily prayers';

  @override
  String get aboutFeatProjects =>
      'Projects and template sharing (.ribat, QR, and Community)';

  @override
  String get aboutFeatFocus => 'Focus sessions, statistics, and smart reports';

  @override
  String get aboutFeatAi =>
      'RibatAI assistant (on-device offline or cloud with your API key)';

  @override
  String get aboutFeatReflections => 'Daily reflections and mood tracking';

  @override
  String get aboutFeatCustomize =>
      '6 languages and custom Arabic fonts (including Thmanyah)';

  @override
  String get aboutPrivacyHeading => 'Al-Ribat Privacy Policy';

  @override
  String get aboutPrivacyBody =>
      '1. Local-First Data Protection\nWe believe your personal data belongs solely to you. All data you enter (activities, projects, moods, reflections, and AI style preferences) is stored locally on your device by default.\n\n2. Optional Cloud Sync (Google Drive)\nYou may optionally sign in with Google to save a private backup in the hidden app folder on Google Drive (appDataFolder). This feature is entirely optional and developers cannot access your backups.\n\n3. Project Sharing & Community Hub (.ribat & Cloud Firestore)\nExporting and importing .ribat files works completely offline with strict security validation (512 KB cap and malicious character stripping). When you explicitly choose to publish a project via short code (RBT-XXXXXX) or to the Community Templates Hub, only the project blueprint (title, icon, groups, task titles and schedules) is uploaded—never completion history, reflections, prayer locations, or reminders. Anonymous Firebase Auth is used solely to protect publishing and abuse reporting.\n\n4. Smart Assistant (RibatAI)\nRibatAI runs locally on your device offline (GGUF models), or optionally via Groq Cloud using your own API key stored locally in encrypted storage, with full control over allowed permissions.\n\n5. Required Permissions\n• Location: used solely to calculate accurate prayer times for your area.\n• Notifications & Alarms: used to remind you of prayers and scheduled activities.\n• Foreground Service (specialUse): keeps the focus session countdown accurate in the background.\n\n6. Zero Ads & Zero Tracking\nThe app contains no ads, no tracking, and no advertising analytics (no firebase-analytics and no AD_ID).\n\n7. Policy Updates\nWe may update this policy as features evolve. The published version is available at al-ribat.pages.dev/privacy.';

  @override
  String get aboutTermsBody =>
      '1. Acceptance of Terms\nBy using the \"Al-Ribat\" app, you agree to be bound by these terms.\n\n2. Fair Personal Use\nThe app is designed for personal, non-commercial use. Please do not reverse-engineer, attempt to exploit, or disrupt the app or its services.\n\n3. Prayer Time Accuracy & Disclaimer\nWhile we strive to provide accurate prayer times and reminders, the app is provided \"as is\". Developers are not legally liable for missed schedules or slight variations caused by astronomical calculation methods.\n\n4. Shared Projects & Community Templates\nBy publishing a project or template, you confirm it contains no offensive, misleading, or unlawful content. Users can report violating templates, and developers reserve the right to remove any content that breaches these terms.\n\n5. Smart Assistant (RibatAI)\nRibatAI is a productivity tool only. Its suggestions do not constitute religious rulings (fatwa), medical advice, or legal guidance. Please consult qualified specialists for formal matters.\n\n6. Intellectual Property\nAll rights to the name, design, and identity belong to the Al-Ribat developers.\n\n7. Contact & Support\nFor any inquiry, complaint, or suggestion, please reach out via our support page: mostafayasser.online/feedback.';

  @override
  String get syncRestoreModeSub => 'Choose how to handle your current data:';

  @override
  String get syncMergeTitle => 'Merge with current data';

  @override
  String get syncMergeSub => 'Keeps your data and adds the file contents';

  @override
  String get syncReplaceTitle => 'Replace current data';

  @override
  String get syncReplaceSub => 'Clears current data and restores only the file';

  @override
  String get syncSignInOk => 'Signed in successfully.';

  @override
  String get syncCloudRestoreTitle => 'Restore from Google Drive';

  @override
  String get syncCloudMergedOk => 'Cloud backup merged successfully.';

  @override
  String get syncCloudRestoredOk => 'Cloud backup restored successfully.';

  @override
  String syncGcalOk(Object count) {
    return 'Synced $count events to Al-Ribat Google Calendar.';
  }

  @override
  String get syncGcalErr => 'Could not sync with Google Calendar.';

  @override
  String get syncIcsOk => 'Calendar file (.ics) ready.';

  @override
  String get syncIcsErr => 'Could not export calendar file.';

  @override
  String get syncImportTitle => 'Import backup';

  @override
  String get syncImportMergedOk => 'Imported data merged successfully.';

  @override
  String get syncImportReplacedOk => 'Data replaced with backup successfully.';

  @override
  String get syncImportErr => 'Could not import backup.';

  @override
  String get syncShareMobileOk => 'File ready to share.';

  @override
  String get syncShareDesktopOk => 'Copy of file saved.';

  @override
  String get syncShareErr => 'Could not share file.';

  @override
  String get syncLocationMenuTitle => 'Auto-backup file location';

  @override
  String get syncLocationChangeTitle => 'Change file location';

  @override
  String get syncLocationChangeSub => 'Pick a new folder or path for the file';

  @override
  String get syncLocationOpenTitle => 'Open current folder';

  @override
  String get syncLocationOpenSub => 'Reveal file in your file manager';

  @override
  String get syncLocationResetTitle => 'Reset to default path';

  @override
  String get syncLocationResetSub => 'Use the app\'s default folder';

  @override
  String get syncFolderOpenedOk => 'Folder opened.';

  @override
  String get syncPathResetOk => 'Default path restored.';

  @override
  String get syncPickFileTitle => 'Choose auto-backup file path';

  @override
  String get syncPickFolderTitle => 'Choose auto-backup folder';

  @override
  String get syncPathChangedOk => 'File location updated and saved.';

  @override
  String get syncPathChangeErr =>
      'Could not change file location on this device.';

  @override
  String get syncResetMenuTitle => 'Reset & erase';

  @override
  String get syncResetMenuSub => 'Choose the exact reset scope:';

  @override
  String get syncResetSettingsOnlyTitle => 'Reset settings only';

  @override
  String get syncResetSettingsOnlySub =>
      'Theme, prayer & alerts without deleting data';

  @override
  String get syncResetDataOnlyTitle => 'Delete all data only';

  @override
  String get syncResetDataOnlySub =>
      'Activities, projects, reflections, focus & AI chats';

  @override
  String get syncResetFactoryTitle => 'Delete data & reset all settings';

  @override
  String get syncResetFactorySub =>
      'Full factory reset (erases everything including PIN)';

  @override
  String get syncResetSettingsDone => 'Settings reset to defaults.';

  @override
  String get syncResetFactoryConfirmTitle => 'Full factory reset?';

  @override
  String get syncResetDataConfirmTitle => 'Delete all data?';

  @override
  String get syncResetFactoryConfirmMsg =>
      'All activities, projects, reflections, focus sessions, AI chats, API key, PIN lock, and settings will be wiped. This cannot be undone.';

  @override
  String get syncResetDataConfirmMsg =>
      'All activities, projects, reflections, focus sessions, Mind Clear notes, streaks, and AI chats will be wiped while keeping your settings and PIN. This cannot be undone.';

  @override
  String get syncResetFactoryConfirmBtn => 'Confirm factory reset';

  @override
  String get syncResetDataConfirmBtn => 'Confirm delete data';

  @override
  String get syncResetFactoryDone => 'App completely reset to factory state.';

  @override
  String get syncResetDataDone => 'All data deleted; settings preserved.';

  @override
  String get syncCloudHeader => 'Cloud sync (Google)';

  @override
  String get syncGoogleAccountFallback => 'Google Account';

  @override
  String get syncNotConnected => 'Not connected to cloud';

  @override
  String get syncAvailable => 'Sync available';

  @override
  String get syncSignInPrompt => 'Sign in to keep a private cloud backup';

  @override
  String get syncUnavailableDevice =>
      'Cloud sync is unavailable on this device. Your data is stored locally.';

  @override
  String get syncSignInBtn => 'Sign in with Google';

  @override
  String get syncUploadedOk => 'Backup uploaded to Google Drive.';

  @override
  String get syncUploadDriveBtn => 'Upload to Drive';

  @override
  String get syncRestoreBtn => 'Restore';

  @override
  String get syncSignedOutOk => 'Signed out.';

  @override
  String get syncSignOutBtn => 'Sign out';

  @override
  String get syncCalendarHeader => 'Calendar integration';

  @override
  String get syncGcalTileTitle => 'Sync today to Google Calendar';

  @override
  String get syncGcalTileSubSignedIn =>
      'Creates an \"Al-Ribat — Prayer Times\" calendar separately';

  @override
  String get syncGcalTileSubSignedOut =>
      'Requires signing in with Google first';

  @override
  String get syncGcalSignInFirst =>
      'Please sign in with Google first to sync your calendar.';

  @override
  String get syncIcsTileTitle => 'Export today\'s schedule (.ics)';

  @override
  String get syncIcsTileSub =>
      'Works with Apple, Outlook & Google Calendar without sign-in';

  @override
  String get syncLocalHeader => 'Local backup (JSON)';

  @override
  String get syncExportTitle => 'Export backup';

  @override
  String get syncExportSub =>
      'Save activities, reflections, sessions & settings to a file';

  @override
  String get syncExportOk => 'Backup saved.';

  @override
  String get syncExportErr => 'Could not prepare backup.';

  @override
  String get syncImportSub => 'Merge or replace data from a previous JSON file';

  @override
  String get syncAutoHeader => 'Instant local auto-backup';

  @override
  String get syncAutoFooter =>
      'Updates the file immediately on every change to keep your data safe locally.';

  @override
  String get syncManageHeader => 'Manage settings';

  @override
  String get syncResetTileTitle => 'Reset settings to default';

  @override
  String get syncResetTileSub =>
      'Restore defaults without deleting your activities or notes';

  @override
  String get syncNeverSaved => 'Not saved yet';

  @override
  String get syncAutoSwitchTitle => 'Enable instant auto-backup';

  @override
  String get syncAutoSwitchSub =>
      'Update the local backup file immediately on any change';

  @override
  String syncLastUpdated(Object time) {
    return 'Last updated: $time';
  }

  @override
  String get syncStatusActive => 'Active';

  @override
  String get syncStatusStopped => 'Paused';

  @override
  String syncSaveErrorPrefix(Object err) {
    return 'Could not save to selected path: $err';
  }

  @override
  String get syncSaveNowBtn => 'Save now';

  @override
  String get syncSavedNowOk => 'Local backup file updated now.';

  @override
  String get syncShareBtn => 'Share';

  @override
  String get syncFileLocationBtn => 'Location';

  @override
  String get aiStarterPrompt1 =>
      'Review how my tasks are balanced across today\'s prayers';

  @override
  String get aiStarterPrompt2 =>
      'Do I have any overlap or rush between Maghrib and Isha?';

  @override
  String get aiStarterPrompt3 =>
      'Suggest a simple plan to strengthen my consistency this week';

  @override
  String aiModelCloudPrefix(String name) {
    return 'Cloud · $name';
  }

  @override
  String aiModelLocalPrefix(String name) {
    return 'Local · $name';
  }

  @override
  String get aiModelLocalUnset => 'Local · Not set';

  @override
  String get aiManageModelsAndSettings => 'Manage models & settings';

  @override
  String get aiMenuNewChat => 'New chat';

  @override
  String aiMenuPreviousChatsCount(int count) {
    return 'Previous chats ($count)';
  }

  @override
  String get aiMenuSettingsAndPermissions => 'Settings & permissions';

  @override
  String get aiMenuPreviewReflectionSummary => 'Preview reflection summary';

  @override
  String get aiMenuDeleteCurrentChat => 'Delete current chat';

  @override
  String get aiPreviousChatsTitle => 'Previous chats';

  @override
  String aiMessagesCount(int count) {
    return '$count messages';
  }

  @override
  String get aiOptionsTooltip => 'Options';

  @override
  String get aiLoadHistoryError => 'Couldn\'t load previous chats.';

  @override
  String get aiEmptyStateGreeting => 'How can I help organize your day?';

  @override
  String get aiInputHint => 'Message your assistant…';

  @override
  String get aiSettingsTitle => 'AI Assistant';

  @override
  String get aiProviderSectionTitle => 'AI Provider';

  @override
  String get aiProviderCloudLabel => 'Cloud (Groq)';

  @override
  String get aiProviderLocalLabel => 'Local (On-device)';

  @override
  String get aiPermissionsSectionTitle => 'Data Access Permissions';

  @override
  String get aiPermissionsCloudTab => 'Cloud permissions';

  @override
  String get aiPermissionsLocalTab => 'Local permissions';

  @override
  String get aiPermProactiveAlertsTitle => 'Smart proactive nudges';

  @override
  String get aiPermProactiveAlertsSubtitle =>
      'On-device check to alert you on packed schedules or slipping habits';

  @override
  String get aiPermActivitiesTitle => 'Tasks & activities';

  @override
  String get aiPermActivitiesSubtitle =>
      'View your tasks and daily completion status';

  @override
  String get aiPermPrayerTitle => 'Prayer times';

  @override
  String get aiPermPrayerSubtitle =>
      'Balance tasks around prayers and spot tight windows';

  @override
  String get aiPermProjectsTitle => 'Projects';

  @override
  String get aiPermProjectsSubtitle =>
      'Share project titles and completion progress';

  @override
  String get aiPermFocusTitle => 'Focus sessions';

  @override
  String get aiPermFocusSubtitle => 'Share weekly focus session durations';

  @override
  String get aiPermReflectionsFullTitle => 'Full reflections (raw text)';

  @override
  String get aiPermReflectionsFullSubtitle =>
      'Sensitive — shares your journal entries verbatim';

  @override
  String get aiPermReflectionSummaryTitle => 'Local reflection summary';

  @override
  String get aiPermReflectionSummarySubtitle =>
      'Summarized on-device without raw text; you review before sharing';

  @override
  String get aiPermissionsFooter =>
      'Any data category turned off above is never sent to the assistant.';

  @override
  String get aiGroqSectionTitle => 'Free Groq Key Setup';

  @override
  String get aiGroqApiKeyLabel => 'Groq API key';

  @override
  String get aiGetFreeKey => 'Get a free key';

  @override
  String get aiKeySaved => 'Saved';

  @override
  String get aiSaveKey => 'Save key';

  @override
  String get aiGroqStepsGuide =>
      '1. Open console.groq.com and sign in with email.\n2. Go to API Keys → Create API Key (free, no card needed).\n3. Copy the key starting with gsk_ and paste it here.';

  @override
  String get aiGroqModelLabel => 'Groq model';

  @override
  String get aiGroqModelBest => 'Qwen 3.8 27B (Best)';

  @override
  String get aiGroqModelFast => 'GPT-OSS 20B (Faster)';

  @override
  String get aiLocalModelsSectionTitle => 'On-device Local Models';

  @override
  String aiLocalModelSpecsLine(
      int sizeMb, String ramGb, String quality, String speed) {
    return 'Size: $sizeMb MB · RAM: $ramGb GB · Arabic: $quality · $speed';
  }

  @override
  String get aiLocalModelActive => 'Active ✓';

  @override
  String aiLocalModelDownloadingPct(int pct) {
    return 'Downloading ($pct%)…';
  }

  @override
  String get aiLocalModelActivate => 'Use this model';

  @override
  String aiLocalModelDownloadSize(int sizeMb) {
    return 'Download · $sizeMb MB';
  }

  @override
  String get aiCloudBullet1 =>
      '• Free with your personal API key, no credit card needed';

  @override
  String get aiCloudBullet2 => '• Your data isn\'t used to train cloud models';

  @override
  String get aiCloudBullet3 => '• Blazing fast with very high language quality';

  @override
  String get aiCloudBullet4 => '• Requires an internet connection';

  @override
  String get aiLocalBullet1 =>
      '• Total privacy: nothing ever leaves your device';

  @override
  String get aiLocalBullet2 => '• Works offline once the model is downloaded';

  @override
  String get aiLocalBullet3 => '• Uses more storage and RAM while running';

  @override
  String get aiLocalBullet4 => '• Runs entirely on-device inside the app';

  @override
  String get aiWelcomeTitle => 'Welcome to RibatAI';

  @override
  String get aiWelcomeBody =>
      'Your personal companion to anchor tasks around prayers, catch schedule conflicts, and suggest projects in one tap — with full privacy control.';

  @override
  String get aiStartSetupCta => 'Start setup (4 quick steps)';

  @override
  String get aiChooseProviderTitle => 'Choose how you\'d like to run it';

  @override
  String get aiProviderCloudRecommended => 'Cloud (Groq) — recommended';

  @override
  String get aiProviderLocalOffline => 'On-device local (works offline)';

  @override
  String get aiSetupCloudBullet1 => 'Free with a personal key (no card needed)';

  @override
  String get aiSetupCloudBullet2 => 'Groq doesn\'t train models on your data';

  @override
  String get aiSetupCloudBullet3 => 'Runs ultra-fast on any connected device';

  @override
  String get aiSetupLocalBullet1 => '100% private — nothing leaves your phone';

  @override
  String get aiSetupLocalBullet2 => 'Works offline after downloading a model';

  @override
  String get aiSetupLocalBullet3 => 'Needs enough storage and RAM';

  @override
  String get aiLocalModelsIntro =>
      'Available local models (check storage & RAM before downloading):';

  @override
  String aiSetupLocalSpecLine(int sizeMb, String ramGb, String quality) {
    return 'Size: $sizeMb MB · RAM: $ramGb GB · Arabic: $quality';
  }

  @override
  String get aiDownloadBtn => 'Download';

  @override
  String get aiUseGroqForNow => 'Use Groq for now';

  @override
  String get aiEnterGroqKeyTitle => 'Enter your free Groq key';

  @override
  String get aiEnterGroqKeySteps =>
      '1. Open console.groq.com and sign in with email.\n2. Create a free API key and paste it here.';

  @override
  String get aiOpenGroqConsole => 'Open console.groq.com';

  @override
  String get aiSetLocalPermissionsTitle => 'Set local model permissions';

  @override
  String get aiSetCloudPermissionsTitle => 'Set cloud model permissions';

  @override
  String get aiPermReflectionSummaryShort =>
      'Local reflection summary (reviewed by you)';

  @override
  String get aiAllPermissionsAndSettings => 'All permissions & settings';

  @override
  String get aiSaveKeyAndStart => 'Save key & start';

  @override
  String get aiStepNext => 'Next';

  @override
  String get aiStepBack => 'Back';

  @override
  String get aiReflectionReviewTitle =>
      'Review reflection summary before sharing';

  @override
  String get aiReflectionReviewBody =>
      'Your reflections were summarized on-device without any raw text. Here is exactly what the assistant will receive:';

  @override
  String get aiDoNotShare => 'Don\'t share';

  @override
  String get aiApproveAndShare => 'Approve & share';

  @override
  String get aiTyping => 'Typing…';

  @override
  String get aiReplyCopied => 'Reply copied';

  @override
  String get aiCopyBtn => 'Copy';

  @override
  String aiToolAddActivity(String title) {
    return 'Add activity: $title';
  }

  @override
  String aiToolInProject(String name) {
    return 'In project: $name';
  }

  @override
  String get aiToolSuggestedByAi => 'Suggested by assistant';

  @override
  String aiToolEditActivity(String title) {
    return 'Edit activity: $title';
  }

  @override
  String aiToolNewName(String name) {
    return 'New name: $name';
  }

  @override
  String get aiToolUpdateSchedule => 'Update time or repetition';

  @override
  String aiToolDeleteActivity(String title) {
    return 'Delete activity: $title';
  }

  @override
  String get aiToolDeleteRequiresConfirm =>
      'Needs your confirmation before deleting';

  @override
  String aiToolCreateProject(String name) {
    return 'Create project: $name';
  }

  @override
  String get aiToolNewProject => 'New project';

  @override
  String aiToolIncludesTasks(int count) {
    return 'Includes $count tasks';
  }

  @override
  String get aiToolIgnore => 'Ignore';

  @override
  String get aiToolConfirmAndAdd => 'Confirm & add';

  @override
  String get aiToolExecuted => 'Applied successfully';

  @override
  String get aiToolDismissed => 'Suggestion ignored';

  @override
  String aiDlResourceWarning(int sizeMb, String ramGb) {
    return '⚠️ Resource notice before downloading:\n• Storage needed: $sizeMb MB\n• Recommended RAM: $ramGb GB\n• Wi-Fi is recommended';
  }

  @override
  String aiDlProgressMb(String received, String total) {
    return '$received / $total MB';
  }

  @override
  String aiDlSpeedMb(String speed) {
    return '$speed MB/s';
  }

  @override
  String get aiDlResumeLater => 'Resume later';

  @override
  String get aiDlContinueBg => 'Continue in background';

  @override
  String get aiDlStartBtn => 'Start download';

  @override
  String get aiDlCompletedReady => 'Download complete & ready to use';

  @override
  String aiDlPausedAtPct(int pct) {
    return 'Paused at $pct% · Tap to resume';
  }

  @override
  String aiDlSpeedWithPct(int pct, String speed) {
    return '$pct% · $speed MB/s';
  }

  @override
  String get aiDlResumeBtn => 'Resume';

  @override
  String get aiDlPauseBtn => 'Pause';

  @override
  String get aiProactiveDismissToday => 'Hide for today';

  @override
  String get aiProactiveDiscussCta => 'Ask assistant to resolve';

  @override
  String get actDetailsRepeat => 'Repeat';

  @override
  String get actDetailsLinkedPrayer => 'Linked prayer';

  @override
  String get actDetailsProject => 'Project';

  @override
  String get actDetailsEdit => 'Edit';

  @override
  String get actDetailsUndoDone => 'Undo complete';

  @override
  String get actDetailsMarkDone => 'Mark done today';

  @override
  String get actDetailsUndoSkip => 'Undo skip';

  @override
  String get actDetailsSkipToday => 'Skip today';

  @override
  String actDetailsDailyGoal(int target, String unit) {
    return 'Daily goal: $target $unit';
  }

  @override
  String actDetailsAchieved(int current, String unit) {
    return 'Achieved: $current $unit';
  }

  @override
  String get actDetailsLogProgress => 'Log progress';

  @override
  String get actRepeatOnce => 'Once';

  @override
  String get actRepeatDaily => 'Daily';

  @override
  String get actRepeatWeekly => 'Weekly';

  @override
  String get actRepeatMonthly => 'Monthly';

  @override
  String get actRepeatOpenUntilDone => 'Open (until done)';

  @override
  String actProgressTitle(String title) {
    return 'Add progress: $title';
  }

  @override
  String actProgressCurrent(int current, int target, String unit) {
    return 'Currently logged: $current of $target $unit';
  }

  @override
  String actProgressAmountLabel(String unit) {
    return 'Amount to add ($unit)';
  }

  @override
  String get actProgressHintExample => 'e.g. 10';

  @override
  String get actProgressSubmit => 'Save progress';

  @override
  String get addActCreateNewProject => 'Create new project';

  @override
  String get addActGeneralGroup => 'General (no section)';

  @override
  String get addActAddGroupHint => 'Add new section…';

  @override
  String get addActGroupLabel => 'Section';

  @override
  String get addActGeneralShort => 'General';

  @override
  String get addActFreeLabel => 'Anytime';

  @override
  String get addActRepeatOnceShort => 'Once';

  @override
  String get addActSetExactTime => 'Set exact time';

  @override
  String addActTimeAtChange(String time) {
    return '$time  (change)';
  }

  @override
  String get addActUnitPage => 'page';

  @override
  String get addActUnitMinute => 'min';

  @override
  String get addActUnitTime => 'times';

  @override
  String get addActCustomUnitTitle => 'Custom unit';

  @override
  String get addActCustomUnitHint => 'e.g. rak\'ah, ayah, cup, hour…';

  @override
  String get addActCustomShort => 'Custom';

  @override
  String get addActGoalLabel => 'Goal:';

  @override
  String get actFreeTasksTitle => 'Anytime tasks (no prayer)';

  @override
  String actFreeTasksCount(int count) {
    return '$count items';
  }

  @override
  String get actFreeTasksEmpty => 'No anytime tasks yet';

  @override
  String get projTaskActionsTitle => 'Task options';

  @override
  String get projTaskScheduleToday => 'Schedule for today';

  @override
  String get projTaskDetails => 'Task details';

  @override
  String get projTaskEdit => 'Edit task';

  @override
  String get projTaskDelete => 'Delete task';

  @override
  String get projTaskMoveGroup => 'Move to another section';

  @override
  String get projTaskDone => 'Done';

  @override
  String get projTaskDeletedSnack => 'Task deleted';

  @override
  String get projTaskScheduledSnack => 'Task scheduled for today';

  @override
  String get projTaskEmptyGroup => 'Empty';

  @override
  String get projTaskAddTooltip => 'Add task';

  @override
  String get projTaskAddFirst => 'Add the first task here';

  @override
  String get projTaskAddNewTitle => 'Add new task';

  @override
  String projGroupsCount(int count) {
    return '$count sections';
  }

  @override
  String get projOverviewTitle => 'Projects Overview';

  @override
  String projCountPill(int count) {
    return '$count projects';
  }

  @override
  String projDonePill(int count) {
    return '$count done';
  }

  @override
  String projRemainingPill(int count) {
    return '$count left';
  }

  @override
  String get projAddFromTemplates => 'Add from templates';

  @override
  String projHeaderStats(int groups, int done, int total) {
    return '$groups sections • $done of $total tasks done';
  }

  @override
  String get locManualTitle => 'Set location manually';

  @override
  String get locNoResults =>
      'No matching places found. Try typing a city or country.';

  @override
  String get locPopularCities => 'Popular cities:';

  @override
  String get locOrSearchHint => 'Or search any city or district:';

  @override
  String get locSearchExample => 'e.g. Cairo, Egypt or Paris';

  @override
  String prayerRemainingUntilAdhan(String remaining) {
    return '$remaining until adhan';
  }

  @override
  String prayerTimeNowEndsAt(String endTime) {
    return 'Prayer time is in — ends at $endTime';
  }

  @override
  String get prayerTimePassed => 'This prayer window has passed';

  @override
  String get welcomeTitle => 'Welcome to Al-Ribat';

  @override
  String get welcomeLocBody =>
      'To calculate prayer times accurately for your city, choose how you\'d like to set your location:';

  @override
  String get welcomeLocAuto => 'Detect automatically';

  @override
  String get welcomeLocManual => 'Choose city manually';

  @override
  String get welcomeGpsDisabled =>
      'Location (GPS) is turned off. Enable it or pick a city manually.';

  @override
  String get welcomeGpsUnavailable =>
      'Location service isn\'t available here. Pick a city manually.';

  @override
  String get welcomeGpsPermission =>
      'Location permission is required for automatic detection.';

  @override
  String welcomeLocSetSnack(String place) {
    return 'Location set: $place';
  }

  @override
  String get appLockReason => 'Verify to unlock Al-Ribat';

  @override
  String get appLockWrongPin => 'Incorrect passcode';

  @override
  String appLockTooMany(int seconds) {
    return 'Too many attempts. Wait ${seconds}s';
  }

  @override
  String get appLockAppName => 'Al-Ribat';

  @override
  String get appLockEnterPin => 'Enter passcode to continue';

  @override
  String get iconCatWorship => 'Worship';

  @override
  String get iconCatWork => 'Work & Study';

  @override
  String get iconCatHealth => 'Health & Sport';

  @override
  String get iconCatLife => 'Life & Habits';

  @override
  String iconSearchCurrent(String name) {
    return 'Search (current: $name)…';
  }

  @override
  String get iconSearchHint => 'Search icon by name…';

  @override
  String get iconNoMatch => 'No matching icon';

  @override
  String get timeAmFull => 'AM';

  @override
  String get timePmFull => 'PM';

  @override
  String get timePickerTitle => 'Set time';

  @override
  String get timeAmBtn => 'AM';

  @override
  String get timePmBtn => 'PM';

  @override
  String get timeConfirmBtn => 'Confirm time';

  @override
  String get dayTomorrow => 'Tomorrow';

  @override
  String get actionRetry => 'Retry';

  @override
  String get failGoogleSha1 =>
      'Couldn\'t sign in with Google (check SHA-1 fingerprint and Google Play/Firebase settings).';

  @override
  String get failNoInternet =>
      'No internet connection. Check your network and try again.';

  @override
  String get failInvalidData => 'Invalid data. Check the file and try again.';

  @override
  String get failStorage => 'Couldn\'t save data. Please try again.';

  @override
  String get failLocation =>
      'Couldn\'t detect location. You can enter your city manually in Settings.';

  @override
  String get failPermission =>
      'Permission denied. Enable it in app settings and try again.';

  @override
  String get failNotification =>
      'Couldn\'t schedule notifications. Make sure notifications are enabled.';

  @override
  String get failSync =>
      'Sync failed right now. Your data is safe locally — try again later.';

  @override
  String get failUnknown =>
      'Something unexpected went wrong. Please try again.';

  @override
  String projTaskDoneSnack(String title) {
    return 'Completed \"$title\" ✓';
  }

  @override
  String projTaskUndoDoneSnack(String title) {
    return 'Unchecked \"$title\"';
  }

  @override
  String projTaskDeletedTitleSnack(String title) {
    return 'Deleted \"$title\".';
  }

  @override
  String projTaskSkippedTitleSnack(String title) {
    return 'Skipped \"$title\" for today.';
  }

  @override
  String projTaskEndedTitleSnack(String title) {
    return 'Stopped \"$title\" going forward.';
  }

  @override
  String projTaskAddedProgressSnack(String value, String unit, String title) {
    return 'Added $value $unit to \"$title\"';
  }

  @override
  String get syncFirebaseNotConfigured =>
      'Firebase isn\'t configured on this device.';

  @override
  String get syncSignInRequired => 'Sign in first to sync your data.';

  @override
  String get syncNoCloudBackup => 'No cloud backup found for this account.';

  @override
  String get googleSignInCancelled => 'Google sign-in was cancelled.';

  @override
  String get googleAccountMismatch =>
      'Selected Google account doesn\'t match your signed-in account. Please pick the same account.';

  @override
  String get googleScopeDenied => 'Required Google permission wasn\'t granted.';

  @override
  String driveAccessFailed(int code) {
    return 'Couldn\'t access Google Drive ($code).';
  }

  @override
  String driveUpdateFailed(int code) {
    return 'Failed to update backup on Google Drive ($code).';
  }

  @override
  String driveUploadFailed(int code) {
    return 'Failed to upload backup to Google Drive ($code).';
  }

  @override
  String driveDownloadFailed(int code) {
    return 'Failed to download backup from Google Drive ($code).';
  }

  @override
  String get gcalTitle => 'Al-Ribat — Prayer Times';

  @override
  String get gcalDesc => 'Prayer times and scheduled activities from Al-Ribat';

  @override
  String gcalCreateFailed(int code) {
    return 'Couldn\'t create the Al-Ribat calendar in Google ($code).';
  }

  @override
  String get gcalMissingId => 'Google didn\'t return the new calendar ID.';

  @override
  String get gcalSyncFailed =>
      'Couldn\'t sync today\'s events with Google Calendar. Check connection and permissions.';

  @override
  String icsPrayerSummary(String prayer) {
    return '$prayer Prayer';
  }

  @override
  String icsPrayerDesc(String prayer) {
    return '$prayer prayer time — Al-Ribat';
  }

  @override
  String get icsActivityDesc => 'Scheduled activity — Al-Ribat';

  @override
  String get icsShareSubject => 'Al-Ribat Schedule (.ics)';

  @override
  String get icsSaveTitle => 'Export today\'s schedule (.ics)';

  @override
  String get backupSaveDialog => 'Save backup';

  @override
  String get backupPickDialog => 'Choose backup file';

  @override
  String get backupEmptyFile => 'File is empty or unreadable.';

  @override
  String get backupInvalidSchema => 'Invalid backup file structure.';

  @override
  String get backupUnsupportedVersion => 'Unsupported backup version.';

  @override
  String get autoBackupSaveDialog => 'Save a copy of auto-backup';

  @override
  String get autoBackupMissing => 'No auto-backup file exists yet.';

  @override
  String get autoBackupEmpty => 'Auto-backup file is empty.';

  @override
  String get statsFeedbackGreat =>
      'Well-balanced week between tasks and focus — keep it up.';

  @override
  String get statsFeedbackGood =>
      'Good rhythm. Try adding a short focus session between blocks.';

  @override
  String get statsFeedbackStart =>
      'Start with one small step after each prayer; consistency builds momentum.';

  @override
  String get statsGeneralNoGroup => 'General tasks (no section)';

  @override
  String get fgPause => 'Pause';

  @override
  String get fgResume => 'Resume';

  @override
  String get fgChannelName => 'Focus Sessions — Al-Ribat';

  @override
  String get fgChannelDesc =>
      'Shows remaining time with pause, resume, cancel, and save controls.';

  @override
  String get fgDefaultTitle => 'Focus session';

  @override
  String get fgPausedText =>
      'Paused · Tap Resume to continue or Save (after 10m)';

  @override
  String get fgActiveText => 'Active focus session · Pause or save anytime';

  @override
  String notifAiDlTitle(String model, int pct) {
    return 'Downloading $model ($pct%)';
  }

  @override
  String notifAiDlBody(String rec, String tot, String speed) {
    return '$rec / $tot MB · $speed MB/s';
  }

  @override
  String get notifAiDlChannel => 'RibatAI Model Downloads';

  @override
  String get notifAiDlChannelDesc =>
      'Track download progress for on-device AI models.';

  @override
  String notifAiDlPausedTitle(String model, int pct) {
    return '$model download paused ($pct%)';
  }

  @override
  String notifAiDlPausedBody(String rec) {
    return '$rec MB saved · Open the app to resume';
  }

  @override
  String notifAiDlDoneTitle(String model) {
    return '$model download complete';
  }

  @override
  String get notifAiDlDoneBody => 'The model is ready to use offline.';

  @override
  String get notifAiAlertsChannel => 'RibatAI Smart Alerts';

  @override
  String get notifActsChannel => 'Activity & Habit Reminders';

  @override
  String get notifActsChannelDesc =>
      'Alerts for your scheduled tasks, habits, and activities.';

  @override
  String get notifPrePrayerChannel => 'Pre-Prayer Reminders';

  @override
  String get notifPrePrayerChannelDesc =>
      'Gentle reminders before prayer time begins.';

  @override
  String get notifPostPrayerChannel => 'Prayer Windows & Daily Phases';

  @override
  String get notifPostPrayerChannelDesc =>
      'Motivating prompts after prayer to plan the next block.';

  @override
  String notifPrePrayerTitle(String prayer) {
    return '$prayer is approaching';
  }

  @override
  String get notifPrePrayerQuietBody =>
      'Quiet mode is on. Wrap up and prepare for prayer.';

  @override
  String get notifPrePrayerReadyBody =>
      'Calmly prepare for the upcoming prayer';

  @override
  String notifPostPrayerTitle(String prayer) {
    return '$prayer window has begun';
  }

  @override
  String get notifPostPrayerBody =>
      'What task or activity would you like to focus on now?';

  @override
  String notifActivityDueTitle(String title) {
    return 'Time for: $title';
  }

  @override
  String get notifFocusEndedTitle => 'Focus session complete';

  @override
  String get notifFocusEndedChannel => 'Focus Session End';

  @override
  String get hijriMonth1 => 'Muharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabi\' al-Awwal';

  @override
  String get hijriMonth4 => 'Rabi\' al-Thani';

  @override
  String get hijriMonth5 => 'Jumada al-Ula';

  @override
  String get hijriMonth6 => 'Jumada al-Akhirah';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Sha\'ban';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Shawwal';

  @override
  String get hijriMonth11 => 'Dhu al-Qi\'dah';

  @override
  String get hijriMonth12 => 'Dhu al-Hijjah';

  @override
  String get hijriYearSuffix => 'AH';

  @override
  String get quoteActive01 => 'A small step today builds tomorrow\'s habit.';

  @override
  String get quoteActive02 =>
      'Steadiness matters more than speed; keep going calmly.';

  @override
  String get quoteActive03 => 'A sincere intention makes every task lighter.';

  @override
  String get quoteActive04 =>
      'Don\'t delay what nourishes your soul even a minute.';

  @override
  String get quoteActive05 => 'What you steadily sow, you will surely reap.';

  @override
  String get quoteActive06 => 'May your time be blessed; start now.';

  @override
  String get quoteActive07 => 'A good habit is a daily gift to yourself.';

  @override
  String get quoteActive08 =>
      'Who relies on Allah and puts in the effort never loses.';

  @override
  String get quoteActive09 => 'Small and consistent beats much and sporadic.';

  @override
  String get quoteActive10 => 'Consistency creates quiet miracles.';

  @override
  String get quoteActive11 => 'Act while this moment is still yours.';

  @override
  String get quoteIdle01 =>
      'This moment is precious — invest it in something meaningful.';

  @override
  String get quoteIdle02 =>
      'Quiet gaps are the best chance to plant a new habit.';

  @override
  String get quoteIdle03 =>
      'Don\'t let the day pass unmarked — add a small task now.';

  @override
  String get quoteIdle04 => 'How about adding one tiny habit to lift your day?';

  @override
  String get quoteIdle05 => 'Use this calm moment to set one simple goal.';

  @override
  String get quoteIdle06 => 'Today is a blank page — you decide what fills it.';

  @override
  String get quoteIdle07 => 'Rest is welcome — just make what follows count.';

  @override
  String get aiQualityAcceptable => 'Acceptable';

  @override
  String get aiQualityGood => 'Good';

  @override
  String get aiQualityExcellent => 'Excellent';

  @override
  String get aiModelBadgeLight => 'Light';

  @override
  String get aiModelDescLight =>
      'Minimum tier for coherent Arabic quality and good speed on mid-range phones.';

  @override
  String get aiModelBadgeBalanced => 'Balanced';

  @override
  String get aiModelDescBalanced =>
      'Stable and strong in MSA, dialects, and instruction following without lengthy thinking.';

  @override
  String get aiModelBadgeSmart => 'Smart';

  @override
  String get aiModelDescSmart =>
      'The sole curated local model for excellent Arabic quality, deep understanding, and app actions; requires a powerful device with 8 GB RAM or more.';

  @override
  String get aiLocalLowRamTip =>
      'Reliable local models require a powerful device. If your device is modest, please use the free and fast cloud provider (Groq) for now while we work on a lightweight yet capable model.';

  @override
  String get aiModelSpeedFast => 'Fast';

  @override
  String get aiModelSpeedMedium => 'Medium';

  @override
  String aiAlertBusyTitle(String label) {
    return 'Packed schedule $label';
  }

  @override
  String aiAlertBusyBody(int count, int minutes) {
    return 'You have $count tasks in ~$minutes minutes. Want to rebalance them?';
  }

  @override
  String aiAlertBusyPrompt(
      int count, String label, int minutes, String titles) {
    return 'I have $count tasks $label ($minutes min only): $titles. Suggest a calmer balance across the other prayers.';
  }

  @override
  String aiAlertFullDayTitle(int count) {
    return 'Busy day ahead ($count tasks)';
  }

  @override
  String get aiAlertFullDayBody =>
      'No tasks completed yet as evening nears. Want to prioritize the essentials?';

  @override
  String aiAlertFullDayPrompt(int count) {
    return 'I have $count tasks left today and haven\'t started. Help me prioritize a realistic plan before sleep.';
  }

  @override
  String get aiErrMissingGroqKey => 'Please enter your Groq API key first.';

  @override
  String get aiErrInvalidGroqKey =>
      'Invalid or expired Groq key. Check it in Settings.';

  @override
  String get aiErrGroqRateLimit =>
      'Groq rate limit reached. Wait a moment and try again.';

  @override
  String get aiErrGroqModelUnavailable =>
      'Selected Groq model is unavailable (404). Try another model in Settings.';

  @override
  String aiErrGroqStatus(int code) {
    return 'Couldn\'t reach Groq ($code).';
  }

  @override
  String get aiErrNoInternetRetry =>
      'No internet connection. Check your network and retry.';

  @override
  String get aiErrGroqTimeout => 'Groq request timed out. Please try again.';

  @override
  String get aiErrLocalModelMissing =>
      'Local model file is missing. Re-download it from Settings.';

  @override
  String get aiErrLocalModelRun =>
      'Couldn\'t run the local model on this device. Try a lighter model or Cloud.';

  @override
  String get aiErrLocalModelUnexpected =>
      'An error occurred while running the local model.';

  @override
  String aiErrDlStatus(int code) {
    return 'Model download failed ($code).';
  }

  @override
  String get aiErrDlInterrupted =>
      'Download paused before completion. You can resume later.';

  @override
  String get aiErrDlCorrupt =>
      'Downloaded file is incomplete or corrupt (invalid GGUF).';

  @override
  String get aiErrDlNoInternet =>
      'No internet connection to finish downloading.';

  @override
  String get unitHourShort => 'h';

  @override
  String get unitMinShort => 'm';

  @override
  String get unitSecShort => 's';

  @override
  String get focusModeRibat => 'Until next prayer';

  @override
  String get focusModePomodoro => 'Smart Pomodoro';

  @override
  String get focusModeCustom => 'Custom timer';

  @override
  String get focusBreakOverTitle => 'Break\'s over ☕';

  @override
  String get focusBreakOverBody => 'Ready for the next focus round?';

  @override
  String get focusShortBreakTitle => 'Short break ☕';

  @override
  String get focusShortBreakBody =>
      'Focus block done! Take a 5-minute breather.';

  @override
  String get projTplCatAll => 'All';

  @override
  String get projTplCatFaith => 'Faith & Knowledge';

  @override
  String get projTplCatTech => 'Tech & Work';

  @override
  String get projTplCatLife => 'Life & Wellness';

  @override
  String get projTplSheetTitle => 'Starter Project Templates';

  @override
  String get projTplSheetSubtitle =>
      'Pick a template, preview milestones, or customize it';

  @override
  String get projTplSearchHint => 'Search: Quran, app, language, finance...';

  @override
  String get projTplEmpty => 'No matching project templates';

  @override
  String projTplGroupsBadge(int count) {
    return '$count sections';
  }

  @override
  String projTplTasksBadge(int count) {
    return '$count tasks';
  }

  @override
  String get projTplNameLabel => 'Project name';

  @override
  String get projTplNameHint => 'Enter project name...';

  @override
  String get projTplIncludeGroups => 'Include starter sections & tasks';

  @override
  String get projTplPickBelow => 'Select the tasks you want below';

  @override
  String get projTplEmptyNotice =>
      'Creates an empty project with name & icon only';

  @override
  String get projTplDeselectAll => 'Clear all';

  @override
  String get projTplSelectAll => 'Select all';

  @override
  String projTplCreateSelected(int count) {
    return 'Create with selected ($count)';
  }

  @override
  String get projTplCreateEmpty => 'Create empty project';

  @override
  String get pt1Title => 'Quran Memorization & Reflection';

  @override
  String get pt1Desc =>
      'Milestones to memorize, review, and reflect on the Quran';

  @override
  String get pt1G1 => 'Memorization & Review';

  @override
  String get pt1G1T1 => 'Memorize first 5 juz solidly';

  @override
  String get pt1G1T2 => 'Daily revision of memorized portions';

  @override
  String get pt1G1T3 => 'Recite one quarter hizb from memory daily';

  @override
  String get pt1G2 => 'Tafsir & Reflection';

  @override
  String get pt1G2T1 => 'Read tafsir for planned surahs';

  @override
  String get pt1G2T2 => 'Write weekly insights & reflections';

  @override
  String get pt1G3 => 'Daily Wird';

  @override
  String get pt1G3T1 => 'Recite 1 juz daily calmly';

  @override
  String get pt1G3T2 => 'Listen to a master reciter to refine tajwid';

  @override
  String get pt2Title => 'Build & Launch an App';

  @override
  String get pt2Desc => 'From planning and design to testing and launch';

  @override
  String get pt2G1 => 'Planning & Architecture';

  @override
  String get pt2G1T1 => 'Define requirements & data schema';

  @override
  String get pt2G1T2 => 'Break features into milestones';

  @override
  String get pt2G2 => 'Design & UX';

  @override
  String get pt2G2T1 => 'Design visual identity & app icon';

  @override
  String get pt2G2T2 => 'Wireframe core user flows';

  @override
  String get pt2G3 => 'Development & Testing';

  @override
  String get pt2G3T1 => 'Build UI screens';

  @override
  String get pt2G3T2 => 'Connect business logic & database';

  @override
  String get pt2G3T3 => 'Write tests & fix bugs';

  @override
  String get pt2G4 => 'Launch & Marketing';

  @override
  String get pt2G4T1 => 'Prepare store screenshots & listing';

  @override
  String get pt2G4T2 => 'Ship v1 & gather user feedback';

  @override
  String get pt3Title => 'Reading & Learning Plan';

  @override
  String get pt3Desc =>
      'A practical plan to read, summarize, and apply great books';

  @override
  String get pt3G1 => 'Reading List';

  @override
  String get pt3G1T1 => 'Pick 3 books (Seerah, thought, leadership)';

  @override
  String get pt3G1T2 => 'Read 15 pages daily';

  @override
  String get pt3G2 => 'Read & Summarize';

  @override
  String get pt3G2T1 => 'Summarize top 10 ideas per book';

  @override
  String get pt3G2T2 => 'Save favorite quotes in Reflections';

  @override
  String get pt3G3 => 'Real-world Action';

  @override
  String get pt3G3T1 => 'Apply one takeaway habit every week';

  @override
  String get pt4Title => 'Master a New Language';

  @override
  String get pt4Desc =>
      'Balanced track for vocab, listening, grammar & speaking';

  @override
  String get pt4G1 => 'Vocabulary & Listening';

  @override
  String get pt4G1T1 => 'Learn 15 new words daily in context';

  @override
  String get pt4G1T2 => 'Listen to a 20-min learning podcast';

  @override
  String get pt4G2 => 'Grammar & Practice';

  @override
  String get pt4G2T1 => 'Finish one grammar lesson & examples';

  @override
  String get pt4G2T2 => 'Write one short paragraph daily';

  @override
  String get pt4G3 => 'Speaking & Reading';

  @override
  String get pt4G3T1 => 'Read a simple article weekly';

  @override
  String get pt4G3T2 => 'Practice speaking aloud for 10 min';

  @override
  String get pt5Title => 'Launch a Store or Business';

  @override
  String get pt5Desc => 'Steps from market research to your first sales';

  @override
  String get pt5G1 => 'Market & Product Research';

  @override
  String get pt5G1T1 => 'Define target audience & pain point';

  @override
  String get pt5G1T2 => 'Select suppliers & set pricing';

  @override
  String get pt5G2 => 'Branding & Setup';

  @override
  String get pt5G2T1 => 'Design logo & build online store';

  @override
  String get pt5G2T2 => 'Set up payments & shipping';

  @override
  String get pt5G3 => 'Marketing & Sales';

  @override
  String get pt5G3T1 => 'Plan launch content & campaign';

  @override
  String get pt5G3T2 => 'Follow up first 10 customers';

  @override
  String get pt6Title => 'Ramadan & Season of Worship';

  @override
  String get pt6Desc => 'A calm plan for heart, Quran, night prayers & charity';

  @override
  String get pt6G1 => 'Heart & Daily Wird';

  @override
  String get pt6G1T1 => 'Set target Quran completions';

  @override
  String get pt6G1T2 => 'Anchor morning/evening adhkar & sunnahs';

  @override
  String get pt6G2 => 'Fasting & Night Prayer';

  @override
  String get pt6G2T1 => 'Fast Mondays & Thursdays to prepare';

  @override
  String get pt6G2T2 => 'Dedicate a steady night prayer routine';

  @override
  String get pt6G3 => 'Charity & Family';

  @override
  String get pt6G3T1 => 'Budget for charity & iftar meals';

  @override
  String get pt6G3T2 => 'Weekly family reflection circle';

  @override
  String get pt7Title => 'Fitness & Strength Journey';

  @override
  String get pt7Desc => 'Balanced program for training, nutrition & sleep';

  @override
  String get pt7G1 => 'Workout Plan';

  @override
  String get pt7G1T1 => 'Complete 4 workouts per week';

  @override
  String get pt7G1T2 => 'Hit 8,000 steps daily';

  @override
  String get pt7G2 => 'Nutrition & Hydration';

  @override
  String get pt7G2T1 => 'Drink 8 glasses of water daily';

  @override
  String get pt7G2T2 => 'Prep balanced meals & cut sugar';

  @override
  String get pt7G3 => 'Sleep & Recovery';

  @override
  String get pt7G3T1 => 'Sleep 7 hours early each night';

  @override
  String get pt7G3T2 => '10-minute stretching after workouts';

  @override
  String get pt8Title => 'Exam Prep & Study Excellence';

  @override
  String get pt8Desc => 'Organize resources, study blocks & practice tests';

  @override
  String get pt8G1 => 'Gather Resources';

  @override
  String get pt8G1T1 => 'List syllabus & trusted summaries';

  @override
  String get pt8G1T2 => 'Identify strong & weak subjects';

  @override
  String get pt8G2 => 'Study Schedule';

  @override
  String get pt8G2T1 => 'Daily 45-min focused study blocks';

  @override
  String get pt8G2T2 => 'Mind-map each chapter';

  @override
  String get pt8G3 => 'Review & Mock Exams';

  @override
  String get pt8G3T1 => 'Solve 3 past exam papers';

  @override
  String get pt8G3T2 => 'Review common mistakes before exam';

  @override
  String get pt9Title => 'Personal Finance & Savings';

  @override
  String get pt9Desc => 'Budgeting, obligations & building an emergency fund';

  @override
  String get pt9G1 => 'Track Expenses';

  @override
  String get pt9G1T1 => 'Log income & fixed bills';

  @override
  String get pt9G1T2 => 'Cancel unused subscriptions';

  @override
  String get pt9G2 => 'Budget & Save';

  @override
  String get pt9G2T1 => 'Set a fixed monthly saving rate';

  @override
  String get pt9G2T2 => 'Build a 3-month emergency fund';

  @override
  String get pt9G3 => 'Charity & Income Growth';

  @override
  String get pt9G3T1 => 'Set aside regular monthly charity';

  @override
  String get pt9G3T2 => 'Develop a skill or side income';

  @override
  String get pt10Title => 'Declutter & Refresh Home';

  @override
  String get pt10Desc =>
      'A practical plan to declutter and organize every room';

  @override
  String get pt10G1 => 'Sort & Declutter';

  @override
  String get pt10G1T1 => 'Sort clothes & donate unused items';

  @override
  String get pt10G1T2 => 'Recycle old papers & broken tools';

  @override
  String get pt10G2 => 'Organize & Store';

  @override
  String get pt10G2T1 => 'Tidy desk & workspace';

  @override
  String get pt10G2T2 => 'Organize closets & kitchen with bins';

  @override
  String get pt10G3 => 'Maintenance & Refresh';

  @override
  String get pt10G3T1 => 'Fix small home repairs';

  @override
  String get pt10G3T2 => 'Add cozy lighting & calm touches';

  @override
  String get at001 => 'Morning Adhkar';

  @override
  String get at002 => 'Daily fortress of remembrance from Fajr until sunrise';

  @override
  String get at003 => 'Evening Adhkar';

  @override
  String get at004 => 'Daily remembrance from Asr until Maghrib';

  @override
  String get at005 => 'Sleep Adhkar & Surah Al-Mulk';

  @override
  String get at006 => 'Wudu, Surah Al-Mulk & bedtime remembrance';

  @override
  String get at007 => 'Duha Prayer';

  @override
  String get at008 =>
      'Voluntary morning prayer from sunrise until before Dhuhr';

  @override
  String get at009 => 'rak\'ah';

  @override
  String get at010 => 'Rawatib Sunnah Prayers (12 rak\'ah)';

  @override
  String get at011 => 'Consistent pre/post obligatory prayer sunnahs';

  @override
  String get at012 => 'Witr Prayer';

  @override
  String get at013 => 'Seal the night prayer, even with a single rak\'ah';

  @override
  String get at015 => 'Surah Al-Kahf';

  @override
  String get at016 => 'A light between two Fridays';

  @override
  String get at017 => 'surah';

  @override
  String get at018 => 'Daily Quran Recitation';

  @override
  String get at019 => 'Read steady pages daily with calm reflection';

  @override
  String get at020 => 'page';

  @override
  String get at021 => 'Memorize a new Quran page';

  @override
  String get at022 => 'Memorize and anchor one fresh page after Fajr';

  @override
  String get at023 => 'Review Memorized Quran';

  @override
  String get at024 => 'Keep prior memorization firm and fresh';

  @override
  String get at025 => 'Night Prayer (Qiyam)';

  @override
  String get at026 => 'Quiet intimate prayer in the stillness of the night';

  @override
  String get at027 => 'Istighfar 100 times';

  @override
  String get at028 => 'Daily relief of worries and renewal of repentance';

  @override
  String get at029 => 'times';

  @override
  String get at030 => 'Send Salawat upon the Prophet ﷺ';

  @override
  String get at031 => 'Increase blessings upon the beloved Prophet ﷺ';

  @override
  String get at032 => 'Monday & Thursday Fast';

  @override
  String get at033 => 'Revive the weekly prophetic fasting sunnah';

  @override
  String get at034 => 'White Days Fast (13–15)';

  @override
  String get at035 => 'Fasting the 13th, 14th, and 15th of each Hijri month';

  @override
  String get at036 => 'days';

  @override
  String get at037 => 'Deep Work Session';

  @override
  String get at038 => '45 min of distraction-free focus on your #1 priority';

  @override
  String get at039 => 'min';

  @override
  String get at040 => 'Plan tomorrow evening before sleep';

  @override
  String get at041 => 'Write top 3 priorities before bed for a clear start';

  @override
  String get at042 => 'Read a beneficial book';

  @override
  String get at043 => 'Read 10 focused pages and note one takeaway';

  @override
  String get at044 => 'Practice a new language';

  @override
  String get at045 => '15 minutes of listening and vocabulary daily';

  @override
  String get at046 => 'Daily journaling & reflection';

  @override
  String get at047 => 'Clear thoughts and record blessings & lessons';

  @override
  String get at048 => 'Listen to a podcast or lesson';

  @override
  String get at049 => 'Turn commutes or walks into calm learning';

  @override
  String get at050 => 'Learn a work or tech skill';

  @override
  String get at051 => 'Hands-on practice of one lesson in your craft';

  @override
  String get at052 => 'lesson';

  @override
  String get at053 => 'Weekly progress review';

  @override
  String get at054 => 'Review this week\'s wins and adjust next week';

  @override
  String get at056 => 'Review goals';

  @override
  String get at057 => 'Plan the next day';

  @override
  String get at058 => 'Watch a learning video';

  @override
  String get at059 => 'video';

  @override
  String get at060 => 'Brain puzzles';

  @override
  String get at061 => 'Creative brainstorming';

  @override
  String get at062 => '8,000 steps daily';

  @override
  String get at063 => 'Daily walk for energy and a clear mind';

  @override
  String get at064 => 'step';

  @override
  String get at065 => 'Go to the gym';

  @override
  String get at066 => 'Strength & conditioning workout';

  @override
  String get at067 => 'Walk 30 minutes';

  @override
  String get at068 => 'Steady outdoor walk';

  @override
  String get at069 => 'Stretching & mobility';

  @override
  String get at070 => 'Release back & neck tension after long sitting';

  @override
  String get at071 => 'Run 15 minutes';

  @override
  String get at072 => 'Boost cardio endurance';

  @override
  String get at073 => 'Home bodyweight workout';

  @override
  String get at074 => 'Push-ups, pull-ups & core at home';

  @override
  String get at076 => 'Cycling';

  @override
  String get at077 => 'Swimming';

  @override
  String get at078 => 'Relaxation exercises';

  @override
  String get at079 => 'Breathing exercises';

  @override
  String get at080 => 'Take the stairs';

  @override
  String get at081 => 'floor';

  @override
  String get at082 => 'Drink 8 glasses of water';

  @override
  String get at083 => 'cup';

  @override
  String get at084 => 'Eat a serving of vegetables';

  @override
  String get at085 => 'serving';

  @override
  String get at086 => 'Eat a serving of fruit';

  @override
  String get at087 => 'Avoid added sugar';

  @override
  String get at088 => 'Skip fast food';

  @override
  String get at090 => 'Eat a healthy breakfast';

  @override
  String get at091 => 'Intermittent fasting (16h)';

  @override
  String get at092 => 'hour';

  @override
  String get at093 => 'Drink green tea';

  @override
  String get at094 => 'Eat raw nuts';

  @override
  String get at095 => 'handful';

  @override
  String get at096 => 'Cook at home';

  @override
  String get at097 => 'Check in on parents';

  @override
  String get at098 => 'Message a friend';

  @override
  String get at099 => 'Maintain family ties';

  @override
  String get at100 => 'Quality time with family';

  @override
  String get at101 => 'Help someone today';

  @override
  String get at103 => 'Play with the kids';

  @override
  String get at104 => 'Give a small gift';

  @override
  String get at105 => 'Speak a kind word';

  @override
  String get at106 => 'Listen attentively';

  @override
  String get at107 => 'Visit the sick';

  @override
  String get at108 => 'Sleep 7 hours';

  @override
  String get at109 => 'Brush teeth';

  @override
  String get at110 => 'Skincare routine';

  @override
  String get at111 => 'Take a shower';

  @override
  String get at112 => 'Rest eyes from screens';

  @override
  String get at114 => 'Good posture check';

  @override
  String get at115 => 'Routine health checkup';

  @override
  String get at116 => 'Floss teeth';

  @override
  String get at117 => 'Wash hands thoroughly';

  @override
  String get at118 => 'Get morning sunlight';

  @override
  String get at119 => 'Smoke-free day';

  @override
  String get at120 => 'Cut back caffeine';

  @override
  String get at121 => 'No phone before bed';

  @override
  String get at122 => 'Avoid backbiting';

  @override
  String get at123 => 'No staying up late';

  @override
  String get at125 => 'Limit social media';

  @override
  String get at126 => 'Hold back anger';

  @override
  String get at127 => 'No nail biting';

  @override
  String get at128 => 'No impulse buying';

  @override
  String get at129 => 'Avoid complaining';

  @override
  String get at130 => 'Make the bed';

  @override
  String get at131 => 'Wash dishes';

  @override
  String get at132 => 'Tidy room 10 min';

  @override
  String get at133 => 'Take out trash';

  @override
  String get at134 => 'Water plants';

  @override
  String get at136 => 'Air out the home';

  @override
  String get at137 => 'Prep tomorrow\'s clothes';

  @override
  String get at138 => 'Organize desk';

  @override
  String get at139 => 'Pay bills';

  @override
  String get at140 => 'Buy groceries';

  @override
  String get at141 => 'Wake up early';

  @override
  String get at142 => 'List 3 gratitudes';

  @override
  String get at143 => 'Consume mindfully';

  @override
  String get at144 => 'Learn from a mistake';

  @override
  String get at145 => 'Time for a hobby';

  @override
  String get at147 => 'Skip negative news';

  @override
  String get at148 => 'Track spending';

  @override
  String get at149 => 'Walk in nature';

  @override
  String get at150 => 'Donate unused item';

  @override
  String get at151 => 'Smile warmly';

  @override
  String get at152 => 'Small daily charity';

  @override
  String get at153 => 'Even a tiny gift or ongoing charity';

  @override
  String get at154 => 'Log daily expenses';

  @override
  String get at155 => 'Record every spend for financial clarity';

  @override
  String get at156 => 'No-spend luxury day';

  @override
  String get at157 => 'Stick to essentials and skip impulse buys';

  @override
  String get at158 => 'Weekly savings transfer';

  @override
  String get at159 => 'Set aside a fixed sum for savings';

  @override
  String get at160 => 'Monthly budget review';

  @override
  String get at161 => 'Review income, bills, savings & charity';

  @override
  String get at162 => 'Learn a halal finance skill';

  @override
  String get at163 => 'Read one article on halal money management';

  @override
  String get at165 => 'Scroll-free morning';

  @override
  String get at166 => 'No social media for the first 45 min awake';

  @override
  String get at167 => 'Screen-free wind-down';

  @override
  String get at168 => 'Keep phone away 30 min before sleep';

  @override
  String get at169 => 'Sunnah Midday Nap (Qaylulah)';

  @override
  String get at170 => 'Light 20-min midday rest to recharge';

  @override
  String get at171 => 'Consistent early bedtime';

  @override
  String get at172 => 'Wind down before 11 PM to wake refreshed for Fajr';

  @override
  String get at173 => 'Declutter apps & notifications';

  @override
  String get at174 => 'Mute noisy alerts & unfollow distractions';

  @override
  String get at175 => 'Weekly offline retreat';

  @override
  String get at176 => '2 hours for nature, family, or print reading';

  @override
  String get durPrayerNow => 'Prayer time is now';

  @override
  String get durLessThanMin => 'Less than a minute left';

  @override
  String durRemainingShort(String time) {
    return '$time left';
  }

  @override
  String durBetweenPrayers(String current, String next, String duration) {
    return 'Between $current & $next: $duration';
  }

  @override
  String get aiChatNewTitle => 'New chat';

  @override
  String get aiChatPreviousTitle => 'Previous chat';

  @override
  String get aiNeedLocalModelFirst =>
      'Please download and select a local model in Settings first.';

  @override
  String get aiNeedGroqKeyFirst =>
      'Please add your Groq API key in Settings first to start chatting.';

  @override
  String get aiGenerationStopped => 'Generation stopped.';

  @override
  String get aiEmptyReplyFallback =>
      'No response received. Please try rephrasing your request.';

  @override
  String get aiPreparedActionPrompt =>
      'I prepared the following action for your approval:';

  @override
  String aiToolAmbiguousActivity(String title) {
    return 'More than one activity matches \"$title\". Please specify the exact name.';
  }

  @override
  String aiToolActivityNotFound(String title) {
    return 'No activity found named \"$title\".';
  }

  @override
  String get aiSecureStorageError =>
      'Couldn\'t access encrypted storage to save your API key safely. Nothing was saved in plaintext.';

  @override
  String get timeAmShort => 'AM';

  @override
  String get timePmShort => 'PM';

  @override
  String get projShareMenuLabel => 'Share Project';

  @override
  String get projImportTooltip => 'Import Shared Project';

  @override
  String get projShareSheetTitle => 'Share Project';

  @override
  String projShareSheetSubtitle(String name) {
    return 'Share the \"$name\" plan so others can install it on their device';
  }

  @override
  String projSharePrivacyNotice(int tasks, int groups) {
    return '$tasks tasks in $groups groups will be shared — without your completion history or personal reminders.';
  }

  @override
  String get projShareAuthorLabel => 'Sender Name (Optional)';

  @override
  String get projShareAuthorHint => 'Leave blank to share anonymously';

  @override
  String get projShareNoteLabel => 'Note or Encouragement (Optional)';

  @override
  String get projShareNoteHint =>
      'e.g., A gradual plan to memorize Juz\' Amma in a month';

  @override
  String get projShareGroupsSection => 'Included Groups';

  @override
  String get projShareGeneralTasks => 'General Tasks (No Group)';

  @override
  String get projShareAsFile => 'Share as File (.ribat)';

  @override
  String get projShareCopyCode => 'Copy Share Code';

  @override
  String get projShareCodeCopied => 'Share code copied to clipboard';

  @override
  String get projShareQrTitle => 'QR Code for Direct Sharing';

  @override
  String get projShareQrTooLarge =>
      'This project is too large for a QR code — use the (.ribat) file or share code.';

  @override
  String get projShareNothingSelected =>
      'Select at least one group or task to share';

  @override
  String get projShareFileError =>
      'Could not create the share file, please try again';

  @override
  String get projImportSheetTitle => 'Import Project';

  @override
  String get projImportSheetSubtitle =>
      'Pick a .ribat file or paste a share code (RIBAT-1:...)';

  @override
  String get projImportPickFile => 'Choose File (.ribat)';

  @override
  String get projImportPasteCodeLabel => 'Or paste a share code here';

  @override
  String get projImportPasteHint => 'RIBAT-1:...';

  @override
  String get projImportPreviewBtn => 'Preview Project';

  @override
  String get projImportFromClipboard => 'Paste from Clipboard';

  @override
  String projImportByAuthor(String author) {
    return 'Created by: $author';
  }

  @override
  String get projImportNameLabel => 'Project Name After Install';

  @override
  String get projImportConflictTitle =>
      'A project with this name already exists';

  @override
  String get projImportConflictCopy => 'Create a New Copy';

  @override
  String get projImportConflictMerge => 'Merge New Tasks Only';

  @override
  String projImportSelectTasksTitle(int selected, int total) {
    return 'Tasks to Install ($selected/$total)';
  }

  @override
  String get projImportOnceDateHint =>
      'One-time tasks will automatically be scheduled for today.';

  @override
  String projImportInstallBtn(int count) {
    return 'Install Project ($count)';
  }

  @override
  String get projImportBackBtn => 'Back';

  @override
  String projImportSuccess(String name, int count) {
    return 'Installed \"$name\" ($count tasks)';
  }

  @override
  String projImportMergeSuccess(int count, String name) {
    return 'Merged $count new tasks into \"$name\"';
  }

  @override
  String get projImportUndone => 'Project import undone';

  @override
  String get projImportErrEmpty =>
      'Input is empty — pick a file or paste a share code.';

  @override
  String get projImportErrTooLarge =>
      'The file or code exceeds the allowed size limit (512 KB).';

  @override
  String get projImportErrInvalid =>
      'The file or code is invalid or corrupted.';

  @override
  String get projImportErrVersion =>
      'This share file version is not supported by this app version.';

  @override
  String get projImportErrChecksum =>
      'File integrity check failed — it appears modified or truncated.';

  @override
  String get projImportErrTooMany =>
      'This project exceeds the safe limit of groups or tasks.';

  @override
  String get projImportNoTasksSelected => 'Select at least one task to install';

  @override
  String get projShareCopyMessage => 'Copy Share Message (Telegram / WhatsApp)';

  @override
  String get projShareMessageCopied => 'Formatted share message copied';

  @override
  String get projShareCopyRawCode => 'Copy raw code only';

  @override
  String get projShareQrShareImage => 'Share QR Card as Image';

  @override
  String get projShareQrImageError =>
      'Could not save the QR card image, please try again';

  @override
  String get projShareQrCompactToggle => 'Compact QR (no note)';

  @override
  String get projShareMessagePreviewTitle => 'Message Preview';

  @override
  String projShareMsgHeader(String name) {
    return '\"$name\" plan in Al-Ribat';
  }

  @override
  String projShareMsgStats(int tasks, int groups) {
    return '$tasks tasks • $groups groups';
  }

  @override
  String get projShareMsgCta =>
      'Copy this message and paste it into \"Import Project\" in Al-Ribat:';

  @override
  String get projImportPasteMessageHint =>
      'Paste the Telegram/WhatsApp message or RIBAT-1:... code';

  @override
  String get projCloudSectionTitle => 'Cloud Short Code (Cleanest QR)';

  @override
  String get projCloudCreateBtn => 'Create Short Code (RBT-...)';

  @override
  String get projCloudUpdateBtn => 'Publish Plan Update';

  @override
  String projCloudPublishedSnack(String code) {
    return 'Cloud code published: $code';
  }

  @override
  String projCloudUpdatedSnack(int version) {
    return 'Cloud plan updated (v$version)';
  }

  @override
  String projCloudInstallCount(int count) {
    return '$count installs';
  }

  @override
  String projCloudVersionBadge(int version) {
    return 'v$version';
  }

  @override
  String get projCloudShortCodeHint =>
      'Share just this code — your QR becomes super clean and simple like Telegram.';

  @override
  String get projCloudUnavailable =>
      'Cloud publishing isn\'t available on this device — offline sharing (file, code, QR) still works.';

  @override
  String get projCloudSignInRequired =>
      'Sign in with Google from Settings first to create a cloud short code.';

  @override
  String get projCloudErrInvalidCode =>
      'Invalid short code format (example: RBT-7X2K9M).';

  @override
  String get projCloudErrNotFound =>
      'No shared project was found for this short code.';

  @override
  String get projCloudErrPermission =>
      'You don\'t have permission to modify this cloud project.';

  @override
  String get projCloudErrNetwork =>
      'Could not reach the cloud right now. Check your connection and try again.';

  @override
  String get projCloudFetching => 'Fetching project from the cloud...';

  @override
  String get projCommunityBtn => 'Community Hub';

  @override
  String get projCommunityTitle => 'Community Templates';

  @override
  String get projCommunitySubtitle =>
      'Plans shared by Al-Ribat users — preview and install in one tap';

  @override
  String get projCommunitySearchHint => 'Search community templates...';

  @override
  String get projCommunityEmpty =>
      'No published templates in this category yet.';

  @override
  String get projCommunityOfflineTitle => 'Community Hub needs cloud access';

  @override
  String get projCommunityOfflineDesc =>
      'You can always import any project offline using a .ribat file or share code.';

  @override
  String get projCommunityImportOfflineBtn => 'Import File or Code';

  @override
  String get projCommunityLoadMore => 'Load More';

  @override
  String get projCommunityInstallBtn => 'Preview & Install';

  @override
  String get projCommunityReportTooltip => 'Report inappropriate content';

  @override
  String get projCommunityReportSent =>
      'Report submitted for review, thank you';

  @override
  String get projCommunityReportReasonSpam => 'Spam or advertising';

  @override
  String get projCommunityReportReasonInappropriate => 'Inappropriate content';

  @override
  String get projCommunityPublishToggle => 'Publish to Community Hub';

  @override
  String get projCommunityPublishDesc =>
      'Lets others discover and install your plan from Community Templates';

  @override
  String get projCommunityPublishedSnack =>
      'Project published to Community Hub';

  @override
  String get projCommunityUnpublishedSnack =>
      'Project removed from Community Hub';

  @override
  String get settingsHomeProjectsTitle => 'Project Tasks on Home';

  @override
  String get settingsHomeProjectsSubtitle =>
      'Control whether project tasks appear on the Home screen';

  @override
  String get settingsHomeProjectsStatusHidden => 'Hidden';

  @override
  String get settingsHomeProjectsStatusShown => 'Shown';

  @override
  String settingsHomeProjectsStatusCustom(int shown, int total) {
    return '$shown of $total';
  }

  @override
  String get settingsHomeProjectsMasterTitle => 'Show project tasks on Home';

  @override
  String get settingsHomeProjectsMasterDesc =>
      'Hidden by default so project tasks stay inside Projects. General tasks, notifications, and stats are unaffected.';

  @override
  String get settingsHomeProjectsPerProjectHeader => 'Per-Project Overrides';

  @override
  String get settingsHomeProjectsEmpty =>
      'No projects yet. You can customize each project as soon as you create it.';

  @override
  String get settingsHomeProjectsResetBtn => 'Reset Overrides';

  @override
  String get settingsHomeProjectsResetSnack =>
      'Project visibility overrides reset';

  @override
  String get projectShowOnHomeLabel => 'Show on Home';

  @override
  String get projectHideFromHomeLabel => 'Hide from Home';

  @override
  String projectShownOnHomeSnack(String name) {
    return '\"$name\" will now appear on Home';
  }

  @override
  String projectHiddenFromHomeSnack(String name) {
    return '\"$name\" is now hidden from Home';
  }

  @override
  String get brainDumpAiRequiredMsg =>
      'Smart Triage requires AI. Set up a Cloud or Local model first.';

  @override
  String get brainDumpAiSetupAction => 'Set Up AI';

  @override
  String get brainDumpAiFailedMsg =>
      'Smart Triage failed via AI. Check your connection or AI settings.';

  @override
  String get brainDumpAiEmptyMsg =>
      'AI returned no clear suggestions. Try phrasing your text more clearly.';

  @override
  String get brainDumpTriagedByCloud => 'Triaged via Cloud (Groq)';

  @override
  String get brainDumpTriagedByLocal => 'Triaged via Local Model';

  @override
  String get aiStatusReady => 'Ready to use';

  @override
  String get aiStatusNeedsSetup => 'Needs setup';

  @override
  String get aiActiveEngineLabel => 'Active Engine';

  @override
  String get aiGlobalSettingsHeader => 'General Assistant Settings';

  @override
  String get aiSmartTriageStatusTitle => 'Smart Triage (Brain Dump)';

  @override
  String aiSmartTriageStatusReady(String engine) {
    return 'Connected to: $engine';
  }

  @override
  String get aiSmartTriageStatusOff =>
      'Not ready — finish Cloud or Local setup to enable Smart Triage.';

  @override
  String aiToolCompleteActivity(String title) {
    return 'Mark \"$title\" done for today';
  }

  @override
  String aiToolStartFocus(String title) {
    return 'Start focus session: $title';
  }

  @override
  String aiToolFocusDuration(int minutes) {
    return '$minutes min';
  }

  @override
  String get aiToolAddReflection => 'Save new reflection';

  @override
  String aiToolToggleProjectHome(String name) {
    return 'Update \"$name\" visibility on Home';
  }

  @override
  String aiToolUpdateTheme(String mode) {
    return 'Switch theme to: $mode';
  }

  @override
  String get aiToolAdjustBtn => 'Adjust';

  @override
  String aiToolExecuteAllBtn(int count) {
    return 'Apply All ($count)';
  }

  @override
  String aiToolAdjustPrompt(String title) {
    return 'Adjust the suggestion \"$title\" so that: ';
  }

  @override
  String get aiQuickAddTaskChip => '+ Task';

  @override
  String get aiQuickNewProjectChip => 'Project Plan';

  @override
  String get aiQuickFocusChip => 'Focus Session';

  @override
  String get aiQuickReflectChip => 'New Reflection';

  @override
  String get aiQuickAddTaskPrompt =>
      'Add a new task that fits my schedule today';

  @override
  String get aiQuickNewProjectPrompt =>
      'Suggest a complete project plan with clear tasks';

  @override
  String get aiQuickFocusPrompt => 'Start a 25-minute focus session for me';

  @override
  String get aiQuickReflectPrompt =>
      'Help me write a short reflection about my day';

  @override
  String get aiToolBtnStartFocus => 'Start Session';

  @override
  String get aiToolBtnDelete => 'Confirm Delete';

  @override
  String get aiToolBtnComplete => 'Mark Done';

  @override
  String get aiToolBtnSaveReflection => 'Save Reflection';

  @override
  String get aiToolBtnCreateProject => 'Create Project';

  @override
  String get aiToolBtnApplyEdit => 'Apply Edit';

  @override
  String get aiToolBtnApply => 'Apply';

  @override
  String get aiToolOpenBtn => 'Open';

  @override
  String get aiStyleSectionTitle => 'Communication Style & Memory';

  @override
  String get aiToneLabel => 'Assistant Tone';

  @override
  String get aiToneAuto => 'Auto';

  @override
  String get aiToneGentle => 'Gentle';

  @override
  String get aiToneBalanced => 'Balanced';

  @override
  String get aiToneFirm => 'Firm';

  @override
  String get aiVerbosityLabel => 'Reply Length';

  @override
  String get aiVerbosityConcise => 'Concise';

  @override
  String get aiVerbosityNormal => 'Normal';

  @override
  String get aiVerbosityDetailed => 'Detailed';

  @override
  String get aiMemoryTitle => 'Learned Style Notes';

  @override
  String get aiMemoryEmpty =>
      'No style notes saved yet. You can tell Ribat during chat (e.g., be firmer with me).';

  @override
  String get aiMemoryResetBtn => 'Clear Style Memory';

  @override
  String get aiMemoryResetSnack => 'Style memory cleared';

  @override
  String get aiToolUpdateUserStyle => 'Update communication style';

  @override
  String get aiToolBtnSavePreference => 'Save Preference';

  @override
  String syncDriveMeta(String date, String size) {
    return 'Last backup: $date • $size';
  }

  @override
  String get syncDriveNoBackupYet => 'No backup saved on Drive yet';

  @override
  String syncImportPreviewSubtitle(
      int activities, int projects, int reflections) {
    return '$activities activities • $reflections reflections • $projects projects';
  }

  @override
  String get syncIcsRangeTitle => 'Export range (.ics)';

  @override
  String get syncIcsRangeToday => 'Today only';

  @override
  String get syncIcsRangeWeek => '7 days (with recurrence)';

  @override
  String get syncIcsRangeMonth => '30 days (with recurrence)';

  @override
  String get syncGcalAutoSwitchTitle => 'Auto-sync with Google Calendar';

  @override
  String syncGcalLastSync(String date) {
    return 'Last sync: $date';
  }

  @override
  String get projectsImportSharedTitle => 'Import shared project';

  @override
  String get projectsImportSharedSub =>
      'Open a .ribat file, paste a code, or scan a QR';

  @override
  String get projectsStarterSectionTitle => 'Start with a template';

  @override
  String get projectsSeeAllTemplates => 'See all';

  @override
  String get projectsMenuTitle => 'Project options';

  @override
  String projectsBulkAssignCountSub(int count) {
    return '$count ungrouped tasks not linked to a project';
  }

  @override
  String get homeHeaderAiLabel => 'AI';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Begin your journey';

  @override
  String get onboardingReplayTitle => 'Replay app intro';

  @override
  String get onboardingReplaySub => 'Revisit the welcome tour and key features';

  @override
  String get onboardingS1Title => 'Welcome to Al-Ribat';

  @override
  String get onboardingS1Body =>
      'Make prayer the center of your day; organize tasks between each Adhan with calm and clarity.';

  @override
  String get onboardingS1Hadith =>
      '“Waiting for the next prayer after a prayer — that is Ribat.”';

  @override
  String get onboardingS2Title => 'Deep focus & calm reflections';

  @override
  String get onboardingS2Body =>
      'Focus sessions synced with prayer windows, plus a serene space to capture and beautifully share reflections.';

  @override
  String get onboardingS3Title => 'Projects & effortless sharing';

  @override
  String get onboardingS3Body =>
      'Break big goals into clear groups and tasks, start from templates, or share projects via .ribat file or QR code.';

  @override
  String get onboardingS3SharePill => '.ribat file · QR';

  @override
  String get onboardingS4Title => 'Private & tailored to you';

  @override
  String get onboardingS4Body =>
      '100% offline with zero ads or tracking, 6 languages, light & dark themes, and local lock protection.';

  @override
  String get onboardingPillOffline => '100% Offline';

  @override
  String get onboardingPillNoAds => 'Zero Ads';

  @override
  String get onboardingPillPrivate => 'Private & Safe';

  @override
  String get onboardingPillLanguages => '6 Languages';

  @override
  String get onboardingPillTheme => 'Light & Dark';

  @override
  String get onboardingS5Title => 'Ready to begin';

  @override
  String get onboardingS5Body =>
      'Choose automatic or manual location and enable prayer alerts now for accurate times, or anytime in Settings.';

  @override
  String get onboardingEnableLocation => 'Detect location automatically';

  @override
  String get onboardingEnableLocationDone => 'Location detected';

  @override
  String get onboardingEnableLocationManual => 'Choose city manually';

  @override
  String get onboardingEnableNotif => 'Enable prayer alerts';

  @override
  String get onboardingEnableNotifDone => 'Alerts enabled';

  @override
  String get notifSummaryChannelName => 'Daily Summaries';

  @override
  String notifPrayerEntryTitle1(String prayer) {
    return 'It is time for $prayer';
  }

  @override
  String notifPrayerEntryTitle2(String prayer) {
    return 'Find comfort in $prayer';
  }

  @override
  String notifPrayerEntryTitle3(String prayer) {
    return 'Your most important moment: $prayer';
  }

  @override
  String get notifPrayerEntryBody =>
      'Quiet minutes that align your day; tap to confirm once done.';

  @override
  String notifPrayerCheckTitle1(String prayer) {
    return 'Have you prayed $prayer?';
  }

  @override
  String notifPrayerCheckTitle2(String prayer) {
    return 'Gentle reminder for $prayer';
  }

  @override
  String get notifPrayerCheckBody =>
      'Two calm minutes are enough — cleared as soon as you confirm.';

  @override
  String get notifActionPrayed => 'Prayed ✓';

  @override
  String get notifActionSnooze15 => 'In 15m';

  @override
  String get notifActionDone => 'Done ✓';

  @override
  String get notifActionSnooze30 => 'Snooze 30m';

  @override
  String get notifActionBreak5 => '5m break';

  @override
  String get notifActionWriteNote => 'Add note';

  @override
  String get notifActionStartDay => 'Start day';

  @override
  String get notifActionWriteReflection => 'Reflect';

  @override
  String get notifTaskBodyDefault => 'Tap to complete or gently snooze.';

  @override
  String notifFocusEndedTitleMin(int minutes) {
    return 'Session complete · ${minutes}m';
  }

  @override
  String get notifMorningTitle => 'Peaceful morning — Start of day';

  @override
  String notifMorningBody(int count, String nextPrayer) {
    return '$count tasks today · Next: $nextPrayer.';
  }

  @override
  String get notifEveningTitle => 'End of day — Calm check-in';

  @override
  String notifEveningBody(int prayed, int tasks, int focusMin) {
    return 'Prayers $prayed/5 · Tasks $tasks · Focus ${focusMin}m.';
  }

  @override
  String get notifSoundCalm => 'Calm';

  @override
  String get notifSoundChime => 'Clarity';

  @override
  String get notifSoundBreeze => 'Breeze';

  @override
  String get notifSoundResonant => 'Resonant';

  @override
  String get notifSoundSystem => 'System default';

  @override
  String get notifSoundSilent => 'Silent';

  @override
  String get notifSoundCustom => 'Custom audio file';

  @override
  String get notifSoundPickFile => 'Choose audio file from device';

  @override
  String get notifSoundImportFailed =>
      'Could not save audio file. Try a smaller MP3 / OGG / WAV.';

  @override
  String get notifSendTestTitle => 'Send test notification';

  @override
  String get notifSendTestSub =>
      'Hear the tone and test Prayed ✓ & snooze buttons';

  @override
  String get notifTestSentToast => 'Test notification sent';

  @override
  String get notifPrayerEntryToggleTitle => 'Prayer time entry alert';

  @override
  String get notifPrayerEntryToggleSub =>
      'With Prayed ✓ and 15m snooze buttons';

  @override
  String get notifPrayerSoundTitle => 'Prayer tone';

  @override
  String get notifFocusSectionHeader => 'Deep Focus';

  @override
  String get notifFocusCompleteToggleTitle => 'Focus session complete alert';

  @override
  String get notifFocusCompleteToggleSub => 'With break and quick note buttons';

  @override
  String get notifFocusSoundTitle => 'Focus tone';

  @override
  String get notifTasksSectionHeader => 'Tasks & Habits';

  @override
  String get notifTasksToggleTitle => 'Task reminders';

  @override
  String get notifTasksToggleSub => 'Concise alerts with Done ✓ and 30m snooze';

  @override
  String get notifMuteInPrayerTitle => 'Respect prayer window';

  @override
  String get notifMuteInPrayerSub =>
      'Shift task alerts automatically until prayer ends';

  @override
  String get notifTaskSoundTitle => 'Task tone';

  @override
  String get notifSummarySectionHeader => 'Daily Summaries';

  @override
  String get notifMorningSummaryTitle => 'Start-of-day briefing';

  @override
  String get notifEveningSummaryTitle => 'End-of-day review';

  @override
  String get notifSummaryTimingTitle => 'Change timing (fixed / prayer-linked)';

  @override
  String notifAfterFajrSub(int minutes) {
    return '$minutes min after Fajr';
  }

  @override
  String notifAfterIshaSub(int minutes) {
    return '$minutes min after Isha';
  }

  @override
  String get widgetDayMapTitle => 'Day Map';

  @override
  String get widgetPrayersTitle => 'Today\'s Prayers';

  @override
  String get widgetPrayersSubtitle => 'Tap to confirm you prayed';

  @override
  String get widgetTasksTitle => 'Today\'s Tasks';

  @override
  String get widgetTasksEmpty => 'No tasks for today';

  @override
  String get widgetNowBadge => 'Now';

  @override
  String get widgetNoTasksLinked => 'Quiet time for Ribat';

  @override
  String get widgetNextPrayerLabel => 'Next Prayer';

  @override
  String get widgetRemainingPrefix => 'Left';

  @override
  String get widgetFocusTitle => 'Focus';

  @override
  String get widgetFocusStart25 => 'Start 25m';

  @override
  String get widgetFocusRunning => 'In session';

  @override
  String get widgetFocusPaused => 'Paused';

  @override
  String get widgetRingsTitle => 'Today\'s Balance';

  @override
  String get widgetRingsPrayers => 'Prayers';

  @override
  String get widgetRingsTasks => 'Tasks';

  @override
  String get widgetRingsFocus => 'Focus';

  @override
  String get widgetRingsMinShort => 'm';

  @override
  String get widgetHeroPriority => 'Priority now';

  @override
  String get widgetHeroStartFocus => 'Start Focus';

  @override
  String get widgetHeroDone => 'Done ✓';

  @override
  String get widgetHeroAllClear => 'Calm and organized day';

  @override
  String get widgetGridTitle => '28-day rhythm';

  @override
  String get widgetGridSubtitle => 'Small steady steps';

  @override
  String get widgetReflectionTitle => 'Daily Reflection';

  @override
  String get widgetReflectionMotto => '“That is Ribat”';

  @override
  String get widgetReflectionWrite => 'Write note';

  @override
  String get widgetReflectionFallback =>
      '“What you give to the space between two prayers with sincerity brings blessing to the rest of your day.”';

  @override
  String get widgetProjectEmptyTitle => 'Start first project';

  @override
  String get widgetProjectEmptySub => 'Break your goal into clear steps';

  @override
  String get widgetProjectContinue => 'Continue';

  @override
  String get supportRibbonTitle => 'Support Al-Ribat';

  @override
  String get supportRibbonSub =>
      '100% free & ad-free · Voluntary support helps it grow';

  @override
  String get supportScreenTitle => 'Support Al-Ribat';

  @override
  String get supportHeroTitle => 'Completely free for you';

  @override
  String get supportHeroBadge => 'No ads · No locked features';

  @override
  String get supportHeroBody =>
      'Al-Ribat was built to stay open to everyone without ads or paywalls. If it has helped you and you wish to support ongoing development, thank you deeply. Otherwise, your prayers and sharing the app mean just as much.';

  @override
  String get supportOpenHubButton => 'Contribute via Official Support Page';

  @override
  String get supportHubMethodsNote =>
      'Includes PayPal, Patreon, InstaPay & Vodafone Cash';

  @override
  String get supportFreeWaysHeader => 'Meaningful free ways to help';

  @override
  String get supportShareTitle => 'Share Al-Ribat with someone you love';

  @override
  String get supportShareSub => 'Copy the official website link and send it';

  @override
  String get supportLinkCopied => 'Al-Ribat link copied ✓';

  @override
  String get supportFeedbackTitle => 'Send feedback or an idea';

  @override
  String get supportFeedbackSub => 'Your thoughts help shape future updates';

  @override
  String get supportSuggestMethodTitle => 'Suggest another support method';

  @override
  String get supportSuggestMethodSub =>
      'Let us know the payment method easiest for you';

  @override
  String get supportClosingNote =>
      'Thank you for using Al-Ribat — all support is completely optional and never unlocks or restricts any feature.';

  @override
  String get diagPromptTitle => 'Help Improve Al-Ribat';

  @override
  String get diagPromptBody =>
      'Would you like to save technical error logs locally on your device? This is completely optional with zero tracking or automatic uploads.';

  @override
  String get diagPromptIncluded =>
      'Saved only: error type, timestamp, app version, and OS platform.';

  @override
  String get diagPromptExcluded =>
      'Never saved: your activities, reflections, location, or any personal data.';

  @override
  String get diagPromptEnable => 'Enable (Optional)';

  @override
  String get diagPromptSkip => 'Not Now';

  @override
  String get diagSettingsTitle => 'Diagnostic Logs';

  @override
  String get diagSettingsSub => 'Optional · Local-only with zero tracking';

  @override
  String get diagToggleTitle => 'Save Error Logs Locally';

  @override
  String get diagToggleSub =>
      'Kept on your device only so you can share them manually when reporting an issue';

  @override
  String diagEntriesCount(int count) {
    return 'Saved log entries: $count';
  }

  @override
  String get diagShareBtn => 'Share Log File (.txt)';

  @override
  String get diagTelegramBtn => 'Send via Al-Ribat Community (Telegram)';

  @override
  String get diagTelegramHint =>
      'You can attach the log file in messages or comments on the official channel to help us fix the issue.';

  @override
  String get diagClearBtn => 'Clear Logs';

  @override
  String get diagClearedSnack => 'Diagnostic logs cleared';

  @override
  String get diagEmptyPreview => 'No error logs saved right now.';

  @override
  String get diagPreviewHeader => 'Recent Logs Preview';
}
