import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
    Locale('id'),
    Locale('tr'),
    Locale('ur')
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرباط'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In ar, this message translates to:
  /// **'ثباتٌ بين الصلوات'**
  String get appTagline;

  /// No description provided for @navProjects.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع'**
  String get navProjects;

  /// No description provided for @navFocus.
  ///
  /// In ar, this message translates to:
  /// **'التركيز'**
  String get navFocus;

  /// No description provided for @navToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get navToday;

  /// No description provided for @navReflections.
  ///
  /// In ar, this message translates to:
  /// **'التأملات'**
  String get navReflections;

  /// No description provided for @navSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get navSettings;

  /// No description provided for @navAddActivity.
  ///
  /// In ar, this message translates to:
  /// **'إضافة نشاط'**
  String get navAddActivity;

  /// No description provided for @actionSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get actionDelete;

  /// No description provided for @actionUndo.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get actionUndo;

  /// No description provided for @actionSelectAll.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل'**
  String get actionSelectAll;

  /// No description provided for @actionClearAll.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الكل'**
  String get actionClearAll;

  /// No description provided for @actionSearch.
  ///
  /// In ar, this message translates to:
  /// **'بحث...'**
  String get actionSearch;

  /// No description provided for @actionDone.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get actionDone;

  /// No description provided for @actionClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get actionClose;

  /// No description provided for @homeYesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get homeYesterday;

  /// No description provided for @homeTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'غداً'**
  String get homeTomorrow;

  /// No description provided for @homeReturnToToday.
  ///
  /// In ar, this message translates to:
  /// **'العودة لليوم'**
  String get homeReturnToToday;

  /// No description provided for @homePreviousDay.
  ///
  /// In ar, this message translates to:
  /// **'اليوم السابق'**
  String get homePreviousDay;

  /// No description provided for @homeNextDay.
  ///
  /// In ar, this message translates to:
  /// **'اليوم التالي'**
  String get homeNextDay;

  /// No description provided for @homePastArchiveDays.
  ///
  /// In ar, this message translates to:
  /// **'أرشيف الماضي · قبل {days} أيام'**
  String homePastArchiveDays(int days);

  /// No description provided for @homeFuturePlanDays.
  ///
  /// In ar, this message translates to:
  /// **'تخطيط مستقبلي · بعد {days} أيام'**
  String homeFuturePlanDays(int days);

  /// No description provided for @prayerFajr.
  ///
  /// In ar, this message translates to:
  /// **'الفجر'**
  String get prayerFajr;

  /// No description provided for @prayerDhuhr.
  ///
  /// In ar, this message translates to:
  /// **'الظهر'**
  String get prayerDhuhr;

  /// No description provided for @prayerAsr.
  ///
  /// In ar, this message translates to:
  /// **'العصر'**
  String get prayerAsr;

  /// No description provided for @prayerMaghrib.
  ///
  /// In ar, this message translates to:
  /// **'المغرب'**
  String get prayerMaghrib;

  /// No description provided for @prayerIsha.
  ///
  /// In ar, this message translates to:
  /// **'العشاء'**
  String get prayerIsha;

  /// No description provided for @brainDumpTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفريغ الذهن'**
  String get brainDumpTitle;

  /// No description provided for @brainDumpInbox.
  ///
  /// In ar, this message translates to:
  /// **'صندوق الانتظار'**
  String get brainDumpInbox;

  /// No description provided for @brainDumpQuickCapture.
  ///
  /// In ar, this message translates to:
  /// **'تفريغ سريع'**
  String get brainDumpQuickCapture;

  /// No description provided for @brainDumpAction.
  ///
  /// In ar, this message translates to:
  /// **'تفريغ'**
  String get brainDumpAction;

  /// No description provided for @projectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع والأهداف'**
  String get projectsTitle;

  /// No description provided for @projectsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مشاريع مضافة حتى الآن'**
  String get projectsEmptyTitle;

  /// No description provided for @projectsEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'قسّم أهدافك الكبرى إلى مراحل ومهام واضحة\nتتابعها يومياً بهدوء وإتقان.'**
  String get projectsEmptySubtitle;

  /// No description provided for @projectsTemplatesButton.
  ///
  /// In ar, this message translates to:
  /// **'قوالب جاهزة'**
  String get projectsTemplatesButton;

  /// No description provided for @projectsNewButton.
  ///
  /// In ar, this message translates to:
  /// **'مشروع جديد'**
  String get projectsNewButton;

  /// No description provided for @projectsGeneralTasks.
  ///
  /// In ar, this message translates to:
  /// **'مهام عامة (غير مرتبطة بمشروع)'**
  String get projectsGeneralTasks;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In ar, this message translates to:
  /// **'المظهر والواجهة'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsThemeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get settingsThemeSystem;

  /// No description provided for @settingsTypographyTitle.
  ///
  /// In ar, this message translates to:
  /// **'الخطوط والمظهر واللغة'**
  String get settingsTypographyTitle;

  /// No description provided for @settingsLanguageLabel.
  ///
  /// In ar, this message translates to:
  /// **'لغة التطبيق'**
  String get settingsLanguageLabel;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي (لغة الجهاز)'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsFontLabel.
  ///
  /// In ar, this message translates to:
  /// **'خط التطبيق'**
  String get settingsFontLabel;

  /// No description provided for @settingsTextSizeLabel.
  ///
  /// In ar, this message translates to:
  /// **'حجم النص'**
  String get settingsTextSizeLabel;

  /// No description provided for @settingsNumeralsLabel.
  ///
  /// In ar, this message translates to:
  /// **'نظام الأرقام'**
  String get settingsNumeralsLabel;

  /// No description provided for @settingsNumeralsHint.
  ///
  /// In ar, this message translates to:
  /// **'ينطبق على الساعات والتواريخ والأرقام'**
  String get settingsNumeralsHint;

  /// No description provided for @settingsShowHijri.
  ///
  /// In ar, this message translates to:
  /// **'إظهار التاريخ الهجري'**
  String get settingsShowHijri;

  /// No description provided for @settingsShowHijriHint.
  ///
  /// In ar, this message translates to:
  /// **'يظهر بهدوء أسفل التاريخ الميلادي في الرئيسية'**
  String get settingsShowHijriHint;

  /// No description provided for @settingsLivePreview.
  ///
  /// In ar, this message translates to:
  /// **'معاينة مباشرة'**
  String get settingsLivePreview;

  /// No description provided for @settingsPreviewSample.
  ///
  /// In ar, this message translates to:
  /// **'الرباط — حافظ على وردك اليومي {time}'**
  String settingsPreviewSample(String time);

  /// No description provided for @fontTajawal.
  ///
  /// In ar, this message translates to:
  /// **'تجوّل — Tajawal'**
  String get fontTajawal;

  /// No description provided for @fontCairo.
  ///
  /// In ar, this message translates to:
  /// **'كايرو — Cairo'**
  String get fontCairo;

  /// No description provided for @fontIbmPlex.
  ///
  /// In ar, this message translates to:
  /// **'IBM Plex Arabic'**
  String get fontIbmPlex;

  /// No description provided for @fontThmanyah.
  ///
  /// In ar, this message translates to:
  /// **'ثمانية — Thmanyah'**
  String get fontThmanyah;

  /// No description provided for @fontCustom.
  ///
  /// In ar, this message translates to:
  /// **'خط مخصص'**
  String get fontCustom;

  /// No description provided for @scaleCompact.
  ///
  /// In ar, this message translates to:
  /// **'صغير'**
  String get scaleCompact;

  /// No description provided for @scaleNormal.
  ///
  /// In ar, this message translates to:
  /// **'عادي'**
  String get scaleNormal;

  /// No description provided for @scaleComfortable.
  ///
  /// In ar, this message translates to:
  /// **'مريح'**
  String get scaleComfortable;

  /// No description provided for @scaleLarge.
  ///
  /// In ar, this message translates to:
  /// **'كبير'**
  String get scaleLarge;

  /// No description provided for @settingsSectionPersonalization.
  ///
  /// In ar, this message translates to:
  /// **'التخصيص والمظهر'**
  String get settingsSectionPersonalization;

  /// No description provided for @settingsSectionPrayer.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة والتنبيهات'**
  String get settingsSectionPrayer;

  /// No description provided for @settingsSectionAi.
  ///
  /// In ar, this message translates to:
  /// **'الذكاء الاصطناعي'**
  String get settingsSectionAi;

  /// No description provided for @settingsSectionDataSecurity.
  ///
  /// In ar, this message translates to:
  /// **'البيانات والأمان'**
  String get settingsSectionDataSecurity;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get settingsSectionAbout;

  /// No description provided for @settingsAppearanceTitle.
  ///
  /// In ar, this message translates to:
  /// **'المظهر والخطوط'**
  String get settingsAppearanceTitle;

  /// No description provided for @settingsQuotesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الجمل التحفيزية'**
  String get settingsQuotesTitle;

  /// No description provided for @settingsQuotesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'جمل جاهزة وقابلة للتخصيص'**
  String get settingsQuotesSubtitle;

  /// No description provided for @settingsPrayerLocationTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة والموقع'**
  String get settingsPrayerLocationTitle;

  /// No description provided for @settingsNotificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات والتركيز'**
  String get settingsNotificationsTitle;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات الأذان ووضع الهدوء'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsAiTitle.
  ///
  /// In ar, this message translates to:
  /// **'المساعد الذكي'**
  String get settingsAiTitle;

  /// No description provided for @settingsAiSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إعداد المزوِّد وصلاحيات الخصوصية'**
  String get settingsAiSubtitle;

  /// No description provided for @settingsSyncTitle.
  ///
  /// In ar, this message translates to:
  /// **'المزامنة والنسخ'**
  String get settingsSyncTitle;

  /// No description provided for @settingsSyncSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سحابة Google وملفات JSON'**
  String get settingsSyncSubtitle;

  /// No description provided for @settingsAppLockTitle.
  ///
  /// In ar, this message translates to:
  /// **'قفل التطبيق'**
  String get settingsAppLockTitle;

  /// No description provided for @settingsAppLockSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حماية بياناتك برمز من 4 أرقام'**
  String get settingsAppLockSubtitle;

  /// No description provided for @settingsAboutTitle.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق'**
  String get settingsAboutTitle;

  /// No description provided for @settingsAboutSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار، التواصل، وسياسة الخصوصية'**
  String get settingsAboutSubtitle;

  /// No description provided for @settingsLocalBackupLabel.
  ///
  /// In ar, this message translates to:
  /// **'الرباط — الحفظ المحلي'**
  String get settingsLocalBackupLabel;

  /// No description provided for @settingsLocalBackupHint.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي المحلي (JSON) متاح'**
  String get settingsLocalBackupHint;

  /// No description provided for @statusEnabled.
  ///
  /// In ar, this message translates to:
  /// **'مفعّلة'**
  String get statusEnabled;

  /// No description provided for @statusDisabled.
  ///
  /// In ar, this message translates to:
  /// **'متوقفة'**
  String get statusDisabled;

  /// No description provided for @statusActive.
  ///
  /// In ar, this message translates to:
  /// **'مفعّل'**
  String get statusActive;

  /// No description provided for @statusInactive.
  ///
  /// In ar, this message translates to:
  /// **'غير مفعّل'**
  String get statusInactive;

  /// No description provided for @settingsLanguageSubtitleSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي حسب لغة الجهاز'**
  String get settingsLanguageSubtitleSystem;

  /// No description provided for @settingsLanguageSubtitleRtl.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه القراءة من اليمين لليسار'**
  String get settingsLanguageSubtitleRtl;

  /// No description provided for @settingsLanguageSubtitleLtr.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه القراءة من اليسار لليمين'**
  String get settingsLanguageSubtitleLtr;

  /// No description provided for @settingsFontPickFromDevice.
  ///
  /// In ar, this message translates to:
  /// **'اختيار خط من جهازك (TTF / OTF)'**
  String get settingsFontPickFromDevice;

  /// No description provided for @settingsFontPickHint.
  ///
  /// In ar, this message translates to:
  /// **'أضف أي خط تملكه لتطبيقه على كامل الواجهة'**
  String get settingsFontPickHint;

  /// No description provided for @settingsFontCustomSaved.
  ///
  /// In ar, this message translates to:
  /// **'خط مخصص محفوظ محلياً داخل التطبيق'**
  String get settingsFontCustomSaved;

  /// No description provided for @settingsFontRemoved.
  ///
  /// In ar, this message translates to:
  /// **'تمت إزالة الخط المخصص'**
  String get settingsFontRemoved;

  /// No description provided for @settingsFontError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل ملف الخط. تأكد أنه بصيغة TTF أو OTF.'**
  String get settingsFontError;

  /// No description provided for @homeNoPhaseTasksTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام مرتبطة بهذه الصلاة'**
  String get homeNoPhaseTasksTitle;

  /// No description provided for @homeNoPhaseTasksSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف ورداً أو سنة أو مهمة لتنظيم وقتك بهدوء.'**
  String get homeNoPhaseTasksSubtitle;

  /// No description provided for @homeAddActivityNow.
  ///
  /// In ar, this message translates to:
  /// **'أضف نشاطاً الآن'**
  String get homeAddActivityNow;

  /// No description provided for @homeIndependentTasks.
  ///
  /// In ar, this message translates to:
  /// **'المهام الحرة (طوال اليوم)'**
  String get homeIndependentTasks;

  /// No description provided for @homeAllDone.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get homeAllDone;

  /// No description provided for @homeAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get homeAdd;

  /// No description provided for @brainDumpSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتب أي فكرة أو تواصل بلا ترتيب'**
  String get brainDumpSubtitle;

  /// No description provided for @homeRibatAfterPrayer.
  ///
  /// In ar, this message translates to:
  /// **'رباط ما بعد {prayer}'**
  String homeRibatAfterPrayer(String prayer);

  /// No description provided for @homeRemainingToPrayer.
  ///
  /// In ar, this message translates to:
  /// **'{remaining} متبقية حتى أذان {prayer}'**
  String homeRemainingToPrayer(String remaining, String prayer);

  /// No description provided for @homeFromToPrayer.
  ///
  /// In ar, this message translates to:
  /// **'من {from} إلى {to}: '**
  String homeFromToPrayer(String from, String to);

  /// No description provided for @homeRemainingShort.
  ///
  /// In ar, this message translates to:
  /// **'متبقي {remaining}'**
  String homeRemainingShort(String remaining);

  /// No description provided for @homePrayerWindowTasks.
  ///
  /// In ar, this message translates to:
  /// **'مهام صلاة {prayer}'**
  String homePrayerWindowTasks(String prayer);

  /// No description provided for @homeAddToPrayer.
  ///
  /// In ar, this message translates to:
  /// **'إضافة لـ{prayer}'**
  String homeAddToPrayer(String prayer);

  /// No description provided for @statsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإحصائيات'**
  String get statsTitle;

  /// No description provided for @focusFullScreen.
  ///
  /// In ar, this message translates to:
  /// **'وضع ملء الشاشة'**
  String get focusFullScreen;

  /// No description provided for @focusHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل الجلسات السابقة'**
  String get focusHistory;

  /// No description provided for @reflectionsNew.
  ///
  /// In ar, this message translates to:
  /// **'خاطرة جديدة'**
  String get reflectionsNew;

  /// No description provided for @locationManual.
  ///
  /// In ar, this message translates to:
  /// **'يدوي'**
  String get locationManual;

  /// No description provided for @locationAutoGps.
  ///
  /// In ar, this message translates to:
  /// **'GPS تلقائي'**
  String get locationAutoGps;

  /// No description provided for @accountGoogle.
  ///
  /// In ar, this message translates to:
  /// **'حساب Google'**
  String get accountGoogle;

  /// No description provided for @accountCloudConnected.
  ///
  /// In ar, this message translates to:
  /// **'المزامنة السحابية متصلة'**
  String get accountCloudConnected;

  /// No description provided for @accountTapToConnect.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لربط حساب Google والمزامنة'**
  String get accountTapToConnect;

  /// No description provided for @homeActivityAdded.
  ///
  /// In ar, this message translates to:
  /// **'أُضِيف النشاط'**
  String get homeActivityAdded;

  /// No description provided for @homeActivityAddedForDay.
  ///
  /// In ar, this message translates to:
  /// **'أُضِيف النشاط ليوم {date}'**
  String homeActivityAddedForDay(String date);

  /// No description provided for @homeNoPrayerData.
  ///
  /// In ar, this message translates to:
  /// **'لا تتوفر بيانات للصلاة اليوم.'**
  String get homeNoPrayerData;

  /// No description provided for @commonRefresh.
  ///
  /// In ar, this message translates to:
  /// **'تحديث'**
  String get commonRefresh;

  /// No description provided for @projectsBulkAssignTooltip.
  ///
  /// In ar, this message translates to:
  /// **'توزيع المهام على المشاريع'**
  String get projectsBulkAssignTooltip;

  /// No description provided for @projectsTemplatesTooltip.
  ///
  /// In ar, this message translates to:
  /// **'قوالب ملهمة'**
  String get projectsTemplatesTooltip;

  /// No description provided for @projectsCreatedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء مشروع «{name}».'**
  String projectsCreatedMessage(String name);

  /// No description provided for @deleteActivityTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف «{title}»'**
  String deleteActivityTitle(String title);

  /// No description provided for @deleteActivitySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر كيف تريد التعامل مع هذا النشاط:'**
  String get deleteActivitySubtitle;

  /// No description provided for @deleteSkipTodayTitle.
  ///
  /// In ar, this message translates to:
  /// **'تخطي لليوم فقط'**
  String get deleteSkipTodayTitle;

  /// No description provided for @deleteSkipTodaySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'لن يظهر اليوم، وسيعود غداً'**
  String get deleteSkipTodaySubtitle;

  /// No description provided for @deleteEndFutureTitle.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف من اليوم والمستقبل'**
  String get deleteEndFutureTitle;

  /// No description provided for @deleteEndFutureSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يُحفظ في السجل الماضي ويتوقف مستقبلاً'**
  String get deleteEndFutureSubtitle;

  /// No description provided for @deleteForeverTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف نهائي'**
  String get deleteForeverTitle;

  /// No description provided for @deleteForeverSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مسح النشاط وسجلاته بالكامل'**
  String get deleteForeverSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'en',
        'fr',
        'id',
        'tr',
        'ur'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
