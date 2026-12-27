// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الرباط';

  @override
  String get appTagline => 'ثباتٌ بين الصلوات';

  @override
  String get navProjects => 'المشاريع';

  @override
  String get navFocus => 'التركيز';

  @override
  String get navToday => 'اليوم';

  @override
  String get navReflections => 'التأملات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get navAddActivity => 'إضافة نشاط';

  @override
  String get actionSave => 'حفظ';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionUndo => 'تراجع';

  @override
  String get actionSelectAll => 'تحديد الكل';

  @override
  String get actionClearAll => 'إلغاء الكل';

  @override
  String get actionSearch => 'بحث...';

  @override
  String get actionDone => 'تم';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get homeYesterday => 'أمس';

  @override
  String get homeTomorrow => 'غداً';

  @override
  String get homeReturnToToday => 'العودة لليوم';

  @override
  String get homePreviousDay => 'اليوم السابق';

  @override
  String get homeNextDay => 'اليوم التالي';

  @override
  String homePastArchiveDays(int days) {
    return 'أرشيف الماضي · قبل $days أيام';
  }

  @override
  String homeFuturePlanDays(int days) {
    return 'تخطيط مستقبلي · بعد $days أيام';
  }

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get brainDumpTitle => 'تفريغ الذهن';

  @override
  String get brainDumpInbox => 'صندوق الانتظار';

  @override
  String get brainDumpQuickCapture => 'تفريغ سريع';

  @override
  String get brainDumpAction => 'تفريغ';

  @override
  String get projectsTitle => 'المشاريع';

  @override
  String get projectsEmptyTitle => 'لا توجد مشاريع مضافة حتى الآن';

  @override
  String get projectsEmptySubtitle =>
      'قسّم أهدافك الكبرى إلى مراحل ومهام واضحة\nتتابعها يومياً بهدوء وإتقان.';

  @override
  String get projectsTemplatesButton => 'قوالب جاهزة';

  @override
  String get projectsNewButton => 'مشروع جديد';

  @override
  String get projectsGeneralTasks => 'مهام عامة (غير مرتبطة بمشروع)';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsAppearanceSection => 'المظهر والواجهة';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeSystem => 'تلقائي';

  @override
  String get settingsTypographyTitle => 'الخطوط والمظهر واللغة';

  @override
  String get settingsLanguageLabel => 'لغة التطبيق';

  @override
  String get settingsLanguageSystem => 'تلقائي (لغة الجهاز)';

  @override
  String get settingsFontLabel => 'خط التطبيق';

  @override
  String get settingsTextSizeLabel => 'حجم النص';

  @override
  String get settingsNumeralsLabel => 'نظام الأرقام';

  @override
  String get settingsNumeralsHint => 'ينطبق على الساعات والتواريخ والأرقام';

  @override
  String get settingsShowHijri => 'إظهار التاريخ الهجري';

  @override
  String get settingsShowHijriHint =>
      'يظهر بهدوء أسفل التاريخ الميلادي في الرئيسية';

  @override
  String get settingsLivePreview => 'معاينة مباشرة';

  @override
  String settingsPreviewSample(String time) {
    return 'الرباط — حافظ على وردك اليومي $time';
  }

  @override
  String get fontTajawal => 'تجوّل — Tajawal';

  @override
  String get fontCairo => 'كايرو — Cairo';

  @override
  String get fontIbmPlex => 'IBM Plex Arabic';

  @override
  String get fontThmanyah => 'ثمانية — Thmanyah';

  @override
  String get fontRubik => 'روبيك — Rubik';

  @override
  String get fontCustom => 'خط مخصص';

  @override
  String get scaleCompact => 'صغير';

  @override
  String get scaleNormal => 'عادي';

  @override
  String get scaleComfortable => 'مريح';

  @override
  String get scaleLarge => 'كبير';

  @override
  String get settingsSectionPersonalization => 'التخصيص والمظهر';

  @override
  String get settingsSectionPrayer => 'الصلاة والتنبيهات';

  @override
  String get settingsHubPersonalizationSub =>
      'اللغة، الخط، العبارات، وظهور المشاريع';

  @override
  String get settingsHubPrayerAlertsSub => 'الموقع، طريقة الحساب، والتنبيهات';

  @override
  String get settingsSectionAi => 'الذكاء الاصطناعي';

  @override
  String get settingsSectionDataSecurity => 'البيانات والأمان';

  @override
  String get settingsSectionAbout => 'حول التطبيق';

  @override
  String get settingsAppearanceTitle => 'المظهر والخطوط';

  @override
  String get settingsQuotesTitle => 'الجمل التحفيزية';

  @override
  String get settingsQuotesSubtitle => 'جمل جاهزة وقابلة للتخصيص';

  @override
  String get settingsPrayerLocationTitle => 'الصلاة والموقع';

  @override
  String get settingsNotificationsTitle => 'الإشعارات والتركيز';

  @override
  String get settingsNotificationsSubtitle => 'تنبيهات الأذان ووضع الهدوء';

  @override
  String get settingsAiTitle => 'المساعد الذكي';

  @override
  String get settingsAiSubtitle => 'إعداد المزوِّد وصلاحيات الخصوصية';

  @override
  String get settingsSyncTitle => 'المزامنة والنسخ';

  @override
  String get settingsSyncSubtitle => 'سحابة Google وملفات JSON';

  @override
  String get settingsAppLockTitle => 'قفل التطبيق';

  @override
  String get settingsAppLockSubtitle => 'حماية بياناتك برمز من 4 أرقام';

  @override
  String get settingsAboutTitle => 'عن التطبيق';

  @override
  String get settingsAboutSubtitle => 'الإصدار، التواصل، وسياسة الخصوصية';

  @override
  String get settingsLocalBackupLabel => 'الرباط — الحفظ المحلي';

  @override
  String get settingsLocalBackupHint => 'النسخ الاحتياطي المحلي (JSON) متاح';

  @override
  String get statusEnabled => 'مفعّلة';

  @override
  String get statusDisabled => 'متوقفة';

  @override
  String get statusActive => 'مفعّل';

  @override
  String get statusInactive => 'غير مفعّل';

  @override
  String get settingsLanguageSubtitleSystem => 'تلقائي حسب لغة الجهاز';

  @override
  String get settingsLanguageSubtitleRtl => 'اتجاه القراءة من اليمين لليسار';

  @override
  String get settingsLanguageSubtitleLtr => 'اتجاه القراءة من اليسار لليمين';

  @override
  String get settingsFontPickFromDevice => 'اختيار خط من جهازك (TTF / OTF)';

  @override
  String get settingsFontPickHint => 'أضف أي خط تملكه لتطبيقه على كامل الواجهة';

  @override
  String get settingsFontCustomSaved => 'خط مخصص محفوظ محلياً داخل التطبيق';

  @override
  String get settingsFontRemoved => 'تمت إزالة الخط المخصص';

  @override
  String get settingsFontError =>
      'تعذر تحميل ملف الخط. تأكد أنه بصيغة TTF أو OTF.';

  @override
  String get homeNoPhaseTasksTitle => 'لا توجد مهام مرتبطة بهذه الصلاة';

  @override
  String get homeNoPhaseTasksSubtitle =>
      'أضف ورداً أو سنة أو مهمة لتنظيم وقتك بهدوء.';

  @override
  String get homeAddActivityNow => 'أضف نشاطاً الآن';

  @override
  String get homeIndependentTasks => 'المهام الحرة (طوال اليوم)';

  @override
  String get homeAllDone => 'مكتملة';

  @override
  String get homeAdd => 'إضافة';

  @override
  String get brainDumpSubtitle => 'اكتب أي فكرة أو تواصل بلا ترتيب';

  @override
  String homeRibatAfterPrayer(String prayer) {
    return 'رباط ما بعد $prayer';
  }

  @override
  String homeRemainingToPrayer(String remaining, String prayer) {
    return '$remaining حتى أذان $prayer';
  }

  @override
  String homeUntilAdhanLabel(String prayer) {
    return 'حتى أذان $prayer';
  }

  @override
  String homeFromToPrayer(String from, String to) {
    return 'من $from إلى $to: ';
  }

  @override
  String homeRemainingShort(String remaining) {
    return 'متبقي $remaining';
  }

  @override
  String homePrayerWindowTasks(String prayer) {
    return 'مهام صلاة $prayer';
  }

  @override
  String homeAddToPrayer(String prayer) {
    return 'إضافة لـ$prayer';
  }

  @override
  String get statsTitle => 'الإحصائيات';

  @override
  String get focusFullScreen => 'وضع ملء الشاشة';

  @override
  String get focusHistory => 'سجل الجلسات السابقة';

  @override
  String get reflectionsNew => 'خاطرة جديدة';

  @override
  String get locationManual => 'يدوي';

  @override
  String get locationAutoGps => 'GPS تلقائي';

  @override
  String get accountGoogle => 'حساب Google';

  @override
  String get accountCloudConnected => 'المزامنة السحابية متصلة';

  @override
  String get accountTapToConnect => 'اضغط لربط حساب Google والمزامنة';

  @override
  String get homeActivityAdded => 'أُضِيف النشاط';

  @override
  String homeActivityAddedForDay(String date) {
    return 'أُضِيف النشاط ليوم $date';
  }

  @override
  String get homeNoPrayerData => 'لا تتوفر بيانات للصلاة اليوم.';

  @override
  String get commonRefresh => 'تحديث';

  @override
  String get projectsBulkAssignTooltip => 'توزيع المهام على المشاريع';

  @override
  String get projectsTemplatesTooltip => 'قوالب ملهمة';

  @override
  String projectsCreatedMessage(String name) {
    return 'تم إنشاء مشروع «$name».';
  }

  @override
  String deleteActivityTitle(String title) {
    return 'حذف «$title»';
  }

  @override
  String get deleteActivitySubtitle => 'اختر كيف تريد التعامل مع هذا النشاط:';

  @override
  String get deleteSkipTodayTitle => 'تخطي لليوم فقط';

  @override
  String get deleteSkipTodaySubtitle => 'لن يظهر اليوم، وسيعود غداً';

  @override
  String get deleteEndFutureTitle => 'إيقاف من اليوم والمستقبل';

  @override
  String get deleteEndFutureSubtitle => 'يُحفظ في السجل الماضي ويتوقف مستقبلاً';

  @override
  String get deleteForeverTitle => 'حذف نهائي';

  @override
  String get deleteForeverSubtitle => 'مسح النشاط وسجلاته بالكامل';

  @override
  String get statsGuideTitle => 'دليل قراءة الإحصائيات';

  @override
  String get statsGuideRingTitle => 'حلقة الالتزام الأسبوعي';

  @override
  String get statsGuideRingDesc =>
      'تقيس نسبة ما أنجزته مقارنةً بكل المهام المستحقة من السبت حتى اليوم.';

  @override
  String get statsGuideStreakTitle => 'سلسلة الثبات';

  @override
  String get statsGuideStreakDesc =>
      'عدد الأيام المتتالية التي أنجزت فيها؛ المداومة على القليل تصنع أثراً عظيماً.';

  @override
  String get statsGuideMapTitle => 'نبض الأسبوع وخريطة الصلوات';

  @override
  String get statsGuideMapDesc =>
      'تكشف لك أيام نشاطك وفتورك، وأي صلاة تحقق عندها أعلى إنتاجية.';

  @override
  String get statsGuideSkipTitle => 'النشاط الأكثر تخطياً';

  @override
  String get statsGuideSkipDesc =>
      'إشارة لتبسيط هذا النشاط أو نقله لصلاة أنسب.';

  @override
  String get focusMiniPaused => 'موقوفة مؤقتاً · انقر للتكبير';

  @override
  String get focusMiniActive => 'جلسة تركيز نشطة';

  @override
  String get focusZenNoSession => 'لا توجد جلسة نشطة';

  @override
  String get focusZenBack => 'العودة';

  @override
  String get focusZenPaused => 'موقوفة مؤقتاً';

  @override
  String get focusZenActive => 'وضع التركيز';

  @override
  String focusZenLinked(String title) {
    return 'مرتبط بـ: $title';
  }

  @override
  String get focusModeUntilPrayer => 'حتى الأذان';

  @override
  String get focusModeTimer => 'مؤقت';

  @override
  String get focusModeOpen => 'تركيز مفتوح';

  @override
  String focusModeUntilDesc(String prayer, String time, String remaining) {
    return 'الرباط حتى $prayer ($time) · متبقي $remaining';
  }

  @override
  String get focusModeUntilFallback =>
      'يضبط المؤقت تلقائياً حتى موعد الصلاة القادمة';

  @override
  String get focusModeTimerDesc => 'اختر مدة جاهزة أو خصّص الساعات والدقائق';

  @override
  String get focusModeOpenDesc => 'عدّ تصاعدي حر بدون حد زمني';

  @override
  String get focusEndTitle => 'إنهاء الجلسة';

  @override
  String get focusEndMessage =>
      'هل ترغب في حفظ الدقائق المنجزة حتى الآن أم إلغاء الجلسة؟';

  @override
  String get focusEndSave => 'حفظ واكتمال';

  @override
  String get focusEndSaveSubtitle => 'توثيق الوقت المنجز في سجل الجلسات';

  @override
  String get focusEndDiscard => 'إلغاء دون حفظ';

  @override
  String get focusEndKeepGoing => 'متابعة التركيز';

  @override
  String get focusResume => 'استئناف';

  @override
  String get focusPause => 'إيقاف مؤقت';

  @override
  String get focusFinish => 'إنهاء';

  @override
  String get focusHistoryTitle => 'سجل جلسات التركيز';

  @override
  String focusHistoryToday(String duration) {
    return 'اليوم: $duration';
  }

  @override
  String get focusHistoryEmptyTitle => 'لا توجد جلسات مسجلة بعد';

  @override
  String get focusHistoryEmptySubtitle => 'ابدأ أول جلسة تركيز لتظهر هنا.';

  @override
  String focusHistoryDeleted(String name) {
    return 'تم حذف جلسة «$name».';
  }

  @override
  String focusTileActualPlanned(String actual, String planned) {
    return 'منجز: $actual · مخطط: $planned';
  }

  @override
  String focusTileDuration(String actual) {
    return 'المدة: $actual';
  }

  @override
  String get focusTileDeleteTooltip => 'حذف الجلسة';

  @override
  String get focusCompleteAutoNote => 'تم إنجاز جلسة تركيز مباركة';

  @override
  String focusCompleteContextPrefix(String name) {
    return 'تركيز: $name';
  }

  @override
  String get focusCompleteTitleTarget => 'مبارك! اكتملت الجلسة بحمد الله';

  @override
  String get focusCompleteTitleSaved => 'تم حفظ الجلسة بنجاح';

  @override
  String focusCompleteSummary(String duration, String name) {
    return 'أنجزت $duration من التركيز في «$name»';
  }

  @override
  String focusCompleteLinkedBadge(String title) {
    return '✓ مرتبطة بالمهمة: $title';
  }

  @override
  String get focusCompleteLinkButton => 'ربط هذه الجلسة بمهمة من اليوم';

  @override
  String focusCompleteMeasurableNote(String unit) {
    return 'ملاحظة: هذه المهمة تُقاس بـ ($unit)؛ يُوثَّق ارتباط الجلسة بها دون تعديل عداد وحداتها.';
  }

  @override
  String get focusCompleteMoodPrompt =>
      'كيف كان شعورك خلال هذه الجلسة؟ (اختياري)';

  @override
  String get focusCompleteNoteHint =>
      'سجل خاطرة أو فكرة خطرت ببالك أثناء التركيز...';

  @override
  String get focusCompleteAddReflection => 'إضافة شعور أو خاطرة (اختياري)';

  @override
  String get reflectionEditHistoryTitle => 'سجل التعديلات';

  @override
  String get reflectionEditHistoryEmpty => 'لا توجد تعديلات سابقة لهذا التأمل.';

  @override
  String get reflectionFullViewTitle => 'التأمل كاملاً';

  @override
  String get reflectionHistoryButton => 'السجل';

  @override
  String get reflectionDeleteTitle => 'حذف الخاطرة؟';

  @override
  String get reflectionDeleteMessage =>
      'سيتم حذف هذا التأمل من قائمتك، مع إمكانية التراجع فوراً بعد الحذف.';

  @override
  String get reflectionQuickHint => 'دوّن خاطرة أو تأملاً الآن…';

  @override
  String get reflectionCardTodayTitle => 'تأملك المسجل لليوم';

  @override
  String get reflectionCardNoNotes => 'لم تُضف ملاحظات نصية.';

  @override
  String get reflectionCardEdit => 'تعديل التأمل';

  @override
  String get reflectionCardEndOfDayTitle => 'تأمل نهاية اليوم';

  @override
  String reflectionCardStreak(int count) {
    return 'سلسلة: $count';
  }

  @override
  String get reflectionCardMoodPrompt => 'كيف تشعر اليوم؟';

  @override
  String get reflectionCardNotesPrompt => 'ماذا أنجزت أو ما هي ملاحظاتك اليوم؟';

  @override
  String get reflectionCardNotesHint =>
      'اكتب إنجازاتك، لحظات شكرك، أو ما تعلمته اليوم...';

  @override
  String get reflectionCardSave => 'حفظ التأمل';

  @override
  String get reflectionMoodPickerTitle => 'اختر مشاعرك';

  @override
  String get reflectionMoodPickerHint => 'اختر شعوراً أو أكثر';

  @override
  String reflectionMoodPickerCount(int selected, int total) {
    return 'تم اختيار $selected من $total';
  }

  @override
  String get reflectionMoodPickerClear => 'مسح';

  @override
  String get reflectionProjectLinkTitle => 'ربط الخاطرة بمشروع';

  @override
  String get reflectionProjectUnlink => 'إلغاء الربط بالمشروع';

  @override
  String get reflectionProjectLinkedBadge => 'مرتبط حالياً ✓';

  @override
  String get projectCreateAction => 'إنشاء';

  @override
  String get projectNameHint => 'اسم المشروع (مثال: ختم القرآن)…';

  @override
  String get projectDescHint => 'وصف المشروع أو هدفه العام (اختياري)';

  @override
  String get projectIconColorLabel => 'الأيقونة واللون';

  @override
  String get moodHappy => 'سعيد';

  @override
  String get moodCalm => 'هادئ';

  @override
  String get moodGrateful => 'ممتن';

  @override
  String get moodExcited => 'متحمس';

  @override
  String get moodTired => 'مرهق';

  @override
  String get moodStressed => 'متوتر';

  @override
  String get moodSad => 'حزين';

  @override
  String get moodPeaceful => 'مطمئن';

  @override
  String get moodReverent => 'خاشع';

  @override
  String get moodOptimistic => 'متفائل';

  @override
  String get moodDistracted => 'مشتت';

  @override
  String get moodRegretful => 'نادم';

  @override
  String get reflectionPrompt1 => 'ما أكثر نعمة تشكر الله عليها اليوم؟';

  @override
  String get reflectionPrompt2 =>
      'ما اللحظة التي شعرت فيها بالسكينة بين الصلوات؟';

  @override
  String get reflectionPrompt3 => 'ما الذي تعلمته اليوم وتود أن تتذكره دائماً؟';

  @override
  String get reflectionPrompt4 => 'ما الدعاء الذي يشغل قلبك هذه الأيام؟';

  @override
  String get reflectionPrompt5 => 'كيف يمكنك أن تجعل غدك أقرب لرضى الله؟';

  @override
  String get reflectionEntryOptionsTitle => 'خيارات الخاطرة';

  @override
  String get reflectionEntryPin => 'تثبيت الخاطرة';

  @override
  String get reflectionEntryUnpin => 'إلغاء التثبيت';

  @override
  String get reflectionEntryCopy => 'نسخ النص';

  @override
  String get reflectionEntryShare => 'مشاركة الخاطرة';

  @override
  String get reflectionEntryCopied => 'تم نسخ الخاطرة.';

  @override
  String get reflectionEntryCopiedForShare => 'تم نسخ الخاطرة للمشاركة.';

  @override
  String get reflectionEntryMoodLogOnly => 'توثيق حالة مزاجية';

  @override
  String get reflectionEditorNewAutosave => 'خاطرة جديدة · حفظ تلقائي';

  @override
  String reflectionEditorPrayerPrefix(Object phase) {
    return 'رباط $phase';
  }

  @override
  String get reflectionEditorBackTooltip => 'رجوع وحفظ';

  @override
  String get reflectionEditorPinTooltip => 'تثبيت في الأعلى';

  @override
  String get reflectionEditorHistorySubtitle => 'عرض النسخ السابقة للخاطرة';

  @override
  String get reflectionEditorDeleteTitle => 'حذف الخاطرة';

  @override
  String get reflectionEditorDeleteSubtitle => 'إزالة الخاطرة نهائياً';

  @override
  String get reflectionEditorDeleted => 'تم حذف الخاطرة.';

  @override
  String get reflectionEditorTitleHint => 'عنوان الخاطرة (اختياري)';

  @override
  String get reflectionEditorBodyHint => 'دوّن تأملك أو خاطرتك بكل هدوء…';

  @override
  String reflectionEditorMoodsCount(Object count) {
    return 'المشاعر ($count)';
  }

  @override
  String get reflectionEditorAddMood => 'إضافة شعور';

  @override
  String get reflectionEditorProjectSelected => 'المشروع ✓';

  @override
  String get reflectionEditorLinkProject => 'ربط بمشروع';

  @override
  String get reflectionEditorSaving => 'جاري الحفظ…';

  @override
  String get reflectionEditorEditing => 'تعديل…';

  @override
  String get reflectionEditorSaved => 'محفوظ';

  @override
  String reflectionEditorWordCount(int count) {
    return '$count كلمة';
  }

  @override
  String get reflectionStarterPrompt1 => 'ما الذي أنعم الله به عليك اليوم؟';

  @override
  String get reflectionStarterPrompt2 => 'درس أو فكرة توقفت عندها اليوم';

  @override
  String get reflectionStarterPrompt3 => 'دعاء أو نية في قلبك الآن';

  @override
  String get reflectionShareTitle => 'مشاركة التأمل';

  @override
  String get reflectionShareSubtitle => 'صمّم بطاقة أنيقة أو انسخها كنص منسّق';

  @override
  String get reflectionShareStyleCream => 'ورقي دافئ';

  @override
  String get reflectionShareStyleEmerald => 'زمردي الرباط';

  @override
  String get reflectionShareStyleMidnight => 'ليلي هادئ';

  @override
  String get reflectionShareStyleMood => 'لون الشعور';

  @override
  String get reflectionShareStyleMinimal => 'بسيط نقي';

  @override
  String get reflectionShareRatioAuto => 'تلقائي';

  @override
  String get reflectionShareRatioSquare => 'مربع 1:1';

  @override
  String get reflectionShareRatioStory => 'ستوري 9:16';

  @override
  String get reflectionShareShowTitle => 'العنوان';

  @override
  String get reflectionShareShowDate => 'التاريخ';

  @override
  String get reflectionShareShowPrayer => 'الصلاة';

  @override
  String get reflectionShareShowMood => 'الشعور';

  @override
  String get reflectionShareShowProject => 'المشروع';

  @override
  String get reflectionShareShowBrand => 'توقيع الرباط';

  @override
  String get reflectionShareAsImageBtn => 'مشاركة كصورة PNG';

  @override
  String get reflectionShareAsTextBtn => 'مشاركة كنص';

  @override
  String get reflectionShareCopyTextBtn => 'نسخ النص';

  @override
  String get reflectionShareImageErr =>
      'تعذر تجهيز صورة البطاقة على هذا الجهاز.';

  @override
  String get reflectionSharePreviewSection => 'المعاينة الحية';

  @override
  String get reflectionShareTemplateSection => 'القالب والمقاس';

  @override
  String get reflectionSharePrivacySection => 'إظهار في المشاركة';

  @override
  String get reflectionHistoryViewModeTitle => 'طريقة عرض التأملات';

  @override
  String get reflectionHistorySearchHint =>
      'ابحث في الخواطر، العناوين، المشاريع، أو الصلاة…';

  @override
  String reflectionHistorySearchCount(Object count) {
    return 'نتائج البحث: $count';
  }

  @override
  String get reflectionHistoryFilterAll => 'الكل';

  @override
  String get reflectionHistoryFilterPinned => 'مثبتة';

  @override
  String get reflectionHistorySectionOther => 'أخرى';

  @override
  String get reflectionHistoryNoResults => 'لا توجد نتائج مطابقة للبحث.';

  @override
  String get reflectionHistoryClearSearch => 'مسح البحث';

  @override
  String get reflectionHistoryEmptyTitle =>
      'اضغط على «دوّن خاطرة» بالأعلى لتبدأ';

  @override
  String get reflectionHistoryEmptySubtitle =>
      'مساحة هادئة لخواطرك وتأملاتك اليومية حول الصلوات.';

  @override
  String get reflectionViewGrid => 'شبكة';

  @override
  String get reflectionViewGridSub => 'بطاقات متجاورة بعمودين';

  @override
  String get reflectionViewList => 'قائمة';

  @override
  String get reflectionViewListSub => 'بطاقات بعرض كامل مريحة للقراءة';

  @override
  String get reflectionViewTimeline => 'الخط الزمني';

  @override
  String get reflectionViewTimelineSub => 'مرتبة حسب الأيام وأوقات الصلاة';

  @override
  String get reflectionViewCompact => 'مضغوط';

  @override
  String get reflectionViewCompactSub => 'عناوين سريعة في قائمة مجمّعة';

  @override
  String get reflectionDefaultLabel => 'خاطرة';

  @override
  String get dayToday => 'اليوم';

  @override
  String get dayYesterday => 'أمس';

  @override
  String get brainDumpCloseTooltip => 'إغلاق';

  @override
  String get brainDumpTabCapture => 'تفريغ سريع';

  @override
  String get brainDumpTabInbox => 'صندوق الانتظار';

  @override
  String brainDumpTabInboxCount(Object count) {
    return 'صندوق الانتظار ($count)';
  }

  @override
  String get brainDumpHint =>
      'أفرغ كل ما في ذهنك هنا بلا ترتيب…\nمثال: اكلم أحمد بعد العصر، اشتري شاحن غداً، فكرة فيديو جديد';

  @override
  String get brainDumpEmptyWarning => 'اكتب ما يدور في ذهنك أولاً.';

  @override
  String get brainDumpSavedInbox => 'حُفظت في صندوق الانتظار.';

  @override
  String get brainDumpTriageEmptyWarning =>
      'اكتب ما في ذهنك أولاً ولو بكلمة واحدة.';

  @override
  String get brainDumpTriageUnclearWarning => 'اكتب نصاً واضحاً للفرز.';

  @override
  String brainDumpAppliedAll(Object count) {
    return 'تم فرز وتوزيع $count عناصر بنجاح ✨';
  }

  @override
  String brainDumpApprovedSingle(Object title) {
    return 'تم اعتماد «$title» ✓';
  }

  @override
  String brainDumpApprovedCount(Object count) {
    return 'تم اعتماد وتوزيع $count عناصر ✓';
  }

  @override
  String get brainDumpTimeNow => 'الآن';

  @override
  String brainDumpTimeMinsAgo(Object count) {
    return 'منذ $count د';
  }

  @override
  String brainDumpTimeHoursAgo(Object count) {
    return 'منذ $count س';
  }

  @override
  String get brainDumpBtnSave => 'حفظ';

  @override
  String get brainDumpBtnAnalyzing => 'جاري الفرز…';

  @override
  String get brainDumpBtnSmartTriageAi => 'فرز ذكي (AI)';

  @override
  String get brainDumpBtnSmartTriage => 'فرز ذكي';

  @override
  String brainDumpSuggestionsTitle(Object count) {
    return 'مقترح التوزيع ($count)';
  }

  @override
  String get brainDumpSourceAi => 'ذكاء اصطناعي';

  @override
  String get brainDumpSourceFallback => 'محلي (تعذر AI)';

  @override
  String get brainDumpSourceLocal => 'فرز محلي فوري';

  @override
  String get brainDumpBtnApplying => 'جاري التوزيع…';

  @override
  String brainDumpBtnApplyAll(Object count) {
    return 'اعتماد وتوزيع الكل ($count)';
  }

  @override
  String get brainDumpInboxEmptyTitle => 'صندوق الانتظار فارغ';

  @override
  String get brainDumpInboxEmptySubtitle =>
      'كل ما تحفظه مؤقتاً من تبويب «تفريغ سريع» سيظهر هنا لتفرزه بهدوء.';

  @override
  String brainDumpInboxTriageAll(Object count) {
    return 'فرز الكل معاً ($count)';
  }

  @override
  String get brainDumpInboxDeleted => 'تم حذف العنصر.';

  @override
  String get brainDumpInboxApprove => 'اعتماد';

  @override
  String get brainDumpInboxTriage => 'فرز';

  @override
  String get brainDumpEditSavedTitle => 'تعديل النص المحفوظ';

  @override
  String get triageNoPrayer => 'بدون صلاة';

  @override
  String get triageNoPrayerLong => 'بدون ربط بصلاة';

  @override
  String triageBeforePrayer(Object phase) {
    return 'قبل $phase';
  }

  @override
  String triageAfterPrayer(Object phase) {
    return 'بعد $phase';
  }

  @override
  String get triageScheduleDaily => 'يومي';

  @override
  String get triageScheduleWeekly => 'أسبوعي';

  @override
  String triageScheduleWeeklyCount(Object count) {
    return 'أسبوعي ($count)';
  }

  @override
  String get triageScheduleWeeklyPick => 'أسبوعي (اختر الأيام)';

  @override
  String get triageScheduleMonthly => 'شهري';

  @override
  String get triageScheduleOpen => 'مفتوح';

  @override
  String get triageScheduleOpenLong => 'مفتوح (بلا موعد)';

  @override
  String get triageScheduleTomorrow => 'غداً';

  @override
  String get triageScheduleTodayOnce => 'اليوم (مرة واحدة)';

  @override
  String get triageScheduleTomorrowOnce => 'غداً (مرة واحدة)';

  @override
  String get triageProjectLabel => 'مشروع';

  @override
  String get triageNoProject => 'بدون مشروع';

  @override
  String get triageCreateProject => 'إنشاء مشروع جديد';

  @override
  String get triageProjectNameHint => 'اسم المشروع…';

  @override
  String get triageEditTextTitle => 'تعديل النص';

  @override
  String get triageEditTextHint => 'اكتب النص…';

  @override
  String get weekdaySatShort => 'س';

  @override
  String get weekdaySunShort => 'ح';

  @override
  String get weekdayMonShort => 'ن';

  @override
  String get weekdayTueShort => 'ث';

  @override
  String get weekdayWedShort => 'ر';

  @override
  String get weekdayThuShort => 'خ';

  @override
  String get weekdayFriShort => 'ج';

  @override
  String focusStartRibatTitle(Object context) {
    return 'رباط $context';
  }

  @override
  String focusStartUntilPrayerTitle(Object prayer) {
    return 'الرباط حتى $prayer';
  }

  @override
  String get focusStartSessionDefault => 'جلسة تركيز';

  @override
  String focusStartPomodoroPrefix(Object context) {
    return 'بومودورو: $context';
  }

  @override
  String get focusStartPomodoroDefault => 'بومودورو تركيز';

  @override
  String get focusStartOpenDefault => 'تركيز مفتوح';

  @override
  String get focusStartButton => 'ابدأ التركيز الآن';

  @override
  String get focusTodaySummaryEmpty => 'لم تبدأ جلسة تركيز اليوم بعد';

  @override
  String focusTodaySummaryCount(Object count, Object minutes) {
    return 'إنجاز اليوم: $count جلسات · $minutes د تركيز';
  }

  @override
  String get focusLinkButtonDefault => 'ربط الجلسة بمهمة أو مشروع';

  @override
  String focusLinkTasksTab(Object count) {
    return 'مهام اليوم ($count)';
  }

  @override
  String focusLinkProjectsTab(Object count) {
    return 'المشاريع ($count)';
  }

  @override
  String get focusLinkNoTasks => 'لا توجد مهام مسجلة لهذا اليوم';

  @override
  String get focusLinkNoProjects => 'لا توجد مشاريع مضافة بعد';

  @override
  String focusLinkGoalPrefix(Object target, Object unit) {
    return 'هدف: $target $unit';
  }

  @override
  String get focusLinkGoalTimeHint => ' (تحديث زمني تلقائي)';

  @override
  String get focusLinkGoalLogHint => ' (توثيق في السجل)';

  @override
  String get focusLinkDailyTaskFallback => 'مهمة يومية';

  @override
  String focusLinkProjectCountOne(Object count) {
    return '$count نشاط مرتبط';
  }

  @override
  String focusLinkProjectCountMany(Object count) {
    return '$count أنشطة مرتبطة';
  }

  @override
  String get focusLinkedProjectLabel => 'مشروع مرتبط';

  @override
  String get focusLinkedTaskLabel => 'مهمة مرتبطة';

  @override
  String get focusUnlinkTooltip => 'إلغاء الربط';

  @override
  String get focusPreset15m => '15د';

  @override
  String get focusPreset25mPomo => '25د بومودورو';

  @override
  String get focusPreset45m => '45د';

  @override
  String get focusPreset1h => '1س';

  @override
  String get focusPreset1h30m => '1س 30د';

  @override
  String get focusPreset2h => '2س';

  @override
  String get focusCustomDurationTitle => 'تحديد مدة الجلسة';

  @override
  String get focusUnitHours => 'ساعات';

  @override
  String get focusUnitMinutes => 'دقائق';

  @override
  String get focusUnitSeconds => 'ثوانٍ';

  @override
  String get focusApplyDuration => 'اعتماد المدة';

  @override
  String get focusCustomizeDurationBtn => 'تخصيص الساعات والدقائق والثواني';

  @override
  String get focusHeaderActiveDefault => 'جلسة تركيز جارية';

  @override
  String focusHeaderUntilPrayer(Object prayer) {
    return 'الرباط حتى صلاة $prayer';
  }

  @override
  String get focusHeaderUntilAdhan => 'الرباط حتى الأذان';

  @override
  String get focusHeaderOpenStopwatch => 'ساعة إيقاف حرة';

  @override
  String get focusHeaderPomodoroSmart => 'بومودورو ذكي (25د تركيز + 5د راحة)';

  @override
  String get focusHeaderCustomTimer => 'مؤقت مخصص';

  @override
  String get focusSubOpenActive => 'وقت مفتوح — استمر بالتركيز حتى تنهي المهمة';

  @override
  String get focusSubPausedHint => 'اضغط استئناف للمتابعة';

  @override
  String get focusSubActiveNow => 'جلسة نشطة الآن';

  @override
  String focusSubAdhanDuration(Object duration, Object time) {
    return 'الأذان $time · المدة: $duration';
  }

  @override
  String get focusSubOpenIdle => 'يحسب الوقت المنقضي تصاعدياً بدون حد زمني';

  @override
  String focusSubSelectedDuration(Object duration) {
    return 'المدة المحددة: $duration';
  }

  @override
  String focusShortHour(Object n) {
    return '$n س';
  }

  @override
  String focusShortMinute(Object n) {
    return '$n د';
  }

  @override
  String focusShortSecond(Object n) {
    return '$n ث';
  }

  @override
  String get statsYourConsistency => 'التزامك';

  @override
  String get statsWeeklyConsistencyTitle => 'معدل الالتزام الأسبوعي';

  @override
  String get statsNoDueThisWeek => 'لا توجد مهام مجدولة هذا الأسبوع بعد';

  @override
  String statsDoneOfDue(Object done, Object due) {
    return 'أنجزت $done من أصل $due مهمة مستحقة';
  }

  @override
  String statsStreakDays(Object count) {
    return 'سلسلة الثبات: $count يوم';
  }

  @override
  String get statsSmartInsightsTitle => 'نظرة ذكية';

  @override
  String statsMostProductiveTime(Object phase) {
    return 'أكثر الأوقات بركة وإنتاجية: $phase';
  }

  @override
  String statsMostSkippedHint(Object title) {
    return 'الأكثر تخطياً: «$title» — جرّب تقليص هدفه أو تغيير وقته';
  }

  @override
  String get statsWeeklyPulseTitle => 'نبض الأسبوع';

  @override
  String get statsWeeklyActivitiesTitle => 'أنشطة الأسبوع';

  @override
  String statsMonthPrefix(Object count) {
    return 'الشهر: $count';
  }

  @override
  String get statsFocusMinutesTitle => 'دقائق التركيز';

  @override
  String statsSessionsCompleted(Object count) {
    return '$count جلسات مكتملة';
  }

  @override
  String get statsMonthlyReflectionsTitle => 'تأملات الشهر';

  @override
  String get statsMonthlyReflectionsSub => 'تدوين ومراجعة';

  @override
  String get statsIndependentTitle => 'الأنشطة الحرة';

  @override
  String get statsIndependentSub => 'مهام خارج الصلوات';

  @override
  String get statsPrayerDistributionTitle => 'توزيع الإنجاز حسب الصلوات';

  @override
  String get statsScopeProjects => 'المشاريع';

  @override
  String get statsScopeActivities => 'الأنشطة';

  @override
  String get statsNoProjectsTitle => 'لا توجد مشاريع بعد';

  @override
  String get statsNoProjectsSub =>
      'أنشئ مشروعاً أو اربط أنشطتك بمشاريع لتظهر إحصائياتها هنا.';

  @override
  String statsProjectWeeklySummary(Object done, Object due, Object total) {
    return '$total مهام • أنجزت $done من $due هذا الأسبوع';
  }

  @override
  String statsProjectMonthlyTotal(Object count) {
    return 'إجمالي الشهر: $count إنجاز';
  }

  @override
  String get statsProjectGroupsDistribution => 'توزيع الإنجاز حسب الجوانب';

  @override
  String get statsNoActivitiesTitle => 'لا توجد أنشطة بعد';

  @override
  String get statsNoActivitiesSub =>
      'أضف نشاطاً أو عادة يومية لمتابعة إحصائياتها التفصيلية هنا.';

  @override
  String get statsSearchActivityHint => 'ابحث باسم النشاط...';

  @override
  String get statsSearchActivityShortHint => 'ابحث عن نشاط…';

  @override
  String get statsNoMatchingActivitiesTitle => 'لا توجد أنشطة مطابقة للبحث';

  @override
  String get statsNoMatchingActivitiesSub =>
      'جرّب كلمات بحث مختلفة أو امسح مربع البحث.';

  @override
  String statsActivityWeeklyDone(Object done, Object due) {
    return 'أنجزت $done من $due هذا الأسبوع';
  }

  @override
  String statsTotalCompletedAllTime(Object count) {
    return 'إجمالي الإنجاز: $count';
  }

  @override
  String statsTotalSkippedAllTime(Object count) {
    return 'التخطي: $count';
  }

  @override
  String get statsWeeklyNumericProgress => 'التقدم الرقمي هذا الأسبوع';

  @override
  String get projectGroupAddTitle => 'إضافة جانب أو مجموعة';

  @override
  String get projectGroupNameLabel => 'اسم المجموعة *';

  @override
  String get projectGroupNameHint => 'مثال: الجانب التقني، التسويق...';

  @override
  String get projectGroupDescLabel => 'الوصف (اختياري)';

  @override
  String get projectGroupDescHint => 'مثال: كل ما يتعلق بالبرمجة والتطوير...';

  @override
  String get projectGroupAdding => 'جاري الإضافة…';

  @override
  String get projectGroupAddBtn => 'إضافة';

  @override
  String get projectRenameEmptyErr => 'يرجى إدخال اسم المشروع الجديد.';

  @override
  String get projectRenameDuplicateErr => 'يوجد مشروع آخر بهذا الاسم بالفعل.';

  @override
  String get projectRenameFailedErr => 'تعذر تعديل اسم المشروع. حاول مرة أخرى.';

  @override
  String get projectRenameTitle => 'تعديل اسم المشروع';

  @override
  String get projectRenameNewLabel => 'الاسم الجديد';

  @override
  String get projectRenameSaving => 'جاري الحفظ…';

  @override
  String get projectDeleteWithTasksDone => 'تم حذف المشروع بجميع مهامه.';

  @override
  String get projectDeleteKeepTasksDone =>
      'تم حذف المشروع والاحتفاظ بمهامه كمهام عامة.';

  @override
  String projectDeleteTitle(Object name) {
    return 'حذف \"$name\"';
  }

  @override
  String get projectDeleteChooseMsg => 'اختر ما تريد فعله بمهام هذا المشروع:';

  @override
  String get projectDeleteKeepTasksBtn => 'حذف المشروع وفك ارتباط المهام';

  @override
  String get projectDeleteDeleting => 'جاري الحذف…';

  @override
  String get projectDeleteAllTasksBtn => 'حذف المشروع مع جميع مهامه';

  @override
  String get activityRepOnce => 'مرة واحدة';

  @override
  String get activityRepOpenLong => 'مفتوحة (حتى الإتمام)';

  @override
  String get activityUndoDone => 'التراجع عن الإنجاز';

  @override
  String get activityMarkDone => 'تم الإنجاز';

  @override
  String get activityAddProgress => 'إضافة تقدم';

  @override
  String get activityUnskip => 'إلغاء التخطي';

  @override
  String get activitySkipToday => 'تخطي اليوم';

  @override
  String get activityEdit => 'تعديل النشاط';

  @override
  String get activityDelete => 'حذف النشاط';

  @override
  String activityDoneSnack(Object title) {
    return 'تم إنجاز \"$title\" ✓';
  }

  @override
  String activityUndoneSnack(Object title) {
    return 'تم التراجع عن إنجاز \"$title\"';
  }

  @override
  String activityProgressAddedSnack(Object title, Object unit, Object value) {
    return 'تمت إضافة $value $unit إلى \"$title\"';
  }

  @override
  String activitySkippedTodaySnack(Object title) {
    return 'تم تخطي «$title» لليوم.';
  }

  @override
  String activityStoppedFutureSnack(Object title) {
    return 'تم إيقاف «$title» للمستقبل.';
  }

  @override
  String activityDeletedSnack(Object title) {
    return 'تم حذف «$title».';
  }

  @override
  String get activityFreeTask => 'نشاط حر';

  @override
  String get activityNewTitle => 'نشاط جديد';

  @override
  String get activityTemplatesBtn => 'قوالب';

  @override
  String activityAddPastNotice(Object date) {
    return 'سيُضاف هذا النشاط إلى سجل يوم $date';
  }

  @override
  String activityAddFutureNotice(Object date) {
    return 'سيُضاف هذا النشاط ليبدأ من يوم $date';
  }

  @override
  String get activityTitleHint => 'اسم النشاط أو المهمة…';

  @override
  String get activityNotesHint => 'ملاحظات إضافية أو نية خاصة (اختياري)';

  @override
  String get activitySectionPrayerTime => 'الصلاة والتوقيت';

  @override
  String get activityAfterPrayer => 'بعد الصلاة';

  @override
  String get activityBeforePrayer => 'قبل الصلاة';

  @override
  String get activityFreeTimeTitle => 'وقت النشاط الحر';

  @override
  String get activitySectionRepeat => 'معدل التكرار';

  @override
  String get activitySectionExtra => 'خيارات إضافية';

  @override
  String get activityMeasurableTitle => 'هدف رقمي قابل للقياس';

  @override
  String get activityMeasurableSub => 'مثال: 20 صفحة، 15 دقيقة';

  @override
  String get activityCustomReminderTitle => 'تذكير مخصص';

  @override
  String get activityCustomReminderTimeTitle => 'وقت التذكير المخصص';

  @override
  String activityCustomReminderValue(Object time) {
    return 'الساعة $time  (تعديل)';
  }

  @override
  String get activityLinkProjectTitle => 'الربط بمشروع';

  @override
  String get activityAppearanceTitle => 'الأيقونة واللون';

  @override
  String get activityOpenRepeatDesc =>
      'مهمة مفتوحة — تبقى ظاهرة يومياً حتى تُتمّها دون ارتباط بيوم';

  @override
  String activityOnceRepeatDate(Object date) {
    return 'سيظهر في: $date';
  }

  @override
  String get wordBefore => 'قبل';

  @override
  String get wordAfter => 'بعد';

  @override
  String projectRenamedSnack(Object name) {
    return 'تم تعديل اسم المشروع إلى «$name».';
  }

  @override
  String get projectNotFound => 'المشروع غير موجود أو تم حذفه.';

  @override
  String get projectAddExistingTasks => 'إضافة مهام حالية';

  @override
  String get projectDeleteMenuLabel => 'حذف المشروع';

  @override
  String get projectEmptyGroupsTitle =>
      'لا توجد جوانب أو مجموعات بعد في هذا المشروع';

  @override
  String get projectEmptyGroupsSub => 'أضف أول جانب لتنظيم مهام المشروع بداخله';

  @override
  String get projectGeneralTasks => 'مهام عامة';

  @override
  String get projectGeneralTasksSub => 'مهام غير مرتبطة بجانب معين';

  @override
  String projectTaskAddedTo(Object target) {
    return 'أُضيفت المهمة إلى $target بنجاح.';
  }

  @override
  String projectGroupRenamedSnack(Object name) {
    return 'تم تعديل اسم الجانب إلى «$name»';
  }

  @override
  String get projectGroupDeletedSnack =>
      'تم حذف الجانب ونقل مهامه إلى المهام العامة.';

  @override
  String get projectGroupEditTitle => 'تعديل اسم الجانب';

  @override
  String get projectGroupNewNameHint => 'اسم الجانب الجديد…';

  @override
  String get projectGroupDeleteTooltip => 'حذف الجانب (الاحتفاظ بالمهام)';

  @override
  String get projectAddNewGroupCard => 'إضافة جانب أو مجموعة جديدة';

  @override
  String get bulkAssignPickProjectErr =>
      'اختر مشروعاً أو اكتب اسم مشروع جديد أولاً.';

  @override
  String get bulkAssignPickTaskErr => 'اختر مهمة واحدة على الأقل لنقلها.';

  @override
  String bulkAssignDoneSnack(Object count, Object project) {
    return 'تم نقل $count مهام إلى مشروع «$project».';
  }

  @override
  String get bulkAssignTitle => 'توزيع المهام على مشروع';

  @override
  String get bulkAssignSubtitle =>
      'اختر المهام وانقلها دفعة واحدة مع حفظ سجلها';

  @override
  String get bulkAssignTargetProject => 'المشروع المستهدف';

  @override
  String get bulkAssignNewProject => 'مشروع جديد';

  @override
  String get bulkAssignNewProjectHint =>
      'اسم المشروع الجديد (مثال: حفظ القرآن)';

  @override
  String get bulkAssignGroupLabel => 'المجموعة داخل المشروع';

  @override
  String get bulkAssignSearchHint => 'ابحث عن مهمة أو مشروع...';

  @override
  String get bulkAssignClearUnassigned => 'إلغاء غير المصنفة';

  @override
  String bulkAssignUnassignedCount(Object count) {
    return 'غير المصنفة ($count)';
  }

  @override
  String get bulkAssignClearAll => 'إلغاء الكل';

  @override
  String get bulkAssignSelectAll => 'تحديد الكل';

  @override
  String bulkAssignSelectedCount(Object count) {
    return '$count محددة';
  }

  @override
  String get bulkAssignEmpty => 'لا توجد مهام متاحة للنقل حالياً';

  @override
  String get bulkAssignMoving => 'جاري النقل...';

  @override
  String get bulkAssignChooseTasks => 'اختر المهام للنقل';

  @override
  String bulkAssignMoveCount(Object count) {
    return 'نقل ($count) إلى المشروع';
  }

  @override
  String get tplFilterLinkedPrayer => 'مرتبط بالصلاة';

  @override
  String get tplFilterMeasurable => 'بهدف كمي';

  @override
  String get tplFilterPeriodic => 'أسبوعي وشهري';

  @override
  String get tplTitle => 'قوالب الأنشطة الجاهزة';

  @override
  String get tplSubtitle => 'اختر قالباً لبدء رحلتك بسهولة أو عدّل عليه';

  @override
  String get tplSearchHint => 'ابحث عن ورد، سنة، عمل عميق، صدقة، نوم...';

  @override
  String get tplNoResults => 'لا توجد قوالب مطابقة للبحث';

  @override
  String get tplFreeTaskBadge => 'مهمة حرة';

  @override
  String get tplCatWorship => 'العبادات والأذكار';

  @override
  String get tplCatSelfDev => 'تطوير الذات';

  @override
  String get tplCatDigitalCalm => 'الهدوء الرقمي والنوم';

  @override
  String get tplCatHealth => 'الصحة والرياضة';

  @override
  String get tplCatFinance => 'المال والصدقة';

  @override
  String get tplCatDiet => 'حمية غذائية ونظام غذائي';

  @override
  String get tplCatRelations => 'العلاقات';

  @override
  String get tplCatBodyCare => 'العناية بالصحة والجسد';

  @override
  String get tplCatQuitHabits => 'ترك عادات سيئة';

  @override
  String get tplCatHome => 'المنزل';

  @override
  String get tplCatLifestyle => 'نمط حياة';

  @override
  String get prayerMethodMwl => 'رابطة العالم الإسلامي';

  @override
  String get prayerMethodEgyptian => 'الهيئة المصرية العامة للمساحة';

  @override
  String get prayerMethodEgyptianShort => 'الهيئة المصرية';

  @override
  String get prayerMethodKarachi => 'جامعة العلوم الإسلامية بكراتشي';

  @override
  String get prayerMethodKarachiShort => 'كراتشي';

  @override
  String get prayerMethodUmmAlQura => 'أم القرى';

  @override
  String get prayerMethodDubai => 'دبي';

  @override
  String get locGpsDisabled =>
      'خدمة الموقع (GPS) مغلقة في الجهاز. فعّلها أو اختر الوضع اليدوي.';

  @override
  String get locDesktopApprox =>
      'تم تفعيل التحديد التلقائي التقريبي لسطح المكتب.';

  @override
  String get locUnavailableUseManual =>
      'خدمة الموقع غير متاحة هنا، استخدم الوضع اليدوي.';

  @override
  String get locPermissionDeniedForever =>
      'صلاحية الموقع مرفوضة دائماً. افتح إعدادات التطبيق لتفعيلها.';

  @override
  String get locPermissionDenied => 'لم يتم منح صلاحية الموقع.';

  @override
  String locUpdatedCoords(Object lat, Object lon) {
    return 'تم تحديث الموقع ($lat, $lon) مع الحفاظ على طريقة الحساب والمذهب.';
  }

  @override
  String get locUpdatedSchedule => 'تم تحديث جدول المواقيت.';

  @override
  String get locSearchNotFound => 'لم يُعثر على موقع. جرّب مدينة، حي، أو دولة.';

  @override
  String get locSearchFailed => 'تعذر البحث عن الموقع. حاول مرة أخرى.';

  @override
  String locSetSnack(Object label, Object method) {
    return 'تم ضبط الموقع: $label • $method';
  }

  @override
  String get locSourceHeader => 'مصدر الموقع الجغرافي';

  @override
  String get locModeAuto => 'تلقائي (GPS)';

  @override
  String get locModeManual => 'تحديد يدوي';

  @override
  String get locAsrMadhabHeader => 'المذهب الفقهي لصلاة العصر';

  @override
  String get locMadhabShafi => 'الشافعي / الجمهور';

  @override
  String get locMadhabHanafi => 'الحنفي';

  @override
  String get locMadhabFooter =>
      'يؤثر المذهب الفقهي على وقت دخول صلاة العصر فقط (يتأخر قليلاً في المذهب الحنفي).';

  @override
  String get locMethodHeader => 'طريقة الحساب الفقهي';

  @override
  String get locMethodFooter =>
      'تختلف طرق الحساب في زوايا الفجر والعشاء المعتمدة في كل بلد.';

  @override
  String locCurrentCoords(Object lat, Object lon) {
    return 'الإحداثيات الحالية: $lat, $lon';
  }

  @override
  String get locAutoHint =>
      'يتم تحديث المواقيت تلقائياً عند توفر الموقع أو عبر الشبكة.';

  @override
  String get locRefreshBtn => 'تحديث';

  @override
  String get locNoCityWarning =>
      'لم يتم تحديد مدينة بعد — يُستخدم التوقيت الافتراضي مؤقتاً. ابحث عن مدينتك أو اختر من المدن الشائعة.';

  @override
  String get locSearchHint => 'ابحث عن مدينة أو حي (مثال: أسيوط، مصر)';

  @override
  String get locSearching => 'جاري البحث…';

  @override
  String get locSearchBtn => 'بحث';

  @override
  String get locPopularCitiesBtn => 'مدن شائعة';

  @override
  String get locPickResultLabel => 'اختر النتيجة المناسبة:';

  @override
  String get notifPlatformUnsupported =>
      'التنبيهات المحلية مدعومة على أندرويد وiOS وmacOS فقط.';

  @override
  String get notifPermissionNeeded =>
      'يرجى منح إذن الإشعارات من إعدادات النظام لتفعيل التنبيهات.';

  @override
  String get notifSectionTitle => 'التنبيهات';

  @override
  String get notifEnableTitle => 'تفعيل الإشعارات';

  @override
  String get notifEnableSubSupported =>
      'تنبيهات الأذان والأنشطة المرتبطة بالصلاة';

  @override
  String get notifEnableSubUnsupported => 'متاح على أجهزة أندرويد وiOS وmacOS';

  @override
  String get notifPhasePromptsTitle => 'تنبيهات مرحلة بعد الصلاة';

  @override
  String get notifPhasePromptsSub =>
      'تذكير باختيار نشاطك بعد انتهاء وقت الصلاة';

  @override
  String get notifExactAlarmTitle => 'إذن التنبيه في الوقت المحدد';

  @override
  String get notifExactAlarmSub => 'لضمان وصول تنبيهات الأذان بدقة في أندرويد';

  @override
  String get notifGranted => 'ممنوح';

  @override
  String get notifNeedsEnable => 'يحتاج تفعيل';

  @override
  String get notifBatteryTitle => 'استثناء تحسين البطارية';

  @override
  String get notifBatterySub => 'يمنع النظام من إيقاف التنبيهات في الخلفية';

  @override
  String get notifEnabled => 'مفعّل';

  @override
  String get notifDisabled => 'غير مفعّل';

  @override
  String get notifPrepHeader => 'الاستعداد قبل الصلاة';

  @override
  String get notifQuietModeTitle => 'وضع الهدوء قبل الصلاة';

  @override
  String get notifQuietModeSub => 'إرسال تنبيه للاستعداد الذهني قبل دخول الوقت';

  @override
  String get notifLeadLabel => 'التنبيه قبل الصلاة بـ';

  @override
  String notifMinutesValue(Object n) {
    return '$n دقيقة';
  }

  @override
  String notifMinShort(Object n) {
    return '$n د';
  }

  @override
  String get notifWindowHeader => 'نافذة الصلاة';

  @override
  String get notifSlotDurationTitle => 'المدة الافتراضية للصلاة';

  @override
  String get notifSlotDurationFooter =>
      'تُستخدم هذه المدة لحساب تنبيهات «بعد الصلاة» للأنشطة المجدولة (الافتراضي 20 دقيقة).';

  @override
  String get notifReliabilityHeader => 'موثوقية التنبيهات في الخلفية';

  @override
  String get notifBatteryExemptTitle => 'استثناء التطبيق من توفير البطارية';

  @override
  String get notifBatteryExemptSub =>
      'مهم لأجهزة Xiaomi وHuawei وOppo لضمان وصول تنبيهات الصلاة في وقتها';

  @override
  String get notifBatteryMobileOnly =>
      'إعدادات توفير البطارية متاحة على أجهزة الهاتف (Android / iOS).';

  @override
  String get notifOpenSettingsFailed =>
      'تعذر فتح إعدادات التطبيق. افتحها يدوياً من إعدادات الجهاز.';

  @override
  String get notifOpenSettingsUnavailable =>
      'تعذر فتح إعدادات التطبيق على هذا الجهاز.';

  @override
  String get lockTimeoutImmediate => 'فوري';

  @override
  String lockTimeoutSec(Object n) {
    return '$n ث';
  }

  @override
  String lockTimeoutMin(Object n) {
    return '$n د';
  }

  @override
  String lockTooManyAttempts(Object sec) {
    return 'محاولات كثيرة خاطئة. انتظر $sec ثانية.';
  }

  @override
  String get lockWrongCurrentPin => 'الرمز الحالي غير صحيح.';

  @override
  String get lockEmptyNewPin =>
      'يرجى إدخال الرمز الجديد أو الضغط على إلغاء القفل.';

  @override
  String get lockPinMustBe4Digits => 'يجب أن يتكون الرمز من 4 أرقام.';

  @override
  String get lockPinMismatch => 'الرمزان غير متطابقين.';

  @override
  String get lockPinSaved => 'تم حفظ رمز المرور بنجاح.';

  @override
  String get lockPinRemoved => 'تم إلغاء قفل التطبيق بنجاح.';

  @override
  String get lockCurrentPinLabel => 'الرمز الحالي';

  @override
  String get lockNewPinLabel => 'الرمز الجديد';

  @override
  String get lockNewPasscodeLabel => 'رمز المرور الجديد';

  @override
  String get lockConfirmPinLabel => 'تأكيد الرمز';

  @override
  String get lockBiometricTitle => 'فتح القفل بالبصمة / الوجه';

  @override
  String get lockBiometricSub => 'تحقق سريع عند فتح التطبيق';

  @override
  String get lockAutoTimeoutLabel => 'مهلة القفل التلقائي بعد الخروج';

  @override
  String get lockUpdatePinBtn => 'تحديث الرمز';

  @override
  String get lockEnablePinBtn => 'تفعيل القفل';

  @override
  String get lockRemovePinBtn => 'إلغاء القفل نهائياً';

  @override
  String get lockManageTitle => 'إدارة قفل التطبيق';

  @override
  String get lockSetTitle => 'تعيين رمز مرور';

  @override
  String get lockHeaderSub => 'رمز من 4 أرقام لحماية خصوصيتك';

  @override
  String get lockShowDigits => 'إظهار الأرقام';

  @override
  String get lockHideDigits => 'إخفاء الأرقام';

  @override
  String get quotesDuplicateSnack => 'هذه الجملة موجودة بالفعل في قائمتك.';

  @override
  String get quotesAddedSnack => 'تمت إضافة الجملة إلى قائمتك.';

  @override
  String get quotesPinnedSnack => 'تم تثبيت الجملة المختارة.';

  @override
  String get quotesTitle => 'الجمل التحفيزية';

  @override
  String get quotesDisplayHeader => 'العرض والتبديل';

  @override
  String get quotesShowBannerTitle => 'إظهار جملة تحفيزية في الرئيسية';

  @override
  String get quotesShowBannerSub =>
      'بطاقة هادئة أعلى الصفحة الرئيسية تذكّرك بهدفك';

  @override
  String get quotesModeRotating => 'تبديل تلقائي';

  @override
  String get quotesModePinned => 'تثبيت جملة';

  @override
  String get quotesAddOwnHeader => 'أضف جملتك الخاصة';

  @override
  String get quotesInputHint => 'اكتب جملة تحفيزية أو عدّل على اقتراح…';

  @override
  String get quotesCustomListHeader => 'قائمتك المخصصة';

  @override
  String get quotesPinTooltip => 'تثبيت هذه الجملة';

  @override
  String get quotesSuggestionsHeader =>
      'اقتراحات جاهزة (اضغط للتعديل أو التثبيت)';

  @override
  String get quotesCopyEditTooltip => 'نسخ للتعديل';

  @override
  String get quotesPinShortTooltip => 'تثبيت';

  @override
  String get aboutAppName => 'تطبيق الرباط';

  @override
  String get aboutTagline => 'تطبيقك الشامل لتنظيم الحياة حول الصلوات';

  @override
  String aboutVersion(Object version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutConceptHeader => 'فكرة التطبيق';

  @override
  String get aboutConceptBody =>
      'يهدف تطبيق الرباط إلى مساعدة المسلم على تنظيم وقته ومهامه اليومية بناءً على أوقات الصلاة، بدلاً من الاعتماد على ساعات اليوم التقليدية، مما يعزز البركة في الوقت والإنتاجية.';

  @override
  String get aboutFeaturesList =>
      '• إدارة الأنشطة وربطها بالصلوات\n• أوقات الصلاة الدقيقة وتنبيهات مخصصة\n• جلسات تركيز وإحصائيات ذكية\n• متتبع الحالات المزاجية والتأملات';

  @override
  String get aboutSupportHeader => 'الدعم والسياسات';

  @override
  String get aboutFeedbackTitle => 'الشكاوى والاقتراحات';

  @override
  String get aboutFeedbackSub => 'يفتح صفحة الشكاوى والاقتراحات';

  @override
  String get aboutFeedbackOpenErr => 'تعذر فتح نموذج الملاحظات على هذا الجهاز.';

  @override
  String get aboutLinkOpenErr => 'تعذر فتح الرابط. يرجى المحاولة لاحقاً.';

  @override
  String get aboutPrivacyTitle => 'سياسة الخصوصية';

  @override
  String get aboutTermsTitle => 'شروط الاستخدام';

  @override
  String get aboutLastUpdated => 'آخر تحديث: ديسمبر 2026';

  @override
  String get aboutFeatPrayer => 'تنظيم الأنشطة والعادات حول الصلوات الخمس';

  @override
  String get aboutFeatProjects =>
      'المشاريع ومشاركة القوالب (.ribat وQR والمجتمع)';

  @override
  String get aboutFeatFocus => 'جلسات تركيز وإحصائيات وتقارير ذكية';

  @override
  String get aboutFeatAi => 'مساعد RibatAI الذكي (محلي أو سحابي بمفتاحك)';

  @override
  String get aboutFeatReflections => 'التأملات اليومية وتتبع الحالة المزاجية';

  @override
  String get aboutFeatCustomize => '6 لغات وخطوط عربية مخصصة (بينها خط ثمانية)';

  @override
  String get aboutPrivacyHeading => 'سياسة الخصوصية لتطبيق الرباط';

  @override
  String get aboutPrivacyBody =>
      '1. حماية البيانات المحلية (أوفلاين أولاً)\nنحن نؤمن بأن بياناتك الشخصية ملك لك وحدك. جميع البيانات التي تدخلها في التطبيق (الأنشطة، المشاريع، الحالات المزاجية، التأملات، وتفضيلات أسلوب المساعد الذكي) تُحفظ محلياً على جهازك بشكل افتراضي.\n\n2. المزامنة السحابية الاختيارية (Google Drive)\nيمكنك اختيار تسجيل الدخول بحساب Google لحفظ نسخة احتياطية خاصة بك في مجلد التطبيق المخفي على Google Drive (appDataFolder). هذه الميزة اختيارية بالكامل ولا يطّلع عليها مطورو التطبيق.\n\n3. مشاركة المشاريع ومجتمع القوالب (.ribat وCloud Firestore)\nتصدير واستيراد ملفات .ribat يعمل محلياً بالكامل بدون إنترنت مع فحص أمني صارم (حد أقصى 512 KB وتنقية المحارف الضارة). وعند اختيارك الصريح لنشر مشروع برمز قصير (RBT-XXXXXX) أو في مجتمع القوالب، يُرفع هيكل المشروع فقط (العنوان، الأيقونة، المجموعات، وأسماء وجداول المهام) دون أي سجل إنجازات أو تأملات أو مواقع صلاة أو منبهات. وتُستخدم مصادقة Firebase المجهولة فقط لحماية عمليات النشر والإبلاغ.\n\n4. المساعد الذكي (RibatAI)\nيعمل المساعد محلياً على جهازك بدون إنترنت (نماذج GGUF)، أو اختيارياً عبر Groq Cloud باستخدام مفتاح API الخاص بك المحفوظ محلياً في مخزن مشفّر، مع تحكم كامل منك في الصلاحيات المسموح بها.\n\n5. الأذونات المطلوبة\n• الموقع الجغرافي: يُستخدم فقط لحساب أوقات الصلاة بدقة بناءً على موقعك.\n• الإشعارات والمنبهات: تُستخدم لتنبيهك بأوقات الصلاة والأنشطة.\n• خدمة المقدمة (specialUse): لإبقاء مؤقت جلسة التركيز دقيقاً في الخلفية.\n\n6. انعدام الإعلانات والتتبع\nالتطبيق خالٍ تماماً من الإعلانات وأدوات التتبع والتحليلات الإعلانية (بدون firebase-analytics وبدون معرّف الإعلانات AD_ID).\n\n7. التعديلات على سياسة الخصوصية\nقد نُحدّث هذه السياسة من وقت لآخر لتواكب الميزات الجديدة، ويمكنك الاطلاع على النسخة المنشورة على al-ribat.pages.dev/privacy.';

  @override
  String get aboutTermsBody =>
      '1. قبول الشروط\nباستخدامك لتطبيق \"الرباط\"، فإنك توافق على الالتزام بهذه الشروط.\n\n2. الاستخدام الشخصي العادل\nالتطبيق مُصمّم للاستخدام الشخصي غير التجاري. يُرجى عدم استخدام الهندسة العكسية أو محاولة اختراق أو تعطيل خدمات التطبيق.\n\n3. دقة مواقيت الصلاة وإخلاء المسؤولية\nرغم سعينا الدائم لتوفير أوقات صلاة وتنبيهات دقيقة، يُقدَّم التطبيق \"كما هو\". لا يتحمل المطورون أي مسؤولية قانونية عن أي تفويت لموعد أو فرق ناتج عن الحسابات الفلكية التي قد تختلف قليلاً من بلد لآخر.\n\n4. المشاريع المشتركة ومجتمع القوالب\nعند نشرك لمشروع أو قالب، فإنك تقرّ بأنه لا يحتوي على محتوى مسيء أو مضلّل أو مخالف. تتوفر آلية للإبلاغ عن القوالب المخالفة، ويحتفظ المطورون بحق إزالة أي محتوى ينتهك هذه الشروط.\n\n5. المساعد الذكي (RibatAI)\nالمساعد أداة تقنية مساعدة لتنظيم الوقت والإنتاجية فقط، ومقترحاته لا تُعدّ فتوى شرعية أو استشارة طبية أو قانونية. يُرجى مراجعة المختصين في المسائل المتخصصة.\n\n6. الملكية الفكرية\nجميع حقوق الاسم والتصميم والهوية محفوظة لمطوري تطبيق الرباط.\n\n7. التواصل والدعم\nلأي استفسار أو شكوى أو اقتراح، يمكنك مراسلتنا عبر صفحة الدعم الجديدة: mostafayasser.online/feedback.';

  @override
  String get syncRestoreModeSub => 'اختر كيف تريد التعامل مع بياناتك الحالية:';

  @override
  String get syncMergeTitle => 'دمج مع البيانات الحالية';

  @override
  String get syncMergeSub => 'يُبقي على بياناتك ويضيف إليها محتوى الملف';

  @override
  String get syncReplaceTitle => 'استبدال البيانات الحالية';

  @override
  String get syncReplaceSub => 'يمسح البيانات الحالية ويستعيد الملف فقط';

  @override
  String get syncSignInOk => 'تم تسجيل الدخول بنجاح.';

  @override
  String get syncCloudRestoreTitle => 'استعادة من Google Drive';

  @override
  String get syncCloudMergedOk => 'تم دمج البيانات من السحابة بنجاح.';

  @override
  String get syncCloudRestoredOk => 'تمت الاستعادة من السحابة بنجاح.';

  @override
  String syncGcalOk(Object count) {
    return 'تمت مزامنة $count حدث مع تقويم الرباط في Google.';
  }

  @override
  String get syncGcalErr => 'تعذر المزامنة مع Google Calendar.';

  @override
  String get syncIcsOk => 'تم تجهيز ملف التقويم (.ics).';

  @override
  String get syncIcsErr => 'تعذر تصدير ملف التقويم.';

  @override
  String get syncImportTitle => 'استيراد نسخة احتياطية';

  @override
  String get syncImportMergedOk => 'تم دمج البيانات المستوردة بنجاح.';

  @override
  String get syncImportReplacedOk =>
      'تم استبدال البيانات بالنسخة الاحتياطية بنجاح.';

  @override
  String get syncImportErr => 'تعذر استيراد النسخة الاحتياطية.';

  @override
  String get syncShareMobileOk => 'تم تجهيز الملف للمشاركة.';

  @override
  String get syncShareDesktopOk => 'تم حفظ نسخة من الملف.';

  @override
  String get syncShareErr => 'تعذر مشاركة الملف.';

  @override
  String get syncLocationMenuTitle => 'مكان ملف الحفظ التلقائي';

  @override
  String get syncLocationChangeTitle => 'تغيير مكان المستند';

  @override
  String get syncLocationChangeSub => 'اختر مجلداً أو مساراً جديداً للملف';

  @override
  String get syncLocationOpenTitle => 'فتح المجلد الحالي';

  @override
  String get syncLocationOpenSub => 'عرض الملف مباشرة في مدير الملفات';

  @override
  String get syncLocationResetTitle => 'العودة للمسار الافتراضي';

  @override
  String get syncLocationResetSub => 'استخدام مجلد التطبيق الافتراضي';

  @override
  String get syncFolderOpenedOk => 'تم فتح المجلد.';

  @override
  String get syncPathResetOk => 'تمت استعادة المسار الافتراضي.';

  @override
  String get syncPickFileTitle => 'اختر مكان حفظ الملف التلقائي';

  @override
  String get syncPickFolderTitle => 'اختر مجلد الحفظ التلقائي';

  @override
  String get syncPathChangedOk => 'تم تغيير مكان المستند وحفظه.';

  @override
  String get syncPathChangeErr => 'تعذر تغيير مكان الملف على هذا الجهاز.';

  @override
  String get syncResetMenuTitle => 'إعادة الضبط والمسح';

  @override
  String get syncResetMenuSub => 'اختر نطاق إعادة الضبط المطلوب بدقة:';

  @override
  String get syncResetSettingsOnlyTitle => 'إعادة ضبط الإعدادات فقط';

  @override
  String get syncResetSettingsOnlySub =>
      'المظهر، الصلاة، والإشعارات دون حذف بياناتك';

  @override
  String get syncResetDataOnlyTitle => 'حذف كل البيانات فقط';

  @override
  String get syncResetDataOnlySub =>
      'الأنشطة، المشاريع، التأملات، التركيز، ومحادثات المساعد';

  @override
  String get syncResetFactoryTitle => 'حذف البيانات وإعادة كل الإعدادات';

  @override
  String get syncResetFactorySub =>
      'ضبط مصنع كامل (يمسح كل شيء بما فيه رمز القفل)';

  @override
  String get syncResetSettingsDone => 'تمت إعادة ضبط الإعدادات فقط للافتراضي.';

  @override
  String get syncResetFactoryConfirmTitle => 'ضبط مصنع كامل؟';

  @override
  String get syncResetDataConfirmTitle => 'حذف كل البيانات؟';

  @override
  String get syncResetFactoryConfirmMsg =>
      'سيتم حذف جميع الأنشطة والمشاريع والتأملات وجلسات التركيز ومحادثات المساعد ومفتاح API ورمز القفل وإعادة كل الإعدادات. لا يمكن التراجع.';

  @override
  String get syncResetDataConfirmMsg =>
      'سيتم حذف جميع الأنشطة والمشاريع والتأملات وجلسات التركيز والتفريغ الذهني والسلسلة ومحادثات المساعد مع الإبقاء على إعداداتك ورمز القفل. لا يمكن التراجع.';

  @override
  String get syncResetFactoryConfirmBtn => 'تأكيد ضبط المصنع';

  @override
  String get syncResetDataConfirmBtn => 'تأكيد حذف البيانات';

  @override
  String get syncResetFactoryDone => 'تمت إعادة التطبيق بالكامل لحالة المصنع.';

  @override
  String get syncResetDataDone => 'تم حذف كل البيانات مع الاحتفاظ بإعداداتك.';

  @override
  String get syncCloudHeader => 'المزامنة السحابية (Google)';

  @override
  String get syncGoogleAccountFallback => 'حساب Google';

  @override
  String get syncNotConnected => 'غير متصل بالسحابة';

  @override
  String get syncAvailable => 'المزامنة متاحة';

  @override
  String get syncSignInPrompt => 'سجّل الدخول لحفظ نسخة سحابية آمنة';

  @override
  String get syncUnavailableDevice =>
      'المزامنة السحابية غير متاحة على هذا الجهاز. بياناتك محفوظة محلياً.';

  @override
  String get syncSignInBtn => 'تسجيل الدخول بـ Google';

  @override
  String get syncUploadedOk => 'تم رفع النسخة إلى Google Drive.';

  @override
  String get syncUploadDriveBtn => 'رفع لـ Drive';

  @override
  String get syncRestoreBtn => 'استعادة';

  @override
  String get syncSignedOutOk => 'تم تسجيل الخروج.';

  @override
  String get syncSignOutBtn => 'تسجيل الخروج';

  @override
  String get syncCalendarHeader => 'التكامل مع التقويم';

  @override
  String get syncGcalTileTitle => 'مزامنة أوقات اليوم مع Google Calendar';

  @override
  String get syncGcalTileSubSignedIn =>
      'يُنشئ تقويم «الرباط — أوقات الصلاة» دون إزعاج تقويمك';

  @override
  String get syncGcalTileSubSignedOut =>
      'يتطلب تسجيل الدخول بحساب Google أولاً';

  @override
  String get syncGcalSignInFirst =>
      'يرجى تسجيل الدخول بحساب Google أولاً لتفعيل مزامنة التقويم.';

  @override
  String get syncIcsTileTitle => 'تصدير جدول اليوم (.ics)';

  @override
  String get syncIcsTileSub =>
      'يعمل مع Apple Calendar وOutlook وGoogle Calendar بدون تسجيل';

  @override
  String get syncLocalHeader => 'النسخ الاحتياطي المحلي (JSON)';

  @override
  String get syncExportTitle => 'تصدير نسخة احتياطية';

  @override
  String get syncExportSub =>
      'حفظ الأنشطة والتأملات والجلسات والإعدادات في ملف';

  @override
  String get syncExportOk => 'تم حفظ النسخة الاحتياطية.';

  @override
  String get syncExportErr => 'تعذر تجهيز النسخة الاحتياطية.';

  @override
  String get syncImportSub => 'دمج أو استبدال البيانات بملف JSON سابق';

  @override
  String get syncAutoHeader => 'الحفظ التلقائي الفوري في ملف محلي';

  @override
  String get syncAutoFooter =>
      'يُحدّث الملف تلقائياً وفورياً مع كل تغيير في أنشطتك أو تأملاتك أو إعداداتك لضمان أمان بياناتك محلياً.';

  @override
  String get syncManageHeader => 'إدارة الإعدادات';

  @override
  String get syncResetTileTitle => 'إعادة ضبط الإعدادات للافتراضي';

  @override
  String get syncResetTileSub =>
      'استعادة إعدادات التطبيق دون حذف أنشطتك أو تأملاتك';

  @override
  String get syncNeverSaved => 'لم يُحفظ بعد';

  @override
  String get syncAutoSwitchTitle => 'تفعيل الحفظ التلقائي الفوري';

  @override
  String get syncAutoSwitchSub => 'تحديث ملف النسخة المحلية فوراً عند أي تعديل';

  @override
  String syncLastUpdated(Object time) {
    return 'آخر تحديث: $time';
  }

  @override
  String get syncStatusActive => 'نشط';

  @override
  String get syncStatusStopped => 'متوقف';

  @override
  String syncSaveErrorPrefix(Object err) {
    return 'تعذر الحفظ في المسار المحدد: $err';
  }

  @override
  String get syncSaveNowBtn => 'حفظ الآن';

  @override
  String get syncSavedNowOk => 'تم تحديث الملف المحلي الآن.';

  @override
  String get syncShareBtn => 'مشاركة';

  @override
  String get syncFileLocationBtn => 'مكان الملف';

  @override
  String get aiStarterPrompt1 => 'قيّم توزيع مهامي بين الصلوات اليوم';

  @override
  String get aiStarterPrompt2 => 'هل لدي تعارض أو ضغط بين المغرب والعشاء؟';

  @override
  String get aiStarterPrompt3 =>
      'اقترح لي خطة بسيطة لتحسين التزامي هذا الأسبوع';

  @override
  String aiModelCloudPrefix(String name) {
    return 'سحابي · $name';
  }

  @override
  String aiModelLocalPrefix(String name) {
    return 'محلي · $name';
  }

  @override
  String get aiModelLocalUnset => 'محلي · غير محدد';

  @override
  String get aiManageModelsAndSettings => 'إدارة النماذج والإعدادات';

  @override
  String get aiMenuNewChat => 'محادثة جديدة';

  @override
  String aiMenuPreviousChatsCount(int count) {
    return 'المحادثات السابقة ($count)';
  }

  @override
  String get aiMenuSettingsAndPermissions => 'الإعدادات والصلاحيات';

  @override
  String get aiMenuPreviewReflectionSummary => 'معاينة ملخص التأملات';

  @override
  String get aiMenuDeleteCurrentChat => 'حذف المحادثة الحالية';

  @override
  String get aiPreviousChatsTitle => 'المحادثات السابقة';

  @override
  String aiMessagesCount(int count) {
    return '$count رسالة';
  }

  @override
  String get aiOptionsTooltip => 'خيارات';

  @override
  String get aiLoadHistoryError => 'تعذر تحميل المحادثات السابقة.';

  @override
  String get aiEmptyStateGreeting => 'كيف أساعدك اليوم في تنظيم وقتك؟';

  @override
  String get aiInputHint => 'اكتب رسالتك للمساعد…';

  @override
  String get aiSettingsTitle => 'المساعد الذكي';

  @override
  String get aiProviderSectionTitle => 'مزوِّد الذكاء الاصطناعي';

  @override
  String get aiProviderCloudLabel => 'سحابي (Groq)';

  @override
  String get aiProviderLocalLabel => 'محلي (على الجهاز)';

  @override
  String get aiPermissionsSectionTitle => 'صلاحيات الوصول للبيانات';

  @override
  String get aiPermissionsCloudTab => 'صلاحيات السحابي';

  @override
  String get aiPermissionsLocalTab => 'صلاحيات المحلي';

  @override
  String get aiPermProactiveAlertsTitle => 'التنبيهات الاستباقية الذكية';

  @override
  String get aiPermProactiveAlertsSubtitle =>
      'تحليل محلي لتنبيهك عند ازدحام الجدول أو تراجع الالتزام';

  @override
  String get aiPermActivitiesTitle => 'المهام والأنشطة';

  @override
  String get aiPermActivitiesSubtitle =>
      'الاطلاع على مهامك وحالة إنجازها اليومي';

  @override
  String get aiPermPrayerTitle => 'أوقات الصلاة';

  @override
  String get aiPermPrayerSubtitle =>
      'توزيع المهام حول الصلوات واكتشاف الفترات الضيقة';

  @override
  String get aiPermProjectsTitle => 'المشاريع';

  @override
  String get aiPermProjectsSubtitle => 'مشاركة أسماء المشاريع ونسب إنجازها';

  @override
  String get aiPermFocusTitle => 'جلسات التركيز';

  @override
  String get aiPermFocusSubtitle => 'مشاركة مدد جلسات التركيز الأسبوعية';

  @override
  String get aiPermReflectionsFullTitle => 'التأملات الكاملة (نص حرفي)';

  @override
  String get aiPermReflectionsFullSubtitle =>
      'حساسة — مشاركة نصوص خواطرك مباشرة';

  @override
  String get aiPermReflectionSummaryTitle => 'ملخص التأملات المحلي';

  @override
  String get aiPermReflectionSummarySubtitle =>
      'تلخيص محلي بدون نصوص حرفية، وتراجعه قبل المشاركة';

  @override
  String get aiPermissionsFooter =>
      'لا يُرسَل أي نوع بيانات مغلق في الصلاحيات أعلاه إلى المساعد نهائياً.';

  @override
  String get aiGroqSectionTitle => 'إعداد مفتاح Groq المجاني';

  @override
  String get aiGroqApiKeyLabel => 'مفتاح Groq API';

  @override
  String get aiGetFreeKey => 'احصل على مفتاح مجاني';

  @override
  String get aiKeySaved => 'تم الحفظ';

  @override
  String get aiSaveKey => 'حفظ المفتاح';

  @override
  String get aiGroqStepsGuide =>
      '1. افتح console.groq.com وسجّل بالبريد الإلكتروني.\n2. اختر API Keys ثم Create API Key (مجاني بدون بطاقة).\n3. انسخ المفتاح الذي يبدأ بـ gsk_ والصقه هنا.';

  @override
  String get aiGroqModelLabel => 'نموذج Groq المستخدم';

  @override
  String get aiGroqModelBest => 'Qwen 3.8 27B (ممتاز)';

  @override
  String get aiGroqModelFast => 'GPT-OSS 20B (أسرع)';

  @override
  String get aiLocalModelsSectionTitle => 'النماذج المحلية على الجهاز';

  @override
  String aiLocalModelSpecsLine(
      int sizeMb, String ramGb, String quality, String speed) {
    return 'الحجم: $sizeMb ميجابايت · الذاكرة: $ramGb جيجابايت · العربية: $quality · $speed';
  }

  @override
  String get aiLocalModelActive => 'مفعّل حالياً ✓';

  @override
  String aiLocalModelDownloadingPct(int pct) {
    return 'جاري التنزيل ($pct%)…';
  }

  @override
  String get aiLocalModelActivate => 'تفعيل هذا النموذج';

  @override
  String aiLocalModelDownloadSize(int sizeMb) {
    return 'تنزيل · $sizeMb ميجابايت';
  }

  @override
  String get aiCloudBullet1 => '• مجاني بمفتاحك الشخصي بدون بطاقة ائتمان';

  @override
  String get aiCloudBullet2 => '• لا تُستخدم بياناتك لتدريب النماذج السحابية';

  @override
  String get aiCloudBullet3 => '• سرعة فائقة وجودة عالية جداً باللغة العربية';

  @override
  String get aiCloudBullet4 => '• يتطلب اتصالاً بالإنترنت';

  @override
  String get aiLocalBullet1 => '• خصوصية مطلقة: لا شيء يغادر جهازك نهائياً';

  @override
  String get aiLocalBullet2 => '• يعمل بدون إنترنت بعد تنزيل النموذج';

  @override
  String get aiLocalBullet3 =>
      '• يستهلك مساحة تخزين وذاكرة عشوائية أعلى أثناء التشغيل';

  @override
  String get aiLocalBullet4 => '• يُشغَّل النموذج محلياً بالكامل داخل التطبيق';

  @override
  String get aiWelcomeTitle => 'مرحباً بك في RibatAI';

  @override
  String get aiWelcomeBody =>
      'مساعدك الشخصي لتنظيم المهام حول الصلوات، اكتشاف تعارضات الوقت، واقتراح مشاريع ومهام جديدة بضغطة زر — مع تحكمك الكامل في الخصوصية.';

  @override
  String get aiStartSetupCta => 'ابدأ الإعداد (4 خطوات سريعة)';

  @override
  String get aiChooseProviderTitle => 'اختر طريقة التشغيل المناسبة لك';

  @override
  String get aiProviderCloudRecommended => 'سحابي (Groq) — موصى به حالياً';

  @override
  String get aiProviderLocalOffline => 'محلي على الجهاز (يعمل بدون إنترنت)';

  @override
  String get aiSetupCloudBullet1 => 'مجاني بمفتاح شخصي (بدون بطاقة ائتمان)';

  @override
  String get aiSetupCloudBullet2 => 'Groq لا يستخدم بياناتك لتدريب نماذجه';

  @override
  String get aiSetupCloudBullet3 =>
      'يعمل بسرعة فائقة على أي جهاز متصل بالإنترنت';

  @override
  String get aiSetupLocalBullet1 => 'خصوصية مطلقة 100% — لا شيء يغادر هاتفك';

  @override
  String get aiSetupLocalBullet2 => 'يعمل بدون إنترنت بعد تنزيل النموذج';

  @override
  String get aiSetupLocalBullet3 => 'يحتاج مساحة تخزين وذاكرة RAM كافية';

  @override
  String get aiLocalModelsIntro =>
      'النماذج المحلية المتاحة (تحقق من المساحة وRAM قبل التنزيل):';

  @override
  String aiSetupLocalSpecLine(int sizeMb, String ramGb, String quality) {
    return 'الحجم: $sizeMb MB · RAM: $ramGb GB · العربية: $quality';
  }

  @override
  String get aiDownloadBtn => 'تنزيل';

  @override
  String get aiUseGroqForNow => 'استخدم Groq حالياً';

  @override
  String get aiEnterGroqKeyTitle => 'أدخل مفتاح Groq المجاني';

  @override
  String get aiEnterGroqKeySteps =>
      '1. افتح console.groq.com وسجّل بالبريد.\n2. أنشئ API Key مجاني وانسخه هنا.';

  @override
  String get aiOpenGroqConsole => 'فتح console.groq.com';

  @override
  String get aiSetLocalPermissionsTitle => 'حدّد صلاحيات النموذج المحلي';

  @override
  String get aiSetCloudPermissionsTitle => 'حدّد صلاحيات النموذج السحابي';

  @override
  String get aiPermReflectionSummaryShort => 'ملخص التأملات المحلي (بمراجعتك)';

  @override
  String get aiAllPermissionsAndSettings => 'كافة الصلاحيات والإعدادات';

  @override
  String get aiSaveKeyAndStart => 'حفظ المفتاح والبدء';

  @override
  String get aiStepNext => 'التالي';

  @override
  String get aiStepBack => 'السابق';

  @override
  String get aiReflectionReviewTitle => 'مراجعة ملخص التأملات قبل المشاركة';

  @override
  String get aiReflectionReviewBody =>
      'تم تلخيص تأملاتك محلياً بدون إرسال أي نص حرفي. هذا هو النص الذي سيصل للمساعد:';

  @override
  String get aiDoNotShare => 'عدم المشاركة';

  @override
  String get aiApproveAndShare => 'موافقة ومشاركة';

  @override
  String get aiTyping => 'يكتب…';

  @override
  String get aiReplyCopied => 'تم نسخ الرد';

  @override
  String get aiCopyBtn => 'نسخ';

  @override
  String aiToolAddActivity(String title) {
    return 'إضافة نشاط: $title';
  }

  @override
  String aiToolInProject(String name) {
    return 'ضمن مشروع: $name';
  }

  @override
  String get aiToolSuggestedByAi => 'مقترح من المساعد';

  @override
  String aiToolEditActivity(String title) {
    return 'تعديل نشاط: $title';
  }

  @override
  String aiToolNewName(String name) {
    return 'الاسم الجديد: $name';
  }

  @override
  String get aiToolUpdateSchedule => 'تحديث التوقيت أو التكرار';

  @override
  String aiToolDeleteActivity(String title) {
    return 'حذف نشاط: $title';
  }

  @override
  String get aiToolDeleteRequiresConfirm => 'يتطلب تأكيدك قبل الحذف النهائي';

  @override
  String aiToolCreateProject(String name) {
    return 'إنشاء مشروع: $name';
  }

  @override
  String get aiToolNewProject => 'مشروع جديد';

  @override
  String aiToolIncludesTasks(int count) {
    return 'يتضمن $count مهام';
  }

  @override
  String get aiToolIgnore => 'تجاهل';

  @override
  String get aiToolConfirmAndAdd => 'تأكيد وإضافة';

  @override
  String get aiToolExecuted => 'تم التنفيذ والإضافة بنجاح';

  @override
  String get aiToolDismissed => 'تم تجاهل الاقتراح';

  @override
  String aiDlResourceWarning(int sizeMb, String ramGb) {
    return '⚠️ تنبيه الموارد قبل التنزيل:\n• مساحة التخزين المطلوبة: $sizeMb ميجابايت\n• الذاكرة العشوائية الموصى بها: $ramGb جيجابايت\n• يُنصح بالتنزيل عبر شبكة واي فاي';
  }

  @override
  String aiDlProgressMb(String received, String total) {
    return '$received / $total ميجابايت';
  }

  @override
  String aiDlSpeedMb(String speed) {
    return '$speed ميجابايت/ث';
  }

  @override
  String get aiDlResumeLater => 'إكمال لاحقاً';

  @override
  String get aiDlContinueBg => 'متابعة في الخلفية';

  @override
  String get aiDlStartBtn => 'بدء التنزيل';

  @override
  String get aiDlCompletedReady => 'اكتمل التنزيل وجاهز للاستخدام';

  @override
  String aiDlPausedAtPct(int pct) {
    return 'متوقف عند $pct% · اضغط للإكمال';
  }

  @override
  String aiDlSpeedWithPct(int pct, String speed) {
    return '$pct% · $speed ميجابايت/ث';
  }

  @override
  String get aiDlResumeBtn => 'إكمال';

  @override
  String get aiDlPauseBtn => 'إيقاف';

  @override
  String get aiProactiveDismissToday => 'إخفاء اليوم';

  @override
  String get aiProactiveDiscussCta => 'ناقش المساعد لحلها';

  @override
  String get actDetailsRepeat => 'التكرار';

  @override
  String get actDetailsLinkedPrayer => 'مرتبط بصلاة';

  @override
  String get actDetailsProject => 'المشروع';

  @override
  String get actDetailsEdit => 'تعديل';

  @override
  String get actDetailsUndoDone => 'إلغاء الإنجاز';

  @override
  String get actDetailsMarkDone => 'تم الإنجاز اليوم';

  @override
  String get actDetailsUndoSkip => 'إلغاء التخطي';

  @override
  String get actDetailsSkipToday => 'تخطي اليوم';

  @override
  String actDetailsDailyGoal(int target, String unit) {
    return 'الهدف اليومي: $target $unit';
  }

  @override
  String actDetailsAchieved(int current, String unit) {
    return 'المحقق: $current $unit';
  }

  @override
  String get actDetailsLogProgress => 'تسجيل تقدم جديد';

  @override
  String get actRepeatOnce => 'مرة واحدة';

  @override
  String get actRepeatDaily => 'يومياً';

  @override
  String get actRepeatWeekly => 'أسبوعياً';

  @override
  String get actRepeatMonthly => 'شهرياً';

  @override
  String get actRepeatOpenUntilDone => 'مفتوحة (حتى الإتمام)';

  @override
  String actProgressTitle(String title) {
    return 'إضافة تقدم: $title';
  }

  @override
  String actProgressCurrent(int current, int target, String unit) {
    return 'المسجل حالياً: $current من $target $unit';
  }

  @override
  String actProgressAmountLabel(String unit) {
    return 'المقدار المراد إضافته ($unit)';
  }

  @override
  String get actProgressHintExample => 'مثال: 10';

  @override
  String get actProgressSubmit => 'تسجيل التقدم';

  @override
  String get addActCreateNewProject => 'إنشاء مشروع جديد';

  @override
  String get addActGeneralGroup => 'عام (بدون جانب محدد)';

  @override
  String get addActAddGroupHint => 'إضافة جانب جديد…';

  @override
  String get addActGroupLabel => 'الجانب';

  @override
  String get addActGeneralShort => 'عام';

  @override
  String get addActFreeLabel => 'حرة';

  @override
  String get addActRepeatOnceShort => 'مرة';

  @override
  String get addActSetExactTime => 'تحديد وقت بالساعة';

  @override
  String addActTimeAtChange(String time) {
    return 'الساعة $time  (تغيير)';
  }

  @override
  String get addActUnitPage => 'صفحة';

  @override
  String get addActUnitMinute => 'دقيقة';

  @override
  String get addActUnitTime => 'مرة';

  @override
  String get addActCustomUnitTitle => 'وحدة قياس مخصصة';

  @override
  String get addActCustomUnitHint => 'مثال: ركعة، آية، كوب، ساعة…';

  @override
  String get addActCustomShort => 'مخصصة';

  @override
  String get addActGoalLabel => 'الهدف:';

  @override
  String get actFreeTasksTitle => 'المهام الحرة (بدون صلاة محددة)';

  @override
  String actFreeTasksCount(int count) {
    return '$count أنشطة';
  }

  @override
  String get actFreeTasksEmpty => 'لا توجد مهام حرة بعد';

  @override
  String get projTaskActionsTitle => 'خيارات المهمة';

  @override
  String get projTaskScheduleToday => 'جدولة اليوم';

  @override
  String get projTaskDetails => 'تفاصيل المهمة';

  @override
  String get projTaskEdit => 'تعديل المهمة';

  @override
  String get projTaskDelete => 'حذف المهمة';

  @override
  String get projTaskMoveGroup => 'نقل إلى جانب آخر';

  @override
  String get projTaskDone => 'مكتملة';

  @override
  String get projTaskDeletedSnack => 'تم حذف المهمة';

  @override
  String get projTaskScheduledSnack => 'تمت جدولة المهمة لليوم';

  @override
  String get projTaskEmptyGroup => 'فارغة';

  @override
  String get projTaskAddTooltip => 'إضافة مهمة';

  @override
  String get projTaskAddFirst => 'أضف أول مهمة في هذا الجانب';

  @override
  String get projTaskAddNewTitle => 'إضافة مهمة جديدة';

  @override
  String projGroupsCount(int count) {
    return '$count مجموعات';
  }

  @override
  String get projOverviewTitle => 'لوحة إنجاز المشاريع';

  @override
  String projCountPill(int count) {
    return '$count مشاريع';
  }

  @override
  String projDonePill(int count) {
    return '$count منجزة';
  }

  @override
  String projRemainingPill(int count) {
    return '$count متبقية';
  }

  @override
  String get projAddFromTemplates => 'إضافة من القوالب';

  @override
  String projHeaderStats(int groups, int done, int total) {
    return '$groups مجموعات • $done من $total مهام منجزة';
  }

  @override
  String get locManualTitle => 'تحديد الموقع يدوياً';

  @override
  String get locNoResults =>
      'لم يُعثر على نتائج مطابقة. جرّب كتابة اسم المدينة أو الدولة.';

  @override
  String get locPopularCities => 'مدن شائعة للاختيار السريع:';

  @override
  String get locOrSearchHint => 'أو ابحث عن أي مدينة أو حي:';

  @override
  String get locSearchExample => 'مثال: أسيوط، مصر أو Paris';

  @override
  String prayerRemainingUntilAdhan(String remaining) {
    return 'متبقي $remaining حتى الأذان';
  }

  @override
  String prayerTimeNowEndsAt(String endTime) {
    return 'دخل وقت الصلاة — ينتهي $endTime';
  }

  @override
  String get prayerTimePassed => 'انقضى وقت هذه الصلاة';

  @override
  String get welcomeTitle => 'مرحباً بك في الرباط';

  @override
  String get welcomeLocBody =>
      'لضبط مواقيت الصلاة بدقة حسب مدينتك، اختر الطريقة التي تفضلها لتحديد موقعك:';

  @override
  String get welcomeLocAuto => 'تحديد الموقع تلقائياً';

  @override
  String get welcomeLocManual => 'اختيار المدينة يدوياً';

  @override
  String get welcomeGpsDisabled =>
      'خدمة الموقع (GPS) مغلقة في الجهاز. فعّلها أو اختر المدينة يدوياً.';

  @override
  String get welcomeGpsUnavailable =>
      'خدمة الموقع غير متاحة هنا، اختر المدينة يدوياً.';

  @override
  String get welcomeGpsPermission =>
      'يلزم منح صلاحية الموقع لاختيار الوضع التلقائي.';

  @override
  String welcomeLocSetSnack(String place) {
    return 'تم ضبط الموقع يدوياً: $place';
  }

  @override
  String get appLockReason => 'قم بالتحقق لفتح تطبيق الرباط';

  @override
  String get appLockWrongPin => 'رمز المرور غير صحيح';

  @override
  String appLockTooMany(int seconds) {
    return 'محاولات كثيرة، انتظر $seconds ثانية';
  }

  @override
  String get appLockAppName => 'تطبيق الرباط';

  @override
  String get appLockEnterPin => 'أدخل رمز المرور للمتابعة';

  @override
  String get iconCatWorship => 'العبادات';

  @override
  String get iconCatWork => 'العلم والعمل';

  @override
  String get iconCatHealth => 'الصحة والرياضة';

  @override
  String get iconCatLife => 'الحياة والعادات';

  @override
  String iconSearchCurrent(String name) {
    return 'ابحث (الحالية: $name)…';
  }

  @override
  String get iconSearchHint => 'ابحث عن أيقونة بالاسم…';

  @override
  String get iconNoMatch => 'لا توجد أيقونة مطابقة';

  @override
  String get timeAmFull => 'صباحاً';

  @override
  String get timePmFull => 'مساءً';

  @override
  String get timePickerTitle => 'تحديد الوقت';

  @override
  String get timeAmBtn => 'صباحاً (ص)';

  @override
  String get timePmBtn => 'مساءً (م)';

  @override
  String get timeConfirmBtn => 'تأكيد الوقت';

  @override
  String get dayTomorrow => 'غداً';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get failGoogleSha1 =>
      'تعذر تسجيل الدخول بحساب Google (تحقق من بصمة SHA-1 وإعدادات Google Play/Firebase).';

  @override
  String get failNoInternet =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة ثم حاول مجدداً.';

  @override
  String get failInvalidData =>
      'البيانات غير صالحة. تأكد من الملف وحاول مرة أخرى.';

  @override
  String get failStorage => 'تعذر حفظ البيانات. حاول مرة أخرى.';

  @override
  String get failLocation =>
      'تعذر تحديد الموقع. يمكنك إدخال المدينة يدوياً من الإعدادات.';

  @override
  String get failPermission =>
      'الصلاحية مرفوضة. فعّلها من إعدادات التطبيق ثم حاول مرة أخرى.';

  @override
  String get failNotification =>
      'تعذر ضبط الإشعارات. تأكد من تفعيل الإشعارات للتطبيق.';

  @override
  String get failSync =>
      'تعذرت المزامنة الآن. بياناتك محفوظة محلياً، حاول لاحقاً.';

  @override
  String get failUnknown => 'حدث خطأ غير متوقع. حاول مرة أخرى.';

  @override
  String projTaskDoneSnack(String title) {
    return 'تم إنجاز \"$title\" ✓';
  }

  @override
  String projTaskUndoDoneSnack(String title) {
    return 'تم التراجع عن إنجاز \"$title\"';
  }

  @override
  String projTaskDeletedTitleSnack(String title) {
    return 'تم حذف «$title».';
  }

  @override
  String projTaskSkippedTitleSnack(String title) {
    return 'تم تخطي «$title» لليوم.';
  }

  @override
  String projTaskEndedTitleSnack(String title) {
    return 'تم إيقاف «$title» للمستقبل.';
  }

  @override
  String projTaskAddedProgressSnack(String value, String unit, String title) {
    return 'تمت إضافة $value $unit إلى \"$title\"';
  }

  @override
  String get syncFirebaseNotConfigured =>
      'خدمة Firebase غير مهيأة على هذا الجهاز.';

  @override
  String get syncSignInRequired => 'يجب تسجيل الدخول أولاً لمزامنة البيانات.';

  @override
  String get syncNoCloudBackup => 'لا توجد نسخة سحابية محفوظة لهذا الحساب.';

  @override
  String get googleSignInCancelled => 'تم إلغاء تسجيل الدخول بحساب Google.';

  @override
  String get googleAccountMismatch =>
      'حساب Google المختار لا يطابق الحساب المسجّل به في التطبيق. أعد تسجيل الدخول بنفس الحساب.';

  @override
  String get googleScopeDenied =>
      'لم يتم منح الصلاحية المطلوبة من حساب Google.';

  @override
  String driveAccessFailed(int code) {
    return 'تعذر الوصول إلى Google Drive ($code).';
  }

  @override
  String driveUpdateFailed(int code) {
    return 'فشل تحديث النسخة على Google Drive ($code).';
  }

  @override
  String driveUploadFailed(int code) {
    return 'فشل رفع النسخة إلى Google Drive ($code).';
  }

  @override
  String driveDownloadFailed(int code) {
    return 'تعذر تنزيل النسخة من Google Drive ($code).';
  }

  @override
  String get gcalTitle => 'الرباط — أوقات الصلاة';

  @override
  String get gcalDesc => 'أوقات الصلاة والأنشطة المجدولة من تطبيق الرباط';

  @override
  String gcalCreateFailed(int code) {
    return 'تعذر إنشاء تقويم الرباط في Google ($code).';
  }

  @override
  String get gcalMissingId => 'لم يُعد Google معرف التقويم الجديد.';

  @override
  String get gcalSyncFailed =>
      'تعذرت مزامنة أحداث اليوم مع تقويم Google. تحقق من الاتصال والصلاحيات.';

  @override
  String icsPrayerSummary(String prayer) {
    return 'صلاة $prayer';
  }

  @override
  String icsPrayerDesc(String prayer) {
    return 'وقت صلاة $prayer — تطبيق الرباط';
  }

  @override
  String get icsActivityDesc => 'نشاط مجدول — تطبيق الرباط';

  @override
  String get icsShareSubject => 'جدول الرباط (.ics)';

  @override
  String get icsSaveTitle => 'تصدير جدول اليوم (.ics)';

  @override
  String get backupSaveDialog => 'حفظ النسخة الاحتياطية';

  @override
  String get backupPickDialog => 'اختر ملف النسخة الاحتياطية';

  @override
  String get backupEmptyFile => 'الملف فارغ أو غير قابل للقراءة.';

  @override
  String get backupInvalidSchema => 'هيكلة الملف غير صحيحة.';

  @override
  String get backupUnsupportedVersion => 'إصدار النسخة غير مدعوم.';

  @override
  String get autoBackupSaveDialog => 'حفظ نسخة من الملف التلقائي';

  @override
  String get autoBackupMissing => 'لا يوجد ملف حفظ تلقائي بعد.';

  @override
  String get autoBackupEmpty => 'ملف الحفظ التلقائي فارغ.';

  @override
  String get statsFeedbackGreat =>
      'أسبوع متوازن بين الأنشطة والتركيز — تابع على هذا المنوال.';

  @override
  String get statsFeedbackGood =>
      'إيقاع جيد. حاول إضافة جلسة تركيز قصيرة بين الحصص.';

  @override
  String get statsFeedbackStart =>
      'ابدأ بخطوة صغيرة بعد كل صلاة؛ التراكم يصنع الفارق.';

  @override
  String get statsGeneralNoGroup => 'مهام عامة (بدون جانب)';

  @override
  String get fgPause => 'إيقاف مؤقت';

  @override
  String get fgResume => 'استئناف';

  @override
  String get fgChannelName => 'جلسات التركيز — الرباط';

  @override
  String get fgChannelDesc =>
      'عرض الوقت المتبقي وأزرار الإيقاف المؤقت والاستئناف والإلغاء والحفظ الجزئي.';

  @override
  String get fgDefaultTitle => 'جلسة تركيز';

  @override
  String get fgPausedText =>
      'موقوفة مؤقتاً · اضغط «استئناف» للمتابعة أو «حفظ» (بعد ١٠د)';

  @override
  String get fgActiveText => 'جلسة تركيز نشطة · يمكنك الإيقاف أو الحفظ مباشرة';

  @override
  String notifAiDlTitle(String model, int pct) {
    return 'جارٍ تنزيل $model ($pct%)';
  }

  @override
  String notifAiDlBody(String rec, String tot, String speed) {
    return '$rec / $tot ميجابايت · $speed ميجابايت/ث';
  }

  @override
  String get notifAiDlChannel => 'تنزيل نماذج RibatAI';

  @override
  String get notifAiDlChannelDesc =>
      'متابعة تقدم تنزيل نماذج الذكاء الاصطناعي المحلية.';

  @override
  String notifAiDlPausedTitle(String model, int pct) {
    return 'توقف تنزيل $model ($pct%)';
  }

  @override
  String notifAiDlPausedBody(String rec) {
    return 'تم حفظ $rec ميجابايت · افتح التطبيق للإكمال من حيث توقفت';
  }

  @override
  String notifAiDlDoneTitle(String model) {
    return 'اكتمل تنزيل $model';
  }

  @override
  String get notifAiDlDoneBody => 'النموذج جاهز الآن للعمل بدون إنترنت.';

  @override
  String get notifAiAlertsChannel => 'تنبيهات RibatAI الذكية';

  @override
  String get notifActsChannel => 'تذكيرات الأنشطة والعادات';

  @override
  String get notifActsChannelDesc =>
      'تنبيهات لمواعيد أداء المهام والعادات والأنشطة.';

  @override
  String get notifPrePrayerChannel => 'تنبيهات اقتراب الصلاة';

  @override
  String get notifPrePrayerChannelDesc =>
      'تذكيرات بهدوء قبل دخول وقت الصلاة للاستعداد.';

  @override
  String get notifPostPrayerChannel => 'مراحل اليوم وأوقات الصلاة';

  @override
  String get notifPostPrayerChannelDesc =>
      'رسائل تحفيزية بعد الصلاة لتحديد أهداف المرحلة.';

  @override
  String notifPrePrayerTitle(String prayer) {
    return 'اقترب وقت $prayer';
  }

  @override
  String get notifPrePrayerQuietBody =>
      'وضع الهدوء مفعل. أنهِ ما لديك واستعد للصلاة.';

  @override
  String get notifPrePrayerReadyBody => 'استعد بهدوء للصلاة القادمة';

  @override
  String notifPostPrayerTitle(String prayer) {
    return 'بدأت مرحلة $prayer';
  }

  @override
  String get notifPostPrayerBody =>
      'ما المهمة أو النشاط الذي تريد إنجازه الآن؟';

  @override
  String notifActivityDueTitle(String title) {
    return 'موعد نشاطك: $title';
  }

  @override
  String get notifFocusEndedTitle => 'انتهت جلسة التركيز';

  @override
  String get notifFocusEndedChannel => 'انتهاء جلسة التركيز';

  @override
  String get hijriMonth1 => 'محرّم';

  @override
  String get hijriMonth2 => 'صفر';

  @override
  String get hijriMonth3 => 'ربيع الأول';

  @override
  String get hijriMonth4 => 'ربيع الآخر';

  @override
  String get hijriMonth5 => 'جمادى الأولى';

  @override
  String get hijriMonth6 => 'جمادى الآخرة';

  @override
  String get hijriMonth7 => 'رجب';

  @override
  String get hijriMonth8 => 'شعبان';

  @override
  String get hijriMonth9 => 'رمضان';

  @override
  String get hijriMonth10 => 'شوّال';

  @override
  String get hijriMonth11 => 'ذو القعدة';

  @override
  String get hijriMonth12 => 'ذو الحجة';

  @override
  String get hijriYearSuffix => 'هـ';

  @override
  String get quoteActive01 => 'خطوة صغيرة اليوم تبني عادة الغد.';

  @override
  String get quoteActive02 => 'ثباتك أثمن من اندفاعك؛ واصل بهدوء.';

  @override
  String get quoteActive03 => 'النية الصافية تجعل العمل أخف.';

  @override
  String get quoteActive04 => 'لا تؤجل ما يقوّي روحك دقيقة واحدة.';

  @override
  String get quoteActive05 => 'من جدّ وجد، ومن زرع حصد.';

  @override
  String get quoteActive06 => 'بارك الله في وقتك؛ ابدأ الآن.';

  @override
  String get quoteActive07 => 'العادة الحسنة صدقة على نفسك كل يوم.';

  @override
  String get quoteActive08 => 'ما خاب من استعان بالله ثم بسعيه.';

  @override
  String get quoteActive09 => 'قليل دائم خير من كثير منقطع.';

  @override
  String get quoteActive10 => 'الاستمرارية تصنع المعجزات.';

  @override
  String get quoteActive11 => 'بادر قبل أن تغادر.';

  @override
  String get quoteIdle01 => 'وقتك الآن ثمين، استثمره في إضافة نشاط ينفعك.';

  @override
  String get quoteIdle02 => 'لحظات الفراغ فرصة لزرع عادة جديدة مفيدة.';

  @override
  String get quoteIdle03 => 'لا تترك يومك يمر دون إنجاز، أضف نشاطاً الآن!';

  @override
  String get quoteIdle04 => 'ما رأيك في إضافة عادة صغيرة تغير مسار يومك؟';

  @override
  String get quoteIdle05 => 'استثمر هدوء هذه اللحظة في تحديد هدف بسيط.';

  @override
  String get quoteIdle06 => 'الصفحة بيضاء، أنت من يقرر ما سيكتب فيها اليوم.';

  @override
  String get quoteIdle07 => 'لا بأس بوقت مستقطع، لكن اجعل ما بعده إضافة مثمرة.';

  @override
  String get aiQualityAcceptable => 'مقبولة';

  @override
  String get aiQualityGood => 'جيدة';

  @override
  String get aiQualityExcellent => 'ممتازة';

  @override
  String get aiModelBadgeLight => 'خفيف';

  @override
  String get aiModelDescLight =>
      'الحد الأدنى لجودة عربية متماسكة وسرعة جيدة على الهواتف المتوسطة.';

  @override
  String get aiModelBadgeBalanced => 'متوازن';

  @override
  String get aiModelDescBalanced =>
      'مستقر وممتاز في الفصحى واللهجات وتنفيذ التعليمات دون تفكير مطوّل.';

  @override
  String get aiModelBadgeSmart => 'ذكي';

  @override
  String get aiModelDescSmart =>
      'النموذج المحلي الوحيد المعتمد لجودة عربية ممتازة وفهم عميق وتنفيذ الأوامر؛ يحتاج جهازاً قوياً بذاكرة 8 جيجابايت فأكثر.';

  @override
  String get aiLocalLowRamTip =>
      'النماذج المحلية ذات الجودة الموثوقة تحتاج جهازاً قوياً. إن كان جهازك ضعيفاً فاستخدم المزوّد السحابي (Groq) المجاني والسريع مؤقتاً، ونعمل على توفير نموذج خفيف وقوي مستقبلاً.';

  @override
  String get aiModelSpeedFast => 'سريع';

  @override
  String get aiModelSpeedMedium => 'متوسط';

  @override
  String aiAlertBusyTitle(String label) {
    return 'جدولة مزدحمة $label';
  }

  @override
  String aiAlertBusyBody(int count, int minutes) {
    return 'لديك $count مهام في فترة ~$minutes دقيقة فقط. هل نعيد توزيعها لتخفيف الضغط؟';
  }

  @override
  String aiAlertBusyPrompt(
      int count, String label, int minutes, String titles) {
    return 'لدي $count مهام $label ($minutes دقيقة فقط): $titles. اقترح لي إعادة توزيع مناسبة على بقية الصلوات.';
  }

  @override
  String aiAlertFullDayTitle(int count) {
    return 'يوم حافل بالمهام ($count مهام)';
  }

  @override
  String get aiAlertFullDayBody =>
      'لم يُنجز أي نشاط بعد مع اقتراب المساء. هل نرتب الأولويات لتنجز أهمها اليوم؟';

  @override
  String aiAlertFullDayPrompt(int count) {
    return 'لدي $count مهام متبقية اليوم ولم أبدأ بعد. رتب لي أولوياتها بخطة واقعية قبل النوم.';
  }

  @override
  String get aiErrMissingGroqKey => 'يرجى إدخال مفتاح Groq API أولاً.';

  @override
  String get aiErrInvalidGroqKey =>
      'مفتاح Groq غير صالح أو منتهي الصلاحية. تحقق منه في الإعدادات.';

  @override
  String get aiErrGroqRateLimit =>
      'تم تجاوز حد الطلبات المؤقت على Groq. انتظر قليلاً ثم أعد المحاولة.';

  @override
  String get aiErrGroqModelUnavailable =>
      'النموذج المختار غير متاح حالياً على Groq (404). جرّب نموذجاً آخر من الإعدادات.';

  @override
  String aiErrGroqStatus(int code) {
    return 'تعذر الاتصال بخدمة Groq (رمز $code).';
  }

  @override
  String get aiErrNoInternetRetry =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة ثم أعد المحاولة.';

  @override
  String get aiErrGroqTimeout => 'انتهت مهلة الاتصال بخدمة Groq. حاول مجدداً.';

  @override
  String get aiErrLocalModelMissing =>
      'ملف النموذج المحلي غير موجود. أعد تنزيله من الإعدادات.';

  @override
  String get aiErrLocalModelRun =>
      'تعذر تشغيل النموذج المحلي على هذا الجهاز. جرّب نموذجاً أخف أو استخدم السحابي.';

  @override
  String get aiErrLocalModelUnexpected =>
      'حدث خطأ أثناء التشغيل المحلي للنموذج.';

  @override
  String aiErrDlStatus(int code) {
    return 'تعذر تنزيل النموذج (رمز $code).';
  }

  @override
  String get aiErrDlInterrupted =>
      'توقف التنزيل قبل اكتمال الملف. يمكنك الإكمال لاحقاً.';

  @override
  String get aiErrDlCorrupt =>
      'الملف المنزّل تالف أو غير مكتمل (صيغة GGUF غير صالحة).';

  @override
  String get aiErrDlNoInternet => 'لا يوجد اتصال بالإنترنت لإكمال التنزيل.';

  @override
  String get unitHourShort => 'س';

  @override
  String get unitMinShort => 'د';

  @override
  String get unitSecShort => 'ث';

  @override
  String get focusModeRibat => 'الرباط حتى الأذان';

  @override
  String get focusModePomodoro => 'بومودورو ذكي';

  @override
  String get focusModeCustom => 'مؤقت مخصص';

  @override
  String get focusBreakOverTitle => 'انتهت الاستراحة ☕';

  @override
  String get focusBreakOverBody => 'هل أنت مستعد لجولة تركيز جديدة؟';

  @override
  String get focusShortBreakTitle => 'استراحة قصيرة ☕';

  @override
  String get focusShortBreakBody => 'انتهى وقت التركيز! خذ استراحة 5 دقائق.';

  @override
  String get projTplCatAll => 'الكل';

  @override
  String get projTplCatFaith => 'إيماني وعلمي';

  @override
  String get projTplCatTech => 'تقني ومهني';

  @override
  String get projTplCatLife => 'حياة وعافية';

  @override
  String get projTplSheetTitle => 'قوالب مشاريع ملهمة';

  @override
  String get projTplSheetSubtitle =>
      'اختر قالباً، عاين محطاته، أو أنشئه فارغاً أو معدّلاً';

  @override
  String get projTplSearchHint => 'ابحث عن مشروع: قرآن، تطبيق، لغة، مالية...';

  @override
  String get projTplEmpty => 'لا توجد قوالب مشاريع مطابقة';

  @override
  String projTplGroupsBadge(int count) {
    return '$count مجموعات';
  }

  @override
  String projTplTasksBadge(int count) {
    return '$count مهام';
  }

  @override
  String get projTplNameLabel => 'اسم المشروع';

  @override
  String get projTplNameHint => 'اكتب اسم المشروع...';

  @override
  String get projTplIncludeGroups => 'تضمين المجموعات والمهام الجاهزة';

  @override
  String get projTplPickBelow => 'اختر المهام التي تناسبك من الأسفل';

  @override
  String get projTplEmptyNotice => 'سيُنشأ المشروع فارغاً بالاسم والأيقونة فقط';

  @override
  String get projTplDeselectAll => 'إلغاء الكل';

  @override
  String get projTplSelectAll => 'تحديد الكل';

  @override
  String projTplCreateSelected(int count) {
    return 'إنشاء المشروع بالمحدد ($count)';
  }

  @override
  String get projTplCreateEmpty => 'إنشاء مشروع فارغ';

  @override
  String get pt1Title => 'ختمة وتدبر القرآن';

  @override
  String get pt1Desc => 'محطات إنجاز لحفظ ومراجعة وتدبر أجزاء من القرآن الكريم';

  @override
  String get pt1G1 => 'الحفظ والمراجعة';

  @override
  String get pt1G1T1 => 'حفظ أول 5 أجزاء بإتقان';

  @override
  String get pt1G1T2 => 'مراجعة وتثبيت المحفوظ يومياً';

  @override
  String get pt1G1T3 => 'تسميع ربع حزب يومياً';

  @override
  String get pt1G2 => 'التفسير والتدبر';

  @override
  String get pt1G2T1 => 'قراءة تفسير السور المقررة';

  @override
  String get pt1G2T2 => 'تدوين فوائد وتأملات أسبوعية';

  @override
  String get pt1G3 => 'الورد اليومي';

  @override
  String get pt1G3T1 => 'تلاوة جزء يومياً بترتيل';

  @override
  String get pt1G3T2 => 'الاستماع لقارئ متقن لتصحيح التلاوة';

  @override
  String get pt2Title => 'بناء وتطوير تطبيق';

  @override
  String get pt2Desc => 'مراحل بناء التطبيق من التخطيط والتصميم حتى الإطلاق';

  @override
  String get pt2G1 => 'التخطيط والهيكلة';

  @override
  String get pt2G1T1 => 'تحديد المتطلبات وهيكل البيانات';

  @override
  String get pt2G1T2 => 'تقسيم المهام إلى إصدارات مرحلية';

  @override
  String get pt2G2 => 'التصميم وتجربة المستخدم';

  @override
  String get pt2G2T1 => 'تصميم هوية التطبيق والأيقونة';

  @override
  String get pt2G2T2 => 'رسم مسارات الشاشات الأساسية';

  @override
  String get pt2G3 => 'التطوير والاختبار';

  @override
  String get pt2G3T1 => 'بناء شاشات واجهة المستخدم';

  @override
  String get pt2G3T2 => 'ربط المنطق البرمجي وقاعدة البيانات';

  @override
  String get pt2G3T3 => 'كتابة الاختبارات ومعالجة الأخطاء';

  @override
  String get pt2G4 => 'الإطلاق والتسويق';

  @override
  String get pt2G4T1 => 'تجهيز لقطات الشاشة ووصف المتجر';

  @override
  String get pt2G4T2 => 'نشر النسخة الأولى وجمع الملاحظات';

  @override
  String get pt3Title => 'مشروع القراءة والثقافة';

  @override
  String get pt3Desc => 'خطة عملية لقراءة كتب نافعة وتلخيصها وتطبيق فوائدها';

  @override
  String get pt3G1 => 'قائمة الكتب';

  @override
  String get pt3G1T1 => 'اختيار 3 كتب في السيرة والفكر والإدارة';

  @override
  String get pt3G1T2 => 'تحديد ورد قراءة 15 صفحة يومياً';

  @override
  String get pt3G2 => 'القراءة والتلخيص';

  @override
  String get pt3G2T1 => 'تلخيص أهم 10 أفكار من كل كتاب';

  @override
  String get pt3G2T2 => 'حفظ الاقتباسات المميزة في التأملات';

  @override
  String get pt3G3 => 'التطبيق العملي';

  @override
  String get pt3G3T1 => 'تطبيق عادة واحدة مستفادة كل أسبوع';

  @override
  String get pt4Title => 'إتقان لغة جديدة';

  @override
  String get pt4Desc => 'مسار متوازن للمفردات والاستماع والقواعد والمحادثة';

  @override
  String get pt4G1 => 'المفردات والاستماع';

  @override
  String get pt4G1T1 => 'حفظ 15 كلمة جديدة يومياً مع السياق';

  @override
  String get pt4G1T2 => 'الاستماع لبودكاست تعليمي 20 دقيقة';

  @override
  String get pt4G2 => 'القواعد والممارسة';

  @override
  String get pt4G2T1 => 'إتمام درس قواعد وتطبيق أمثلته';

  @override
  String get pt4G2T2 => 'كتابة فقرة قصيرة يومياً باللغة';

  @override
  String get pt4G3 => 'المحادثة والقراءة';

  @override
  String get pt4G3T1 => 'قراءة مقال مبسط أسبوعياً';

  @override
  String get pt4G3T2 => 'ممارسة التحدث بصوت مرتفع 10 دقائق';

  @override
  String get pt5Title => 'إطلاق متجر أو مشروع تجاري';

  @override
  String get pt5Desc => 'خطوات تأسيس مشروع تجاري من دراسة السوق حتى أول مبيعات';

  @override
  String get pt5G1 => 'دراسة السوق والمنتج';

  @override
  String get pt5G1T1 => 'تحديد الفئة المستهدفة والمشكلة';

  @override
  String get pt5G1T2 => 'اختيار الموردين وتسعير المنتجات';

  @override
  String get pt5G2 => 'الهوية والتجهيز';

  @override
  String get pt5G2T1 => 'تصميم الشعار وتجهيز المتجر الإلكتروني';

  @override
  String get pt5G2T2 => 'إعداد طرق الدفع والشحن';

  @override
  String get pt5G3 => 'التسويق والمبيعات';

  @override
  String get pt5G3T1 => 'خطة المحتوى والإطلاق الأول';

  @override
  String get pt5G3T2 => 'متابعة أول 10 عملاء وتحسين التجربة';

  @override
  String get pt6Title => 'الاستعداد لموسم طاعة / رمضان';

  @override
  String get pt6Desc => 'خطة شاملة لتهيئة القلب والقرآن والقيام والصدقات';

  @override
  String get pt6G1 => 'تهيئة القلب والورد';

  @override
  String get pt6G1T1 => 'تحديد عدد الختمات المستهدفة';

  @override
  String get pt6G1T2 => 'ترتيب أذكار الصباح والمساء والسنن';

  @override
  String get pt6G2 => 'الصيام والقيام';

  @override
  String get pt6G2T1 => 'صيام الإثنين والخميس للتهيئة';

  @override
  String get pt6G2T2 => 'تخصيص ورد ثابت لقيام الليل';

  @override
  String get pt6G3 => 'الصدقة والأسرة';

  @override
  String get pt6G3T1 => 'تخصيص ميزانية الصدقات وإفطار الصائمين';

  @override
  String get pt6G3T2 => 'جلسة أسرية أسبوعية للتدبر';

  @override
  String get pt7Title => 'رحلة اللياقة وبناء الجسم';

  @override
  String get pt7Desc => 'برنامج متكامل للتمارين والتغذية والنوم الصحي';

  @override
  String get pt7G1 => 'خطة التمارين';

  @override
  String get pt7G1T1 => 'أداء 4 حصص تمرين أسبوعياً';

  @override
  String get pt7G1T2 => 'تحقيق 8000 خطوة يومياً';

  @override
  String get pt7G2 => 'التغذية والماء';

  @override
  String get pt7G2T1 => 'شرب 8 أكواب ماء يومياً';

  @override
  String get pt7G2T2 => 'تجهيز وجبات متوازنة وتقليل السكر';

  @override
  String get pt7G3 => 'النوم والاستشفاء';

  @override
  String get pt7G3T1 => 'النوم 7 ساعات مبكراً يومياً';

  @override
  String get pt7G3T2 => 'تمارين إطالة 10 دقائق بعد التمرين';

  @override
  String get pt8Title => 'التفوق الدراسي واجتياز اختبار';

  @override
  String get pt8Desc => 'تنظيم المصادر وجدول المذاكرة وحل النماذج بتركيز';

  @override
  String get pt8G1 => 'تجميع المصادر';

  @override
  String get pt8G1T1 => 'حصر المنهج والملخصات المعتمدة';

  @override
  String get pt8G1T2 => 'تحديد نقاط القوة والضعف في المواد';

  @override
  String get pt8G2 => 'جدول المذاكرة';

  @override
  String get pt8G2T1 => 'جلسات تركيز 45 دقيقة يومياً';

  @override
  String get pt8G2T2 => 'تلخيص كل فصل بخريطة ذهنية';

  @override
  String get pt8G3 => 'المراجعة والنماذج';

  @override
  String get pt8G3T1 => 'حل 3 نماذج اختبارات سابقة';

  @override
  String get pt8G3T2 => 'مراجعة الأخطاء الشائعة قبل الاختبار';

  @override
  String get pt9Title => 'تنظيم الشؤون المالية والادخار';

  @override
  String get pt9Desc => 'ضبط الميزانية وسداد الالتزامات وبناء صندوق الطوارئ';

  @override
  String get pt9G1 => 'حصر الالتزامات';

  @override
  String get pt9G1T1 => 'تسجيل الدخل والمصروفات الثابتة';

  @override
  String get pt9G1T2 => 'إلغاء الاشتراكات غير الضرورية';

  @override
  String get pt9G2 => 'الميزانية والادخار';

  @override
  String get pt9G2T1 => 'تخصيص نسبة ادخار شهرية ثابتة';

  @override
  String get pt9G2T2 => 'بناء صندوق طوارئ يكفي 3 أشهر';

  @override
  String get pt9G3 => 'الصدقة وتنمية الدخل';

  @override
  String get pt9G3T1 => 'تخصيص صدقة شهرية منتظمة';

  @override
  String get pt9G3T2 => 'تطوير مصدر دخل إضافي أو مهارة';

  @override
  String get pt10Title => 'ترتيب وتجديد المنزل';

  @override
  String get pt10Desc => 'خطة عملية للفرز والتخلص من الزوائد وتنظيم الغرف';

  @override
  String get pt10G1 => 'الفرز والتخفيف';

  @override
  String get pt10G1T1 => 'فرز الملابس والتبرع بما لا يُستخدم';

  @override
  String get pt10G1T2 => 'التخلص من الأوراق والأدوات التالفة';

  @override
  String get pt10G2 => 'التنظيم والتخزين';

  @override
  String get pt10G2T1 => 'ترتيب المكتب ومكان العمل والدراسة';

  @override
  String get pt10G2T2 => 'تنظيم الخزائن والمطبخ بصناديق واضحة';

  @override
  String get pt10G3 => 'الصيانة والتحسين';

  @override
  String get pt10G3T1 => 'إصلاح الأعطال البسيطة في المنزل';

  @override
  String get pt10G3T2 => 'إضافة لمسة جمالية وإضاءة مريحة';

  @override
  String get at001 => 'أذكار الصباح';

  @override
  String get at002 => 'حصن المسلم بعد صلاة الفجر حتى الشروق';

  @override
  String get at003 => 'أذكار المساء';

  @override
  String get at004 => 'حصن المسلم بعد صلاة العصر حتى المغرب';

  @override
  String get at005 => 'أذكار النوم وسورة الملك';

  @override
  String get at006 => 'الوضوء وقراءة سورة الملك وأذكار النوم';

  @override
  String get at007 => 'صلاة الضحى';

  @override
  String get at008 => 'صلاة الأوابين من ارتفاع الشمس حتى قبل الظهر';

  @override
  String get at009 => 'ركعة';

  @override
  String get at010 => 'السنن الرواتب (12 ركعة)';

  @override
  String get at011 => 'بناء بيت في الجنة بالمحافظة على السنن القبلية والبعدية';

  @override
  String get at012 => 'صلاة الوتر';

  @override
  String get at013 => 'ختام صلاة الليل ولو بركعة واحدة';

  @override
  String get at015 => 'سورة الكهف';

  @override
  String get at016 => 'نور ما بين الجمعتين';

  @override
  String get at017 => 'سورة';

  @override
  String get at018 => 'ورد القرآن (تلاوة)';

  @override
  String get at019 => 'قراءة جزء أو صفحات ثابتة بتدبر يومياً';

  @override
  String get at020 => 'صفحة';

  @override
  String get at021 => 'حفظ وجه جديد من القرآن';

  @override
  String get at022 => 'حفظ صفحة جديدة وتثبيتها بعد الفجر';

  @override
  String get at023 => 'مراجعة المحفوظ من القرآن';

  @override
  String get at024 => 'تثبيت الحفظ السابق لتجنب التفلت';

  @override
  String get at025 => 'صلاة قيام الليل';

  @override
  String get at026 => 'شرف المؤمن ومناجاة في جوف الليل';

  @override
  String get at027 => 'الاستغفار 100 مرة';

  @override
  String get at028 => 'تفريج الهموم وتجديد التوبة يومياً';

  @override
  String get at029 => 'مرة';

  @override
  String get at030 => 'الصلاة على النبي ﷺ';

  @override
  String get at031 => 'الإكثار من الصلاة على الحبيب المصطفى';

  @override
  String get at032 => 'صيام الإثنين والخميس';

  @override
  String get at033 => 'إحياء سنة الصيام الأسبوعية';

  @override
  String get at034 => 'صيام الأيام البيض';

  @override
  String get at035 => 'صيام 13 و14 و15 من كل شهر هجري';

  @override
  String get at036 => 'أيام';

  @override
  String get at037 => 'جلسة عمل عميق (Deep Work)';

  @override
  String get at038 => '45 دقيقة تركيز خالص بدون أي مشتتات على أهم هدف';

  @override
  String get at039 => 'دقيقة';

  @override
  String get at040 => 'تخطيط مهام الغد مساءً';

  @override
  String get at041 => 'كتابة أهم 3 أولويات قبل النوم لتبدأ يومك بوضوح';

  @override
  String get at042 => 'قراءة كتاب نافع';

  @override
  String get at043 => 'قراءة 10 صفحات مركّزة مع تدوين فائدة واحدة';

  @override
  String get at044 => 'تعلم لغة جديدة';

  @override
  String get at045 => 'ممارسة الاستماع والمفردات 15 دقيقة يومياً';

  @override
  String get at046 => 'كتابة اليوميات والتأمل';

  @override
  String get at047 => 'تفريغ الأفكار وتوثيق النعم والدروس المستفادة';

  @override
  String get at048 => 'الاستماع لبودكاست أو درس علمي';

  @override
  String get at049 => 'استثمار وقت المواصلات أو المشي في محتوى مثمر';

  @override
  String get at050 => 'تعلم مهارة تقنية أو مهنية';

  @override
  String get at051 => 'تطبيق عملي لدرس واحد في مجال تخصصك';

  @override
  String get at052 => 'درس';

  @override
  String get at053 => 'مراجعة الإنجاز الأسبوعية';

  @override
  String get at054 => 'تقييم ما أُنجز هذا الأسبوع وتعديل الخطة القادمة';

  @override
  String get at056 => 'مراجعة الأهداف';

  @override
  String get at057 => 'التخطيط لليوم التالي';

  @override
  String get at058 => 'مشاهدة فيديو تعليمي';

  @override
  String get at059 => 'فيديو';

  @override
  String get at060 => 'حل ألغاز ذهنية';

  @override
  String get at061 => 'جلسة تفكير إبداعي';

  @override
  String get at062 => '8000 خطوة يومياً';

  @override
  String get at063 => 'نزهة مشي يومية لتنشيط الدورة الدموية وصفاء الذهن';

  @override
  String get at064 => 'خطوة';

  @override
  String get at065 => 'الذهاب للصالة الرياضية';

  @override
  String get at066 => 'تمرين مقاومة ولياقة لبناء القوة البدنية';

  @override
  String get at067 => 'المشي 30 دقيقة';

  @override
  String get at068 => 'مشي منتظم في الهواء الطلق';

  @override
  String get at069 => 'تمارين الإطالة والمرونة';

  @override
  String get at070 => 'فك تيبس الظهر والرقبة بعد الجلوس الطويل';

  @override
  String get at071 => 'الجري 15 دقيقة';

  @override
  String get at072 => 'رفع اللياقة القلبية والتنفسية';

  @override
  String get at073 => 'تمارين منزلية بوزن الجسم';

  @override
  String get at074 => 'ضغط وعقلة وتمارين وسط في المنزل';

  @override
  String get at076 => 'ركوب الدراجة';

  @override
  String get at077 => 'السباحة';

  @override
  String get at078 => 'تمارين استرخاء';

  @override
  String get at079 => 'تمارين التنفس';

  @override
  String get at080 => 'صعود السلم';

  @override
  String get at081 => 'طابق';

  @override
  String get at082 => 'شرب 8 أكواب ماء';

  @override
  String get at083 => 'كوب';

  @override
  String get at084 => 'تناول حصة خضروات';

  @override
  String get at085 => 'حصة';

  @override
  String get at086 => 'تناول حصة فواكه';

  @override
  String get at087 => 'تجنب السكر المضاف';

  @override
  String get at088 => 'تجنب الوجبات السريعة';

  @override
  String get at090 => 'تناول وجبة إفطار صحية';

  @override
  String get at091 => 'صيام متقطع (16 ساعة)';

  @override
  String get at092 => 'ساعة';

  @override
  String get at093 => 'شرب شاي أخضر';

  @override
  String get at094 => 'تناول مكسرات نيئة';

  @override
  String get at095 => 'حفنة';

  @override
  String get at096 => 'الطبخ في المنزل';

  @override
  String get at097 => 'الاطمئنان على الوالدين';

  @override
  String get at098 => 'التواصل مع صديق';

  @override
  String get at099 => 'صلة الرحم';

  @override
  String get at100 => 'وقت جودة مع العائلة';

  @override
  String get at101 => 'مساعدة شخص';

  @override
  String get at103 => 'لعب مع الأطفال';

  @override
  String get at104 => 'هدية بسيطة';

  @override
  String get at105 => 'الكلمة الطيبة';

  @override
  String get at106 => 'الاستماع بإنصات';

  @override
  String get at107 => 'زيارة مريض';

  @override
  String get at108 => 'النوم 7 ساعات';

  @override
  String get at109 => 'تنظيف الأسنان';

  @override
  String get at110 => 'العناية بالبشرة';

  @override
  String get at111 => 'الاستحمام';

  @override
  String get at112 => 'راحة للعين من الشاشات';

  @override
  String get at114 => 'الجلوس بوضعية صحيحة';

  @override
  String get at115 => 'فحص طبي دوري';

  @override
  String get at116 => 'استخدام خيط الأسنان';

  @override
  String get at117 => 'غسل اليدين جيدًا';

  @override
  String get at118 => 'التعرض للشمس';

  @override
  String get at119 => 'يوم بدون تدخين';

  @override
  String get at120 => 'تقليل الكافيين';

  @override
  String get at121 => 'عدم تصفح الهاتف قبل النوم';

  @override
  String get at122 => 'الامتناع عن الغيبة';

  @override
  String get at123 => 'لا للسهر';

  @override
  String get at125 => 'تقييد وسائل التواصل';

  @override
  String get at126 => 'تجنب الغضب';

  @override
  String get at127 => 'عدم قضم الأظافر';

  @override
  String get at128 => 'لا للشراء الاندفاعي';

  @override
  String get at129 => 'تجنب الشكوى';

  @override
  String get at130 => 'ترتيب السرير';

  @override
  String get at131 => 'غسيل الأطباق';

  @override
  String get at132 => 'تنظيف الغرفة 10 دقائق';

  @override
  String get at133 => 'إخراج القمامة';

  @override
  String get at134 => 'سقي النباتات';

  @override
  String get at136 => 'تهوية المنزل';

  @override
  String get at137 => 'تجهيز الملابس لغد';

  @override
  String get at138 => 'تنظيم المكتب';

  @override
  String get at139 => 'دفع الفواتير';

  @override
  String get at140 => 'شراء حاجيات المنزل';

  @override
  String get at141 => 'الاستيقاظ مبكرًا';

  @override
  String get at142 => 'الامتنان لثلاثة أشياء';

  @override
  String get at143 => 'ترشيد الاستهلاك';

  @override
  String get at144 => 'التعلم من خطأ';

  @override
  String get at145 => 'تخصيص وقت هواية';

  @override
  String get at147 => 'الابتعاد عن الأخبار السلبية';

  @override
  String get at148 => 'متابعة المصروفات';

  @override
  String get at149 => 'التنزه في الطبيعة';

  @override
  String get at150 => 'التبرع بشيء لا تحتاجه';

  @override
  String get at151 => 'الابتسامة';

  @override
  String get at152 => 'صدقة يومية يسيرة';

  @override
  String get at153 => 'ولو بشق تمرة أو تحويل يسير لصدقة جارية';

  @override
  String get at154 => 'تتبع المصروفات اليومية';

  @override
  String get at155 => 'تسجيل كل مصروف لرفع الوعي المالي';

  @override
  String get at156 => 'يوم بلا إنفاق كمالي';

  @override
  String get at157 => 'الاكتفاء بالضروريات فقط وتجنب المشتريات العشوائية';

  @override
  String get at158 => 'ادخار أسبوعي منظم';

  @override
  String get at159 => 'تخصيص مبلغ ثابت للطوارئ أو الاستثمار';

  @override
  String get at160 => 'مراجعة الميزانية الشهرية';

  @override
  String get at161 => 'تقييم الدخل والمصروفات والالتزامات والصدقات';

  @override
  String get at162 => 'تعلم مهارة مالية أو استثمارية';

  @override
  String get at163 => 'قراءة مقال أو درس حول الإدارة المالية الحلال';

  @override
  String get at165 => 'صباح بلا تصفح عشوائي';

  @override
  String get at166 => 'عدم فتح مواقع التواصل أول 45 دقيقة بعد الاستيقاظ';

  @override
  String get at167 => 'ترك الشاشات قبل النوم';

  @override
  String get at168 => 'إبعاد الهاتف قبل النوم بـ 30 دقيقة لنوم أعمق';

  @override
  String get at169 => 'قيلولة السُّنّة';

  @override
  String get at170 => 'راحة خفيفة 20 دقيقة لتجديد النشاط بعد الظهر';

  @override
  String get at171 => 'نوم مبكر منتظم';

  @override
  String get at172 => 'الاستعداد للنوم قبل الساعة 11 مساءً للاستيقاظ للفجر';

  @override
  String get at173 => 'تنظيف الإشعارات والتطبيقات';

  @override
  String get at174 => 'إلغاء الإشعارات المشتتة ومتابعة الحسابات المفيدة فقط';

  @override
  String get at175 => 'خلوة أسبوعية بلا إنترنت';

  @override
  String get at176 => 'ساعتان للطبيعة أو العائلة أو القراءة الورقية';

  @override
  String get durPrayerNow => 'دخل وقت الصلاة';

  @override
  String get durLessThanMin => 'أقل من دقيقة متبقية';

  @override
  String durRemainingShort(String time) {
    return '$time متبقية';
  }

  @override
  String durBetweenPrayers(String current, String next, String duration) {
    return 'بين أذان $current و$next: $duration';
  }

  @override
  String get aiChatNewTitle => 'محادثة جديدة';

  @override
  String get aiChatPreviousTitle => 'محادثة سابقة';

  @override
  String get aiNeedLocalModelFirst =>
      'يرجى تنزيل واختيار نموذج محلي من الإعدادات أولاً لبدء المحادثة.';

  @override
  String get aiNeedGroqKeyFirst =>
      'يرجى إكمال إعداد مفتاح Groq API أولاً لتتمكن من بدء المحادثة.';

  @override
  String get aiGenerationStopped => 'تم إيقاف التوليد.';

  @override
  String get aiEmptyReplyFallback =>
      'لم يصل رد من المساعد. حاول صياغة طلبك مرة أخرى.';

  @override
  String get aiPreparedActionPrompt => 'جهّزت لك الإجراء التالي للموافقة:';

  @override
  String aiToolAmbiguousActivity(String title) {
    return 'يوجد أكثر من نشاط يطابق \"$title\". حدد الاسم الكامل بدقة.';
  }

  @override
  String aiToolActivityNotFound(String title) {
    return 'لم يُعثر على نشاط باسم \"$title\".';
  }

  @override
  String get aiSecureStorageError =>
      'تعذّر الوصول إلى التخزين المشفر لحفظ مفتاح API بأمان. لم يُحفظ المفتاح كنص صريح.';

  @override
  String get timeAmShort => 'ص';

  @override
  String get timePmShort => 'م';

  @override
  String get projShareMenuLabel => 'مشاركة المشروع';

  @override
  String get projImportTooltip => 'استيراد مشروع مشارَك';

  @override
  String get projShareSheetTitle => 'مشاركة المشروع';

  @override
  String projShareSheetSubtitle(String name) {
    return 'شارك خطة «$name» مع الآخرين ليُثبّتوها على أجهزتهم';
  }

  @override
  String projSharePrivacyNotice(int tasks, int groups) {
    return 'تُشارَك $tasks مهام في $groups مجموعات — بدون سجل إنجازاتك أو تنبيهاتك الشخصية.';
  }

  @override
  String get projShareAuthorLabel => 'اسم المُرسِل (اختياري)';

  @override
  String get projShareAuthorHint => 'اتركه فارغاً للمشاركة كمجهول';

  @override
  String get projShareNoteLabel => 'ملاحظة أو رسالة تحفيزية (اختياري)';

  @override
  String get projShareNoteHint => 'مثلاً: خطة متدرجة لحفظ جزء عمّ في شهر';

  @override
  String get projShareGroupsSection => 'المجموعات المشمولة';

  @override
  String get projShareGeneralTasks => 'المهام العامة (بدون مجموعة)';

  @override
  String get projShareAsFile => 'مشاركة كملف (.ribat)';

  @override
  String get projShareCopyCode => 'نسخ كود المشاركة';

  @override
  String get projShareCodeCopied => 'تم نسخ كود المشاركة إلى الحافظة';

  @override
  String get projShareQrTitle => 'رمز QR للمشاركة المباشرة';

  @override
  String get projShareQrTooLarge =>
      'المشروع كبير جداً لرمز QR — استخدم ملف (.ribat) أو كود المشاركة.';

  @override
  String get projShareNothingSelected =>
      'اختر مجموعة أو مهاماً واحدة على الأقل للمشاركة';

  @override
  String get projShareFileError => 'تعذّر إنشاء ملف المشاركة، حاول مجدداً';

  @override
  String get projImportSheetTitle => 'استيراد مشروع';

  @override
  String get projImportSheetSubtitle =>
      'اختر ملف .ribat أو الصق كود المشاركة (RIBAT-1:...)';

  @override
  String get projImportPickFile => 'اختيار ملف (.ribat)';

  @override
  String get projImportPasteCodeLabel => 'أو الصق كود المشاركة هنا';

  @override
  String get projImportPasteHint => 'RIBAT-1:...';

  @override
  String get projImportPreviewBtn => 'معاينة المشروع';

  @override
  String get projImportFromClipboard => 'لصق من الحافظة';

  @override
  String projImportByAuthor(String author) {
    return 'من إعداد: $author';
  }

  @override
  String get projImportNameLabel => 'اسم المشروع بعد التثبيت';

  @override
  String get projImportConflictTitle => 'يوجد مشروع بهذا الاسم بالفعل';

  @override
  String get projImportConflictCopy => 'إنشاء نسخة جديدة';

  @override
  String get projImportConflictMerge => 'دمج المهام الجديدة فقط';

  @override
  String projImportSelectTasksTitle(int selected, int total) {
    return 'المهام المراد تثبيتها ($selected/$total)';
  }

  @override
  String get projImportOnceDateHint =>
      'مهام «مرة واحدة» ستُضبط على تاريخ اليوم تلقائياً.';

  @override
  String projImportInstallBtn(int count) {
    return 'تثبيت المشروع ($count)';
  }

  @override
  String get projImportBackBtn => 'رجوع';

  @override
  String projImportSuccess(String name, int count) {
    return 'تم تثبيت «$name» ($count مهام)';
  }

  @override
  String projImportMergeSuccess(int count, String name) {
    return 'تم دمج $count مهام جديدة في «$name»';
  }

  @override
  String get projImportUndone => 'تم التراجع عن استيراد المشروع';

  @override
  String get projImportErrEmpty =>
      'المدخل فارغ — اختر ملفاً أو الصق كود مشاركة.';

  @override
  String get projImportErrTooLarge =>
      'حجم الملف أو الكود أكبر من الحد المسموح به (512 كيلوبايت).';

  @override
  String get projImportErrInvalid => 'الملف أو الكود غير صالح أو تالف.';

  @override
  String get projImportErrVersion =>
      'إصدار ملف المشاركة غير مدعوم في هذه النسخة من التطبيق.';

  @override
  String get projImportErrChecksum =>
      'فشل التحقق من سلامة الملف — يبدو أنه عُدّل أو بُتر.';

  @override
  String get projImportErrTooMany =>
      'يحتوي المشروع على عدد مجموعات أو مهام يتجاوز الحد الآمن.';

  @override
  String get projImportNoTasksSelected => 'اختر مهمة واحدة على الأقل للتثبيت';

  @override
  String get projShareCopyMessage => 'نسخ رسالة المشاركة (تيليجرام / واتساب)';

  @override
  String get projShareMessageCopied => 'تم نسخ رسالة المشاركة المنسّقة';

  @override
  String get projShareCopyRawCode => 'نسخ الكود الخام فقط';

  @override
  String get projShareQrShareImage => 'مشاركة بطاقة QR كصورة';

  @override
  String get projShareQrImageError => 'تعذّر حفظ صورة بطاقة QR، حاول مجدداً';

  @override
  String get projShareQrCompactToggle => 'QR مضغوط (بدون ملاحظة)';

  @override
  String get projShareMessagePreviewTitle => 'معاينة الرسالة';

  @override
  String projShareMsgHeader(String name) {
    return 'مشروع «$name» في تطبيق الرباط';
  }

  @override
  String projShareMsgStats(int tasks, int groups) {
    return '$tasks مهام • $groups مجموعات';
  }

  @override
  String get projShareMsgCta =>
      'انسخ الرسالة والصقها داخل «استيراد مشروع» في الرباط:';

  @override
  String get projImportPasteMessageHint =>
      'الصق رسالة المشاركة من تيليجرام/واتساب أو كود RIBAT-1:...';

  @override
  String get projCloudSectionTitle => 'كود سحابي قصير (QR أنظف)';

  @override
  String get projCloudCreateBtn => 'إنشاء كود قصير (RBT-...)';

  @override
  String get projCloudUpdateBtn => 'نشر تحديث للخطة';

  @override
  String projCloudPublishedSnack(String code) {
    return 'تم نشر الكود السحابي: $code';
  }

  @override
  String projCloudUpdatedSnack(int version) {
    return 'تم تحديث الخطة السحابية (الإصدار $version)';
  }

  @override
  String projCloudInstallCount(int count) {
    return '$count تثبيت';
  }

  @override
  String projCloudVersionBadge(int version) {
    return 'إصدار $version';
  }

  @override
  String get projCloudShortCodeHint =>
      'شارك هذا الكود فقط — وسيظهر رمز QR صغير وبسيط تماماً مثل تيليجرام.';

  @override
  String get projCloudUnavailable =>
      'النشر السحابي غير متاح على هذا الجهاز — يمكنك استخدام المشاركة الأوفلاين (الملف أو الكود أو QR).';

  @override
  String get projCloudSignInRequired =>
      'سجّل الدخول بحساب Google من الإعدادات أولاً لإنشاء كود سحابي قصير.';

  @override
  String get projCloudErrInvalidCode =>
      'صيغة الكود القصير غير صحيحة (مثال: RBT-7X2K9M).';

  @override
  String get projCloudErrNotFound => 'لم يُعثر على مشروع بهذا الكود القصير.';

  @override
  String get projCloudErrPermission =>
      'ليس لديك صلاحية لتعديل هذا المشروع السحابي.';

  @override
  String get projCloudErrNetwork =>
      'تعذّر الاتصال بالسحابة حالياً، تحقّق من الإنترنت وحاول مجدداً.';

  @override
  String get projCloudFetching => 'جاري جلب المشروع من السحابة...';

  @override
  String get projCommunityBtn => 'مكتبة المجتمع';

  @override
  String get projCommunityTitle => 'مكتبة قوالب المجتمع';

  @override
  String get projCommunitySubtitle =>
      'خطط ومشاريع شاركها مستخدمو الرباط — معاينة وتثبيت بضغطة واحدة';

  @override
  String get projCommunitySearchHint => 'ابحث في قوالب المجتمع...';

  @override
  String get projCommunityEmpty =>
      'لا توجد قوالب منشورة في هذا التصنيف حالياً.';

  @override
  String get projCommunityOfflineTitle =>
      'مكتبة المجتمع تحتاج اتصالاً بالسحابة';

  @override
  String get projCommunityOfflineDesc =>
      'يمكنك دائماً استيراد أي مشروع أوفلاين باستخدام ملف .ribat أو كود المشاركة.';

  @override
  String get projCommunityImportOfflineBtn => 'استيراد ملف أو كود';

  @override
  String get projCommunityLoadMore => 'تحميل المزيد';

  @override
  String get projCommunityInstallBtn => 'معاينة وتثبيت';

  @override
  String get projCommunityReportTooltip => 'إبلاغ عن محتوى غير لائق';

  @override
  String get projCommunityReportSent =>
      'تم إرسال البلاغ للمراجعة، جزاك الله خيراً';

  @override
  String get projCommunityReportReasonSpam => 'محتوى مزعج أو إعلاني';

  @override
  String get projCommunityReportReasonInappropriate => 'محتوى غير لائق';

  @override
  String get projCommunityPublishToggle => 'نشر في مكتبة المجتمع';

  @override
  String get projCommunityPublishDesc =>
      'يسمح للآخرين باكتشاف خطتك وتثبيتها من قسم قوالب المجتمع';

  @override
  String get projCommunityPublishedSnack => 'تم نشر المشروع في مكتبة المجتمع';

  @override
  String get projCommunityUnpublishedSnack =>
      'تم إخفاء المشروع من مكتبة المجتمع';

  @override
  String get settingsHomeProjectsTitle => 'مهام المشاريع في الرئيسية';

  @override
  String get settingsHomeProjectsSubtitle =>
      'تحكم في إظهار أو إخفاء مهام المشاريع من الشاشة الرئيسية';

  @override
  String get settingsHomeProjectsStatusHidden => 'مخفية';

  @override
  String get settingsHomeProjectsStatusShown => 'ظاهرة';

  @override
  String settingsHomeProjectsStatusCustom(int shown, int total) {
    return '$shown من $total';
  }

  @override
  String get settingsHomeProjectsMasterTitle =>
      'إظهار مهام المشاريع في الرئيسية';

  @override
  String get settingsHomeProjectsMasterDesc =>
      'الوضع الافتراضي هو الإخفاء لتبقى مهام المشاريع داخل تبويب المشاريع فقط. المهام العامة، الإشعارات، والإحصائيات لا تتأثر.';

  @override
  String get settingsHomeProjectsPerProjectHeader => 'تخصيص لكل مشروع';

  @override
  String get settingsHomeProjectsEmpty =>
      'لا توجد مشاريع حالياً. يمكنك تخصيص كل مشروع فور إنشائه.';

  @override
  String get settingsHomeProjectsResetBtn => 'إعادة ضبط الاستثناءات';

  @override
  String get settingsHomeProjectsResetSnack =>
      'تمت إعادة ضبط استثناءات المشاريع';

  @override
  String get projectShowOnHomeLabel => 'إظهار في الرئيسية';

  @override
  String get projectHideFromHomeLabel => 'إخفاء من الرئيسية';

  @override
  String projectShownOnHomeSnack(String name) {
    return 'سيظهر المشروع «$name» في الشاشة الرئيسية';
  }

  @override
  String projectHiddenFromHomeSnack(String name) {
    return 'تم إخفاء المشروع «$name» من الشاشة الرئيسية';
  }

  @override
  String get brainDumpAiRequiredMsg =>
      'الفرز الذكي يعمل بالذكاء الاصطناعي فقط. أعدّ نموذجاً سحابياً أو محلياً أولاً.';

  @override
  String get brainDumpAiSetupAction => 'إعداد الذكاء';

  @override
  String get brainDumpAiFailedMsg =>
      'تعذّر إتمام الفرز الذكي عبر الذكاء الاصطناعي، تحقق من الاتصال أو الإعدادات.';

  @override
  String get brainDumpAiEmptyMsg =>
      'لم يُرجع الذكاء الاصطناعي اقتراحات واضحة. حاول صياغة النص بشكل أوضح.';

  @override
  String get brainDumpTriagedByCloud => 'تم الفرز عبر السحابي (Groq)';

  @override
  String get brainDumpTriagedByLocal => 'تم الفرز عبر النموذج المحلي';

  @override
  String get aiStatusReady => 'جاهز للاستخدام';

  @override
  String get aiStatusNeedsSetup => 'يحتاج إعداداً';

  @override
  String get aiActiveEngineLabel => 'المحرك النشط حالياً';

  @override
  String get aiGlobalSettingsHeader => 'إعدادات عامة للمساعد';

  @override
  String get aiSmartTriageStatusTitle => 'الفرز الذكي (التفريغ الذهني)';

  @override
  String aiSmartTriageStatusReady(String engine) {
    return 'مربوط الآن بالمحرك: $engine';
  }

  @override
  String get aiSmartTriageStatusOff =>
      'غير جاهز — أكمل إعداد السحابي أو المحلي لتفعيل الفرز الذكي.';

  @override
  String aiToolCompleteActivity(String title) {
    return 'إنجاز «$title» لليوم';
  }

  @override
  String aiToolStartFocus(String title) {
    return 'بدء جلسة تركيز: $title';
  }

  @override
  String aiToolFocusDuration(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get aiToolAddReflection => 'حفظ تأمل جديد';

  @override
  String aiToolToggleProjectHome(String name) {
    return 'تحديث ظهور «$name» في الرئيسية';
  }

  @override
  String aiToolUpdateTheme(String mode) {
    return 'تغيير المظهر إلى: $mode';
  }

  @override
  String get aiToolAdjustBtn => 'تعديل';

  @override
  String aiToolExecuteAllBtn(int count) {
    return 'تنفيذ الكل ($count)';
  }

  @override
  String aiToolAdjustPrompt(String title) {
    return 'عدّل اقتراح «$title» بحيث يصبح: ';
  }

  @override
  String get aiQuickAddTaskChip => '+ مهمة';

  @override
  String get aiQuickNewProjectChip => 'خطة مشروع';

  @override
  String get aiQuickFocusChip => 'جلسة تركيز';

  @override
  String get aiQuickReflectChip => 'تأمل جديد';

  @override
  String get aiQuickAddTaskPrompt => 'أضف لي مهمة جديدة مناسبة لوقتي اليوم';

  @override
  String get aiQuickNewProjectPrompt =>
      'اقترح لي خطة مشروع متكاملة بمهام واضحة';

  @override
  String get aiQuickFocusPrompt => 'ابدأ لي جلسة تركيز 25 دقيقة';

  @override
  String get aiQuickReflectPrompt => 'ساعدني أكتب تأملاً قصيراً عن يومي';

  @override
  String get aiToolBtnStartFocus => 'بدء الجلسة';

  @override
  String get aiToolBtnDelete => 'تأكيد الحذف';

  @override
  String get aiToolBtnComplete => 'إنجاز الآن';

  @override
  String get aiToolBtnSaveReflection => 'حفظ التأمل';

  @override
  String get aiToolBtnCreateProject => 'إنشاء المشروع';

  @override
  String get aiToolBtnApplyEdit => 'تطبيق التعديل';

  @override
  String get aiToolBtnApply => 'تطبيق';

  @override
  String get aiToolOpenBtn => 'فتح';

  @override
  String get aiStyleSectionTitle => 'أسلوب التواصل والذاكرة';

  @override
  String get aiToneLabel => 'نبرة المساعد';

  @override
  String get aiToneAuto => 'تلقائي';

  @override
  String get aiToneGentle => 'لين';

  @override
  String get aiToneBalanced => 'متوازن';

  @override
  String get aiToneFirm => 'حازم';

  @override
  String get aiVerbosityLabel => 'طول الردود';

  @override
  String get aiVerbosityConcise => 'مختصر';

  @override
  String get aiVerbosityNormal => 'متوازن';

  @override
  String get aiVerbosityDetailed => 'مفصّل';

  @override
  String get aiMemoryTitle => 'ملاحظات تعلّمها المساعد';

  @override
  String get aiMemoryEmpty =>
      'لا توجد ملاحظات أسلوبية محفوظة بعد. يمكنك إخباره أثناء المحادثة (مثلاً: كن حازماً معي).';

  @override
  String get aiMemoryResetBtn => 'مسح الذاكرة الأسلوبية';

  @override
  String get aiMemoryResetSnack => 'تم مسح الذاكرة الأسلوبية بنجاح';

  @override
  String get aiToolUpdateUserStyle => 'تحديث أسلوب التواصل';

  @override
  String get aiToolBtnSavePreference => 'حفظ التفضيل';

  @override
  String syncDriveMeta(String date, String size) {
    return 'آخر نسخة: $date • $size';
  }

  @override
  String get syncDriveNoBackupYet => 'لا توجد نسخة محفوظة على Drive بعد';

  @override
  String syncImportPreviewSubtitle(
      int activities, int projects, int reflections) {
    return '$activities نشاط • $reflections تأمل • $projects مشروع';
  }

  @override
  String get syncIcsRangeTitle => 'نطاق التصدير (.ics)';

  @override
  String get syncIcsRangeToday => 'اليوم فقط';

  @override
  String get syncIcsRangeWeek => '7 أيام (مع التكرار)';

  @override
  String get syncIcsRangeMonth => '30 يوماً (مع التكرار)';

  @override
  String get syncGcalAutoSwitchTitle => 'مزامنة تلقائية مع Google Calendar';

  @override
  String syncGcalLastSync(String date) {
    return 'آخر مزامنة: $date';
  }

  @override
  String get projectsImportSharedTitle => 'استيراد مشروع مشترك';

  @override
  String get projectsImportSharedSub =>
      'افتح ملف .ribat أو الصق كوداً أو امسح رمز QR';

  @override
  String get projectsStarterSectionTitle => 'ابدأ بقالب جاهز';

  @override
  String get projectsSeeAllTemplates => 'عرض الكل';

  @override
  String get projectsMenuTitle => 'خيارات المشاريع';

  @override
  String projectsBulkAssignCountSub(int count) {
    return '$count مهمة عامة غير مرتبطة بمشروع';
  }

  @override
  String get homeHeaderAiLabel => 'مساعد';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'ابدأ رحلتك';

  @override
  String get onboardingReplayTitle => 'إعادة مشاهدة مقدمة التطبيق';

  @override
  String get onboardingReplaySub => 'استعرض جولة الترحيب ومزايا الرباط من جديد';

  @override
  String get onboardingS1Title => 'أهلاً بك في الرباط';

  @override
  String get onboardingS1Body =>
      'اجعل الصلاة مركز يومك؛ قسّم مهامك بين الأذانين واستثمر وقتك بهدوء وإتقان.';

  @override
  String get onboardingS1Hadith =>
      '«وَانْتِظَارُ الصَّلَاةِ بَعْدَ الصَّلَاةِ فَذَلِكُمُ الرِّبَاطُ»';

  @override
  String get onboardingS2Title => 'تركيز عميق وتأملات هادئة';

  @override
  String get onboardingS2Body =>
      'جلسات تركيز مربوطة بمواقيت الصلاة، ومساحة دافئة لتدوين خواطرك وتأملاتك ومشاركتها بجمال.';

  @override
  String get onboardingS3Title => 'مشاريعك ومشاركتها بسهولة';

  @override
  String get onboardingS3Body =>
      'قسّم أهدافك الكبرى إلى مجموعات ومهام واضحة، وابدأ بقوالب جاهزة أو شارك مشروعك بملف .ribat أو رمز QR.';

  @override
  String get onboardingS3SharePill => 'ملف .ribat · QR';

  @override
  String get onboardingS4Title => 'خصوصيتك وتجربة على مقاسك';

  @override
  String get onboardingS4Body =>
      'أوفلاين بالكامل، بدون إعلانات أو تتبّع، مع دعم 6 لغات، الوضع الفاتح والداكن، وقفل محلي لحماية بياناتك.';

  @override
  String get onboardingPillOffline => 'أوفلاين بالكامل';

  @override
  String get onboardingPillNoAds => 'بدون إعلانات';

  @override
  String get onboardingPillPrivate => 'حماية وخصوصية';

  @override
  String get onboardingPillLanguages => '6 لغات';

  @override
  String get onboardingPillTheme => 'فاتح وداكن';

  @override
  String get onboardingS5Title => 'جاهز للانطلاق';

  @override
  String get onboardingS5Body =>
      'اختر موقعك تلقائياً أو يدوياً وفعّل تنبيهات الصلاة الآن لحساب أدق، أو اضبطها لاحقاً من الإعدادات.';

  @override
  String get onboardingEnableLocation => 'تحديد الموقع تلقائياً';

  @override
  String get onboardingEnableLocationDone => 'تم تحديد الموقع بنجاح';

  @override
  String get onboardingEnableLocationManual => 'اختيار المدينة يدوياً';

  @override
  String get onboardingEnableNotif => 'تفعيل تنبيهات الصلاة';

  @override
  String get onboardingEnableNotifDone => 'تم تفعيل التنبيهات';

  @override
  String get notifSummaryChannelName => 'ملخصات اليوم';

  @override
  String notifPrayerEntryTitle1(String prayer) {
    return 'حان وقت صلاة $prayer';
  }

  @override
  String notifPrayerEntryTitle2(String prayer) {
    return 'أرحنا بها — وقت $prayer';
  }

  @override
  String notifPrayerEntryTitle3(String prayer) {
    return 'وقتك الأهم الآن: $prayer';
  }

  @override
  String get notifPrayerEntryBody =>
      'دقائق هادئة تُرتّب يومك؛ اضغط للتأكيد بعد فراغك.';

  @override
  String notifPrayerCheckTitle1(String prayer) {
    return 'هل أدّيت صلاة $prayer؟';
  }

  @override
  String notifPrayerCheckTitle2(String prayer) {
    return 'تذكير لطيف بصلاة $prayer';
  }

  @override
  String get notifPrayerCheckBody =>
      'دقيقتان من السكينة تكفيان — يُلغى فوراً عند التأكيد.';

  @override
  String get notifActionPrayed => 'صليت ✓';

  @override
  String get notifActionSnooze15 => 'بعد 15 د';

  @override
  String get notifActionDone => 'تمت ✓';

  @override
  String get notifActionSnooze30 => 'تأجيل 30 د';

  @override
  String get notifActionBreak5 => 'استراحة 5 د';

  @override
  String get notifActionWriteNote => 'دوّن خاطرة';

  @override
  String get notifActionStartDay => 'ابدأ يومك';

  @override
  String get notifActionWriteReflection => 'دوّن تأملك';

  @override
  String get notifTaskBodyDefault => 'اضغط لإنجازها أو تأجيلها بهدوء.';

  @override
  String notifFocusEndedTitleMin(int minutes) {
    return 'انتهت جلستك · $minutes د';
  }

  @override
  String get notifMorningTitle => 'صباح السكينة — أول يومك';

  @override
  String notifMorningBody(int count, String nextPrayer) {
    return 'لديك $count مهام اليوم · القادم: $nextPrayer.';
  }

  @override
  String get notifEveningTitle => 'ختام يومك — لمحة هادئة';

  @override
  String notifEveningBody(int prayed, int tasks, int focusMin) {
    return 'الصلاة $prayed/5 · المهام $tasks · التركيز $focusMin د.';
  }

  @override
  String get notifSoundCalm => 'سكون';

  @override
  String get notifSoundChime => 'صفاء';

  @override
  String get notifSoundBreeze => 'نسيم';

  @override
  String get notifSoundResonant => 'وقار';

  @override
  String get notifSoundSystem => 'نغمة النظام';

  @override
  String get notifSoundSilent => 'صامت';

  @override
  String get notifSoundCustom => 'ملف صوتي مخصّص';

  @override
  String get notifSoundPickFile => 'اختر ملفاً صوتياً من الهاتف';

  @override
  String get notifSoundImportFailed =>
      'تعذّر حفظ الملف الصوتي. جرّب ملفاً أصغر (MP3 / OGG / WAV).';

  @override
  String get notifSendTestTitle => 'جرّب إشعاراً الآن';

  @override
  String get notifSendTestSub => 'استمع للنغمة وجرّب أزرار «صليت ✓» والتأجيل';

  @override
  String get notifTestSentToast => 'تم إرسال إشعار تجريبي';

  @override
  String get notifPrayerEntryToggleTitle => 'إشعار دخول وقت الصلاة';

  @override
  String get notifPrayerEntryToggleSub => 'مع أزرار «صليت ✓» وتأجيل 15 دقيقة';

  @override
  String get notifPrayerSoundTitle => 'نغمة الصلاة';

  @override
  String get notifFocusSectionHeader => 'التركيز العميق';

  @override
  String get notifFocusCompleteToggleTitle => 'إشعار انتهاء جلسة التركيز';

  @override
  String get notifFocusCompleteToggleSub => 'مع أزرار الاستراحة وتدوين خاطرة';

  @override
  String get notifFocusSoundTitle => 'نغمة التركيز';

  @override
  String get notifTasksSectionHeader => 'المهام والأنشطة';

  @override
  String get notifTasksToggleTitle => 'تذكيرات المهام';

  @override
  String get notifTasksToggleSub => 'مختصرة مع أزرار «تمت ✓» وتأجيل 30 دقيقة';

  @override
  String get notifMuteInPrayerTitle => 'احترام نافذة الصلاة';

  @override
  String get notifMuteInPrayerSub =>
      'تأجيل تذكيرات المهام تلقائياً حتى تنتهي الصلاة';

  @override
  String get notifTaskSoundTitle => 'نغمة المهام';

  @override
  String get notifSummarySectionHeader => 'ملخصات اليوم';

  @override
  String get notifMorningSummaryTitle => 'ملخص أول اليوم';

  @override
  String get notifEveningSummaryTitle => 'ملخص نهاية اليوم';

  @override
  String get notifSummaryTimingTitle => 'تغيير التوقيت (ثابت / مرتبط بالصلاة)';

  @override
  String notifAfterFajrSub(int minutes) {
    return 'بعد الفجر بـ $minutes دقيقة';
  }

  @override
  String notifAfterIshaSub(int minutes) {
    return 'بعد العشاء بـ $minutes دقيقة';
  }

  @override
  String get widgetDayMapTitle => 'خريطة اليوم';

  @override
  String get widgetPrayersTitle => 'صلوات اليوم';

  @override
  String get widgetPrayersSubtitle => 'اضغط لتأكيد الأداء مباشرة';

  @override
  String get widgetTasksTitle => 'مهام اليوم';

  @override
  String get widgetTasksEmpty => 'لا توجد مهام لليوم';

  @override
  String get widgetNowBadge => 'الآن';

  @override
  String get widgetNoTasksLinked => 'وقت هادئ للرباط';

  @override
  String get widgetNextPrayerLabel => 'الصلاة القادمة';

  @override
  String get widgetRemainingPrefix => 'متبقٍ';

  @override
  String get widgetFocusTitle => 'تركيز';

  @override
  String get widgetFocusStart25 => 'ابدأ 25 د';

  @override
  String get widgetFocusRunning => 'جلسة جارية';

  @override
  String get widgetFocusPaused => 'متوقفة مؤقتاً';

  @override
  String get widgetRingsTitle => 'توازن اليوم';

  @override
  String get widgetRingsPrayers => 'الصلوات';

  @override
  String get widgetRingsTasks => 'المهام';

  @override
  String get widgetRingsFocus => 'التركيز';

  @override
  String get widgetRingsMinShort => 'د';

  @override
  String get widgetHeroPriority => 'الأولوية الآن';

  @override
  String get widgetHeroStartFocus => 'ابدأ التركيز';

  @override
  String get widgetHeroDone => 'تمت ✓';

  @override
  String get widgetHeroAllClear => 'يومك هادئ ومنظّم';

  @override
  String get widgetGridTitle => 'إيقاع 28 يوماً';

  @override
  String get widgetGridSubtitle => 'خطوات صغيرة ثابتة';

  @override
  String get widgetReflectionTitle => 'تأمل اليوم';

  @override
  String get widgetReflectionMotto => '« فذلكم الرباط »';

  @override
  String get widgetReflectionWrite => 'دوّن خاطرة';

  @override
  String get widgetReflectionFallback =>
      '«ما أعطيته لوقتك بين الصلاتين بصدقٍ وحضور، يبارك الله لك في بقية يومك.»';

  @override
  String get widgetProjectEmptyTitle => 'ابدأ أول مشروع';

  @override
  String get widgetProjectEmptySub => 'قسّم هدفك إلى محطات واضحة';

  @override
  String get widgetProjectContinue => 'متابعة';

  @override
  String get supportRibbonTitle => 'ادعم استمرار الرباط';

  @override
  String get supportRibbonSub =>
      'مجاني 100% وبدون إعلانات · مساهمتك الطوعية تُعين على التطوير';

  @override
  String get supportScreenTitle => 'ادعم استمرار الرباط';

  @override
  String get supportHeroTitle => 'تطبيق مجاني بالكامل لك';

  @override
  String get supportHeroBadge => 'بدون إعلانات · بدون اشتراكات مقفلة';

  @override
  String get supportHeroBody =>
      'بُني «الرباط» ليبقى متاحاً للجميع بدون إعلانات أو حجب لأي ميزة. إن نفعك وأردت المساهمة في تغطية تكاليف التطوير والاستمرار، فلك خالص الشكر، وإن لم تتمكن فدعاؤك ومشاركتك للتطبيق أكبر دعم.';

  @override
  String get supportOpenHubButton => 'المساهمة عبر صفحة الدعم الرسمية';

  @override
  String get supportHubMethodsNote =>
      'تشمل PayPal وPatreon وInstaPay وVodafone Cash';

  @override
  String get supportFreeWaysHeader => 'طرق دعم مجانية لا تقلّ أثراً';

  @override
  String get supportShareTitle => 'شارك الرباط مع من تحب';

  @override
  String get supportShareSub => 'انسخ رابط الموقع الرسمي وشاركه مع صديق';

  @override
  String get supportLinkCopied => 'تم نسخ رابط الرباط ✓';

  @override
  String get supportFeedbackTitle => 'أرسل اقتراحاً أو ملاحظة';

  @override
  String get supportFeedbackSub => 'رأيك يساعدنا على تطوير التطبيق باستمرار';

  @override
  String get supportSuggestMethodTitle => 'اقترح وسيلة دعم أخرى';

  @override
  String get supportSuggestMethodSub => 'أخبرنا بوسيلة الدفع الأنسب لك';

  @override
  String get supportClosingNote =>
      'جزاك الله خيراً على استخدامك للرباط — كل دعم اختياري بالكامل ولا يقفل أو يفتح أي ميزة داخل التطبيق.';

  @override
  String get diagPromptTitle => 'ساعدنا في تحسين الرباط';

  @override
  String get diagPromptBody =>
      'هل ترغب في تفعيل حفظ سجلات الأخطاء التقنية محلياً على جهازك؟ هذا الخيار اختياري تماماً ولا يتم فيه أي تتبع أو رفع تلقائي.';

  @override
  String get diagPromptIncluded =>
      'يُحفظ فقط: نوع الخطأ، وقته، إصدار التطبيق، ونوع النظام.';

  @override
  String get diagPromptExcluded =>
      'لا يُحفظ أبداً: أنشطتك، تأملاتك، موقعك، أو أي بيانات شخصية.';

  @override
  String get diagPromptEnable => 'تفعيل (اختياري)';

  @override
  String get diagPromptSkip => 'ليس الآن';

  @override
  String get diagSettingsTitle => 'سجلات التشخيص';

  @override
  String get diagSettingsSub => 'اختياري · محلي بالكامل وبلا تتبع';

  @override
  String get diagToggleTitle => 'حفظ سجلات الأخطاء محلياً';

  @override
  String get diagToggleSub =>
      'تُحفظ على جهازك فقط لمشاركتها يدوياً عند مواجهة مشكلة';

  @override
  String diagEntriesCount(int count) {
    return 'عدد السجلات المحفوظة: $count';
  }

  @override
  String get diagShareBtn => 'مشاركة ملف السجلات (.txt)';

  @override
  String get diagTelegramBtn => 'إرسال عبر مجتمع الرباط (تليجرام)';

  @override
  String get diagTelegramHint =>
      'يمكنك إرفاق ملف السجلات في رسائل أو تعليقات القناة الرسمية للمساعدة في إصلاح المشكلة.';

  @override
  String get diagClearBtn => 'مسح السجلات';

  @override
  String get diagClearedSnack => 'تم مسح سجلات التشخيص';

  @override
  String get diagEmptyPreview => 'لا توجد سجلات أخطاء محفوظة حالياً.';

  @override
  String get diagPreviewHeader => 'معاينة السجلات الأخيرة';
}
