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

  /// No description provided for @statsGuideTitle.
  ///
  /// In ar, this message translates to:
  /// **'دليل قراءة الإحصائيات'**
  String get statsGuideTitle;

  /// No description provided for @statsGuideRingTitle.
  ///
  /// In ar, this message translates to:
  /// **'حلقة الالتزام الأسبوعي'**
  String get statsGuideRingTitle;

  /// No description provided for @statsGuideRingDesc.
  ///
  /// In ar, this message translates to:
  /// **'تقيس نسبة ما أنجزته مقارنةً بكل المهام المستحقة من السبت حتى اليوم.'**
  String get statsGuideRingDesc;

  /// No description provided for @statsGuideStreakTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة الثبات'**
  String get statsGuideStreakTitle;

  /// No description provided for @statsGuideStreakDesc.
  ///
  /// In ar, this message translates to:
  /// **'عدد الأيام المتتالية التي أنجزت فيها؛ المداومة على القليل تصنع أثراً عظيماً.'**
  String get statsGuideStreakDesc;

  /// No description provided for @statsGuideMapTitle.
  ///
  /// In ar, this message translates to:
  /// **'نبض الأسبوع وخريطة الصلوات'**
  String get statsGuideMapTitle;

  /// No description provided for @statsGuideMapDesc.
  ///
  /// In ar, this message translates to:
  /// **'تكشف لك أيام نشاطك وفتورك، وأي صلاة تحقق عندها أعلى إنتاجية.'**
  String get statsGuideMapDesc;

  /// No description provided for @statsGuideSkipTitle.
  ///
  /// In ar, this message translates to:
  /// **'النشاط الأكثر تخطياً'**
  String get statsGuideSkipTitle;

  /// No description provided for @statsGuideSkipDesc.
  ///
  /// In ar, this message translates to:
  /// **'إشارة لتبسيط هذا النشاط أو نقله لصلاة أنسب.'**
  String get statsGuideSkipDesc;

  /// No description provided for @focusMiniPaused.
  ///
  /// In ar, this message translates to:
  /// **'موقوفة مؤقتاً · انقر للتكبير'**
  String get focusMiniPaused;

  /// No description provided for @focusMiniActive.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تركيز نشطة'**
  String get focusMiniActive;

  /// No description provided for @focusZenNoSession.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد جلسة نشطة'**
  String get focusZenNoSession;

  /// No description provided for @focusZenBack.
  ///
  /// In ar, this message translates to:
  /// **'العودة'**
  String get focusZenBack;

  /// No description provided for @focusZenPaused.
  ///
  /// In ar, this message translates to:
  /// **'موقوفة مؤقتاً'**
  String get focusZenPaused;

  /// No description provided for @focusZenActive.
  ///
  /// In ar, this message translates to:
  /// **'وضع التركيز'**
  String get focusZenActive;

  /// No description provided for @focusZenLinked.
  ///
  /// In ar, this message translates to:
  /// **'مرتبط بـ: {title}'**
  String focusZenLinked(String title);

  /// No description provided for @focusModeUntilPrayer.
  ///
  /// In ar, this message translates to:
  /// **'حتى الأذان'**
  String get focusModeUntilPrayer;

  /// No description provided for @focusModeTimer.
  ///
  /// In ar, this message translates to:
  /// **'مؤقت'**
  String get focusModeTimer;

  /// No description provided for @focusModeOpen.
  ///
  /// In ar, this message translates to:
  /// **'مفتوح'**
  String get focusModeOpen;

  /// No description provided for @focusModeUntilDesc.
  ///
  /// In ar, this message translates to:
  /// **'الرباط حتى {prayer} ({time}) · متبقي {remaining}'**
  String focusModeUntilDesc(String prayer, String time, String remaining);

  /// No description provided for @focusModeUntilFallback.
  ///
  /// In ar, this message translates to:
  /// **'يضبط المؤقت تلقائياً حتى موعد الصلاة القادمة'**
  String get focusModeUntilFallback;

  /// No description provided for @focusModeTimerDesc.
  ///
  /// In ar, this message translates to:
  /// **'اختر مدة جاهزة أو خصّص الساعات والدقائق'**
  String get focusModeTimerDesc;

  /// No description provided for @focusModeOpenDesc.
  ///
  /// In ar, this message translates to:
  /// **'عدّ تصاعدي حر بدون حد زمني'**
  String get focusModeOpenDesc;

  /// No description provided for @focusEndTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء الجلسة'**
  String get focusEndTitle;

  /// No description provided for @focusEndMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل ترغب في حفظ الدقائق المنجزة حتى الآن أم إلغاء الجلسة؟'**
  String get focusEndMessage;

  /// No description provided for @focusEndSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ واكتمال'**
  String get focusEndSave;

  /// No description provided for @focusEndSaveSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'توثيق الوقت المنجز في سجل الجلسات'**
  String get focusEndSaveSubtitle;

  /// No description provided for @focusEndDiscard.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء دون حفظ'**
  String get focusEndDiscard;

  /// No description provided for @focusEndKeepGoing.
  ///
  /// In ar, this message translates to:
  /// **'متابعة التركيز'**
  String get focusEndKeepGoing;

  /// No description provided for @focusResume.
  ///
  /// In ar, this message translates to:
  /// **'استئناف'**
  String get focusResume;

  /// No description provided for @focusPause.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get focusPause;

  /// No description provided for @focusFinish.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء'**
  String get focusFinish;

  /// No description provided for @focusHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل جلسات التركيز'**
  String get focusHistoryTitle;

  /// No description provided for @focusHistoryToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم: {duration}'**
  String focusHistoryToday(String duration);

  /// No description provided for @focusHistoryEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد جلسات مسجلة بعد'**
  String get focusHistoryEmptyTitle;

  /// No description provided for @focusHistoryEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ أول جلسة تركيز لتظهر هنا.'**
  String get focusHistoryEmptySubtitle;

  /// No description provided for @focusHistoryDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف جلسة «{name}».'**
  String focusHistoryDeleted(String name);

  /// No description provided for @focusTileActualPlanned.
  ///
  /// In ar, this message translates to:
  /// **'منجز: {actual} · مخطط: {planned}'**
  String focusTileActualPlanned(String actual, String planned);

  /// No description provided for @focusTileDuration.
  ///
  /// In ar, this message translates to:
  /// **'المدة: {actual}'**
  String focusTileDuration(String actual);

  /// No description provided for @focusTileDeleteTooltip.
  ///
  /// In ar, this message translates to:
  /// **'حذف الجلسة'**
  String get focusTileDeleteTooltip;

  /// No description provided for @focusCompleteAutoNote.
  ///
  /// In ar, this message translates to:
  /// **'تم إنجاز جلسة تركيز مباركة'**
  String get focusCompleteAutoNote;

  /// No description provided for @focusCompleteContextPrefix.
  ///
  /// In ar, this message translates to:
  /// **'تركيز: {name}'**
  String focusCompleteContextPrefix(String name);

  /// No description provided for @focusCompleteTitleTarget.
  ///
  /// In ar, this message translates to:
  /// **'مبارك! اكتملت الجلسة بحمد الله'**
  String get focusCompleteTitleTarget;

  /// No description provided for @focusCompleteTitleSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الجلسة بنجاح'**
  String get focusCompleteTitleSaved;

  /// No description provided for @focusCompleteSummary.
  ///
  /// In ar, this message translates to:
  /// **'أنجزت {duration} من التركيز في «{name}»'**
  String focusCompleteSummary(String duration, String name);

  /// No description provided for @focusCompleteLinkedBadge.
  ///
  /// In ar, this message translates to:
  /// **'✓ مرتبطة بالمهمة: {title}'**
  String focusCompleteLinkedBadge(String title);

  /// No description provided for @focusCompleteLinkButton.
  ///
  /// In ar, this message translates to:
  /// **'ربط هذه الجلسة بمهمة من اليوم'**
  String get focusCompleteLinkButton;

  /// No description provided for @focusCompleteMeasurableNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة: هذه المهمة تُقاس بـ ({unit})؛ يُوثَّق ارتباط الجلسة بها دون تعديل عداد وحداتها.'**
  String focusCompleteMeasurableNote(String unit);

  /// No description provided for @focusCompleteMoodPrompt.
  ///
  /// In ar, this message translates to:
  /// **'كيف كان شعورك خلال هذه الجلسة؟ (اختياري)'**
  String get focusCompleteMoodPrompt;

  /// No description provided for @focusCompleteNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'سجل خاطرة أو فكرة خطرت ببالك أثناء التركيز...'**
  String get focusCompleteNoteHint;

  /// No description provided for @reflectionEditHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل التعديلات'**
  String get reflectionEditHistoryTitle;

  /// No description provided for @reflectionEditHistoryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تعديلات سابقة لهذا التأمل.'**
  String get reflectionEditHistoryEmpty;

  /// No description provided for @reflectionFullViewTitle.
  ///
  /// In ar, this message translates to:
  /// **'التأمل كاملاً'**
  String get reflectionFullViewTitle;

  /// No description provided for @reflectionHistoryButton.
  ///
  /// In ar, this message translates to:
  /// **'السجل'**
  String get reflectionHistoryButton;

  /// No description provided for @reflectionDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الخاطرة؟'**
  String get reflectionDeleteTitle;

  /// No description provided for @reflectionDeleteMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف هذا التأمل من قائمتك، مع إمكانية التراجع فوراً بعد الحذف.'**
  String get reflectionDeleteMessage;

  /// No description provided for @reflectionQuickHint.
  ///
  /// In ar, this message translates to:
  /// **'دوّن خاطرة أو تأملاً الآن…'**
  String get reflectionQuickHint;

  /// No description provided for @reflectionCardTodayTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأملك المسجل لليوم'**
  String get reflectionCardTodayTitle;

  /// No description provided for @reflectionCardNoNotes.
  ///
  /// In ar, this message translates to:
  /// **'لم تُضف ملاحظات نصية.'**
  String get reflectionCardNoNotes;

  /// No description provided for @reflectionCardEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل التأمل'**
  String get reflectionCardEdit;

  /// No description provided for @reflectionCardEndOfDayTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأمل نهاية اليوم'**
  String get reflectionCardEndOfDayTitle;

  /// No description provided for @reflectionCardStreak.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة: {count}'**
  String reflectionCardStreak(int count);

  /// No description provided for @reflectionCardMoodPrompt.
  ///
  /// In ar, this message translates to:
  /// **'كيف تشعر اليوم؟'**
  String get reflectionCardMoodPrompt;

  /// No description provided for @reflectionCardNotesPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ماذا أنجزت أو ما هي ملاحظاتك اليوم؟'**
  String get reflectionCardNotesPrompt;

  /// No description provided for @reflectionCardNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب إنجازاتك، لحظات شكرك، أو ما تعلمته اليوم...'**
  String get reflectionCardNotesHint;

  /// No description provided for @reflectionCardSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التأمل'**
  String get reflectionCardSave;

  /// No description provided for @reflectionMoodPickerTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر مشاعرك'**
  String get reflectionMoodPickerTitle;

  /// No description provided for @reflectionMoodPickerHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر شعوراً أو أكثر'**
  String get reflectionMoodPickerHint;

  /// No description provided for @reflectionMoodPickerCount.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار {selected} من {total}'**
  String reflectionMoodPickerCount(int selected, int total);

  /// No description provided for @reflectionMoodPickerClear.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get reflectionMoodPickerClear;

  /// No description provided for @reflectionProjectLinkTitle.
  ///
  /// In ar, this message translates to:
  /// **'ربط الخاطرة بمشروع'**
  String get reflectionProjectLinkTitle;

  /// No description provided for @reflectionProjectUnlink.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الربط بالمشروع'**
  String get reflectionProjectUnlink;

  /// No description provided for @reflectionProjectLinkedBadge.
  ///
  /// In ar, this message translates to:
  /// **'مرتبط حالياً ✓'**
  String get reflectionProjectLinkedBadge;

  /// No description provided for @projectCreateAction.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء'**
  String get projectCreateAction;

  /// No description provided for @projectNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم المشروع (مثال: ختم القرآن)…'**
  String get projectNameHint;

  /// No description provided for @projectDescHint.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشروع أو هدفه العام (اختياري)'**
  String get projectDescHint;

  /// No description provided for @projectIconColorLabel.
  ///
  /// In ar, this message translates to:
  /// **'الأيقونة واللون'**
  String get projectIconColorLabel;

  /// No description provided for @moodHappy.
  ///
  /// In ar, this message translates to:
  /// **'سعيد'**
  String get moodHappy;

  /// No description provided for @moodCalm.
  ///
  /// In ar, this message translates to:
  /// **'هادئ'**
  String get moodCalm;

  /// No description provided for @moodGrateful.
  ///
  /// In ar, this message translates to:
  /// **'ممتن'**
  String get moodGrateful;

  /// No description provided for @moodExcited.
  ///
  /// In ar, this message translates to:
  /// **'متحمس'**
  String get moodExcited;

  /// No description provided for @moodTired.
  ///
  /// In ar, this message translates to:
  /// **'مرهق'**
  String get moodTired;

  /// No description provided for @moodStressed.
  ///
  /// In ar, this message translates to:
  /// **'متوتر'**
  String get moodStressed;

  /// No description provided for @moodSad.
  ///
  /// In ar, this message translates to:
  /// **'حزين'**
  String get moodSad;

  /// No description provided for @moodPeaceful.
  ///
  /// In ar, this message translates to:
  /// **'مطمئن'**
  String get moodPeaceful;

  /// No description provided for @moodReverent.
  ///
  /// In ar, this message translates to:
  /// **'خاشع'**
  String get moodReverent;

  /// No description provided for @moodOptimistic.
  ///
  /// In ar, this message translates to:
  /// **'متفائل'**
  String get moodOptimistic;

  /// No description provided for @moodDistracted.
  ///
  /// In ar, this message translates to:
  /// **'مشتت'**
  String get moodDistracted;

  /// No description provided for @moodRegretful.
  ///
  /// In ar, this message translates to:
  /// **'نادم'**
  String get moodRegretful;

  /// No description provided for @reflectionPrompt1.
  ///
  /// In ar, this message translates to:
  /// **'ما أكثر نعمة تشكر الله عليها اليوم؟'**
  String get reflectionPrompt1;

  /// No description provided for @reflectionPrompt2.
  ///
  /// In ar, this message translates to:
  /// **'ما اللحظة التي شعرت فيها بالسكينة بين الصلوات؟'**
  String get reflectionPrompt2;

  /// No description provided for @reflectionPrompt3.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي تعلمته اليوم وتود أن تتذكره دائماً؟'**
  String get reflectionPrompt3;

  /// No description provided for @reflectionPrompt4.
  ///
  /// In ar, this message translates to:
  /// **'ما الدعاء الذي يشغل قلبك هذه الأيام؟'**
  String get reflectionPrompt4;

  /// No description provided for @reflectionPrompt5.
  ///
  /// In ar, this message translates to:
  /// **'كيف يمكنك أن تجعل غدك أقرب لرضى الله؟'**
  String get reflectionPrompt5;

  /// No description provided for @reflectionEntryOptionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'خيارات الخاطرة'**
  String get reflectionEntryOptionsTitle;

  /// No description provided for @reflectionEntryPin.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت الخاطرة'**
  String get reflectionEntryPin;

  /// No description provided for @reflectionEntryUnpin.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التثبيت'**
  String get reflectionEntryUnpin;

  /// No description provided for @reflectionEntryCopy.
  ///
  /// In ar, this message translates to:
  /// **'نسخ النص'**
  String get reflectionEntryCopy;

  /// No description provided for @reflectionEntryShare.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة الخاطرة'**
  String get reflectionEntryShare;

  /// No description provided for @reflectionEntryCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الخاطرة.'**
  String get reflectionEntryCopied;

  /// No description provided for @reflectionEntryCopiedForShare.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الخاطرة للمشاركة.'**
  String get reflectionEntryCopiedForShare;

  /// No description provided for @reflectionEntryMoodLogOnly.
  ///
  /// In ar, this message translates to:
  /// **'توثيق حالة مزاجية'**
  String get reflectionEntryMoodLogOnly;

  /// No description provided for @reflectionEditorNewAutosave.
  ///
  /// In ar, this message translates to:
  /// **'خاطرة جديدة · حفظ تلقائي'**
  String get reflectionEditorNewAutosave;

  /// No description provided for @reflectionEditorPrayerPrefix.
  ///
  /// In ar, this message translates to:
  /// **'رباط {phase}'**
  String reflectionEditorPrayerPrefix(Object phase);

  /// No description provided for @reflectionEditorBackTooltip.
  ///
  /// In ar, this message translates to:
  /// **'رجوع وحفظ'**
  String get reflectionEditorBackTooltip;

  /// No description provided for @reflectionEditorPinTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت في الأعلى'**
  String get reflectionEditorPinTooltip;

  /// No description provided for @reflectionEditorHistorySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'عرض النسخ السابقة للخاطرة'**
  String get reflectionEditorHistorySubtitle;

  /// No description provided for @reflectionEditorDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الخاطرة'**
  String get reflectionEditorDeleteTitle;

  /// No description provided for @reflectionEditorDeleteSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إزالة الخاطرة نهائياً'**
  String get reflectionEditorDeleteSubtitle;

  /// No description provided for @reflectionEditorDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف الخاطرة.'**
  String get reflectionEditorDeleted;

  /// No description provided for @reflectionEditorTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الخاطرة (اختياري)'**
  String get reflectionEditorTitleHint;

  /// No description provided for @reflectionEditorBodyHint.
  ///
  /// In ar, this message translates to:
  /// **'دوّن تأملك أو خاطرتك بكل هدوء…'**
  String get reflectionEditorBodyHint;

  /// No description provided for @reflectionEditorMoodsCount.
  ///
  /// In ar, this message translates to:
  /// **'المشاعر ({count})'**
  String reflectionEditorMoodsCount(Object count);

  /// No description provided for @reflectionEditorAddMood.
  ///
  /// In ar, this message translates to:
  /// **'إضافة شعور'**
  String get reflectionEditorAddMood;

  /// No description provided for @reflectionEditorProjectSelected.
  ///
  /// In ar, this message translates to:
  /// **'المشروع ✓'**
  String get reflectionEditorProjectSelected;

  /// No description provided for @reflectionEditorLinkProject.
  ///
  /// In ar, this message translates to:
  /// **'ربط بمشروع'**
  String get reflectionEditorLinkProject;

  /// No description provided for @reflectionEditorSaving.
  ///
  /// In ar, this message translates to:
  /// **'جاري الحفظ…'**
  String get reflectionEditorSaving;

  /// No description provided for @reflectionEditorEditing.
  ///
  /// In ar, this message translates to:
  /// **'تعديل…'**
  String get reflectionEditorEditing;

  /// No description provided for @reflectionEditorSaved.
  ///
  /// In ar, this message translates to:
  /// **'محفوظ'**
  String get reflectionEditorSaved;

  /// No description provided for @reflectionHistoryViewModeTitle.
  ///
  /// In ar, this message translates to:
  /// **'طريقة عرض التأملات'**
  String get reflectionHistoryViewModeTitle;

  /// No description provided for @reflectionHistorySearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الخواطر، العناوين، المشاريع، أو الصلاة…'**
  String get reflectionHistorySearchHint;

  /// No description provided for @reflectionHistorySearchCount.
  ///
  /// In ar, this message translates to:
  /// **'نتائج البحث: {count}'**
  String reflectionHistorySearchCount(Object count);

  /// No description provided for @reflectionHistoryFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get reflectionHistoryFilterAll;

  /// No description provided for @reflectionHistoryFilterPinned.
  ///
  /// In ar, this message translates to:
  /// **'مثبتة'**
  String get reflectionHistoryFilterPinned;

  /// No description provided for @reflectionHistorySectionOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get reflectionHistorySectionOther;

  /// No description provided for @reflectionHistoryNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة للبحث.'**
  String get reflectionHistoryNoResults;

  /// No description provided for @reflectionHistoryClearSearch.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get reflectionHistoryClearSearch;

  /// No description provided for @reflectionHistoryEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على «دوّن خاطرة» بالأعلى لتبدأ'**
  String get reflectionHistoryEmptyTitle;

  /// No description provided for @reflectionHistoryEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مساحة هادئة لخواطرك وتأملاتك اليومية حول الصلوات.'**
  String get reflectionHistoryEmptySubtitle;

  /// No description provided for @reflectionViewGrid.
  ///
  /// In ar, this message translates to:
  /// **'شبكة'**
  String get reflectionViewGrid;

  /// No description provided for @reflectionViewGridSub.
  ///
  /// In ar, this message translates to:
  /// **'بطاقات متجاورة بعمودين'**
  String get reflectionViewGridSub;

  /// No description provided for @reflectionViewList.
  ///
  /// In ar, this message translates to:
  /// **'قائمة'**
  String get reflectionViewList;

  /// No description provided for @reflectionViewListSub.
  ///
  /// In ar, this message translates to:
  /// **'بطاقات بعرض كامل مريحة للقراءة'**
  String get reflectionViewListSub;

  /// No description provided for @reflectionViewTimeline.
  ///
  /// In ar, this message translates to:
  /// **'الخط الزمني'**
  String get reflectionViewTimeline;

  /// No description provided for @reflectionViewTimelineSub.
  ///
  /// In ar, this message translates to:
  /// **'مرتبة حسب الأيام وأوقات الصلاة'**
  String get reflectionViewTimelineSub;

  /// No description provided for @reflectionViewCompact.
  ///
  /// In ar, this message translates to:
  /// **'مضغوط'**
  String get reflectionViewCompact;

  /// No description provided for @reflectionViewCompactSub.
  ///
  /// In ar, this message translates to:
  /// **'عناوين سريعة في قائمة مجمّعة'**
  String get reflectionViewCompactSub;

  /// No description provided for @reflectionDefaultLabel.
  ///
  /// In ar, this message translates to:
  /// **'خاطرة'**
  String get reflectionDefaultLabel;

  /// No description provided for @dayToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get dayToday;

  /// No description provided for @dayYesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get dayYesterday;

  /// No description provided for @brainDumpCloseTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get brainDumpCloseTooltip;

  /// No description provided for @brainDumpTabCapture.
  ///
  /// In ar, this message translates to:
  /// **'تفريغ سريع'**
  String get brainDumpTabCapture;

  /// No description provided for @brainDumpTabInbox.
  ///
  /// In ar, this message translates to:
  /// **'صندوق الانتظار'**
  String get brainDumpTabInbox;

  /// No description provided for @brainDumpTabInboxCount.
  ///
  /// In ar, this message translates to:
  /// **'صندوق الانتظار ({count})'**
  String brainDumpTabInboxCount(Object count);

  /// No description provided for @brainDumpPromptContact.
  ///
  /// In ar, this message translates to:
  /// **'تواصل'**
  String get brainDumpPromptContact;

  /// No description provided for @brainDumpPromptContactPrefix.
  ///
  /// In ar, this message translates to:
  /// **'اكلم '**
  String get brainDumpPromptContactPrefix;

  /// No description provided for @brainDumpPromptErrand.
  ///
  /// In ar, this message translates to:
  /// **'مشوار'**
  String get brainDumpPromptErrand;

  /// No description provided for @brainDumpPromptErrandPrefix.
  ///
  /// In ar, this message translates to:
  /// **'اشتري '**
  String get brainDumpPromptErrandPrefix;

  /// No description provided for @brainDumpPromptIdea.
  ///
  /// In ar, this message translates to:
  /// **'فكرة'**
  String get brainDumpPromptIdea;

  /// No description provided for @brainDumpPromptIdeaPrefix.
  ///
  /// In ar, this message translates to:
  /// **'فكرة: '**
  String get brainDumpPromptIdeaPrefix;

  /// No description provided for @brainDumpPromptResearch.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get brainDumpPromptResearch;

  /// No description provided for @brainDumpPromptResearchPrefix.
  ///
  /// In ar, this message translates to:
  /// **'قراءة وبحث: '**
  String get brainDumpPromptResearchPrefix;

  /// No description provided for @brainDumpHint.
  ///
  /// In ar, this message translates to:
  /// **'أفرغ كل ما في ذهنك هنا بلا ترتيب…\nمثال: اكلم أحمد بعد العصر، اشتري شاحن غداً، فكرة فيديو جديد'**
  String get brainDumpHint;

  /// No description provided for @brainDumpEmptyWarning.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ما يدور في ذهنك أولاً.'**
  String get brainDumpEmptyWarning;

  /// No description provided for @brainDumpSavedInbox.
  ///
  /// In ar, this message translates to:
  /// **'حُفظت في صندوق الانتظار.'**
  String get brainDumpSavedInbox;

  /// No description provided for @brainDumpTriageEmptyWarning.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ما في ذهنك أولاً ولو بكلمة واحدة.'**
  String get brainDumpTriageEmptyWarning;

  /// No description provided for @brainDumpTriageUnclearWarning.
  ///
  /// In ar, this message translates to:
  /// **'اكتب نصاً واضحاً للفرز.'**
  String get brainDumpTriageUnclearWarning;

  /// No description provided for @brainDumpAppliedAll.
  ///
  /// In ar, this message translates to:
  /// **'تم فرز وتوزيع {count} عناصر بنجاح ✨'**
  String brainDumpAppliedAll(Object count);

  /// No description provided for @brainDumpApprovedSingle.
  ///
  /// In ar, this message translates to:
  /// **'تم اعتماد «{title}» ✓'**
  String brainDumpApprovedSingle(Object title);

  /// No description provided for @brainDumpApprovedCount.
  ///
  /// In ar, this message translates to:
  /// **'تم اعتماد وتوزيع {count} عناصر ✓'**
  String brainDumpApprovedCount(Object count);

  /// No description provided for @brainDumpTimeNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get brainDumpTimeNow;

  /// No description provided for @brainDumpTimeMinsAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} د'**
  String brainDumpTimeMinsAgo(Object count);

  /// No description provided for @brainDumpTimeHoursAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {count} س'**
  String brainDumpTimeHoursAgo(Object count);

  /// No description provided for @brainDumpBtnSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get brainDumpBtnSave;

  /// No description provided for @brainDumpBtnAnalyzing.
  ///
  /// In ar, this message translates to:
  /// **'جاري الفرز…'**
  String get brainDumpBtnAnalyzing;

  /// No description provided for @brainDumpBtnSmartTriageAi.
  ///
  /// In ar, this message translates to:
  /// **'فرز ذكي (AI)'**
  String get brainDumpBtnSmartTriageAi;

  /// No description provided for @brainDumpBtnSmartTriage.
  ///
  /// In ar, this message translates to:
  /// **'فرز ذكي'**
  String get brainDumpBtnSmartTriage;

  /// No description provided for @brainDumpSuggestionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'مقترح التوزيع ({count})'**
  String brainDumpSuggestionsTitle(Object count);

  /// No description provided for @brainDumpSourceAi.
  ///
  /// In ar, this message translates to:
  /// **'ذكاء اصطناعي'**
  String get brainDumpSourceAi;

  /// No description provided for @brainDumpSourceFallback.
  ///
  /// In ar, this message translates to:
  /// **'محلي (تعذر AI)'**
  String get brainDumpSourceFallback;

  /// No description provided for @brainDumpSourceLocal.
  ///
  /// In ar, this message translates to:
  /// **'فرز محلي فوري'**
  String get brainDumpSourceLocal;

  /// No description provided for @brainDumpBtnApplying.
  ///
  /// In ar, this message translates to:
  /// **'جاري التوزيع…'**
  String get brainDumpBtnApplying;

  /// No description provided for @brainDumpBtnApplyAll.
  ///
  /// In ar, this message translates to:
  /// **'اعتماد وتوزيع الكل ({count})'**
  String brainDumpBtnApplyAll(Object count);

  /// No description provided for @brainDumpInboxEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'صندوق الانتظار فارغ'**
  String get brainDumpInboxEmptyTitle;

  /// No description provided for @brainDumpInboxEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كل ما تحفظه مؤقتاً من تبويب «تفريغ سريع» سيظهر هنا لتفرزه بهدوء.'**
  String get brainDumpInboxEmptySubtitle;

  /// No description provided for @brainDumpInboxTriageAll.
  ///
  /// In ar, this message translates to:
  /// **'فرز الكل معاً ({count})'**
  String brainDumpInboxTriageAll(Object count);

  /// No description provided for @brainDumpInboxDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف العنصر.'**
  String get brainDumpInboxDeleted;

  /// No description provided for @brainDumpInboxApprove.
  ///
  /// In ar, this message translates to:
  /// **'اعتماد'**
  String get brainDumpInboxApprove;

  /// No description provided for @brainDumpInboxTriage.
  ///
  /// In ar, this message translates to:
  /// **'فرز'**
  String get brainDumpInboxTriage;

  /// No description provided for @brainDumpEditSavedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل النص المحفوظ'**
  String get brainDumpEditSavedTitle;

  /// No description provided for @triageKindTask.
  ///
  /// In ar, this message translates to:
  /// **'مهمة'**
  String get triageKindTask;

  /// No description provided for @triageKindContact.
  ///
  /// In ar, this message translates to:
  /// **'تواصل'**
  String get triageKindContact;

  /// No description provided for @triageKindThought.
  ///
  /// In ar, this message translates to:
  /// **'خاطرة'**
  String get triageKindThought;

  /// No description provided for @triageKindThoughtFull.
  ///
  /// In ar, this message translates to:
  /// **'خاطرة / تأمل'**
  String get triageKindThoughtFull;

  /// No description provided for @triageNoPrayer.
  ///
  /// In ar, this message translates to:
  /// **'بدون صلاة'**
  String get triageNoPrayer;

  /// No description provided for @triageNoPrayerLong.
  ///
  /// In ar, this message translates to:
  /// **'بدون ربط بصلاة'**
  String get triageNoPrayerLong;

  /// No description provided for @triageBeforePrayer.
  ///
  /// In ar, this message translates to:
  /// **'قبل {phase}'**
  String triageBeforePrayer(Object phase);

  /// No description provided for @triageAfterPrayer.
  ///
  /// In ar, this message translates to:
  /// **'بعد {phase}'**
  String triageAfterPrayer(Object phase);

  /// No description provided for @triageScheduleDaily.
  ///
  /// In ar, this message translates to:
  /// **'يومي'**
  String get triageScheduleDaily;

  /// No description provided for @triageScheduleWeekly.
  ///
  /// In ar, this message translates to:
  /// **'أسبوعي'**
  String get triageScheduleWeekly;

  /// No description provided for @triageScheduleWeeklyCount.
  ///
  /// In ar, this message translates to:
  /// **'أسبوعي ({count})'**
  String triageScheduleWeeklyCount(Object count);

  /// No description provided for @triageScheduleWeeklyPick.
  ///
  /// In ar, this message translates to:
  /// **'أسبوعي (اختر الأيام)'**
  String get triageScheduleWeeklyPick;

  /// No description provided for @triageScheduleMonthly.
  ///
  /// In ar, this message translates to:
  /// **'شهري'**
  String get triageScheduleMonthly;

  /// No description provided for @triageScheduleOpen.
  ///
  /// In ar, this message translates to:
  /// **'مفتوح'**
  String get triageScheduleOpen;

  /// No description provided for @triageScheduleOpenLong.
  ///
  /// In ar, this message translates to:
  /// **'مفتوح (بلا موعد)'**
  String get triageScheduleOpenLong;

  /// No description provided for @triageScheduleTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'غداً'**
  String get triageScheduleTomorrow;

  /// No description provided for @triageScheduleTodayOnce.
  ///
  /// In ar, this message translates to:
  /// **'اليوم (مرة واحدة)'**
  String get triageScheduleTodayOnce;

  /// No description provided for @triageScheduleTomorrowOnce.
  ///
  /// In ar, this message translates to:
  /// **'غداً (مرة واحدة)'**
  String get triageScheduleTomorrowOnce;

  /// No description provided for @triageProjectLabel.
  ///
  /// In ar, this message translates to:
  /// **'مشروع'**
  String get triageProjectLabel;

  /// No description provided for @triageNoProject.
  ///
  /// In ar, this message translates to:
  /// **'بدون مشروع'**
  String get triageNoProject;

  /// No description provided for @triageCreateProject.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء مشروع جديد'**
  String get triageCreateProject;

  /// No description provided for @triageProjectNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم المشروع…'**
  String get triageProjectNameHint;

  /// No description provided for @triageEditTextTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل النص'**
  String get triageEditTextTitle;

  /// No description provided for @triageEditTextHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب النص…'**
  String get triageEditTextHint;

  /// No description provided for @weekdaySatShort.
  ///
  /// In ar, this message translates to:
  /// **'س'**
  String get weekdaySatShort;

  /// No description provided for @weekdaySunShort.
  ///
  /// In ar, this message translates to:
  /// **'ح'**
  String get weekdaySunShort;

  /// No description provided for @weekdayMonShort.
  ///
  /// In ar, this message translates to:
  /// **'ن'**
  String get weekdayMonShort;

  /// No description provided for @weekdayTueShort.
  ///
  /// In ar, this message translates to:
  /// **'ث'**
  String get weekdayTueShort;

  /// No description provided for @weekdayWedShort.
  ///
  /// In ar, this message translates to:
  /// **'ر'**
  String get weekdayWedShort;

  /// No description provided for @weekdayThuShort.
  ///
  /// In ar, this message translates to:
  /// **'خ'**
  String get weekdayThuShort;

  /// No description provided for @weekdayFriShort.
  ///
  /// In ar, this message translates to:
  /// **'ج'**
  String get weekdayFriShort;

  /// No description provided for @focusStartRibatTitle.
  ///
  /// In ar, this message translates to:
  /// **'رباط {context}'**
  String focusStartRibatTitle(Object context);

  /// No description provided for @focusStartUntilPrayerTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرباط حتى {prayer}'**
  String focusStartUntilPrayerTitle(Object prayer);

  /// No description provided for @focusStartSessionDefault.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تركيز'**
  String get focusStartSessionDefault;

  /// No description provided for @focusStartPomodoroPrefix.
  ///
  /// In ar, this message translates to:
  /// **'بومودورو: {context}'**
  String focusStartPomodoroPrefix(Object context);

  /// No description provided for @focusStartPomodoroDefault.
  ///
  /// In ar, this message translates to:
  /// **'بومودورو تركيز'**
  String get focusStartPomodoroDefault;

  /// No description provided for @focusStartOpenDefault.
  ///
  /// In ar, this message translates to:
  /// **'تركيز مفتوح'**
  String get focusStartOpenDefault;

  /// No description provided for @focusStartButton.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التركيز الآن'**
  String get focusStartButton;

  /// No description provided for @focusTodaySummaryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تبدأ جلسة تركيز اليوم بعد'**
  String get focusTodaySummaryEmpty;

  /// No description provided for @focusTodaySummaryCount.
  ///
  /// In ar, this message translates to:
  /// **'إنجاز اليوم: {count} جلسات · {minutes} د تركيز'**
  String focusTodaySummaryCount(Object count, Object minutes);

  /// No description provided for @focusLinkButtonDefault.
  ///
  /// In ar, this message translates to:
  /// **'ربط الجلسة بمهمة أو مشروع'**
  String get focusLinkButtonDefault;

  /// No description provided for @focusLinkTasksTab.
  ///
  /// In ar, this message translates to:
  /// **'مهام اليوم ({count})'**
  String focusLinkTasksTab(Object count);

  /// No description provided for @focusLinkProjectsTab.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع ({count})'**
  String focusLinkProjectsTab(Object count);

  /// No description provided for @focusLinkNoTasks.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام مسجلة لهذا اليوم'**
  String get focusLinkNoTasks;

  /// No description provided for @focusLinkNoProjects.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مشاريع مضافة بعد'**
  String get focusLinkNoProjects;

  /// No description provided for @focusLinkGoalPrefix.
  ///
  /// In ar, this message translates to:
  /// **'هدف: {target} {unit}'**
  String focusLinkGoalPrefix(Object target, Object unit);

  /// No description provided for @focusLinkGoalTimeHint.
  ///
  /// In ar, this message translates to:
  /// **' (تحديث زمني تلقائي)'**
  String get focusLinkGoalTimeHint;

  /// No description provided for @focusLinkGoalLogHint.
  ///
  /// In ar, this message translates to:
  /// **' (توثيق في السجل)'**
  String get focusLinkGoalLogHint;

  /// No description provided for @focusLinkDailyTaskFallback.
  ///
  /// In ar, this message translates to:
  /// **'مهمة يومية'**
  String get focusLinkDailyTaskFallback;

  /// No description provided for @focusLinkProjectCountOne.
  ///
  /// In ar, this message translates to:
  /// **'{count} نشاط مرتبط'**
  String focusLinkProjectCountOne(Object count);

  /// No description provided for @focusLinkProjectCountMany.
  ///
  /// In ar, this message translates to:
  /// **'{count} أنشطة مرتبطة'**
  String focusLinkProjectCountMany(Object count);

  /// No description provided for @focusLinkedProjectLabel.
  ///
  /// In ar, this message translates to:
  /// **'مشروع مرتبط'**
  String get focusLinkedProjectLabel;

  /// No description provided for @focusLinkedTaskLabel.
  ///
  /// In ar, this message translates to:
  /// **'مهمة مرتبطة'**
  String get focusLinkedTaskLabel;

  /// No description provided for @focusUnlinkTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الربط'**
  String get focusUnlinkTooltip;

  /// No description provided for @focusPreset15m.
  ///
  /// In ar, this message translates to:
  /// **'15د'**
  String get focusPreset15m;

  /// No description provided for @focusPreset25mPomo.
  ///
  /// In ar, this message translates to:
  /// **'25د بومودورو'**
  String get focusPreset25mPomo;

  /// No description provided for @focusPreset45m.
  ///
  /// In ar, this message translates to:
  /// **'45د'**
  String get focusPreset45m;

  /// No description provided for @focusPreset1h.
  ///
  /// In ar, this message translates to:
  /// **'1س'**
  String get focusPreset1h;

  /// No description provided for @focusPreset1h30m.
  ///
  /// In ar, this message translates to:
  /// **'1س 30د'**
  String get focusPreset1h30m;

  /// No description provided for @focusPreset2h.
  ///
  /// In ar, this message translates to:
  /// **'2س'**
  String get focusPreset2h;

  /// No description provided for @focusCustomDurationTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد مدة الجلسة'**
  String get focusCustomDurationTitle;

  /// No description provided for @focusUnitHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات'**
  String get focusUnitHours;

  /// No description provided for @focusUnitMinutes.
  ///
  /// In ar, this message translates to:
  /// **'دقائق'**
  String get focusUnitMinutes;

  /// No description provided for @focusUnitSeconds.
  ///
  /// In ar, this message translates to:
  /// **'ثوانٍ'**
  String get focusUnitSeconds;

  /// No description provided for @focusApplyDuration.
  ///
  /// In ar, this message translates to:
  /// **'اعتماد المدة'**
  String get focusApplyDuration;

  /// No description provided for @focusCustomizeDurationBtn.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص الساعات والدقائق والثواني'**
  String get focusCustomizeDurationBtn;

  /// No description provided for @focusHeaderActiveDefault.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تركيز جارية'**
  String get focusHeaderActiveDefault;

  /// No description provided for @focusHeaderUntilPrayer.
  ///
  /// In ar, this message translates to:
  /// **'الرباط حتى صلاة {prayer}'**
  String focusHeaderUntilPrayer(Object prayer);

  /// No description provided for @focusHeaderUntilAdhan.
  ///
  /// In ar, this message translates to:
  /// **'الرباط حتى الأذان'**
  String get focusHeaderUntilAdhan;

  /// No description provided for @focusHeaderOpenStopwatch.
  ///
  /// In ar, this message translates to:
  /// **'ساعة إيقاف حرة'**
  String get focusHeaderOpenStopwatch;

  /// No description provided for @focusHeaderPomodoroSmart.
  ///
  /// In ar, this message translates to:
  /// **'بومودورو ذكي (25د تركيز + 5د راحة)'**
  String get focusHeaderPomodoroSmart;

  /// No description provided for @focusHeaderCustomTimer.
  ///
  /// In ar, this message translates to:
  /// **'مؤقت مخصص'**
  String get focusHeaderCustomTimer;

  /// No description provided for @focusSubOpenActive.
  ///
  /// In ar, this message translates to:
  /// **'وقت مفتوح — استمر بالتركيز حتى تنهي المهمة'**
  String get focusSubOpenActive;

  /// No description provided for @focusSubPausedHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط استئناف للمتابعة'**
  String get focusSubPausedHint;

  /// No description provided for @focusSubActiveNow.
  ///
  /// In ar, this message translates to:
  /// **'جلسة نشطة الآن'**
  String get focusSubActiveNow;

  /// No description provided for @focusSubAdhanDuration.
  ///
  /// In ar, this message translates to:
  /// **'الأذان {time} · المدة: {duration}'**
  String focusSubAdhanDuration(Object duration, Object time);

  /// No description provided for @focusSubOpenIdle.
  ///
  /// In ar, this message translates to:
  /// **'يحسب الوقت المنقضي تصاعدياً بدون حد زمني'**
  String get focusSubOpenIdle;

  /// No description provided for @focusSubSelectedDuration.
  ///
  /// In ar, this message translates to:
  /// **'المدة المحددة: {duration}'**
  String focusSubSelectedDuration(Object duration);

  /// No description provided for @focusShortHour.
  ///
  /// In ar, this message translates to:
  /// **'{n} س'**
  String focusShortHour(Object n);

  /// No description provided for @focusShortMinute.
  ///
  /// In ar, this message translates to:
  /// **'{n} د'**
  String focusShortMinute(Object n);

  /// No description provided for @focusShortSecond.
  ///
  /// In ar, this message translates to:
  /// **'{n} ث'**
  String focusShortSecond(Object n);

  /// No description provided for @statsYourConsistency.
  ///
  /// In ar, this message translates to:
  /// **'التزامك'**
  String get statsYourConsistency;

  /// No description provided for @statsWeeklyConsistencyTitle.
  ///
  /// In ar, this message translates to:
  /// **'معدل الالتزام الأسبوعي'**
  String get statsWeeklyConsistencyTitle;

  /// No description provided for @statsNoDueThisWeek.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام مجدولة هذا الأسبوع بعد'**
  String get statsNoDueThisWeek;

  /// No description provided for @statsDoneOfDue.
  ///
  /// In ar, this message translates to:
  /// **'أنجزت {done} من أصل {due} مهمة مستحقة'**
  String statsDoneOfDue(Object done, Object due);

  /// No description provided for @statsStreakDays.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة الثبات: {count} يوم'**
  String statsStreakDays(Object count);

  /// No description provided for @statsSmartInsightsTitle.
  ///
  /// In ar, this message translates to:
  /// **'نظرة ذكية'**
  String get statsSmartInsightsTitle;

  /// No description provided for @statsMostProductiveTime.
  ///
  /// In ar, this message translates to:
  /// **'أكثر الأوقات بركة وإنتاجية: {phase}'**
  String statsMostProductiveTime(Object phase);

  /// No description provided for @statsMostSkippedHint.
  ///
  /// In ar, this message translates to:
  /// **'الأكثر تخطياً: «{title}» — جرّب تقليص هدفه أو تغيير وقته'**
  String statsMostSkippedHint(Object title);

  /// No description provided for @statsWeeklyPulseTitle.
  ///
  /// In ar, this message translates to:
  /// **'نبض الأسبوع'**
  String get statsWeeklyPulseTitle;

  /// No description provided for @statsWeeklyActivitiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'أنشطة الأسبوع'**
  String get statsWeeklyActivitiesTitle;

  /// No description provided for @statsMonthPrefix.
  ///
  /// In ar, this message translates to:
  /// **'الشهر: {count}'**
  String statsMonthPrefix(Object count);

  /// No description provided for @statsFocusMinutesTitle.
  ///
  /// In ar, this message translates to:
  /// **'دقائق التركيز'**
  String get statsFocusMinutesTitle;

  /// No description provided for @statsSessionsCompleted.
  ///
  /// In ar, this message translates to:
  /// **'{count} جلسات مكتملة'**
  String statsSessionsCompleted(Object count);

  /// No description provided for @statsMonthlyReflectionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأملات الشهر'**
  String get statsMonthlyReflectionsTitle;

  /// No description provided for @statsMonthlyReflectionsSub.
  ///
  /// In ar, this message translates to:
  /// **'تدوين ومراجعة'**
  String get statsMonthlyReflectionsSub;

  /// No description provided for @statsIndependentTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأنشطة الحرة'**
  String get statsIndependentTitle;

  /// No description provided for @statsIndependentSub.
  ///
  /// In ar, this message translates to:
  /// **'مهام خارج الصلوات'**
  String get statsIndependentSub;

  /// No description provided for @statsPrayerDistributionTitle.
  ///
  /// In ar, this message translates to:
  /// **'توزيع الإنجاز حسب الصلوات'**
  String get statsPrayerDistributionTitle;

  /// No description provided for @statsScopeProjects.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع'**
  String get statsScopeProjects;

  /// No description provided for @statsScopeActivities.
  ///
  /// In ar, this message translates to:
  /// **'الأنشطة'**
  String get statsScopeActivities;

  /// No description provided for @statsNoProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مشاريع بعد'**
  String get statsNoProjectsTitle;

  /// No description provided for @statsNoProjectsSub.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ مشروعاً أو اربط أنشطتك بمشاريع لتظهر إحصائياتها هنا.'**
  String get statsNoProjectsSub;

  /// No description provided for @statsProjectWeeklySummary.
  ///
  /// In ar, this message translates to:
  /// **'{total} مهام • أنجزت {done} من {due} هذا الأسبوع'**
  String statsProjectWeeklySummary(Object done, Object due, Object total);

  /// No description provided for @statsProjectMonthlyTotal.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الشهر: {count} إنجاز'**
  String statsProjectMonthlyTotal(Object count);

  /// No description provided for @statsProjectGroupsDistribution.
  ///
  /// In ar, this message translates to:
  /// **'توزيع الإنجاز حسب الجوانب'**
  String get statsProjectGroupsDistribution;

  /// No description provided for @statsNoActivitiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أنشطة بعد'**
  String get statsNoActivitiesTitle;

  /// No description provided for @statsNoActivitiesSub.
  ///
  /// In ar, this message translates to:
  /// **'أضف نشاطاً أو عادة يومية لمتابعة إحصائياتها التفصيلية هنا.'**
  String get statsNoActivitiesSub;

  /// No description provided for @statsSearchActivityHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم النشاط...'**
  String get statsSearchActivityHint;

  /// No description provided for @statsSearchActivityShortHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن نشاط…'**
  String get statsSearchActivityShortHint;

  /// No description provided for @statsNoMatchingActivitiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أنشطة مطابقة للبحث'**
  String get statsNoMatchingActivitiesTitle;

  /// No description provided for @statsNoMatchingActivitiesSub.
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمات بحث مختلفة أو امسح مربع البحث.'**
  String get statsNoMatchingActivitiesSub;

  /// No description provided for @statsActivityWeeklyDone.
  ///
  /// In ar, this message translates to:
  /// **'أنجزت {done} من {due} هذا الأسبوع'**
  String statsActivityWeeklyDone(Object done, Object due);

  /// No description provided for @statsTotalCompletedAllTime.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الإنجاز: {count}'**
  String statsTotalCompletedAllTime(Object count);

  /// No description provided for @statsTotalSkippedAllTime.
  ///
  /// In ar, this message translates to:
  /// **'التخطي: {count}'**
  String statsTotalSkippedAllTime(Object count);

  /// No description provided for @statsWeeklyNumericProgress.
  ///
  /// In ar, this message translates to:
  /// **'التقدم الرقمي هذا الأسبوع'**
  String get statsWeeklyNumericProgress;

  /// No description provided for @projectGroupAddTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة جانب أو مجموعة'**
  String get projectGroupAddTitle;

  /// No description provided for @projectGroupNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المجموعة *'**
  String get projectGroupNameLabel;

  /// No description provided for @projectGroupNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: الجانب التقني، التسويق...'**
  String get projectGroupNameHint;

  /// No description provided for @projectGroupDescLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوصف (اختياري)'**
  String get projectGroupDescLabel;

  /// No description provided for @projectGroupDescHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: كل ما يتعلق بالبرمجة والتطوير...'**
  String get projectGroupDescHint;

  /// No description provided for @projectGroupAdding.
  ///
  /// In ar, this message translates to:
  /// **'جاري الإضافة…'**
  String get projectGroupAdding;

  /// No description provided for @projectGroupAddBtn.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get projectGroupAddBtn;

  /// No description provided for @projectRenameEmptyErr.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال اسم المشروع الجديد.'**
  String get projectRenameEmptyErr;

  /// No description provided for @projectRenameDuplicateErr.
  ///
  /// In ar, this message translates to:
  /// **'يوجد مشروع آخر بهذا الاسم بالفعل.'**
  String get projectRenameDuplicateErr;

  /// No description provided for @projectRenameFailedErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تعديل اسم المشروع. حاول مرة أخرى.'**
  String get projectRenameFailedErr;

  /// No description provided for @projectRenameTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل اسم المشروع'**
  String get projectRenameTitle;

  /// No description provided for @projectRenameNewLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الجديد'**
  String get projectRenameNewLabel;

  /// No description provided for @projectRenameSaving.
  ///
  /// In ar, this message translates to:
  /// **'جاري الحفظ…'**
  String get projectRenameSaving;

  /// No description provided for @projectDeleteWithTasksDone.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المشروع بجميع مهامه.'**
  String get projectDeleteWithTasksDone;

  /// No description provided for @projectDeleteKeepTasksDone.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المشروع والاحتفاظ بمهامه كمهام عامة.'**
  String get projectDeleteKeepTasksDone;

  /// No description provided for @projectDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف \"{name}\"'**
  String projectDeleteTitle(Object name);

  /// No description provided for @projectDeleteChooseMsg.
  ///
  /// In ar, this message translates to:
  /// **'اختر ما تريد فعله بمهام هذا المشروع:'**
  String get projectDeleteChooseMsg;

  /// No description provided for @projectDeleteKeepTasksBtn.
  ///
  /// In ar, this message translates to:
  /// **'حذف المشروع وفك ارتباط المهام'**
  String get projectDeleteKeepTasksBtn;

  /// No description provided for @projectDeleteDeleting.
  ///
  /// In ar, this message translates to:
  /// **'جاري الحذف…'**
  String get projectDeleteDeleting;

  /// No description provided for @projectDeleteAllTasksBtn.
  ///
  /// In ar, this message translates to:
  /// **'حذف المشروع مع جميع مهامه'**
  String get projectDeleteAllTasksBtn;

  /// No description provided for @activityRepOnce.
  ///
  /// In ar, this message translates to:
  /// **'مرة واحدة'**
  String get activityRepOnce;

  /// No description provided for @activityRepOpenLong.
  ///
  /// In ar, this message translates to:
  /// **'مفتوحة (حتى الإتمام)'**
  String get activityRepOpenLong;

  /// No description provided for @activityUndoDone.
  ///
  /// In ar, this message translates to:
  /// **'التراجع عن الإنجاز'**
  String get activityUndoDone;

  /// No description provided for @activityMarkDone.
  ///
  /// In ar, this message translates to:
  /// **'تم الإنجاز'**
  String get activityMarkDone;

  /// No description provided for @activityAddProgress.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تقدم'**
  String get activityAddProgress;

  /// No description provided for @activityUnskip.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التخطي'**
  String get activityUnskip;

  /// No description provided for @activitySkipToday.
  ///
  /// In ar, this message translates to:
  /// **'تخطي اليوم'**
  String get activitySkipToday;

  /// No description provided for @activityEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل النشاط'**
  String get activityEdit;

  /// No description provided for @activityDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف النشاط'**
  String get activityDelete;

  /// No description provided for @activityDoneSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إنجاز \"{title}\" ✓'**
  String activityDoneSnack(Object title);

  /// No description provided for @activityUndoneSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم التراجع عن إنجاز \"{title}\"'**
  String activityUndoneSnack(Object title);

  /// No description provided for @activityProgressAddedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة {value} {unit} إلى \"{title}\"'**
  String activityProgressAddedSnack(Object title, Object unit, Object value);

  /// No description provided for @activitySkippedTodaySnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تخطي «{title}» لليوم.'**
  String activitySkippedTodaySnack(Object title);

  /// No description provided for @activityStoppedFutureSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف «{title}» للمستقبل.'**
  String activityStoppedFutureSnack(Object title);

  /// No description provided for @activityDeletedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف «{title}».'**
  String activityDeletedSnack(Object title);

  /// No description provided for @activityFreeTask.
  ///
  /// In ar, this message translates to:
  /// **'نشاط حر'**
  String get activityFreeTask;

  /// No description provided for @activityNewTitle.
  ///
  /// In ar, this message translates to:
  /// **'نشاط جديد'**
  String get activityNewTitle;

  /// No description provided for @activityTemplatesBtn.
  ///
  /// In ar, this message translates to:
  /// **'قوالب'**
  String get activityTemplatesBtn;

  /// No description provided for @activityAddPastNotice.
  ///
  /// In ar, this message translates to:
  /// **'سيُضاف هذا النشاط إلى سجل يوم {date}'**
  String activityAddPastNotice(Object date);

  /// No description provided for @activityAddFutureNotice.
  ///
  /// In ar, this message translates to:
  /// **'سيُضاف هذا النشاط ليبدأ من يوم {date}'**
  String activityAddFutureNotice(Object date);

  /// No description provided for @activityTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم النشاط أو المهمة…'**
  String get activityTitleHint;

  /// No description provided for @activityNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات إضافية أو نية خاصة (اختياري)'**
  String get activityNotesHint;

  /// No description provided for @activitySectionPrayerTime.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة والتوقيت'**
  String get activitySectionPrayerTime;

  /// No description provided for @activityAfterPrayer.
  ///
  /// In ar, this message translates to:
  /// **'بعد الصلاة'**
  String get activityAfterPrayer;

  /// No description provided for @activityBeforePrayer.
  ///
  /// In ar, this message translates to:
  /// **'قبل الصلاة'**
  String get activityBeforePrayer;

  /// No description provided for @activityFreeTimeTitle.
  ///
  /// In ar, this message translates to:
  /// **'وقت النشاط الحر'**
  String get activityFreeTimeTitle;

  /// No description provided for @activitySectionRepeat.
  ///
  /// In ar, this message translates to:
  /// **'معدل التكرار'**
  String get activitySectionRepeat;

  /// No description provided for @activitySectionExtra.
  ///
  /// In ar, this message translates to:
  /// **'خيارات إضافية'**
  String get activitySectionExtra;

  /// No description provided for @activityMeasurableTitle.
  ///
  /// In ar, this message translates to:
  /// **'هدف رقمي قابل للقياس'**
  String get activityMeasurableTitle;

  /// No description provided for @activityMeasurableSub.
  ///
  /// In ar, this message translates to:
  /// **'مثال: 20 صفحة، 15 دقيقة'**
  String get activityMeasurableSub;

  /// No description provided for @activityCustomReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'تذكير مخصص'**
  String get activityCustomReminderTitle;

  /// No description provided for @activityCustomReminderTimeTitle.
  ///
  /// In ar, this message translates to:
  /// **'وقت التذكير المخصص'**
  String get activityCustomReminderTimeTitle;

  /// No description provided for @activityCustomReminderValue.
  ///
  /// In ar, this message translates to:
  /// **'الساعة {time}  (تعديل)'**
  String activityCustomReminderValue(Object time);

  /// No description provided for @activityLinkProjectTitle.
  ///
  /// In ar, this message translates to:
  /// **'الربط بمشروع'**
  String get activityLinkProjectTitle;

  /// No description provided for @activityAppearanceTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأيقونة واللون'**
  String get activityAppearanceTitle;

  /// No description provided for @activityOpenRepeatDesc.
  ///
  /// In ar, this message translates to:
  /// **'مهمة مفتوحة — تبقى ظاهرة يومياً حتى تُتمّها دون ارتباط بيوم'**
  String get activityOpenRepeatDesc;

  /// No description provided for @activityOnceRepeatDate.
  ///
  /// In ar, this message translates to:
  /// **'سيظهر في: {date}'**
  String activityOnceRepeatDate(Object date);

  /// No description provided for @wordBefore.
  ///
  /// In ar, this message translates to:
  /// **'قبل'**
  String get wordBefore;

  /// No description provided for @wordAfter.
  ///
  /// In ar, this message translates to:
  /// **'بعد'**
  String get wordAfter;

  /// No description provided for @projectRenamedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تعديل اسم المشروع إلى «{name}».'**
  String projectRenamedSnack(Object name);

  /// No description provided for @projectNotFound.
  ///
  /// In ar, this message translates to:
  /// **'المشروع غير موجود أو تم حذفه.'**
  String get projectNotFound;

  /// No description provided for @projectAddExistingTasks.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مهام حالية'**
  String get projectAddExistingTasks;

  /// No description provided for @projectDeleteMenuLabel.
  ///
  /// In ar, this message translates to:
  /// **'حذف المشروع'**
  String get projectDeleteMenuLabel;

  /// No description provided for @projectEmptyGroupsTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد جوانب أو مجموعات بعد في هذا المشروع'**
  String get projectEmptyGroupsTitle;

  /// No description provided for @projectEmptyGroupsSub.
  ///
  /// In ar, this message translates to:
  /// **'أضف أول جانب لتنظيم مهام المشروع بداخله'**
  String get projectEmptyGroupsSub;

  /// No description provided for @projectGeneralTasks.
  ///
  /// In ar, this message translates to:
  /// **'مهام عامة'**
  String get projectGeneralTasks;

  /// No description provided for @projectGeneralTasksSub.
  ///
  /// In ar, this message translates to:
  /// **'مهام غير مرتبطة بجانب معين'**
  String get projectGeneralTasksSub;

  /// No description provided for @projectTaskAddedTo.
  ///
  /// In ar, this message translates to:
  /// **'أُضيفت المهمة إلى {target} بنجاح.'**
  String projectTaskAddedTo(Object target);

  /// No description provided for @projectGroupRenamedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تعديل اسم الجانب إلى «{name}»'**
  String projectGroupRenamedSnack(Object name);

  /// No description provided for @projectGroupDeletedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف الجانب ونقل مهامه إلى المهام العامة.'**
  String get projectGroupDeletedSnack;

  /// No description provided for @projectGroupEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل اسم الجانب'**
  String get projectGroupEditTitle;

  /// No description provided for @projectGroupNewNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم الجانب الجديد…'**
  String get projectGroupNewNameHint;

  /// No description provided for @projectGroupDeleteTooltip.
  ///
  /// In ar, this message translates to:
  /// **'حذف الجانب (الاحتفاظ بالمهام)'**
  String get projectGroupDeleteTooltip;

  /// No description provided for @projectAddNewGroupCard.
  ///
  /// In ar, this message translates to:
  /// **'إضافة جانب أو مجموعة جديدة'**
  String get projectAddNewGroupCard;

  /// No description provided for @bulkAssignPickProjectErr.
  ///
  /// In ar, this message translates to:
  /// **'اختر مشروعاً أو اكتب اسم مشروع جديد أولاً.'**
  String get bulkAssignPickProjectErr;

  /// No description provided for @bulkAssignPickTaskErr.
  ///
  /// In ar, this message translates to:
  /// **'اختر مهمة واحدة على الأقل لنقلها.'**
  String get bulkAssignPickTaskErr;

  /// No description provided for @bulkAssignDoneSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم نقل {count} مهام إلى مشروع «{project}».'**
  String bulkAssignDoneSnack(Object count, Object project);

  /// No description provided for @bulkAssignTitle.
  ///
  /// In ar, this message translates to:
  /// **'توزيع المهام على مشروع'**
  String get bulkAssignTitle;

  /// No description provided for @bulkAssignSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر المهام وانقلها دفعة واحدة مع حفظ سجلها'**
  String get bulkAssignSubtitle;

  /// No description provided for @bulkAssignTargetProject.
  ///
  /// In ar, this message translates to:
  /// **'المشروع المستهدف'**
  String get bulkAssignTargetProject;

  /// No description provided for @bulkAssignNewProject.
  ///
  /// In ar, this message translates to:
  /// **'مشروع جديد'**
  String get bulkAssignNewProject;

  /// No description provided for @bulkAssignNewProjectHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم المشروع الجديد (مثال: حفظ القرآن)'**
  String get bulkAssignNewProjectHint;

  /// No description provided for @bulkAssignGroupLabel.
  ///
  /// In ar, this message translates to:
  /// **'المجموعة داخل المشروع'**
  String get bulkAssignGroupLabel;

  /// No description provided for @bulkAssignSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مهمة أو مشروع...'**
  String get bulkAssignSearchHint;

  /// No description provided for @bulkAssignClearUnassigned.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء غير المصنفة'**
  String get bulkAssignClearUnassigned;

  /// No description provided for @bulkAssignUnassignedCount.
  ///
  /// In ar, this message translates to:
  /// **'غير المصنفة ({count})'**
  String bulkAssignUnassignedCount(Object count);

  /// No description provided for @bulkAssignClearAll.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الكل'**
  String get bulkAssignClearAll;

  /// No description provided for @bulkAssignSelectAll.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل'**
  String get bulkAssignSelectAll;

  /// No description provided for @bulkAssignSelectedCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} محددة'**
  String bulkAssignSelectedCount(Object count);

  /// No description provided for @bulkAssignEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام متاحة للنقل حالياً'**
  String get bulkAssignEmpty;

  /// No description provided for @bulkAssignMoving.
  ///
  /// In ar, this message translates to:
  /// **'جاري النقل...'**
  String get bulkAssignMoving;

  /// No description provided for @bulkAssignChooseTasks.
  ///
  /// In ar, this message translates to:
  /// **'اختر المهام للنقل'**
  String get bulkAssignChooseTasks;

  /// No description provided for @bulkAssignMoveCount.
  ///
  /// In ar, this message translates to:
  /// **'نقل ({count}) إلى المشروع'**
  String bulkAssignMoveCount(Object count);

  /// No description provided for @tplFilterLinkedPrayer.
  ///
  /// In ar, this message translates to:
  /// **'مرتبط بالصلاة'**
  String get tplFilterLinkedPrayer;

  /// No description provided for @tplFilterMeasurable.
  ///
  /// In ar, this message translates to:
  /// **'بهدف كمي'**
  String get tplFilterMeasurable;

  /// No description provided for @tplFilterPeriodic.
  ///
  /// In ar, this message translates to:
  /// **'أسبوعي وشهري'**
  String get tplFilterPeriodic;

  /// No description provided for @tplTitle.
  ///
  /// In ar, this message translates to:
  /// **'قوالب الأنشطة الجاهزة'**
  String get tplTitle;

  /// No description provided for @tplSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر قالباً لبدء رحلتك بسهولة أو عدّل عليه'**
  String get tplSubtitle;

  /// No description provided for @tplSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن ورد، سنة، عمل عميق، صدقة، نوم...'**
  String get tplSearchHint;

  /// No description provided for @tplNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد قوالب مطابقة للبحث'**
  String get tplNoResults;

  /// No description provided for @tplFreeTaskBadge.
  ///
  /// In ar, this message translates to:
  /// **'مهمة حرة'**
  String get tplFreeTaskBadge;

  /// No description provided for @tplCatWorship.
  ///
  /// In ar, this message translates to:
  /// **'العبادات والأذكار'**
  String get tplCatWorship;

  /// No description provided for @tplCatSelfDev.
  ///
  /// In ar, this message translates to:
  /// **'تطوير الذات'**
  String get tplCatSelfDev;

  /// No description provided for @tplCatDigitalCalm.
  ///
  /// In ar, this message translates to:
  /// **'الهدوء الرقمي والنوم'**
  String get tplCatDigitalCalm;

  /// No description provided for @tplCatHealth.
  ///
  /// In ar, this message translates to:
  /// **'الصحة والرياضة'**
  String get tplCatHealth;

  /// No description provided for @tplCatFinance.
  ///
  /// In ar, this message translates to:
  /// **'المال والصدقة'**
  String get tplCatFinance;

  /// No description provided for @tplCatDiet.
  ///
  /// In ar, this message translates to:
  /// **'حمية غذائية ونظام غذائي'**
  String get tplCatDiet;

  /// No description provided for @tplCatRelations.
  ///
  /// In ar, this message translates to:
  /// **'العلاقات'**
  String get tplCatRelations;

  /// No description provided for @tplCatBodyCare.
  ///
  /// In ar, this message translates to:
  /// **'العناية بالصحة والجسد'**
  String get tplCatBodyCare;

  /// No description provided for @tplCatQuitHabits.
  ///
  /// In ar, this message translates to:
  /// **'ترك عادات سيئة'**
  String get tplCatQuitHabits;

  /// No description provided for @tplCatHome.
  ///
  /// In ar, this message translates to:
  /// **'المنزل'**
  String get tplCatHome;

  /// No description provided for @tplCatLifestyle.
  ///
  /// In ar, this message translates to:
  /// **'نمط حياة'**
  String get tplCatLifestyle;

  /// No description provided for @prayerMethodMwl.
  ///
  /// In ar, this message translates to:
  /// **'رابطة العالم الإسلامي'**
  String get prayerMethodMwl;

  /// No description provided for @prayerMethodEgyptian.
  ///
  /// In ar, this message translates to:
  /// **'الهيئة المصرية العامة للمساحة'**
  String get prayerMethodEgyptian;

  /// No description provided for @prayerMethodEgyptianShort.
  ///
  /// In ar, this message translates to:
  /// **'الهيئة المصرية'**
  String get prayerMethodEgyptianShort;

  /// No description provided for @prayerMethodKarachi.
  ///
  /// In ar, this message translates to:
  /// **'جامعة العلوم الإسلامية بكراتشي'**
  String get prayerMethodKarachi;

  /// No description provided for @prayerMethodKarachiShort.
  ///
  /// In ar, this message translates to:
  /// **'كراتشي'**
  String get prayerMethodKarachiShort;

  /// No description provided for @prayerMethodUmmAlQura.
  ///
  /// In ar, this message translates to:
  /// **'أم القرى'**
  String get prayerMethodUmmAlQura;

  /// No description provided for @prayerMethodDubai.
  ///
  /// In ar, this message translates to:
  /// **'دبي'**
  String get prayerMethodDubai;

  /// No description provided for @locGpsDisabled.
  ///
  /// In ar, this message translates to:
  /// **'خدمة الموقع (GPS) مغلقة في الجهاز. فعّلها أو اختر الوضع اليدوي.'**
  String get locGpsDisabled;

  /// No description provided for @locDesktopApprox.
  ///
  /// In ar, this message translates to:
  /// **'تم تفعيل التحديد التلقائي التقريبي لسطح المكتب.'**
  String get locDesktopApprox;

  /// No description provided for @locUnavailableUseManual.
  ///
  /// In ar, this message translates to:
  /// **'خدمة الموقع غير متاحة هنا، استخدم الوضع اليدوي.'**
  String get locUnavailableUseManual;

  /// No description provided for @locPermissionDeniedForever.
  ///
  /// In ar, this message translates to:
  /// **'صلاحية الموقع مرفوضة دائماً. افتح إعدادات التطبيق لتفعيلها.'**
  String get locPermissionDeniedForever;

  /// No description provided for @locPermissionDenied.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم منح صلاحية الموقع.'**
  String get locPermissionDenied;

  /// No description provided for @locUpdatedCoords.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الموقع ({lat}, {lon}) مع الحفاظ على طريقة الحساب والمذهب.'**
  String locUpdatedCoords(Object lat, Object lon);

  /// No description provided for @locUpdatedSchedule.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث جدول المواقيت.'**
  String get locUpdatedSchedule;

  /// No description provided for @locSearchNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يُعثر على موقع. جرّب مدينة، حي، أو دولة.'**
  String get locSearchNotFound;

  /// No description provided for @locSearchFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر البحث عن الموقع. حاول مرة أخرى.'**
  String get locSearchFailed;

  /// No description provided for @locSetSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم ضبط الموقع: {label} • {method}'**
  String locSetSnack(Object label, Object method);

  /// No description provided for @locSourceHeader.
  ///
  /// In ar, this message translates to:
  /// **'مصدر الموقع الجغرافي'**
  String get locSourceHeader;

  /// No description provided for @locModeAuto.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي (GPS)'**
  String get locModeAuto;

  /// No description provided for @locModeManual.
  ///
  /// In ar, this message translates to:
  /// **'تحديد يدوي'**
  String get locModeManual;

  /// No description provided for @locAsrMadhabHeader.
  ///
  /// In ar, this message translates to:
  /// **'المذهب الفقهي لصلاة العصر'**
  String get locAsrMadhabHeader;

  /// No description provided for @locMadhabShafi.
  ///
  /// In ar, this message translates to:
  /// **'الشافعي / الجمهور'**
  String get locMadhabShafi;

  /// No description provided for @locMadhabHanafi.
  ///
  /// In ar, this message translates to:
  /// **'الحنفي'**
  String get locMadhabHanafi;

  /// No description provided for @locMadhabFooter.
  ///
  /// In ar, this message translates to:
  /// **'يؤثر المذهب الفقهي على وقت دخول صلاة العصر فقط (يتأخر قليلاً في المذهب الحنفي).'**
  String get locMadhabFooter;

  /// No description provided for @locMethodHeader.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الحساب الفقهي'**
  String get locMethodHeader;

  /// No description provided for @locMethodFooter.
  ///
  /// In ar, this message translates to:
  /// **'تختلف طرق الحساب في زوايا الفجر والعشاء المعتمدة في كل بلد.'**
  String get locMethodFooter;

  /// No description provided for @locCurrentCoords.
  ///
  /// In ar, this message translates to:
  /// **'الإحداثيات الحالية: {lat}, {lon}'**
  String locCurrentCoords(Object lat, Object lon);

  /// No description provided for @locAutoHint.
  ///
  /// In ar, this message translates to:
  /// **'يتم تحديث المواقيت تلقائياً عند توفر الموقع أو عبر الشبكة.'**
  String get locAutoHint;

  /// No description provided for @locRefreshBtn.
  ///
  /// In ar, this message translates to:
  /// **'تحديث'**
  String get locRefreshBtn;

  /// No description provided for @locNoCityWarning.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم تحديد مدينة بعد — يُستخدم التوقيت الافتراضي مؤقتاً. ابحث عن مدينتك أو اختر من المدن الشائعة.'**
  String get locNoCityWarning;

  /// No description provided for @locSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مدينة أو حي (مثال: أسيوط، مصر)'**
  String get locSearchHint;

  /// No description provided for @locSearching.
  ///
  /// In ar, this message translates to:
  /// **'جاري البحث…'**
  String get locSearching;

  /// No description provided for @locSearchBtn.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get locSearchBtn;

  /// No description provided for @locPopularCitiesBtn.
  ///
  /// In ar, this message translates to:
  /// **'مدن شائعة'**
  String get locPopularCitiesBtn;

  /// No description provided for @locPickResultLabel.
  ///
  /// In ar, this message translates to:
  /// **'اختر النتيجة المناسبة:'**
  String get locPickResultLabel;

  /// No description provided for @notifPlatformUnsupported.
  ///
  /// In ar, this message translates to:
  /// **'التنبيهات المحلية مدعومة على أندرويد وiOS وmacOS فقط.'**
  String get notifPlatformUnsupported;

  /// No description provided for @notifPermissionNeeded.
  ///
  /// In ar, this message translates to:
  /// **'يرجى منح إذن الإشعارات من إعدادات النظام لتفعيل التنبيهات.'**
  String get notifPermissionNeeded;

  /// No description provided for @notifSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'التنبيهات'**
  String get notifSectionTitle;

  /// No description provided for @notifEnableTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الإشعارات'**
  String get notifEnableTitle;

  /// No description provided for @notifEnableSubSupported.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات الأذان والأنشطة المرتبطة بالصلاة'**
  String get notifEnableSubSupported;

  /// No description provided for @notifEnableSubUnsupported.
  ///
  /// In ar, this message translates to:
  /// **'متاح على أجهزة أندرويد وiOS وmacOS'**
  String get notifEnableSubUnsupported;

  /// No description provided for @notifPhasePromptsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات مرحلة بعد الصلاة'**
  String get notifPhasePromptsTitle;

  /// No description provided for @notifPhasePromptsSub.
  ///
  /// In ar, this message translates to:
  /// **'تذكير باختيار نشاطك بعد انتهاء وقت الصلاة'**
  String get notifPhasePromptsSub;

  /// No description provided for @notifExactAlarmTitle.
  ///
  /// In ar, this message translates to:
  /// **'إذن التنبيه في الوقت المحدد'**
  String get notifExactAlarmTitle;

  /// No description provided for @notifExactAlarmSub.
  ///
  /// In ar, this message translates to:
  /// **'لضمان وصول تنبيهات الأذان بدقة في أندرويد'**
  String get notifExactAlarmSub;

  /// No description provided for @notifGranted.
  ///
  /// In ar, this message translates to:
  /// **'ممنوح'**
  String get notifGranted;

  /// No description provided for @notifNeedsEnable.
  ///
  /// In ar, this message translates to:
  /// **'يحتاج تفعيل'**
  String get notifNeedsEnable;

  /// No description provided for @notifBatteryTitle.
  ///
  /// In ar, this message translates to:
  /// **'استثناء تحسين البطارية'**
  String get notifBatteryTitle;

  /// No description provided for @notifBatterySub.
  ///
  /// In ar, this message translates to:
  /// **'يمنع النظام من إيقاف التنبيهات في الخلفية'**
  String get notifBatterySub;

  /// No description provided for @notifEnabled.
  ///
  /// In ar, this message translates to:
  /// **'مفعّل'**
  String get notifEnabled;

  /// No description provided for @notifDisabled.
  ///
  /// In ar, this message translates to:
  /// **'غير مفعّل'**
  String get notifDisabled;

  /// No description provided for @notifPrepHeader.
  ///
  /// In ar, this message translates to:
  /// **'الاستعداد قبل الصلاة'**
  String get notifPrepHeader;

  /// No description provided for @notifQuietModeTitle.
  ///
  /// In ar, this message translates to:
  /// **'وضع الهدوء قبل الصلاة'**
  String get notifQuietModeTitle;

  /// No description provided for @notifQuietModeSub.
  ///
  /// In ar, this message translates to:
  /// **'إرسال تنبيه للاستعداد الذهني قبل دخول الوقت'**
  String get notifQuietModeSub;

  /// No description provided for @notifLeadLabel.
  ///
  /// In ar, this message translates to:
  /// **'التنبيه قبل الصلاة بـ'**
  String get notifLeadLabel;

  /// No description provided for @notifMinutesValue.
  ///
  /// In ar, this message translates to:
  /// **'{n} دقيقة'**
  String notifMinutesValue(Object n);

  /// No description provided for @notifMinShort.
  ///
  /// In ar, this message translates to:
  /// **'{n} د'**
  String notifMinShort(Object n);

  /// No description provided for @notifWindowHeader.
  ///
  /// In ar, this message translates to:
  /// **'نافذة الصلاة'**
  String get notifWindowHeader;

  /// No description provided for @notifSlotDurationTitle.
  ///
  /// In ar, this message translates to:
  /// **'المدة الافتراضية للصلاة'**
  String get notifSlotDurationTitle;

  /// No description provided for @notifSlotDurationFooter.
  ///
  /// In ar, this message translates to:
  /// **'تُستخدم هذه المدة لحساب تنبيهات «بعد الصلاة» للأنشطة المجدولة (الافتراضي 20 دقيقة).'**
  String get notifSlotDurationFooter;

  /// No description provided for @notifReliabilityHeader.
  ///
  /// In ar, this message translates to:
  /// **'موثوقية التنبيهات في الخلفية'**
  String get notifReliabilityHeader;

  /// No description provided for @notifBatteryExemptTitle.
  ///
  /// In ar, this message translates to:
  /// **'استثناء التطبيق من توفير البطارية'**
  String get notifBatteryExemptTitle;

  /// No description provided for @notifBatteryExemptSub.
  ///
  /// In ar, this message translates to:
  /// **'مهم لأجهزة Xiaomi وHuawei وOppo لضمان وصول تنبيهات الصلاة في وقتها'**
  String get notifBatteryExemptSub;

  /// No description provided for @notifBatteryMobileOnly.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات توفير البطارية متاحة على أجهزة الهاتف (Android / iOS).'**
  String get notifBatteryMobileOnly;

  /// No description provided for @notifOpenSettingsFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح إعدادات التطبيق. افتحها يدوياً من إعدادات الجهاز.'**
  String get notifOpenSettingsFailed;

  /// No description provided for @notifOpenSettingsUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح إعدادات التطبيق على هذا الجهاز.'**
  String get notifOpenSettingsUnavailable;

  /// No description provided for @lockTimeoutImmediate.
  ///
  /// In ar, this message translates to:
  /// **'فوري'**
  String get lockTimeoutImmediate;

  /// No description provided for @lockTimeoutSec.
  ///
  /// In ar, this message translates to:
  /// **'{n} ث'**
  String lockTimeoutSec(Object n);

  /// No description provided for @lockTimeoutMin.
  ///
  /// In ar, this message translates to:
  /// **'{n} د'**
  String lockTimeoutMin(Object n);

  /// No description provided for @lockTooManyAttempts.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة خاطئة. انتظر {sec} ثانية.'**
  String lockTooManyAttempts(Object sec);

  /// No description provided for @lockWrongCurrentPin.
  ///
  /// In ar, this message translates to:
  /// **'الرمز الحالي غير صحيح.'**
  String get lockWrongCurrentPin;

  /// No description provided for @lockEmptyNewPin.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال الرمز الجديد أو الضغط على إلغاء القفل.'**
  String get lockEmptyNewPin;

  /// No description provided for @lockPinMustBe4Digits.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يتكون الرمز من 4 أرقام.'**
  String get lockPinMustBe4Digits;

  /// No description provided for @lockPinMismatch.
  ///
  /// In ar, this message translates to:
  /// **'الرمزان غير متطابقين.'**
  String get lockPinMismatch;

  /// No description provided for @lockPinSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ رمز المرور بنجاح.'**
  String get lockPinSaved;

  /// No description provided for @lockPinRemoved.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء قفل التطبيق بنجاح.'**
  String get lockPinRemoved;

  /// No description provided for @lockCurrentPinLabel.
  ///
  /// In ar, this message translates to:
  /// **'الرمز الحالي'**
  String get lockCurrentPinLabel;

  /// No description provided for @lockNewPinLabel.
  ///
  /// In ar, this message translates to:
  /// **'الرمز الجديد'**
  String get lockNewPinLabel;

  /// No description provided for @lockNewPasscodeLabel.
  ///
  /// In ar, this message translates to:
  /// **'رمز المرور الجديد'**
  String get lockNewPasscodeLabel;

  /// No description provided for @lockConfirmPinLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرمز'**
  String get lockConfirmPinLabel;

  /// No description provided for @lockBiometricTitle.
  ///
  /// In ar, this message translates to:
  /// **'فتح القفل بالبصمة / الوجه'**
  String get lockBiometricTitle;

  /// No description provided for @lockBiometricSub.
  ///
  /// In ar, this message translates to:
  /// **'تحقق سريع عند فتح التطبيق'**
  String get lockBiometricSub;

  /// No description provided for @lockAutoTimeoutLabel.
  ///
  /// In ar, this message translates to:
  /// **'مهلة القفل التلقائي بعد الخروج'**
  String get lockAutoTimeoutLabel;

  /// No description provided for @lockUpdatePinBtn.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الرمز'**
  String get lockUpdatePinBtn;

  /// No description provided for @lockEnablePinBtn.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل القفل'**
  String get lockEnablePinBtn;

  /// No description provided for @lockRemovePinBtn.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء القفل نهائياً'**
  String get lockRemovePinBtn;

  /// No description provided for @lockManageTitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة قفل التطبيق'**
  String get lockManageTitle;

  /// No description provided for @lockSetTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعيين رمز مرور'**
  String get lockSetTitle;

  /// No description provided for @lockHeaderSub.
  ///
  /// In ar, this message translates to:
  /// **'رمز من 4 أرقام لحماية خصوصيتك'**
  String get lockHeaderSub;

  /// No description provided for @lockShowDigits.
  ///
  /// In ar, this message translates to:
  /// **'إظهار الأرقام'**
  String get lockShowDigits;

  /// No description provided for @lockHideDigits.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء الأرقام'**
  String get lockHideDigits;

  /// No description provided for @quotesDuplicateSnack.
  ///
  /// In ar, this message translates to:
  /// **'هذه الجملة موجودة بالفعل في قائمتك.'**
  String get quotesDuplicateSnack;

  /// No description provided for @quotesAddedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة الجملة إلى قائمتك.'**
  String get quotesAddedSnack;

  /// No description provided for @quotesPinnedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تثبيت الجملة المختارة.'**
  String get quotesPinnedSnack;

  /// No description provided for @quotesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الجمل التحفيزية'**
  String get quotesTitle;

  /// No description provided for @quotesDisplayHeader.
  ///
  /// In ar, this message translates to:
  /// **'العرض والتبديل'**
  String get quotesDisplayHeader;

  /// No description provided for @quotesShowBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إظهار جملة تحفيزية في الرئيسية'**
  String get quotesShowBannerTitle;

  /// No description provided for @quotesShowBannerSub.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة هادئة أعلى الصفحة الرئيسية تذكّرك بهدفك'**
  String get quotesShowBannerSub;

  /// No description provided for @quotesModeRotating.
  ///
  /// In ar, this message translates to:
  /// **'تبديل تلقائي'**
  String get quotesModeRotating;

  /// No description provided for @quotesModePinned.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت جملة'**
  String get quotesModePinned;

  /// No description provided for @quotesAddOwnHeader.
  ///
  /// In ar, this message translates to:
  /// **'أضف جملتك الخاصة'**
  String get quotesAddOwnHeader;

  /// No description provided for @quotesInputHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب جملة تحفيزية أو عدّل على اقتراح…'**
  String get quotesInputHint;

  /// No description provided for @quotesCustomListHeader.
  ///
  /// In ar, this message translates to:
  /// **'قائمتك المخصصة'**
  String get quotesCustomListHeader;

  /// No description provided for @quotesPinTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت هذه الجملة'**
  String get quotesPinTooltip;

  /// No description provided for @quotesSuggestionsHeader.
  ///
  /// In ar, this message translates to:
  /// **'اقتراحات جاهزة (اضغط للتعديل أو التثبيت)'**
  String get quotesSuggestionsHeader;

  /// No description provided for @quotesCopyEditTooltip.
  ///
  /// In ar, this message translates to:
  /// **'نسخ للتعديل'**
  String get quotesCopyEditTooltip;

  /// No description provided for @quotesPinShortTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت'**
  String get quotesPinShortTooltip;

  /// No description provided for @aboutAppName.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق الرباط'**
  String get aboutAppName;

  /// No description provided for @aboutTagline.
  ///
  /// In ar, this message translates to:
  /// **'تطبيقك الشامل لتنظيم الحياة حول الصلوات'**
  String get aboutTagline;

  /// No description provided for @aboutVersion.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار {version}'**
  String aboutVersion(Object version);

  /// No description provided for @aboutConceptHeader.
  ///
  /// In ar, this message translates to:
  /// **'فكرة التطبيق'**
  String get aboutConceptHeader;

  /// No description provided for @aboutConceptBody.
  ///
  /// In ar, this message translates to:
  /// **'يهدف تطبيق الرباط إلى مساعدة المسلم على تنظيم وقته ومهامه اليومية بناءً على أوقات الصلاة، بدلاً من الاعتماد على ساعات اليوم التقليدية، مما يعزز البركة في الوقت والإنتاجية.'**
  String get aboutConceptBody;

  /// No description provided for @aboutFeaturesList.
  ///
  /// In ar, this message translates to:
  /// **'• إدارة الأنشطة وربطها بالصلوات\n• أوقات الصلاة الدقيقة وتنبيهات مخصصة\n• جلسات تركيز وإحصائيات ذكية\n• متتبع الحالات المزاجية والتأملات'**
  String get aboutFeaturesList;

  /// No description provided for @aboutSupportHeader.
  ///
  /// In ar, this message translates to:
  /// **'الدعم والسياسات'**
  String get aboutSupportHeader;

  /// No description provided for @aboutFeedbackTitle.
  ///
  /// In ar, this message translates to:
  /// **'الشكاوى والاقتراحات'**
  String get aboutFeedbackTitle;

  /// No description provided for @aboutFeedbackSub.
  ///
  /// In ar, this message translates to:
  /// **'يفتح نموذج خارجي (Google Forms)'**
  String get aboutFeedbackSub;

  /// No description provided for @aboutFeedbackOpenErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح نموذج الملاحظات على هذا الجهاز.'**
  String get aboutFeedbackOpenErr;

  /// No description provided for @aboutLinkOpenErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح الرابط. يرجى المحاولة لاحقاً.'**
  String get aboutLinkOpenErr;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutTermsTitle.
  ///
  /// In ar, this message translates to:
  /// **'شروط الاستخدام'**
  String get aboutTermsTitle;

  /// No description provided for @aboutPrivacyHeading.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية لتطبيق الرباط'**
  String get aboutPrivacyHeading;

  /// No description provided for @aboutPrivacyBody.
  ///
  /// In ar, this message translates to:
  /// **'1. حماية البيانات المحلية\nنحن نؤمن بأن بياناتك الشخصية ملك لك وحدك. جميع البيانات التي تدخلها في التطبيق (الأنشطة، الحالات المزاجية، والتأملات) تُحفظ محليًا على جهازك بشكل افتراضي.\n\n2. المزامنة السحابية الاختيارية (Google Drive)\nيمكنك اختيار تسجيل الدخول بحساب Google لحفظ نسخة احتياطية خاصة بك في مجلد التطبيق المخفي على Google Drive (appDataFolder). هذه الميزة اختيارية بالكامل ولا يطّلع عليها مطورو التطبيق.\n\n3. المساعد الذكي (RibatAI)\nيعمل المساعد الذكي محليًا على جهازك بدون إنترنت، أو عبر Groq Cloud باستخدام مفتاح API الخاص بك والمحفوظ محليًا في صندوق مشفر، مع تحكم كامل منك في البيانات المصرح بها.\n\n4. الأذونات المطلوبة\n• الموقع الجغرافي: يُستخدم فقط لحساب أوقات الصلاة بدقة بناءً على موقعك.\n• الإشعارات والمنبهات: تُستخدم لتنبيهك بأوقات الصلاة والأنشطة.\n\n5. طرف ثالث\nالتطبيق خالٍ تمامًا من الإعلانات وأدوات التتبع، ولا يتصل بخوادم خارجية إلا عند تفعيلك الاختياري للمزامنة أو المساعد السحابي.\n\n6. التعديلات على سياسة الخصوصية\nقد نقوم بتحديث سياسة الخصوصية من وقت لآخر، ويمكنك الاطلاع على النسخة المنشورة على al-ribat.netlify.app/privacy.html.'**
  String get aboutPrivacyBody;

  /// No description provided for @aboutTermsBody.
  ///
  /// In ar, this message translates to:
  /// **'1. قبول الشروط\nباستخدامك لتطبيق \"الرباط\"، فإنك توافق على الالتزام بهذه الشروط.\n\n2. الاستخدام العادل\nالتطبيق مُصمم للاستخدام الشخصي غير التجاري. نرجو عدم استخدام الهندسة العكسية أو محاولة اختراق أو تعطيل التطبيق.\n\n3. المسؤولية\nرغم أننا نسعى دائماً لتوفير أوقات صلاة وتنبيهات دقيقة، إلا أن التطبيق يُقدم \"كما هو\". لا يتحمل المطورون أي مسؤولية قانونية عن أي تفويت لموعد أو خطأ ناتج عن حساب الأوقات، حيث أن تحديد المواقيت يعتمد على معادلات حسابية قد تختلف قليلاً من دولة لأخرى.\n\n4. الملكية الفكرية\nجميع حقوق التصميم والفكرة محفوظة لمطوري تطبيق الرباط.\n\n5. التواصل والدعم\nلأي استفسار أو مشكلة، يمكنك استخدام وسائل التواصل المتاحة في صفحة دعم المطور داخل التطبيق.'**
  String get aboutTermsBody;

  /// No description provided for @syncRestoreModeSub.
  ///
  /// In ar, this message translates to:
  /// **'اختر كيف تريد التعامل مع بياناتك الحالية:'**
  String get syncRestoreModeSub;

  /// No description provided for @syncMergeTitle.
  ///
  /// In ar, this message translates to:
  /// **'دمج مع البيانات الحالية'**
  String get syncMergeTitle;

  /// No description provided for @syncMergeSub.
  ///
  /// In ar, this message translates to:
  /// **'يُبقي على بياناتك ويضيف إليها محتوى الملف'**
  String get syncMergeSub;

  /// No description provided for @syncReplaceTitle.
  ///
  /// In ar, this message translates to:
  /// **'استبدال البيانات الحالية'**
  String get syncReplaceTitle;

  /// No description provided for @syncReplaceSub.
  ///
  /// In ar, this message translates to:
  /// **'يمسح البيانات الحالية ويستعيد الملف فقط'**
  String get syncReplaceSub;

  /// No description provided for @syncSignInOk.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الدخول بنجاح.'**
  String get syncSignInOk;

  /// No description provided for @syncCloudRestoreTitle.
  ///
  /// In ar, this message translates to:
  /// **'استعادة من Google Drive'**
  String get syncCloudRestoreTitle;

  /// No description provided for @syncCloudMergedOk.
  ///
  /// In ar, this message translates to:
  /// **'تم دمج البيانات من السحابة بنجاح.'**
  String get syncCloudMergedOk;

  /// No description provided for @syncCloudRestoredOk.
  ///
  /// In ar, this message translates to:
  /// **'تمت الاستعادة من السحابة بنجاح.'**
  String get syncCloudRestoredOk;

  /// No description provided for @syncGcalOk.
  ///
  /// In ar, this message translates to:
  /// **'تمت مزامنة {count} حدث مع تقويم الرباط في Google.'**
  String syncGcalOk(Object count);

  /// No description provided for @syncGcalErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر المزامنة مع Google Calendar.'**
  String get syncGcalErr;

  /// No description provided for @syncIcsOk.
  ///
  /// In ar, this message translates to:
  /// **'تم تجهيز ملف التقويم (.ics).'**
  String get syncIcsOk;

  /// No description provided for @syncIcsErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تصدير ملف التقويم.'**
  String get syncIcsErr;

  /// No description provided for @syncImportTitle.
  ///
  /// In ar, this message translates to:
  /// **'استيراد نسخة احتياطية'**
  String get syncImportTitle;

  /// No description provided for @syncImportMergedOk.
  ///
  /// In ar, this message translates to:
  /// **'تم دمج البيانات المستوردة بنجاح.'**
  String get syncImportMergedOk;

  /// No description provided for @syncImportReplacedOk.
  ///
  /// In ar, this message translates to:
  /// **'تم استبدال البيانات بالنسخة الاحتياطية بنجاح.'**
  String get syncImportReplacedOk;

  /// No description provided for @syncImportErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر استيراد النسخة الاحتياطية.'**
  String get syncImportErr;

  /// No description provided for @syncShareMobileOk.
  ///
  /// In ar, this message translates to:
  /// **'تم تجهيز الملف للمشاركة.'**
  String get syncShareMobileOk;

  /// No description provided for @syncShareDesktopOk.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ نسخة من الملف.'**
  String get syncShareDesktopOk;

  /// No description provided for @syncShareErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر مشاركة الملف.'**
  String get syncShareErr;

  /// No description provided for @syncLocationMenuTitle.
  ///
  /// In ar, this message translates to:
  /// **'مكان ملف الحفظ التلقائي'**
  String get syncLocationMenuTitle;

  /// No description provided for @syncLocationChangeTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير مكان المستند'**
  String get syncLocationChangeTitle;

  /// No description provided for @syncLocationChangeSub.
  ///
  /// In ar, this message translates to:
  /// **'اختر مجلداً أو مساراً جديداً للملف'**
  String get syncLocationChangeSub;

  /// No description provided for @syncLocationOpenTitle.
  ///
  /// In ar, this message translates to:
  /// **'فتح المجلد الحالي'**
  String get syncLocationOpenTitle;

  /// No description provided for @syncLocationOpenSub.
  ///
  /// In ar, this message translates to:
  /// **'عرض الملف مباشرة في مدير الملفات'**
  String get syncLocationOpenSub;

  /// No description provided for @syncLocationResetTitle.
  ///
  /// In ar, this message translates to:
  /// **'العودة للمسار الافتراضي'**
  String get syncLocationResetTitle;

  /// No description provided for @syncLocationResetSub.
  ///
  /// In ar, this message translates to:
  /// **'استخدام مجلد التطبيق الافتراضي'**
  String get syncLocationResetSub;

  /// No description provided for @syncFolderOpenedOk.
  ///
  /// In ar, this message translates to:
  /// **'تم فتح المجلد.'**
  String get syncFolderOpenedOk;

  /// No description provided for @syncPathResetOk.
  ///
  /// In ar, this message translates to:
  /// **'تمت استعادة المسار الافتراضي.'**
  String get syncPathResetOk;

  /// No description provided for @syncPickFileTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر مكان حفظ الملف التلقائي'**
  String get syncPickFileTitle;

  /// No description provided for @syncPickFolderTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر مجلد الحفظ التلقائي'**
  String get syncPickFolderTitle;

  /// No description provided for @syncPathChangedOk.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير مكان المستند وحفظه.'**
  String get syncPathChangedOk;

  /// No description provided for @syncPathChangeErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تغيير مكان الملف على هذا الجهاز.'**
  String get syncPathChangeErr;

  /// No description provided for @syncResetMenuTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الضبط والمسح'**
  String get syncResetMenuTitle;

  /// No description provided for @syncResetMenuSub.
  ///
  /// In ar, this message translates to:
  /// **'اختر نطاق إعادة الضبط المطلوب بدقة:'**
  String get syncResetMenuSub;

  /// No description provided for @syncResetSettingsOnlyTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ضبط الإعدادات فقط'**
  String get syncResetSettingsOnlyTitle;

  /// No description provided for @syncResetSettingsOnlySub.
  ///
  /// In ar, this message translates to:
  /// **'المظهر، الصلاة، والإشعارات دون حذف بياناتك'**
  String get syncResetSettingsOnlySub;

  /// No description provided for @syncResetDataOnlyTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف كل البيانات فقط'**
  String get syncResetDataOnlyTitle;

  /// No description provided for @syncResetDataOnlySub.
  ///
  /// In ar, this message translates to:
  /// **'الأنشطة، المشاريع، التأملات، التركيز، ومحادثات المساعد'**
  String get syncResetDataOnlySub;

  /// No description provided for @syncResetFactoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف البيانات وإعادة كل الإعدادات'**
  String get syncResetFactoryTitle;

  /// No description provided for @syncResetFactorySub.
  ///
  /// In ar, this message translates to:
  /// **'ضبط مصنع كامل (يمسح كل شيء بما فيه رمز القفل)'**
  String get syncResetFactorySub;

  /// No description provided for @syncResetSettingsDone.
  ///
  /// In ar, this message translates to:
  /// **'تمت إعادة ضبط الإعدادات فقط للافتراضي.'**
  String get syncResetSettingsDone;

  /// No description provided for @syncResetFactoryConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'ضبط مصنع كامل؟'**
  String get syncResetFactoryConfirmTitle;

  /// No description provided for @syncResetDataConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف كل البيانات؟'**
  String get syncResetDataConfirmTitle;

  /// No description provided for @syncResetFactoryConfirmMsg.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف جميع الأنشطة والمشاريع والتأملات وجلسات التركيز ومحادثات المساعد ومفتاح API ورمز القفل وإعادة كل الإعدادات. لا يمكن التراجع.'**
  String get syncResetFactoryConfirmMsg;

  /// No description provided for @syncResetDataConfirmMsg.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف جميع الأنشطة والمشاريع والتأملات وجلسات التركيز والتفريغ الذهني والسلسلة ومحادثات المساعد مع الإبقاء على إعداداتك ورمز القفل. لا يمكن التراجع.'**
  String get syncResetDataConfirmMsg;

  /// No description provided for @syncResetFactoryConfirmBtn.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد ضبط المصنع'**
  String get syncResetFactoryConfirmBtn;

  /// No description provided for @syncResetDataConfirmBtn.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد حذف البيانات'**
  String get syncResetDataConfirmBtn;

  /// No description provided for @syncResetFactoryDone.
  ///
  /// In ar, this message translates to:
  /// **'تمت إعادة التطبيق بالكامل لحالة المصنع.'**
  String get syncResetFactoryDone;

  /// No description provided for @syncResetDataDone.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف كل البيانات مع الاحتفاظ بإعداداتك.'**
  String get syncResetDataDone;

  /// No description provided for @syncCloudHeader.
  ///
  /// In ar, this message translates to:
  /// **'المزامنة السحابية (Google)'**
  String get syncCloudHeader;

  /// No description provided for @syncGoogleAccountFallback.
  ///
  /// In ar, this message translates to:
  /// **'حساب Google'**
  String get syncGoogleAccountFallback;

  /// No description provided for @syncNotConnected.
  ///
  /// In ar, this message translates to:
  /// **'غير متصل بالسحابة'**
  String get syncNotConnected;

  /// No description provided for @syncAvailable.
  ///
  /// In ar, this message translates to:
  /// **'المزامنة متاحة'**
  String get syncAvailable;

  /// No description provided for @syncSignInPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لحفظ نسخة سحابية آمنة'**
  String get syncSignInPrompt;

  /// No description provided for @syncUnavailableDevice.
  ///
  /// In ar, this message translates to:
  /// **'المزامنة السحابية غير متاحة على هذا الجهاز. بياناتك محفوظة محلياً.'**
  String get syncUnavailableDevice;

  /// No description provided for @syncSignInBtn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول بـ Google'**
  String get syncSignInBtn;

  /// No description provided for @syncUploadedOk.
  ///
  /// In ar, this message translates to:
  /// **'تم رفع النسخة إلى Google Drive.'**
  String get syncUploadedOk;

  /// No description provided for @syncUploadDriveBtn.
  ///
  /// In ar, this message translates to:
  /// **'رفع لـ Drive'**
  String get syncUploadDriveBtn;

  /// No description provided for @syncRestoreBtn.
  ///
  /// In ar, this message translates to:
  /// **'استعادة'**
  String get syncRestoreBtn;

  /// No description provided for @syncSignedOutOk.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الخروج.'**
  String get syncSignedOutOk;

  /// No description provided for @syncSignOutBtn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get syncSignOutBtn;

  /// No description provided for @syncCalendarHeader.
  ///
  /// In ar, this message translates to:
  /// **'التكامل مع التقويم'**
  String get syncCalendarHeader;

  /// No description provided for @syncGcalTileTitle.
  ///
  /// In ar, this message translates to:
  /// **'مزامنة أوقات اليوم مع Google Calendar'**
  String get syncGcalTileTitle;

  /// No description provided for @syncGcalTileSubSignedIn.
  ///
  /// In ar, this message translates to:
  /// **'يُنشئ تقويم «الرباط — أوقات الصلاة» دون إزعاج تقويمك'**
  String get syncGcalTileSubSignedIn;

  /// No description provided for @syncGcalTileSubSignedOut.
  ///
  /// In ar, this message translates to:
  /// **'يتطلب تسجيل الدخول بحساب Google أولاً'**
  String get syncGcalTileSubSignedOut;

  /// No description provided for @syncGcalSignInFirst.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تسجيل الدخول بحساب Google أولاً لتفعيل مزامنة التقويم.'**
  String get syncGcalSignInFirst;

  /// No description provided for @syncIcsTileTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصدير جدول اليوم (.ics)'**
  String get syncIcsTileTitle;

  /// No description provided for @syncIcsTileSub.
  ///
  /// In ar, this message translates to:
  /// **'يعمل مع Apple Calendar وOutlook وGoogle Calendar بدون تسجيل'**
  String get syncIcsTileSub;

  /// No description provided for @syncLocalHeader.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي المحلي (JSON)'**
  String get syncLocalHeader;

  /// No description provided for @syncExportTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصدير نسخة احتياطية'**
  String get syncExportTitle;

  /// No description provided for @syncExportSub.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الأنشطة والتأملات والجلسات والإعدادات في ملف'**
  String get syncExportSub;

  /// No description provided for @syncExportOk.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ النسخة الاحتياطية.'**
  String get syncExportOk;

  /// No description provided for @syncExportErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تجهيز النسخة الاحتياطية.'**
  String get syncExportErr;

  /// No description provided for @syncImportSub.
  ///
  /// In ar, this message translates to:
  /// **'دمج أو استبدال البيانات بملف JSON سابق'**
  String get syncImportSub;

  /// No description provided for @syncAutoHeader.
  ///
  /// In ar, this message translates to:
  /// **'الحفظ التلقائي الفوري في ملف محلي'**
  String get syncAutoHeader;

  /// No description provided for @syncAutoFooter.
  ///
  /// In ar, this message translates to:
  /// **'يُحدّث الملف تلقائياً وفورياً مع كل تغيير في أنشطتك أو تأملاتك أو إعداداتك لضمان أمان بياناتك محلياً.'**
  String get syncAutoFooter;

  /// No description provided for @syncManageHeader.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الإعدادات'**
  String get syncManageHeader;

  /// No description provided for @syncResetTileTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ضبط الإعدادات للافتراضي'**
  String get syncResetTileTitle;

  /// No description provided for @syncResetTileSub.
  ///
  /// In ar, this message translates to:
  /// **'استعادة إعدادات التطبيق دون حذف أنشطتك أو تأملاتك'**
  String get syncResetTileSub;

  /// No description provided for @syncNeverSaved.
  ///
  /// In ar, this message translates to:
  /// **'لم يُحفظ بعد'**
  String get syncNeverSaved;

  /// No description provided for @syncAutoSwitchTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الحفظ التلقائي الفوري'**
  String get syncAutoSwitchTitle;

  /// No description provided for @syncAutoSwitchSub.
  ///
  /// In ar, this message translates to:
  /// **'تحديث ملف النسخة المحلية فوراً عند أي تعديل'**
  String get syncAutoSwitchSub;

  /// No description provided for @syncLastUpdated.
  ///
  /// In ar, this message translates to:
  /// **'آخر تحديث: {time}'**
  String syncLastUpdated(Object time);

  /// No description provided for @syncStatusActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط'**
  String get syncStatusActive;

  /// No description provided for @syncStatusStopped.
  ///
  /// In ar, this message translates to:
  /// **'متوقف'**
  String get syncStatusStopped;

  /// No description provided for @syncSaveErrorPrefix.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الحفظ في المسار المحدد: {err}'**
  String syncSaveErrorPrefix(Object err);

  /// No description provided for @syncSaveNowBtn.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الآن'**
  String get syncSaveNowBtn;

  /// No description provided for @syncSavedNowOk.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الملف المحلي الآن.'**
  String get syncSavedNowOk;

  /// No description provided for @syncShareBtn.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get syncShareBtn;

  /// No description provided for @syncFileLocationBtn.
  ///
  /// In ar, this message translates to:
  /// **'مكان الملف'**
  String get syncFileLocationBtn;

  /// No description provided for @aiStarterPrompt1.
  ///
  /// In ar, this message translates to:
  /// **'قيّم توزيع مهامي بين الصلوات اليوم'**
  String get aiStarterPrompt1;

  /// No description provided for @aiStarterPrompt2.
  ///
  /// In ar, this message translates to:
  /// **'هل لدي تعارض أو ضغط بين المغرب والعشاء؟'**
  String get aiStarterPrompt2;

  /// No description provided for @aiStarterPrompt3.
  ///
  /// In ar, this message translates to:
  /// **'اقترح لي خطة بسيطة لتحسين التزامي هذا الأسبوع'**
  String get aiStarterPrompt3;

  /// No description provided for @aiModelCloudPrefix.
  ///
  /// In ar, this message translates to:
  /// **'سحابي · {name}'**
  String aiModelCloudPrefix(String name);

  /// No description provided for @aiModelLocalPrefix.
  ///
  /// In ar, this message translates to:
  /// **'محلي · {name}'**
  String aiModelLocalPrefix(String name);

  /// No description provided for @aiModelLocalUnset.
  ///
  /// In ar, this message translates to:
  /// **'محلي · غير محدد'**
  String get aiModelLocalUnset;

  /// No description provided for @aiManageModelsAndSettings.
  ///
  /// In ar, this message translates to:
  /// **'إدارة النماذج والإعدادات'**
  String get aiManageModelsAndSettings;

  /// No description provided for @aiMenuNewChat.
  ///
  /// In ar, this message translates to:
  /// **'محادثة جديدة'**
  String get aiMenuNewChat;

  /// No description provided for @aiMenuPreviousChatsCount.
  ///
  /// In ar, this message translates to:
  /// **'المحادثات السابقة ({count})'**
  String aiMenuPreviousChatsCount(int count);

  /// No description provided for @aiMenuSettingsAndPermissions.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات والصلاحيات'**
  String get aiMenuSettingsAndPermissions;

  /// No description provided for @aiMenuPreviewReflectionSummary.
  ///
  /// In ar, this message translates to:
  /// **'معاينة ملخص التأملات'**
  String get aiMenuPreviewReflectionSummary;

  /// No description provided for @aiMenuDeleteCurrentChat.
  ///
  /// In ar, this message translates to:
  /// **'حذف المحادثة الحالية'**
  String get aiMenuDeleteCurrentChat;

  /// No description provided for @aiPreviousChatsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المحادثات السابقة'**
  String get aiPreviousChatsTitle;

  /// No description provided for @aiMessagesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} رسالة'**
  String aiMessagesCount(int count);

  /// No description provided for @aiOptionsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'خيارات'**
  String get aiOptionsTooltip;

  /// No description provided for @aiLoadHistoryError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل المحادثات السابقة.'**
  String get aiLoadHistoryError;

  /// No description provided for @aiEmptyStateGreeting.
  ///
  /// In ar, this message translates to:
  /// **'كيف أساعدك اليوم في تنظيم وقتك؟'**
  String get aiEmptyStateGreeting;

  /// No description provided for @aiInputHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رسالتك للمساعد…'**
  String get aiInputHint;

  /// No description provided for @aiSettingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المساعد الذكي'**
  String get aiSettingsTitle;

  /// No description provided for @aiProviderSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'مزوِّد الذكاء الاصطناعي'**
  String get aiProviderSectionTitle;

  /// No description provided for @aiProviderCloudLabel.
  ///
  /// In ar, this message translates to:
  /// **'سحابي (Groq)'**
  String get aiProviderCloudLabel;

  /// No description provided for @aiProviderLocalLabel.
  ///
  /// In ar, this message translates to:
  /// **'محلي (على الجهاز)'**
  String get aiProviderLocalLabel;

  /// No description provided for @aiPermissionsSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'صلاحيات الوصول للبيانات'**
  String get aiPermissionsSectionTitle;

  /// No description provided for @aiPermissionsCloudTab.
  ///
  /// In ar, this message translates to:
  /// **'صلاحيات السحابي'**
  String get aiPermissionsCloudTab;

  /// No description provided for @aiPermissionsLocalTab.
  ///
  /// In ar, this message translates to:
  /// **'صلاحيات المحلي'**
  String get aiPermissionsLocalTab;

  /// No description provided for @aiPermProactiveAlertsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التنبيهات الاستباقية الذكية'**
  String get aiPermProactiveAlertsTitle;

  /// No description provided for @aiPermProactiveAlertsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تحليل محلي لتنبيهك عند ازدحام الجدول أو تراجع الالتزام'**
  String get aiPermProactiveAlertsSubtitle;

  /// No description provided for @aiPermActivitiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهام والأنشطة'**
  String get aiPermActivitiesTitle;

  /// No description provided for @aiPermActivitiesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الاطلاع على مهامك وحالة إنجازها اليومي'**
  String get aiPermActivitiesSubtitle;

  /// No description provided for @aiPermPrayerTitle.
  ///
  /// In ar, this message translates to:
  /// **'أوقات الصلاة'**
  String get aiPermPrayerTitle;

  /// No description provided for @aiPermPrayerSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'توزيع المهام حول الصلوات واكتشاف الفترات الضيقة'**
  String get aiPermPrayerSubtitle;

  /// No description provided for @aiPermProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع'**
  String get aiPermProjectsTitle;

  /// No description provided for @aiPermProjectsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة أسماء المشاريع ونسب إنجازها'**
  String get aiPermProjectsSubtitle;

  /// No description provided for @aiPermFocusTitle.
  ///
  /// In ar, this message translates to:
  /// **'جلسات التركيز'**
  String get aiPermFocusTitle;

  /// No description provided for @aiPermFocusSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة مدد جلسات التركيز الأسبوعية'**
  String get aiPermFocusSubtitle;

  /// No description provided for @aiPermReflectionsFullTitle.
  ///
  /// In ar, this message translates to:
  /// **'التأملات الكاملة (نص حرفي)'**
  String get aiPermReflectionsFullTitle;

  /// No description provided for @aiPermReflectionsFullSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حساسة — مشاركة نصوص خواطرك مباشرة'**
  String get aiPermReflectionsFullSubtitle;

  /// No description provided for @aiPermReflectionSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص التأملات المحلي'**
  String get aiPermReflectionSummaryTitle;

  /// No description provided for @aiPermReflectionSummarySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تلخيص محلي بدون نصوص حرفية، وتراجعه قبل المشاركة'**
  String get aiPermReflectionSummarySubtitle;

  /// No description provided for @aiPermissionsFooter.
  ///
  /// In ar, this message translates to:
  /// **'لا يُرسَل أي نوع بيانات مغلق في الصلاحيات أعلاه إلى المساعد نهائياً.'**
  String get aiPermissionsFooter;

  /// No description provided for @aiGroqSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعداد مفتاح Groq المجاني'**
  String get aiGroqSectionTitle;

  /// No description provided for @aiGroqApiKeyLabel.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح Groq API'**
  String get aiGroqApiKeyLabel;

  /// No description provided for @aiGetFreeKey.
  ///
  /// In ar, this message translates to:
  /// **'احصل على مفتاح مجاني'**
  String get aiGetFreeKey;

  /// No description provided for @aiKeySaved.
  ///
  /// In ar, this message translates to:
  /// **'تم الحفظ'**
  String get aiKeySaved;

  /// No description provided for @aiSaveKey.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المفتاح'**
  String get aiSaveKey;

  /// No description provided for @aiGroqStepsGuide.
  ///
  /// In ar, this message translates to:
  /// **'1. افتح console.groq.com وسجّل بالبريد الإلكتروني.\n2. اختر API Keys ثم Create API Key (مجاني بدون بطاقة).\n3. انسخ المفتاح الذي يبدأ بـ gsk_ والصقه هنا.'**
  String get aiGroqStepsGuide;

  /// No description provided for @aiGroqModelLabel.
  ///
  /// In ar, this message translates to:
  /// **'نموذج Groq المستخدم'**
  String get aiGroqModelLabel;

  /// No description provided for @aiGroqModelBest.
  ///
  /// In ar, this message translates to:
  /// **'Qwen 3.8 27B (ممتاز)'**
  String get aiGroqModelBest;

  /// No description provided for @aiGroqModelFast.
  ///
  /// In ar, this message translates to:
  /// **'GPT-OSS 20B (أسرع)'**
  String get aiGroqModelFast;

  /// No description provided for @aiLocalModelsSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'النماذج المحلية على الجهاز'**
  String get aiLocalModelsSectionTitle;

  /// No description provided for @aiLocalModelSpecsLine.
  ///
  /// In ar, this message translates to:
  /// **'الحجم: {sizeMb} ميجابايت · الذاكرة: {ramGb} جيجابايت · العربية: {quality} · {speed}'**
  String aiLocalModelSpecsLine(
      int sizeMb, String ramGb, String quality, String speed);

  /// No description provided for @aiLocalModelActive.
  ///
  /// In ar, this message translates to:
  /// **'مفعّل حالياً ✓'**
  String get aiLocalModelActive;

  /// No description provided for @aiLocalModelDownloadingPct.
  ///
  /// In ar, this message translates to:
  /// **'جاري التنزيل ({pct}%)…'**
  String aiLocalModelDownloadingPct(int pct);

  /// No description provided for @aiLocalModelActivate.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل هذا النموذج'**
  String get aiLocalModelActivate;

  /// No description provided for @aiLocalModelDownloadSize.
  ///
  /// In ar, this message translates to:
  /// **'تنزيل · {sizeMb} ميجابايت'**
  String aiLocalModelDownloadSize(int sizeMb);

  /// No description provided for @aiCloudBullet1.
  ///
  /// In ar, this message translates to:
  /// **'• مجاني بمفتاحك الشخصي بدون بطاقة ائتمان'**
  String get aiCloudBullet1;

  /// No description provided for @aiCloudBullet2.
  ///
  /// In ar, this message translates to:
  /// **'• لا تُستخدم بياناتك لتدريب النماذج السحابية'**
  String get aiCloudBullet2;

  /// No description provided for @aiCloudBullet3.
  ///
  /// In ar, this message translates to:
  /// **'• سرعة فائقة وجودة عالية جداً باللغة العربية'**
  String get aiCloudBullet3;

  /// No description provided for @aiCloudBullet4.
  ///
  /// In ar, this message translates to:
  /// **'• يتطلب اتصالاً بالإنترنت'**
  String get aiCloudBullet4;

  /// No description provided for @aiLocalBullet1.
  ///
  /// In ar, this message translates to:
  /// **'• خصوصية مطلقة: لا شيء يغادر جهازك نهائياً'**
  String get aiLocalBullet1;

  /// No description provided for @aiLocalBullet2.
  ///
  /// In ar, this message translates to:
  /// **'• يعمل بدون إنترنت بعد تنزيل النموذج'**
  String get aiLocalBullet2;

  /// No description provided for @aiLocalBullet3.
  ///
  /// In ar, this message translates to:
  /// **'• يستهلك مساحة تخزين وذاكرة عشوائية أعلى أثناء التشغيل'**
  String get aiLocalBullet3;

  /// No description provided for @aiLocalBullet4.
  ///
  /// In ar, this message translates to:
  /// **'• يُشغَّل النموذج محلياً بالكامل داخل التطبيق'**
  String get aiLocalBullet4;

  /// No description provided for @aiWelcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في RibatAI'**
  String get aiWelcomeTitle;

  /// No description provided for @aiWelcomeBody.
  ///
  /// In ar, this message translates to:
  /// **'مساعدك الشخصي لتنظيم المهام حول الصلوات، اكتشاف تعارضات الوقت، واقتراح مشاريع ومهام جديدة بضغطة زر — مع تحكمك الكامل في الخصوصية.'**
  String get aiWelcomeBody;

  /// No description provided for @aiStartSetupCta.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الإعداد (4 خطوات سريعة)'**
  String get aiStartSetupCta;

  /// No description provided for @aiChooseProviderTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر طريقة التشغيل المناسبة لك'**
  String get aiChooseProviderTitle;

  /// No description provided for @aiProviderCloudRecommended.
  ///
  /// In ar, this message translates to:
  /// **'سحابي (Groq) — موصى به حالياً'**
  String get aiProviderCloudRecommended;

  /// No description provided for @aiProviderLocalOffline.
  ///
  /// In ar, this message translates to:
  /// **'محلي على الجهاز (يعمل بدون إنترنت)'**
  String get aiProviderLocalOffline;

  /// No description provided for @aiSetupCloudBullet1.
  ///
  /// In ar, this message translates to:
  /// **'مجاني بمفتاح شخصي (بدون بطاقة ائتمان)'**
  String get aiSetupCloudBullet1;

  /// No description provided for @aiSetupCloudBullet2.
  ///
  /// In ar, this message translates to:
  /// **'Groq لا يستخدم بياناتك لتدريب نماذجه'**
  String get aiSetupCloudBullet2;

  /// No description provided for @aiSetupCloudBullet3.
  ///
  /// In ar, this message translates to:
  /// **'يعمل بسرعة فائقة على أي جهاز متصل بالإنترنت'**
  String get aiSetupCloudBullet3;

  /// No description provided for @aiSetupLocalBullet1.
  ///
  /// In ar, this message translates to:
  /// **'خصوصية مطلقة 100% — لا شيء يغادر هاتفك'**
  String get aiSetupLocalBullet1;

  /// No description provided for @aiSetupLocalBullet2.
  ///
  /// In ar, this message translates to:
  /// **'يعمل بدون إنترنت بعد تنزيل النموذج'**
  String get aiSetupLocalBullet2;

  /// No description provided for @aiSetupLocalBullet3.
  ///
  /// In ar, this message translates to:
  /// **'يحتاج مساحة تخزين وذاكرة RAM كافية'**
  String get aiSetupLocalBullet3;

  /// No description provided for @aiLocalModelsIntro.
  ///
  /// In ar, this message translates to:
  /// **'النماذج المحلية المتاحة (تحقق من المساحة وRAM قبل التنزيل):'**
  String get aiLocalModelsIntro;

  /// No description provided for @aiSetupLocalSpecLine.
  ///
  /// In ar, this message translates to:
  /// **'الحجم: {sizeMb} MB · RAM: {ramGb} GB · العربية: {quality}'**
  String aiSetupLocalSpecLine(int sizeMb, String ramGb, String quality);

  /// No description provided for @aiDownloadBtn.
  ///
  /// In ar, this message translates to:
  /// **'تنزيل'**
  String get aiDownloadBtn;

  /// No description provided for @aiUseGroqForNow.
  ///
  /// In ar, this message translates to:
  /// **'استخدم Groq حالياً'**
  String get aiUseGroqForNow;

  /// No description provided for @aiEnterGroqKeyTitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل مفتاح Groq المجاني'**
  String get aiEnterGroqKeyTitle;

  /// No description provided for @aiEnterGroqKeySteps.
  ///
  /// In ar, this message translates to:
  /// **'1. افتح console.groq.com وسجّل بالبريد.\n2. أنشئ API Key مجاني وانسخه هنا.'**
  String get aiEnterGroqKeySteps;

  /// No description provided for @aiOpenGroqConsole.
  ///
  /// In ar, this message translates to:
  /// **'فتح console.groq.com'**
  String get aiOpenGroqConsole;

  /// No description provided for @aiSetLocalPermissionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد صلاحيات النموذج المحلي'**
  String get aiSetLocalPermissionsTitle;

  /// No description provided for @aiSetCloudPermissionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد صلاحيات النموذج السحابي'**
  String get aiSetCloudPermissionsTitle;

  /// No description provided for @aiPermReflectionSummaryShort.
  ///
  /// In ar, this message translates to:
  /// **'ملخص التأملات المحلي (بمراجعتك)'**
  String get aiPermReflectionSummaryShort;

  /// No description provided for @aiAllPermissionsAndSettings.
  ///
  /// In ar, this message translates to:
  /// **'كافة الصلاحيات والإعدادات'**
  String get aiAllPermissionsAndSettings;

  /// No description provided for @aiSaveKeyAndStart.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المفتاح والبدء'**
  String get aiSaveKeyAndStart;

  /// No description provided for @aiStepNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get aiStepNext;

  /// No description provided for @aiStepBack.
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get aiStepBack;

  /// No description provided for @aiReflectionReviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة ملخص التأملات قبل المشاركة'**
  String get aiReflectionReviewTitle;

  /// No description provided for @aiReflectionReviewBody.
  ///
  /// In ar, this message translates to:
  /// **'تم تلخيص تأملاتك محلياً بدون إرسال أي نص حرفي. هذا هو النص الذي سيصل للمساعد:'**
  String get aiReflectionReviewBody;

  /// No description provided for @aiDoNotShare.
  ///
  /// In ar, this message translates to:
  /// **'عدم المشاركة'**
  String get aiDoNotShare;

  /// No description provided for @aiApproveAndShare.
  ///
  /// In ar, this message translates to:
  /// **'موافقة ومشاركة'**
  String get aiApproveAndShare;

  /// No description provided for @aiTyping.
  ///
  /// In ar, this message translates to:
  /// **'يكتب…'**
  String get aiTyping;

  /// No description provided for @aiReplyCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الرد'**
  String get aiReplyCopied;

  /// No description provided for @aiCopyBtn.
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get aiCopyBtn;

  /// No description provided for @aiToolAddActivity.
  ///
  /// In ar, this message translates to:
  /// **'إضافة نشاط: {title}'**
  String aiToolAddActivity(String title);

  /// No description provided for @aiToolInProject.
  ///
  /// In ar, this message translates to:
  /// **'ضمن مشروع: {name}'**
  String aiToolInProject(String name);

  /// No description provided for @aiToolSuggestedByAi.
  ///
  /// In ar, this message translates to:
  /// **'مقترح من المساعد'**
  String get aiToolSuggestedByAi;

  /// No description provided for @aiToolEditActivity.
  ///
  /// In ar, this message translates to:
  /// **'تعديل نشاط: {title}'**
  String aiToolEditActivity(String title);

  /// No description provided for @aiToolNewName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الجديد: {name}'**
  String aiToolNewName(String name);

  /// No description provided for @aiToolUpdateSchedule.
  ///
  /// In ar, this message translates to:
  /// **'تحديث التوقيت أو التكرار'**
  String get aiToolUpdateSchedule;

  /// No description provided for @aiToolDeleteActivity.
  ///
  /// In ar, this message translates to:
  /// **'حذف نشاط: {title}'**
  String aiToolDeleteActivity(String title);

  /// No description provided for @aiToolDeleteRequiresConfirm.
  ///
  /// In ar, this message translates to:
  /// **'يتطلب تأكيدك قبل الحذف النهائي'**
  String get aiToolDeleteRequiresConfirm;

  /// No description provided for @aiToolCreateProject.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء مشروع: {name}'**
  String aiToolCreateProject(String name);

  /// No description provided for @aiToolNewProject.
  ///
  /// In ar, this message translates to:
  /// **'مشروع جديد'**
  String get aiToolNewProject;

  /// No description provided for @aiToolIncludesTasks.
  ///
  /// In ar, this message translates to:
  /// **'يتضمن {count} مهام'**
  String aiToolIncludesTasks(int count);

  /// No description provided for @aiToolIgnore.
  ///
  /// In ar, this message translates to:
  /// **'تجاهل'**
  String get aiToolIgnore;

  /// No description provided for @aiToolConfirmAndAdd.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد وإضافة'**
  String get aiToolConfirmAndAdd;

  /// No description provided for @aiToolExecuted.
  ///
  /// In ar, this message translates to:
  /// **'تم التنفيذ والإضافة بنجاح'**
  String get aiToolExecuted;

  /// No description provided for @aiToolDismissed.
  ///
  /// In ar, this message translates to:
  /// **'تم تجاهل الاقتراح'**
  String get aiToolDismissed;

  /// No description provided for @aiDlResourceWarning.
  ///
  /// In ar, this message translates to:
  /// **'⚠️ تنبيه الموارد قبل التنزيل:\n• مساحة التخزين المطلوبة: {sizeMb} ميجابايت\n• الذاكرة العشوائية الموصى بها: {ramGb} جيجابايت\n• يُنصح بالتنزيل عبر شبكة واي فاي'**
  String aiDlResourceWarning(int sizeMb, String ramGb);

  /// No description provided for @aiDlProgressMb.
  ///
  /// In ar, this message translates to:
  /// **'{received} / {total} ميجابايت'**
  String aiDlProgressMb(String received, String total);

  /// No description provided for @aiDlSpeedMb.
  ///
  /// In ar, this message translates to:
  /// **'{speed} ميجابايت/ث'**
  String aiDlSpeedMb(String speed);

  /// No description provided for @aiDlResumeLater.
  ///
  /// In ar, this message translates to:
  /// **'إكمال لاحقاً'**
  String get aiDlResumeLater;

  /// No description provided for @aiDlContinueBg.
  ///
  /// In ar, this message translates to:
  /// **'متابعة في الخلفية'**
  String get aiDlContinueBg;

  /// No description provided for @aiDlStartBtn.
  ///
  /// In ar, this message translates to:
  /// **'بدء التنزيل'**
  String get aiDlStartBtn;

  /// No description provided for @aiDlCompletedReady.
  ///
  /// In ar, this message translates to:
  /// **'اكتمل التنزيل وجاهز للاستخدام'**
  String get aiDlCompletedReady;

  /// No description provided for @aiDlPausedAtPct.
  ///
  /// In ar, this message translates to:
  /// **'متوقف عند {pct}% · اضغط للإكمال'**
  String aiDlPausedAtPct(int pct);

  /// No description provided for @aiDlSpeedWithPct.
  ///
  /// In ar, this message translates to:
  /// **'{pct}% · {speed} ميجابايت/ث'**
  String aiDlSpeedWithPct(int pct, String speed);

  /// No description provided for @aiDlResumeBtn.
  ///
  /// In ar, this message translates to:
  /// **'إكمال'**
  String get aiDlResumeBtn;

  /// No description provided for @aiDlPauseBtn.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get aiDlPauseBtn;

  /// No description provided for @aiProactiveDismissToday.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء اليوم'**
  String get aiProactiveDismissToday;

  /// No description provided for @aiProactiveDiscussCta.
  ///
  /// In ar, this message translates to:
  /// **'ناقش المساعد لحلها'**
  String get aiProactiveDiscussCta;

  /// No description provided for @actDetailsRepeat.
  ///
  /// In ar, this message translates to:
  /// **'التكرار'**
  String get actDetailsRepeat;

  /// No description provided for @actDetailsLinkedPrayer.
  ///
  /// In ar, this message translates to:
  /// **'مرتبط بصلاة'**
  String get actDetailsLinkedPrayer;

  /// No description provided for @actDetailsProject.
  ///
  /// In ar, this message translates to:
  /// **'المشروع'**
  String get actDetailsProject;

  /// No description provided for @actDetailsEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get actDetailsEdit;

  /// No description provided for @actDetailsUndoDone.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الإنجاز'**
  String get actDetailsUndoDone;

  /// No description provided for @actDetailsMarkDone.
  ///
  /// In ar, this message translates to:
  /// **'تم الإنجاز اليوم'**
  String get actDetailsMarkDone;

  /// No description provided for @actDetailsUndoSkip.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التخطي'**
  String get actDetailsUndoSkip;

  /// No description provided for @actDetailsSkipToday.
  ///
  /// In ar, this message translates to:
  /// **'تخطي اليوم'**
  String get actDetailsSkipToday;

  /// No description provided for @actDetailsDailyGoal.
  ///
  /// In ar, this message translates to:
  /// **'الهدف اليومي: {target} {unit}'**
  String actDetailsDailyGoal(int target, String unit);

  /// No description provided for @actDetailsAchieved.
  ///
  /// In ar, this message translates to:
  /// **'المحقق: {current} {unit}'**
  String actDetailsAchieved(int current, String unit);

  /// No description provided for @actDetailsLogProgress.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل تقدم جديد'**
  String get actDetailsLogProgress;

  /// No description provided for @actRepeatOnce.
  ///
  /// In ar, this message translates to:
  /// **'مرة واحدة'**
  String get actRepeatOnce;

  /// No description provided for @actRepeatDaily.
  ///
  /// In ar, this message translates to:
  /// **'يومياً'**
  String get actRepeatDaily;

  /// No description provided for @actRepeatWeekly.
  ///
  /// In ar, this message translates to:
  /// **'أسبوعياً'**
  String get actRepeatWeekly;

  /// No description provided for @actRepeatMonthly.
  ///
  /// In ar, this message translates to:
  /// **'شهرياً'**
  String get actRepeatMonthly;

  /// No description provided for @actRepeatOpenUntilDone.
  ///
  /// In ar, this message translates to:
  /// **'مفتوحة (حتى الإتمام)'**
  String get actRepeatOpenUntilDone;

  /// No description provided for @actProgressTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تقدم: {title}'**
  String actProgressTitle(String title);

  /// No description provided for @actProgressCurrent.
  ///
  /// In ar, this message translates to:
  /// **'المسجل حالياً: {current} من {target} {unit}'**
  String actProgressCurrent(int current, int target, String unit);

  /// No description provided for @actProgressAmountLabel.
  ///
  /// In ar, this message translates to:
  /// **'المقدار المراد إضافته ({unit})'**
  String actProgressAmountLabel(String unit);

  /// No description provided for @actProgressHintExample.
  ///
  /// In ar, this message translates to:
  /// **'مثال: 10'**
  String get actProgressHintExample;

  /// No description provided for @actProgressSubmit.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل التقدم'**
  String get actProgressSubmit;

  /// No description provided for @addActCreateNewProject.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء مشروع جديد'**
  String get addActCreateNewProject;

  /// No description provided for @addActGeneralGroup.
  ///
  /// In ar, this message translates to:
  /// **'عام (بدون جانب محدد)'**
  String get addActGeneralGroup;

  /// No description provided for @addActAddGroupHint.
  ///
  /// In ar, this message translates to:
  /// **'إضافة جانب جديد…'**
  String get addActAddGroupHint;

  /// No description provided for @addActGroupLabel.
  ///
  /// In ar, this message translates to:
  /// **'الجانب'**
  String get addActGroupLabel;

  /// No description provided for @addActGeneralShort.
  ///
  /// In ar, this message translates to:
  /// **'عام'**
  String get addActGeneralShort;

  /// No description provided for @addActFreeLabel.
  ///
  /// In ar, this message translates to:
  /// **'حرة'**
  String get addActFreeLabel;

  /// No description provided for @addActRepeatOnceShort.
  ///
  /// In ar, this message translates to:
  /// **'مرة'**
  String get addActRepeatOnceShort;

  /// No description provided for @addActSetExactTime.
  ///
  /// In ar, this message translates to:
  /// **'تحديد وقت بالساعة'**
  String get addActSetExactTime;

  /// No description provided for @addActTimeAtChange.
  ///
  /// In ar, this message translates to:
  /// **'الساعة {time}  (تغيير)'**
  String addActTimeAtChange(String time);

  /// No description provided for @addActUnitPage.
  ///
  /// In ar, this message translates to:
  /// **'صفحة'**
  String get addActUnitPage;

  /// No description provided for @addActUnitMinute.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get addActUnitMinute;

  /// No description provided for @addActUnitTime.
  ///
  /// In ar, this message translates to:
  /// **'مرة'**
  String get addActUnitTime;

  /// No description provided for @addActCustomUnitTitle.
  ///
  /// In ar, this message translates to:
  /// **'وحدة قياس مخصصة'**
  String get addActCustomUnitTitle;

  /// No description provided for @addActCustomUnitHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: ركعة، آية، كوب، ساعة…'**
  String get addActCustomUnitHint;

  /// No description provided for @addActCustomShort.
  ///
  /// In ar, this message translates to:
  /// **'مخصصة'**
  String get addActCustomShort;

  /// No description provided for @addActGoalLabel.
  ///
  /// In ar, this message translates to:
  /// **'الهدف:'**
  String get addActGoalLabel;

  /// No description provided for @actFreeTasksTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهام الحرة (بدون صلاة محددة)'**
  String get actFreeTasksTitle;

  /// No description provided for @actFreeTasksCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} أنشطة'**
  String actFreeTasksCount(int count);

  /// No description provided for @actFreeTasksEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام حرة بعد'**
  String get actFreeTasksEmpty;

  /// No description provided for @projTaskActionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'خيارات المهمة'**
  String get projTaskActionsTitle;

  /// No description provided for @projTaskScheduleToday.
  ///
  /// In ar, this message translates to:
  /// **'جدولة اليوم'**
  String get projTaskScheduleToday;

  /// No description provided for @projTaskDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل المهمة'**
  String get projTaskDetails;

  /// No description provided for @projTaskEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المهمة'**
  String get projTaskEdit;

  /// No description provided for @projTaskDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف المهمة'**
  String get projTaskDelete;

  /// No description provided for @projTaskMoveGroup.
  ///
  /// In ar, this message translates to:
  /// **'نقل إلى جانب آخر'**
  String get projTaskMoveGroup;

  /// No description provided for @projTaskDone.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get projTaskDone;

  /// No description provided for @projTaskDeletedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المهمة'**
  String get projTaskDeletedSnack;

  /// No description provided for @projTaskScheduledSnack.
  ///
  /// In ar, this message translates to:
  /// **'تمت جدولة المهمة لليوم'**
  String get projTaskScheduledSnack;

  /// No description provided for @projTaskEmptyGroup.
  ///
  /// In ar, this message translates to:
  /// **'فارغة'**
  String get projTaskEmptyGroup;

  /// No description provided for @projTaskAddTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مهمة'**
  String get projTaskAddTooltip;

  /// No description provided for @projTaskAddFirst.
  ///
  /// In ar, this message translates to:
  /// **'أضف أول مهمة في هذا الجانب'**
  String get projTaskAddFirst;

  /// No description provided for @projTaskAddNewTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مهمة جديدة'**
  String get projTaskAddNewTitle;

  /// No description provided for @projGroupsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} مجموعات'**
  String projGroupsCount(int count);

  /// No description provided for @projOverviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة إنجاز المشاريع'**
  String get projOverviewTitle;

  /// No description provided for @projCountPill.
  ///
  /// In ar, this message translates to:
  /// **'{count} مشاريع'**
  String projCountPill(int count);

  /// No description provided for @projDonePill.
  ///
  /// In ar, this message translates to:
  /// **'{count} منجزة'**
  String projDonePill(int count);

  /// No description provided for @projRemainingPill.
  ///
  /// In ar, this message translates to:
  /// **'{count} متبقية'**
  String projRemainingPill(int count);

  /// No description provided for @projAddFromTemplates.
  ///
  /// In ar, this message translates to:
  /// **'إضافة من القوالب'**
  String get projAddFromTemplates;

  /// No description provided for @projHeaderStats.
  ///
  /// In ar, this message translates to:
  /// **'{groups} مجموعات • {done} من {total} مهام منجزة'**
  String projHeaderStats(int groups, int done, int total);

  /// No description provided for @locManualTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الموقع يدوياً'**
  String get locManualTitle;

  /// No description provided for @locNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لم يُعثر على نتائج مطابقة. جرّب كتابة اسم المدينة أو الدولة.'**
  String get locNoResults;

  /// No description provided for @locPopularCities.
  ///
  /// In ar, this message translates to:
  /// **'مدن شائعة للاختيار السريع:'**
  String get locPopularCities;

  /// No description provided for @locOrSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'أو ابحث عن أي مدينة أو حي:'**
  String get locOrSearchHint;

  /// No description provided for @locSearchExample.
  ///
  /// In ar, this message translates to:
  /// **'مثال: أسيوط، مصر أو Paris'**
  String get locSearchExample;

  /// No description provided for @prayerRemainingUntilAdhan.
  ///
  /// In ar, this message translates to:
  /// **'متبقي {remaining} حتى الأذان'**
  String prayerRemainingUntilAdhan(String remaining);

  /// No description provided for @prayerTimeNowEndsAt.
  ///
  /// In ar, this message translates to:
  /// **'دخل وقت الصلاة — ينتهي {endTime}'**
  String prayerTimeNowEndsAt(String endTime);

  /// No description provided for @prayerTimePassed.
  ///
  /// In ar, this message translates to:
  /// **'انقضى وقت هذه الصلاة'**
  String get prayerTimePassed;

  /// No description provided for @welcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في الرباط'**
  String get welcomeTitle;

  /// No description provided for @welcomeLocBody.
  ///
  /// In ar, this message translates to:
  /// **'لضبط مواقيت الصلاة بدقة حسب مدينتك، اختر الطريقة التي تفضلها لتحديد موقعك:'**
  String get welcomeLocBody;

  /// No description provided for @welcomeLocAuto.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الموقع تلقائياً'**
  String get welcomeLocAuto;

  /// No description provided for @welcomeLocManual.
  ///
  /// In ar, this message translates to:
  /// **'اختيار المدينة يدوياً'**
  String get welcomeLocManual;

  /// No description provided for @welcomeGpsDisabled.
  ///
  /// In ar, this message translates to:
  /// **'خدمة الموقع (GPS) مغلقة في الجهاز. فعّلها أو اختر المدينة يدوياً.'**
  String get welcomeGpsDisabled;

  /// No description provided for @welcomeGpsUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'خدمة الموقع غير متاحة هنا، اختر المدينة يدوياً.'**
  String get welcomeGpsUnavailable;

  /// No description provided for @welcomeGpsPermission.
  ///
  /// In ar, this message translates to:
  /// **'يلزم منح صلاحية الموقع لاختيار الوضع التلقائي.'**
  String get welcomeGpsPermission;

  /// No description provided for @welcomeLocSetSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم ضبط الموقع يدوياً: {place}'**
  String welcomeLocSetSnack(String place);

  /// No description provided for @appLockReason.
  ///
  /// In ar, this message translates to:
  /// **'قم بالتحقق لفتح تطبيق الرباط'**
  String get appLockReason;

  /// No description provided for @appLockWrongPin.
  ///
  /// In ar, this message translates to:
  /// **'رمز المرور غير صحيح'**
  String get appLockWrongPin;

  /// No description provided for @appLockTooMany.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة، انتظر {seconds} ثانية'**
  String appLockTooMany(int seconds);

  /// No description provided for @appLockAppName.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق الرباط'**
  String get appLockAppName;

  /// No description provided for @appLockEnterPin.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز المرور للمتابعة'**
  String get appLockEnterPin;

  /// No description provided for @iconCatWorship.
  ///
  /// In ar, this message translates to:
  /// **'العبادات'**
  String get iconCatWorship;

  /// No description provided for @iconCatWork.
  ///
  /// In ar, this message translates to:
  /// **'العلم والعمل'**
  String get iconCatWork;

  /// No description provided for @iconCatHealth.
  ///
  /// In ar, this message translates to:
  /// **'الصحة والرياضة'**
  String get iconCatHealth;

  /// No description provided for @iconCatLife.
  ///
  /// In ar, this message translates to:
  /// **'الحياة والعادات'**
  String get iconCatLife;

  /// No description provided for @iconSearchCurrent.
  ///
  /// In ar, this message translates to:
  /// **'ابحث (الحالية: {name})…'**
  String iconSearchCurrent(String name);

  /// No description provided for @iconSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن أيقونة بالاسم…'**
  String get iconSearchHint;

  /// No description provided for @iconNoMatch.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أيقونة مطابقة'**
  String get iconNoMatch;

  /// No description provided for @timeAmFull.
  ///
  /// In ar, this message translates to:
  /// **'صباحاً'**
  String get timeAmFull;

  /// No description provided for @timePmFull.
  ///
  /// In ar, this message translates to:
  /// **'مساءً'**
  String get timePmFull;

  /// No description provided for @timePickerTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الوقت'**
  String get timePickerTitle;

  /// No description provided for @timeAmBtn.
  ///
  /// In ar, this message translates to:
  /// **'صباحاً (ص)'**
  String get timeAmBtn;

  /// No description provided for @timePmBtn.
  ///
  /// In ar, this message translates to:
  /// **'مساءً (م)'**
  String get timePmBtn;

  /// No description provided for @timeConfirmBtn.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الوقت'**
  String get timeConfirmBtn;

  /// No description provided for @dayTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'غداً'**
  String get dayTomorrow;

  /// No description provided for @actionRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get actionRetry;

  /// No description provided for @failGoogleSha1.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تسجيل الدخول بحساب Google (تحقق من بصمة SHA-1 وإعدادات Google Play/Firebase).'**
  String get failGoogleSha1;

  /// No description provided for @failNoInternet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. تحقق من الشبكة ثم حاول مجدداً.'**
  String get failNoInternet;

  /// No description provided for @failInvalidData.
  ///
  /// In ar, this message translates to:
  /// **'البيانات غير صالحة. تأكد من الملف وحاول مرة أخرى.'**
  String get failInvalidData;

  /// No description provided for @failStorage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر حفظ البيانات. حاول مرة أخرى.'**
  String get failStorage;

  /// No description provided for @failLocation.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديد الموقع. يمكنك إدخال المدينة يدوياً من الإعدادات.'**
  String get failLocation;

  /// No description provided for @failPermission.
  ///
  /// In ar, this message translates to:
  /// **'الصلاحية مرفوضة. فعّلها من إعدادات التطبيق ثم حاول مرة أخرى.'**
  String get failPermission;

  /// No description provided for @failNotification.
  ///
  /// In ar, this message translates to:
  /// **'تعذر ضبط الإشعارات. تأكد من تفعيل الإشعارات للتطبيق.'**
  String get failNotification;

  /// No description provided for @failSync.
  ///
  /// In ar, this message translates to:
  /// **'تعذرت المزامنة الآن. بياناتك محفوظة محلياً، حاول لاحقاً.'**
  String get failSync;

  /// No description provided for @failUnknown.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع. حاول مرة أخرى.'**
  String get failUnknown;

  /// No description provided for @projTaskDoneSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إنجاز \"{title}\" ✓'**
  String projTaskDoneSnack(String title);

  /// No description provided for @projTaskUndoDoneSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم التراجع عن إنجاز \"{title}\"'**
  String projTaskUndoDoneSnack(String title);

  /// No description provided for @projTaskDeletedTitleSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف «{title}».'**
  String projTaskDeletedTitleSnack(String title);

  /// No description provided for @projTaskSkippedTitleSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تخطي «{title}» لليوم.'**
  String projTaskSkippedTitleSnack(String title);

  /// No description provided for @projTaskEndedTitleSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف «{title}» للمستقبل.'**
  String projTaskEndedTitleSnack(String title);

  /// No description provided for @projTaskAddedProgressSnack.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة {value} {unit} إلى \"{title}\"'**
  String projTaskAddedProgressSnack(String value, String unit, String title);

  /// No description provided for @syncFirebaseNotConfigured.
  ///
  /// In ar, this message translates to:
  /// **'خدمة Firebase غير مهيأة على هذا الجهاز.'**
  String get syncFirebaseNotConfigured;

  /// No description provided for @syncSignInRequired.
  ///
  /// In ar, this message translates to:
  /// **'يجب تسجيل الدخول أولاً لمزامنة البيانات.'**
  String get syncSignInRequired;

  /// No description provided for @syncNoCloudBackup.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نسخة سحابية محفوظة لهذا الحساب.'**
  String get syncNoCloudBackup;

  /// No description provided for @googleSignInCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء تسجيل الدخول بحساب Google.'**
  String get googleSignInCancelled;

  /// No description provided for @googleAccountMismatch.
  ///
  /// In ar, this message translates to:
  /// **'حساب Google المختار لا يطابق الحساب المسجّل به في التطبيق. أعد تسجيل الدخول بنفس الحساب.'**
  String get googleAccountMismatch;

  /// No description provided for @googleScopeDenied.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم منح الصلاحية المطلوبة من حساب Google.'**
  String get googleScopeDenied;

  /// No description provided for @driveAccessFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الوصول إلى Google Drive ({code}).'**
  String driveAccessFailed(int code);

  /// No description provided for @driveUpdateFailed.
  ///
  /// In ar, this message translates to:
  /// **'فشل تحديث النسخة على Google Drive ({code}).'**
  String driveUpdateFailed(int code);

  /// No description provided for @driveUploadFailed.
  ///
  /// In ar, this message translates to:
  /// **'فشل رفع النسخة إلى Google Drive ({code}).'**
  String driveUploadFailed(int code);

  /// No description provided for @driveDownloadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تنزيل النسخة من Google Drive ({code}).'**
  String driveDownloadFailed(int code);

  /// No description provided for @gcalTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرباط — أوقات الصلاة'**
  String get gcalTitle;

  /// No description provided for @gcalDesc.
  ///
  /// In ar, this message translates to:
  /// **'أوقات الصلاة والأنشطة المجدولة من تطبيق الرباط'**
  String get gcalDesc;

  /// No description provided for @gcalCreateFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إنشاء تقويم الرباط في Google ({code}).'**
  String gcalCreateFailed(int code);

  /// No description provided for @gcalMissingId.
  ///
  /// In ar, this message translates to:
  /// **'لم يُعد Google معرف التقويم الجديد.'**
  String get gcalMissingId;

  /// No description provided for @gcalSyncFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذرت مزامنة أحداث اليوم مع تقويم Google. تحقق من الاتصال والصلاحيات.'**
  String get gcalSyncFailed;

  /// No description provided for @icsPrayerSummary.
  ///
  /// In ar, this message translates to:
  /// **'صلاة {prayer}'**
  String icsPrayerSummary(String prayer);

  /// No description provided for @icsPrayerDesc.
  ///
  /// In ar, this message translates to:
  /// **'وقت صلاة {prayer} — تطبيق الرباط'**
  String icsPrayerDesc(String prayer);

  /// No description provided for @icsActivityDesc.
  ///
  /// In ar, this message translates to:
  /// **'نشاط مجدول — تطبيق الرباط'**
  String get icsActivityDesc;

  /// No description provided for @icsShareSubject.
  ///
  /// In ar, this message translates to:
  /// **'جدول الرباط (.ics)'**
  String get icsShareSubject;

  /// No description provided for @icsSaveTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصدير جدول اليوم (.ics)'**
  String get icsSaveTitle;

  /// No description provided for @backupSaveDialog.
  ///
  /// In ar, this message translates to:
  /// **'حفظ النسخة الاحتياطية'**
  String get backupSaveDialog;

  /// No description provided for @backupPickDialog.
  ///
  /// In ar, this message translates to:
  /// **'اختر ملف النسخة الاحتياطية'**
  String get backupPickDialog;

  /// No description provided for @backupEmptyFile.
  ///
  /// In ar, this message translates to:
  /// **'الملف فارغ أو غير قابل للقراءة.'**
  String get backupEmptyFile;

  /// No description provided for @backupInvalidSchema.
  ///
  /// In ar, this message translates to:
  /// **'هيكلة الملف غير صحيحة.'**
  String get backupInvalidSchema;

  /// No description provided for @backupUnsupportedVersion.
  ///
  /// In ar, this message translates to:
  /// **'إصدار النسخة غير مدعوم.'**
  String get backupUnsupportedVersion;

  /// No description provided for @autoBackupSaveDialog.
  ///
  /// In ar, this message translates to:
  /// **'حفظ نسخة من الملف التلقائي'**
  String get autoBackupSaveDialog;

  /// No description provided for @autoBackupMissing.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد ملف حفظ تلقائي بعد.'**
  String get autoBackupMissing;

  /// No description provided for @autoBackupEmpty.
  ///
  /// In ar, this message translates to:
  /// **'ملف الحفظ التلقائي فارغ.'**
  String get autoBackupEmpty;

  /// No description provided for @statsFeedbackGreat.
  ///
  /// In ar, this message translates to:
  /// **'أسبوع متوازن بين الأنشطة والتركيز — تابع على هذا المنوال.'**
  String get statsFeedbackGreat;

  /// No description provided for @statsFeedbackGood.
  ///
  /// In ar, this message translates to:
  /// **'إيقاع جيد. حاول إضافة جلسة تركيز قصيرة بين الحصص.'**
  String get statsFeedbackGood;

  /// No description provided for @statsFeedbackStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ بخطوة صغيرة بعد كل صلاة؛ التراكم يصنع الفارق.'**
  String get statsFeedbackStart;

  /// No description provided for @statsGeneralNoGroup.
  ///
  /// In ar, this message translates to:
  /// **'مهام عامة (بدون جانب)'**
  String get statsGeneralNoGroup;

  /// No description provided for @fgPause.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get fgPause;

  /// No description provided for @fgResume.
  ///
  /// In ar, this message translates to:
  /// **'استئناف'**
  String get fgResume;

  /// No description provided for @fgChannelName.
  ///
  /// In ar, this message translates to:
  /// **'جلسات التركيز — الرباط'**
  String get fgChannelName;

  /// No description provided for @fgChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'عرض الوقت المتبقي وأزرار الإيقاف المؤقت والاستئناف والإلغاء والحفظ الجزئي.'**
  String get fgChannelDesc;

  /// No description provided for @fgDefaultTitle.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تركيز'**
  String get fgDefaultTitle;

  /// No description provided for @fgPausedText.
  ///
  /// In ar, this message translates to:
  /// **'موقوفة مؤقتاً · اضغط «استئناف» للمتابعة أو «حفظ» (بعد ١٠د)'**
  String get fgPausedText;

  /// No description provided for @fgActiveText.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تركيز نشطة · يمكنك الإيقاف أو الحفظ مباشرة'**
  String get fgActiveText;

  /// No description provided for @notifAiDlTitle.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تنزيل {model} ({pct}%)'**
  String notifAiDlTitle(String model, int pct);

  /// No description provided for @notifAiDlBody.
  ///
  /// In ar, this message translates to:
  /// **'{rec} / {tot} ميجابايت · {speed} ميجابايت/ث'**
  String notifAiDlBody(String rec, String tot, String speed);

  /// No description provided for @notifAiDlChannel.
  ///
  /// In ar, this message translates to:
  /// **'تنزيل نماذج RibatAI'**
  String get notifAiDlChannel;

  /// No description provided for @notifAiDlChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'متابعة تقدم تنزيل نماذج الذكاء الاصطناعي المحلية.'**
  String get notifAiDlChannelDesc;

  /// No description provided for @notifAiDlPausedTitle.
  ///
  /// In ar, this message translates to:
  /// **'توقف تنزيل {model} ({pct}%)'**
  String notifAiDlPausedTitle(String model, int pct);

  /// No description provided for @notifAiDlPausedBody.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ {rec} ميجابايت · افتح التطبيق للإكمال من حيث توقفت'**
  String notifAiDlPausedBody(String rec);

  /// No description provided for @notifAiDlDoneTitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتمل تنزيل {model}'**
  String notifAiDlDoneTitle(String model);

  /// No description provided for @notifAiDlDoneBody.
  ///
  /// In ar, this message translates to:
  /// **'النموذج جاهز الآن للعمل بدون إنترنت.'**
  String get notifAiDlDoneBody;

  /// No description provided for @notifAiAlertsChannel.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات RibatAI الذكية'**
  String get notifAiAlertsChannel;

  /// No description provided for @notifActsChannel.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات الأنشطة والعادات'**
  String get notifActsChannel;

  /// No description provided for @notifActsChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات لمواعيد أداء المهام والعادات والأنشطة.'**
  String get notifActsChannelDesc;

  /// No description provided for @notifPrePrayerChannel.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات اقتراب الصلاة'**
  String get notifPrePrayerChannel;

  /// No description provided for @notifPrePrayerChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات بهدوء قبل دخول وقت الصلاة للاستعداد.'**
  String get notifPrePrayerChannelDesc;

  /// No description provided for @notifPostPrayerChannel.
  ///
  /// In ar, this message translates to:
  /// **'مراحل اليوم وأوقات الصلاة'**
  String get notifPostPrayerChannel;

  /// No description provided for @notifPostPrayerChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'رسائل تحفيزية بعد الصلاة لتحديد أهداف المرحلة.'**
  String get notifPostPrayerChannelDesc;

  /// No description provided for @notifPrePrayerTitle.
  ///
  /// In ar, this message translates to:
  /// **'اقترب وقت {prayer}'**
  String notifPrePrayerTitle(String prayer);

  /// No description provided for @notifPrePrayerQuietBody.
  ///
  /// In ar, this message translates to:
  /// **'وضع الهدوء مفعل. أنهِ ما لديك واستعد للصلاة.'**
  String get notifPrePrayerQuietBody;

  /// No description provided for @notifPrePrayerReadyBody.
  ///
  /// In ar, this message translates to:
  /// **'استعد بهدوء للصلاة القادمة'**
  String get notifPrePrayerReadyBody;

  /// No description provided for @notifPostPrayerTitle.
  ///
  /// In ar, this message translates to:
  /// **'بدأت مرحلة {prayer}'**
  String notifPostPrayerTitle(String prayer);

  /// No description provided for @notifPostPrayerBody.
  ///
  /// In ar, this message translates to:
  /// **'ما المهمة أو النشاط الذي تريد إنجازه الآن؟'**
  String get notifPostPrayerBody;

  /// No description provided for @notifActivityDueTitle.
  ///
  /// In ar, this message translates to:
  /// **'موعد نشاطك: {title}'**
  String notifActivityDueTitle(String title);

  /// No description provided for @notifFocusEndedTitle.
  ///
  /// In ar, this message translates to:
  /// **'انتهت جلسة التركيز'**
  String get notifFocusEndedTitle;

  /// No description provided for @notifFocusEndedChannel.
  ///
  /// In ar, this message translates to:
  /// **'انتهاء جلسة التركيز'**
  String get notifFocusEndedChannel;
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
