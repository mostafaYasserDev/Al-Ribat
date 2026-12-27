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
  /// **'المشاريع'**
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

  /// No description provided for @fontRubik.
  ///
  /// In ar, this message translates to:
  /// **'روبيك — Rubik'**
  String get fontRubik;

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

  /// No description provided for @settingsHubPersonalizationSub.
  ///
  /// In ar, this message translates to:
  /// **'اللغة، الخط، العبارات، وظهور المشاريع'**
  String get settingsHubPersonalizationSub;

  /// No description provided for @settingsHubPrayerAlertsSub.
  ///
  /// In ar, this message translates to:
  /// **'الموقع، طريقة الحساب، والتنبيهات'**
  String get settingsHubPrayerAlertsSub;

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
  /// **'{remaining} حتى أذان {prayer}'**
  String homeRemainingToPrayer(String remaining, String prayer);

  /// No description provided for @homeUntilAdhanLabel.
  ///
  /// In ar, this message translates to:
  /// **'حتى أذان {prayer}'**
  String homeUntilAdhanLabel(String prayer);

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
  /// **'تركيز مفتوح'**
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

  /// No description provided for @focusCompleteAddReflection.
  ///
  /// In ar, this message translates to:
  /// **'إضافة شعور أو خاطرة (اختياري)'**
  String get focusCompleteAddReflection;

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

  /// No description provided for @reflectionEditorWordCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} كلمة'**
  String reflectionEditorWordCount(int count);

  /// No description provided for @reflectionStarterPrompt1.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي أنعم الله به عليك اليوم؟'**
  String get reflectionStarterPrompt1;

  /// No description provided for @reflectionStarterPrompt2.
  ///
  /// In ar, this message translates to:
  /// **'درس أو فكرة توقفت عندها اليوم'**
  String get reflectionStarterPrompt2;

  /// No description provided for @reflectionStarterPrompt3.
  ///
  /// In ar, this message translates to:
  /// **'دعاء أو نية في قلبك الآن'**
  String get reflectionStarterPrompt3;

  /// No description provided for @reflectionShareTitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة التأمل'**
  String get reflectionShareTitle;

  /// No description provided for @reflectionShareSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'صمّم بطاقة أنيقة أو انسخها كنص منسّق'**
  String get reflectionShareSubtitle;

  /// No description provided for @reflectionShareStyleCream.
  ///
  /// In ar, this message translates to:
  /// **'ورقي دافئ'**
  String get reflectionShareStyleCream;

  /// No description provided for @reflectionShareStyleEmerald.
  ///
  /// In ar, this message translates to:
  /// **'زمردي الرباط'**
  String get reflectionShareStyleEmerald;

  /// No description provided for @reflectionShareStyleMidnight.
  ///
  /// In ar, this message translates to:
  /// **'ليلي هادئ'**
  String get reflectionShareStyleMidnight;

  /// No description provided for @reflectionShareStyleMood.
  ///
  /// In ar, this message translates to:
  /// **'لون الشعور'**
  String get reflectionShareStyleMood;

  /// No description provided for @reflectionShareStyleMinimal.
  ///
  /// In ar, this message translates to:
  /// **'بسيط نقي'**
  String get reflectionShareStyleMinimal;

  /// No description provided for @reflectionShareRatioAuto.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get reflectionShareRatioAuto;

  /// No description provided for @reflectionShareRatioSquare.
  ///
  /// In ar, this message translates to:
  /// **'مربع 1:1'**
  String get reflectionShareRatioSquare;

  /// No description provided for @reflectionShareRatioStory.
  ///
  /// In ar, this message translates to:
  /// **'ستوري 9:16'**
  String get reflectionShareRatioStory;

  /// No description provided for @reflectionShareShowTitle.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get reflectionShareShowTitle;

  /// No description provided for @reflectionShareShowDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get reflectionShareShowDate;

  /// No description provided for @reflectionShareShowPrayer.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة'**
  String get reflectionShareShowPrayer;

  /// No description provided for @reflectionShareShowMood.
  ///
  /// In ar, this message translates to:
  /// **'الشعور'**
  String get reflectionShareShowMood;

  /// No description provided for @reflectionShareShowProject.
  ///
  /// In ar, this message translates to:
  /// **'المشروع'**
  String get reflectionShareShowProject;

  /// No description provided for @reflectionShareShowBrand.
  ///
  /// In ar, this message translates to:
  /// **'توقيع الرباط'**
  String get reflectionShareShowBrand;

  /// No description provided for @reflectionShareAsImageBtn.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة كصورة PNG'**
  String get reflectionShareAsImageBtn;

  /// No description provided for @reflectionShareAsTextBtn.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة كنص'**
  String get reflectionShareAsTextBtn;

  /// No description provided for @reflectionShareCopyTextBtn.
  ///
  /// In ar, this message translates to:
  /// **'نسخ النص'**
  String get reflectionShareCopyTextBtn;

  /// No description provided for @reflectionShareImageErr.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تجهيز صورة البطاقة على هذا الجهاز.'**
  String get reflectionShareImageErr;

  /// No description provided for @reflectionSharePreviewSection.
  ///
  /// In ar, this message translates to:
  /// **'المعاينة الحية'**
  String get reflectionSharePreviewSection;

  /// No description provided for @reflectionShareTemplateSection.
  ///
  /// In ar, this message translates to:
  /// **'القالب والمقاس'**
  String get reflectionShareTemplateSection;

  /// No description provided for @reflectionSharePrivacySection.
  ///
  /// In ar, this message translates to:
  /// **'إظهار في المشاركة'**
  String get reflectionSharePrivacySection;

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
  /// **'يفتح صفحة الشكاوى والاقتراحات'**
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

  /// No description provided for @aboutLastUpdated.
  ///
  /// In ar, this message translates to:
  /// **'آخر تحديث: ديسمبر 2026'**
  String get aboutLastUpdated;

  /// No description provided for @aboutFeatPrayer.
  ///
  /// In ar, this message translates to:
  /// **'تنظيم الأنشطة والعادات حول الصلوات الخمس'**
  String get aboutFeatPrayer;

  /// No description provided for @aboutFeatProjects.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع ومشاركة القوالب (.ribat وQR والمجتمع)'**
  String get aboutFeatProjects;

  /// No description provided for @aboutFeatFocus.
  ///
  /// In ar, this message translates to:
  /// **'جلسات تركيز وإحصائيات وتقارير ذكية'**
  String get aboutFeatFocus;

  /// No description provided for @aboutFeatAi.
  ///
  /// In ar, this message translates to:
  /// **'مساعد RibatAI الذكي (محلي أو سحابي بمفتاحك)'**
  String get aboutFeatAi;

  /// No description provided for @aboutFeatReflections.
  ///
  /// In ar, this message translates to:
  /// **'التأملات اليومية وتتبع الحالة المزاجية'**
  String get aboutFeatReflections;

  /// No description provided for @aboutFeatCustomize.
  ///
  /// In ar, this message translates to:
  /// **'6 لغات وخطوط عربية مخصصة (بينها خط ثمانية)'**
  String get aboutFeatCustomize;

  /// No description provided for @aboutPrivacyHeading.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية لتطبيق الرباط'**
  String get aboutPrivacyHeading;

  /// No description provided for @aboutPrivacyBody.
  ///
  /// In ar, this message translates to:
  /// **'1. حماية البيانات المحلية (أوفلاين أولاً)\nنحن نؤمن بأن بياناتك الشخصية ملك لك وحدك. جميع البيانات التي تدخلها في التطبيق (الأنشطة، المشاريع، الحالات المزاجية، التأملات، وتفضيلات أسلوب المساعد الذكي) تُحفظ محلياً على جهازك بشكل افتراضي.\n\n2. المزامنة السحابية الاختيارية (Google Drive)\nيمكنك اختيار تسجيل الدخول بحساب Google لحفظ نسخة احتياطية خاصة بك في مجلد التطبيق المخفي على Google Drive (appDataFolder). هذه الميزة اختيارية بالكامل ولا يطّلع عليها مطورو التطبيق.\n\n3. مشاركة المشاريع ومجتمع القوالب (.ribat وCloud Firestore)\nتصدير واستيراد ملفات .ribat يعمل محلياً بالكامل بدون إنترنت مع فحص أمني صارم (حد أقصى 512 KB وتنقية المحارف الضارة). وعند اختيارك الصريح لنشر مشروع برمز قصير (RBT-XXXXXX) أو في مجتمع القوالب، يُرفع هيكل المشروع فقط (العنوان، الأيقونة، المجموعات، وأسماء وجداول المهام) دون أي سجل إنجازات أو تأملات أو مواقع صلاة أو منبهات. وتُستخدم مصادقة Firebase المجهولة فقط لحماية عمليات النشر والإبلاغ.\n\n4. المساعد الذكي (RibatAI)\nيعمل المساعد محلياً على جهازك بدون إنترنت (نماذج GGUF)، أو اختيارياً عبر Groq Cloud باستخدام مفتاح API الخاص بك المحفوظ محلياً في مخزن مشفّر، مع تحكم كامل منك في الصلاحيات المسموح بها.\n\n5. الأذونات المطلوبة\n• الموقع الجغرافي: يُستخدم فقط لحساب أوقات الصلاة بدقة بناءً على موقعك.\n• الإشعارات والمنبهات: تُستخدم لتنبيهك بأوقات الصلاة والأنشطة.\n• خدمة المقدمة (specialUse): لإبقاء مؤقت جلسة التركيز دقيقاً في الخلفية.\n\n6. انعدام الإعلانات والتتبع\nالتطبيق خالٍ تماماً من الإعلانات وأدوات التتبع والتحليلات الإعلانية (بدون firebase-analytics وبدون معرّف الإعلانات AD_ID).\n\n7. التعديلات على سياسة الخصوصية\nقد نُحدّث هذه السياسة من وقت لآخر لتواكب الميزات الجديدة، ويمكنك الاطلاع على النسخة المنشورة على al-ribat.pages.dev/privacy.'**
  String get aboutPrivacyBody;

  /// No description provided for @aboutTermsBody.
  ///
  /// In ar, this message translates to:
  /// **'1. قبول الشروط\nباستخدامك لتطبيق \"الرباط\"، فإنك توافق على الالتزام بهذه الشروط.\n\n2. الاستخدام الشخصي العادل\nالتطبيق مُصمّم للاستخدام الشخصي غير التجاري. يُرجى عدم استخدام الهندسة العكسية أو محاولة اختراق أو تعطيل خدمات التطبيق.\n\n3. دقة مواقيت الصلاة وإخلاء المسؤولية\nرغم سعينا الدائم لتوفير أوقات صلاة وتنبيهات دقيقة، يُقدَّم التطبيق \"كما هو\". لا يتحمل المطورون أي مسؤولية قانونية عن أي تفويت لموعد أو فرق ناتج عن الحسابات الفلكية التي قد تختلف قليلاً من بلد لآخر.\n\n4. المشاريع المشتركة ومجتمع القوالب\nعند نشرك لمشروع أو قالب، فإنك تقرّ بأنه لا يحتوي على محتوى مسيء أو مضلّل أو مخالف. تتوفر آلية للإبلاغ عن القوالب المخالفة، ويحتفظ المطورون بحق إزالة أي محتوى ينتهك هذه الشروط.\n\n5. المساعد الذكي (RibatAI)\nالمساعد أداة تقنية مساعدة لتنظيم الوقت والإنتاجية فقط، ومقترحاته لا تُعدّ فتوى شرعية أو استشارة طبية أو قانونية. يُرجى مراجعة المختصين في المسائل المتخصصة.\n\n6. الملكية الفكرية\nجميع حقوق الاسم والتصميم والهوية محفوظة لمطوري تطبيق الرباط.\n\n7. التواصل والدعم\nلأي استفسار أو شكوى أو اقتراح، يمكنك مراسلتنا عبر صفحة الدعم الجديدة: mostafayasser.online/feedback.'**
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

  /// No description provided for @hijriMonth1.
  ///
  /// In ar, this message translates to:
  /// **'محرّم'**
  String get hijriMonth1;

  /// No description provided for @hijriMonth2.
  ///
  /// In ar, this message translates to:
  /// **'صفر'**
  String get hijriMonth2;

  /// No description provided for @hijriMonth3.
  ///
  /// In ar, this message translates to:
  /// **'ربيع الأول'**
  String get hijriMonth3;

  /// No description provided for @hijriMonth4.
  ///
  /// In ar, this message translates to:
  /// **'ربيع الآخر'**
  String get hijriMonth4;

  /// No description provided for @hijriMonth5.
  ///
  /// In ar, this message translates to:
  /// **'جمادى الأولى'**
  String get hijriMonth5;

  /// No description provided for @hijriMonth6.
  ///
  /// In ar, this message translates to:
  /// **'جمادى الآخرة'**
  String get hijriMonth6;

  /// No description provided for @hijriMonth7.
  ///
  /// In ar, this message translates to:
  /// **'رجب'**
  String get hijriMonth7;

  /// No description provided for @hijriMonth8.
  ///
  /// In ar, this message translates to:
  /// **'شعبان'**
  String get hijriMonth8;

  /// No description provided for @hijriMonth9.
  ///
  /// In ar, this message translates to:
  /// **'رمضان'**
  String get hijriMonth9;

  /// No description provided for @hijriMonth10.
  ///
  /// In ar, this message translates to:
  /// **'شوّال'**
  String get hijriMonth10;

  /// No description provided for @hijriMonth11.
  ///
  /// In ar, this message translates to:
  /// **'ذو القعدة'**
  String get hijriMonth11;

  /// No description provided for @hijriMonth12.
  ///
  /// In ar, this message translates to:
  /// **'ذو الحجة'**
  String get hijriMonth12;

  /// No description provided for @hijriYearSuffix.
  ///
  /// In ar, this message translates to:
  /// **'هـ'**
  String get hijriYearSuffix;

  /// No description provided for @quoteActive01.
  ///
  /// In ar, this message translates to:
  /// **'خطوة صغيرة اليوم تبني عادة الغد.'**
  String get quoteActive01;

  /// No description provided for @quoteActive02.
  ///
  /// In ar, this message translates to:
  /// **'ثباتك أثمن من اندفاعك؛ واصل بهدوء.'**
  String get quoteActive02;

  /// No description provided for @quoteActive03.
  ///
  /// In ar, this message translates to:
  /// **'النية الصافية تجعل العمل أخف.'**
  String get quoteActive03;

  /// No description provided for @quoteActive04.
  ///
  /// In ar, this message translates to:
  /// **'لا تؤجل ما يقوّي روحك دقيقة واحدة.'**
  String get quoteActive04;

  /// No description provided for @quoteActive05.
  ///
  /// In ar, this message translates to:
  /// **'من جدّ وجد، ومن زرع حصد.'**
  String get quoteActive05;

  /// No description provided for @quoteActive06.
  ///
  /// In ar, this message translates to:
  /// **'بارك الله في وقتك؛ ابدأ الآن.'**
  String get quoteActive06;

  /// No description provided for @quoteActive07.
  ///
  /// In ar, this message translates to:
  /// **'العادة الحسنة صدقة على نفسك كل يوم.'**
  String get quoteActive07;

  /// No description provided for @quoteActive08.
  ///
  /// In ar, this message translates to:
  /// **'ما خاب من استعان بالله ثم بسعيه.'**
  String get quoteActive08;

  /// No description provided for @quoteActive09.
  ///
  /// In ar, this message translates to:
  /// **'قليل دائم خير من كثير منقطع.'**
  String get quoteActive09;

  /// No description provided for @quoteActive10.
  ///
  /// In ar, this message translates to:
  /// **'الاستمرارية تصنع المعجزات.'**
  String get quoteActive10;

  /// No description provided for @quoteActive11.
  ///
  /// In ar, this message translates to:
  /// **'بادر قبل أن تغادر.'**
  String get quoteActive11;

  /// No description provided for @quoteIdle01.
  ///
  /// In ar, this message translates to:
  /// **'وقتك الآن ثمين، استثمره في إضافة نشاط ينفعك.'**
  String get quoteIdle01;

  /// No description provided for @quoteIdle02.
  ///
  /// In ar, this message translates to:
  /// **'لحظات الفراغ فرصة لزرع عادة جديدة مفيدة.'**
  String get quoteIdle02;

  /// No description provided for @quoteIdle03.
  ///
  /// In ar, this message translates to:
  /// **'لا تترك يومك يمر دون إنجاز، أضف نشاطاً الآن!'**
  String get quoteIdle03;

  /// No description provided for @quoteIdle04.
  ///
  /// In ar, this message translates to:
  /// **'ما رأيك في إضافة عادة صغيرة تغير مسار يومك؟'**
  String get quoteIdle04;

  /// No description provided for @quoteIdle05.
  ///
  /// In ar, this message translates to:
  /// **'استثمر هدوء هذه اللحظة في تحديد هدف بسيط.'**
  String get quoteIdle05;

  /// No description provided for @quoteIdle06.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة بيضاء، أنت من يقرر ما سيكتب فيها اليوم.'**
  String get quoteIdle06;

  /// No description provided for @quoteIdle07.
  ///
  /// In ar, this message translates to:
  /// **'لا بأس بوقت مستقطع، لكن اجعل ما بعده إضافة مثمرة.'**
  String get quoteIdle07;

  /// No description provided for @aiQualityAcceptable.
  ///
  /// In ar, this message translates to:
  /// **'مقبولة'**
  String get aiQualityAcceptable;

  /// No description provided for @aiQualityGood.
  ///
  /// In ar, this message translates to:
  /// **'جيدة'**
  String get aiQualityGood;

  /// No description provided for @aiQualityExcellent.
  ///
  /// In ar, this message translates to:
  /// **'ممتازة'**
  String get aiQualityExcellent;

  /// No description provided for @aiModelBadgeLight.
  ///
  /// In ar, this message translates to:
  /// **'خفيف'**
  String get aiModelBadgeLight;

  /// No description provided for @aiModelDescLight.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى لجودة عربية متماسكة وسرعة جيدة على الهواتف المتوسطة.'**
  String get aiModelDescLight;

  /// No description provided for @aiModelBadgeBalanced.
  ///
  /// In ar, this message translates to:
  /// **'متوازن'**
  String get aiModelBadgeBalanced;

  /// No description provided for @aiModelDescBalanced.
  ///
  /// In ar, this message translates to:
  /// **'مستقر وممتاز في الفصحى واللهجات وتنفيذ التعليمات دون تفكير مطوّل.'**
  String get aiModelDescBalanced;

  /// No description provided for @aiModelBadgeSmart.
  ///
  /// In ar, this message translates to:
  /// **'ذكي'**
  String get aiModelBadgeSmart;

  /// No description provided for @aiModelDescSmart.
  ///
  /// In ar, this message translates to:
  /// **'النموذج المحلي الوحيد المعتمد لجودة عربية ممتازة وفهم عميق وتنفيذ الأوامر؛ يحتاج جهازاً قوياً بذاكرة 8 جيجابايت فأكثر.'**
  String get aiModelDescSmart;

  /// No description provided for @aiLocalLowRamTip.
  ///
  /// In ar, this message translates to:
  /// **'النماذج المحلية ذات الجودة الموثوقة تحتاج جهازاً قوياً. إن كان جهازك ضعيفاً فاستخدم المزوّد السحابي (Groq) المجاني والسريع مؤقتاً، ونعمل على توفير نموذج خفيف وقوي مستقبلاً.'**
  String get aiLocalLowRamTip;

  /// No description provided for @aiModelSpeedFast.
  ///
  /// In ar, this message translates to:
  /// **'سريع'**
  String get aiModelSpeedFast;

  /// No description provided for @aiModelSpeedMedium.
  ///
  /// In ar, this message translates to:
  /// **'متوسط'**
  String get aiModelSpeedMedium;

  /// No description provided for @aiAlertBusyTitle.
  ///
  /// In ar, this message translates to:
  /// **'جدولة مزدحمة {label}'**
  String aiAlertBusyTitle(String label);

  /// No description provided for @aiAlertBusyBody.
  ///
  /// In ar, this message translates to:
  /// **'لديك {count} مهام في فترة ~{minutes} دقيقة فقط. هل نعيد توزيعها لتخفيف الضغط؟'**
  String aiAlertBusyBody(int count, int minutes);

  /// No description provided for @aiAlertBusyPrompt.
  ///
  /// In ar, this message translates to:
  /// **'لدي {count} مهام {label} ({minutes} دقيقة فقط): {titles}. اقترح لي إعادة توزيع مناسبة على بقية الصلوات.'**
  String aiAlertBusyPrompt(int count, String label, int minutes, String titles);

  /// No description provided for @aiAlertFullDayTitle.
  ///
  /// In ar, this message translates to:
  /// **'يوم حافل بالمهام ({count} مهام)'**
  String aiAlertFullDayTitle(int count);

  /// No description provided for @aiAlertFullDayBody.
  ///
  /// In ar, this message translates to:
  /// **'لم يُنجز أي نشاط بعد مع اقتراب المساء. هل نرتب الأولويات لتنجز أهمها اليوم؟'**
  String get aiAlertFullDayBody;

  /// No description provided for @aiAlertFullDayPrompt.
  ///
  /// In ar, this message translates to:
  /// **'لدي {count} مهام متبقية اليوم ولم أبدأ بعد. رتب لي أولوياتها بخطة واقعية قبل النوم.'**
  String aiAlertFullDayPrompt(int count);

  /// No description provided for @aiErrMissingGroqKey.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال مفتاح Groq API أولاً.'**
  String get aiErrMissingGroqKey;

  /// No description provided for @aiErrInvalidGroqKey.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح Groq غير صالح أو منتهي الصلاحية. تحقق منه في الإعدادات.'**
  String get aiErrInvalidGroqKey;

  /// No description provided for @aiErrGroqRateLimit.
  ///
  /// In ar, this message translates to:
  /// **'تم تجاوز حد الطلبات المؤقت على Groq. انتظر قليلاً ثم أعد المحاولة.'**
  String get aiErrGroqRateLimit;

  /// No description provided for @aiErrGroqModelUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'النموذج المختار غير متاح حالياً على Groq (404). جرّب نموذجاً آخر من الإعدادات.'**
  String get aiErrGroqModelUnavailable;

  /// No description provided for @aiErrGroqStatus.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الاتصال بخدمة Groq (رمز {code}).'**
  String aiErrGroqStatus(int code);

  /// No description provided for @aiErrNoInternetRetry.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. تحقق من الشبكة ثم أعد المحاولة.'**
  String get aiErrNoInternetRetry;

  /// No description provided for @aiErrGroqTimeout.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة الاتصال بخدمة Groq. حاول مجدداً.'**
  String get aiErrGroqTimeout;

  /// No description provided for @aiErrLocalModelMissing.
  ///
  /// In ar, this message translates to:
  /// **'ملف النموذج المحلي غير موجود. أعد تنزيله من الإعدادات.'**
  String get aiErrLocalModelMissing;

  /// No description provided for @aiErrLocalModelRun.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تشغيل النموذج المحلي على هذا الجهاز. جرّب نموذجاً أخف أو استخدم السحابي.'**
  String get aiErrLocalModelRun;

  /// No description provided for @aiErrLocalModelUnexpected.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء التشغيل المحلي للنموذج.'**
  String get aiErrLocalModelUnexpected;

  /// No description provided for @aiErrDlStatus.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تنزيل النموذج (رمز {code}).'**
  String aiErrDlStatus(int code);

  /// No description provided for @aiErrDlInterrupted.
  ///
  /// In ar, this message translates to:
  /// **'توقف التنزيل قبل اكتمال الملف. يمكنك الإكمال لاحقاً.'**
  String get aiErrDlInterrupted;

  /// No description provided for @aiErrDlCorrupt.
  ///
  /// In ar, this message translates to:
  /// **'الملف المنزّل تالف أو غير مكتمل (صيغة GGUF غير صالحة).'**
  String get aiErrDlCorrupt;

  /// No description provided for @aiErrDlNoInternet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت لإكمال التنزيل.'**
  String get aiErrDlNoInternet;

  /// No description provided for @unitHourShort.
  ///
  /// In ar, this message translates to:
  /// **'س'**
  String get unitHourShort;

  /// No description provided for @unitMinShort.
  ///
  /// In ar, this message translates to:
  /// **'د'**
  String get unitMinShort;

  /// No description provided for @unitSecShort.
  ///
  /// In ar, this message translates to:
  /// **'ث'**
  String get unitSecShort;

  /// No description provided for @focusModeRibat.
  ///
  /// In ar, this message translates to:
  /// **'الرباط حتى الأذان'**
  String get focusModeRibat;

  /// No description provided for @focusModePomodoro.
  ///
  /// In ar, this message translates to:
  /// **'بومودورو ذكي'**
  String get focusModePomodoro;

  /// No description provided for @focusModeCustom.
  ///
  /// In ar, this message translates to:
  /// **'مؤقت مخصص'**
  String get focusModeCustom;

  /// No description provided for @focusBreakOverTitle.
  ///
  /// In ar, this message translates to:
  /// **'انتهت الاستراحة ☕'**
  String get focusBreakOverTitle;

  /// No description provided for @focusBreakOverBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت مستعد لجولة تركيز جديدة؟'**
  String get focusBreakOverBody;

  /// No description provided for @focusShortBreakTitle.
  ///
  /// In ar, this message translates to:
  /// **'استراحة قصيرة ☕'**
  String get focusShortBreakTitle;

  /// No description provided for @focusShortBreakBody.
  ///
  /// In ar, this message translates to:
  /// **'انتهى وقت التركيز! خذ استراحة 5 دقائق.'**
  String get focusShortBreakBody;

  /// No description provided for @projTplCatAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get projTplCatAll;

  /// No description provided for @projTplCatFaith.
  ///
  /// In ar, this message translates to:
  /// **'إيماني وعلمي'**
  String get projTplCatFaith;

  /// No description provided for @projTplCatTech.
  ///
  /// In ar, this message translates to:
  /// **'تقني ومهني'**
  String get projTplCatTech;

  /// No description provided for @projTplCatLife.
  ///
  /// In ar, this message translates to:
  /// **'حياة وعافية'**
  String get projTplCatLife;

  /// No description provided for @projTplSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'قوالب مشاريع ملهمة'**
  String get projTplSheetTitle;

  /// No description provided for @projTplSheetSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر قالباً، عاين محطاته، أو أنشئه فارغاً أو معدّلاً'**
  String get projTplSheetSubtitle;

  /// No description provided for @projTplSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مشروع: قرآن، تطبيق، لغة، مالية...'**
  String get projTplSearchHint;

  /// No description provided for @projTplEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد قوالب مشاريع مطابقة'**
  String get projTplEmpty;

  /// No description provided for @projTplGroupsBadge.
  ///
  /// In ar, this message translates to:
  /// **'{count} مجموعات'**
  String projTplGroupsBadge(int count);

  /// No description provided for @projTplTasksBadge.
  ///
  /// In ar, this message translates to:
  /// **'{count} مهام'**
  String projTplTasksBadge(int count);

  /// No description provided for @projTplNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المشروع'**
  String get projTplNameLabel;

  /// No description provided for @projTplNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم المشروع...'**
  String get projTplNameHint;

  /// No description provided for @projTplIncludeGroups.
  ///
  /// In ar, this message translates to:
  /// **'تضمين المجموعات والمهام الجاهزة'**
  String get projTplIncludeGroups;

  /// No description provided for @projTplPickBelow.
  ///
  /// In ar, this message translates to:
  /// **'اختر المهام التي تناسبك من الأسفل'**
  String get projTplPickBelow;

  /// No description provided for @projTplEmptyNotice.
  ///
  /// In ar, this message translates to:
  /// **'سيُنشأ المشروع فارغاً بالاسم والأيقونة فقط'**
  String get projTplEmptyNotice;

  /// No description provided for @projTplDeselectAll.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الكل'**
  String get projTplDeselectAll;

  /// No description provided for @projTplSelectAll.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل'**
  String get projTplSelectAll;

  /// No description provided for @projTplCreateSelected.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء المشروع بالمحدد ({count})'**
  String projTplCreateSelected(int count);

  /// No description provided for @projTplCreateEmpty.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء مشروع فارغ'**
  String get projTplCreateEmpty;

  /// No description provided for @pt1Title.
  ///
  /// In ar, this message translates to:
  /// **'ختمة وتدبر القرآن'**
  String get pt1Title;

  /// No description provided for @pt1Desc.
  ///
  /// In ar, this message translates to:
  /// **'محطات إنجاز لحفظ ومراجعة وتدبر أجزاء من القرآن الكريم'**
  String get pt1Desc;

  /// No description provided for @pt1G1.
  ///
  /// In ar, this message translates to:
  /// **'الحفظ والمراجعة'**
  String get pt1G1;

  /// No description provided for @pt1G1T1.
  ///
  /// In ar, this message translates to:
  /// **'حفظ أول 5 أجزاء بإتقان'**
  String get pt1G1T1;

  /// No description provided for @pt1G1T2.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة وتثبيت المحفوظ يومياً'**
  String get pt1G1T2;

  /// No description provided for @pt1G1T3.
  ///
  /// In ar, this message translates to:
  /// **'تسميع ربع حزب يومياً'**
  String get pt1G1T3;

  /// No description provided for @pt1G2.
  ///
  /// In ar, this message translates to:
  /// **'التفسير والتدبر'**
  String get pt1G2;

  /// No description provided for @pt1G2T1.
  ///
  /// In ar, this message translates to:
  /// **'قراءة تفسير السور المقررة'**
  String get pt1G2T1;

  /// No description provided for @pt1G2T2.
  ///
  /// In ar, this message translates to:
  /// **'تدوين فوائد وتأملات أسبوعية'**
  String get pt1G2T2;

  /// No description provided for @pt1G3.
  ///
  /// In ar, this message translates to:
  /// **'الورد اليومي'**
  String get pt1G3;

  /// No description provided for @pt1G3T1.
  ///
  /// In ar, this message translates to:
  /// **'تلاوة جزء يومياً بترتيل'**
  String get pt1G3T1;

  /// No description provided for @pt1G3T2.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع لقارئ متقن لتصحيح التلاوة'**
  String get pt1G3T2;

  /// No description provided for @pt2Title.
  ///
  /// In ar, this message translates to:
  /// **'بناء وتطوير تطبيق'**
  String get pt2Title;

  /// No description provided for @pt2Desc.
  ///
  /// In ar, this message translates to:
  /// **'مراحل بناء التطبيق من التخطيط والتصميم حتى الإطلاق'**
  String get pt2Desc;

  /// No description provided for @pt2G1.
  ///
  /// In ar, this message translates to:
  /// **'التخطيط والهيكلة'**
  String get pt2G1;

  /// No description provided for @pt2G1T1.
  ///
  /// In ar, this message translates to:
  /// **'تحديد المتطلبات وهيكل البيانات'**
  String get pt2G1T1;

  /// No description provided for @pt2G1T2.
  ///
  /// In ar, this message translates to:
  /// **'تقسيم المهام إلى إصدارات مرحلية'**
  String get pt2G1T2;

  /// No description provided for @pt2G2.
  ///
  /// In ar, this message translates to:
  /// **'التصميم وتجربة المستخدم'**
  String get pt2G2;

  /// No description provided for @pt2G2T1.
  ///
  /// In ar, this message translates to:
  /// **'تصميم هوية التطبيق والأيقونة'**
  String get pt2G2T1;

  /// No description provided for @pt2G2T2.
  ///
  /// In ar, this message translates to:
  /// **'رسم مسارات الشاشات الأساسية'**
  String get pt2G2T2;

  /// No description provided for @pt2G3.
  ///
  /// In ar, this message translates to:
  /// **'التطوير والاختبار'**
  String get pt2G3;

  /// No description provided for @pt2G3T1.
  ///
  /// In ar, this message translates to:
  /// **'بناء شاشات واجهة المستخدم'**
  String get pt2G3T1;

  /// No description provided for @pt2G3T2.
  ///
  /// In ar, this message translates to:
  /// **'ربط المنطق البرمجي وقاعدة البيانات'**
  String get pt2G3T2;

  /// No description provided for @pt2G3T3.
  ///
  /// In ar, this message translates to:
  /// **'كتابة الاختبارات ومعالجة الأخطاء'**
  String get pt2G3T3;

  /// No description provided for @pt2G4.
  ///
  /// In ar, this message translates to:
  /// **'الإطلاق والتسويق'**
  String get pt2G4;

  /// No description provided for @pt2G4T1.
  ///
  /// In ar, this message translates to:
  /// **'تجهيز لقطات الشاشة ووصف المتجر'**
  String get pt2G4T1;

  /// No description provided for @pt2G4T2.
  ///
  /// In ar, this message translates to:
  /// **'نشر النسخة الأولى وجمع الملاحظات'**
  String get pt2G4T2;

  /// No description provided for @pt3Title.
  ///
  /// In ar, this message translates to:
  /// **'مشروع القراءة والثقافة'**
  String get pt3Title;

  /// No description provided for @pt3Desc.
  ///
  /// In ar, this message translates to:
  /// **'خطة عملية لقراءة كتب نافعة وتلخيصها وتطبيق فوائدها'**
  String get pt3Desc;

  /// No description provided for @pt3G1.
  ///
  /// In ar, this message translates to:
  /// **'قائمة الكتب'**
  String get pt3G1;

  /// No description provided for @pt3G1T1.
  ///
  /// In ar, this message translates to:
  /// **'اختيار 3 كتب في السيرة والفكر والإدارة'**
  String get pt3G1T1;

  /// No description provided for @pt3G1T2.
  ///
  /// In ar, this message translates to:
  /// **'تحديد ورد قراءة 15 صفحة يومياً'**
  String get pt3G1T2;

  /// No description provided for @pt3G2.
  ///
  /// In ar, this message translates to:
  /// **'القراءة والتلخيص'**
  String get pt3G2;

  /// No description provided for @pt3G2T1.
  ///
  /// In ar, this message translates to:
  /// **'تلخيص أهم 10 أفكار من كل كتاب'**
  String get pt3G2T1;

  /// No description provided for @pt3G2T2.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الاقتباسات المميزة في التأملات'**
  String get pt3G2T2;

  /// No description provided for @pt3G3.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق العملي'**
  String get pt3G3;

  /// No description provided for @pt3G3T1.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق عادة واحدة مستفادة كل أسبوع'**
  String get pt3G3T1;

  /// No description provided for @pt4Title.
  ///
  /// In ar, this message translates to:
  /// **'إتقان لغة جديدة'**
  String get pt4Title;

  /// No description provided for @pt4Desc.
  ///
  /// In ar, this message translates to:
  /// **'مسار متوازن للمفردات والاستماع والقواعد والمحادثة'**
  String get pt4Desc;

  /// No description provided for @pt4G1.
  ///
  /// In ar, this message translates to:
  /// **'المفردات والاستماع'**
  String get pt4G1;

  /// No description provided for @pt4G1T1.
  ///
  /// In ar, this message translates to:
  /// **'حفظ 15 كلمة جديدة يومياً مع السياق'**
  String get pt4G1T1;

  /// No description provided for @pt4G1T2.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع لبودكاست تعليمي 20 دقيقة'**
  String get pt4G1T2;

  /// No description provided for @pt4G2.
  ///
  /// In ar, this message translates to:
  /// **'القواعد والممارسة'**
  String get pt4G2;

  /// No description provided for @pt4G2T1.
  ///
  /// In ar, this message translates to:
  /// **'إتمام درس قواعد وتطبيق أمثلته'**
  String get pt4G2T1;

  /// No description provided for @pt4G2T2.
  ///
  /// In ar, this message translates to:
  /// **'كتابة فقرة قصيرة يومياً باللغة'**
  String get pt4G2T2;

  /// No description provided for @pt4G3.
  ///
  /// In ar, this message translates to:
  /// **'المحادثة والقراءة'**
  String get pt4G3;

  /// No description provided for @pt4G3T1.
  ///
  /// In ar, this message translates to:
  /// **'قراءة مقال مبسط أسبوعياً'**
  String get pt4G3T1;

  /// No description provided for @pt4G3T2.
  ///
  /// In ar, this message translates to:
  /// **'ممارسة التحدث بصوت مرتفع 10 دقائق'**
  String get pt4G3T2;

  /// No description provided for @pt5Title.
  ///
  /// In ar, this message translates to:
  /// **'إطلاق متجر أو مشروع تجاري'**
  String get pt5Title;

  /// No description provided for @pt5Desc.
  ///
  /// In ar, this message translates to:
  /// **'خطوات تأسيس مشروع تجاري من دراسة السوق حتى أول مبيعات'**
  String get pt5Desc;

  /// No description provided for @pt5G1.
  ///
  /// In ar, this message translates to:
  /// **'دراسة السوق والمنتج'**
  String get pt5G1;

  /// No description provided for @pt5G1T1.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الفئة المستهدفة والمشكلة'**
  String get pt5G1T1;

  /// No description provided for @pt5G1T2.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الموردين وتسعير المنتجات'**
  String get pt5G1T2;

  /// No description provided for @pt5G2.
  ///
  /// In ar, this message translates to:
  /// **'الهوية والتجهيز'**
  String get pt5G2;

  /// No description provided for @pt5G2T1.
  ///
  /// In ar, this message translates to:
  /// **'تصميم الشعار وتجهيز المتجر الإلكتروني'**
  String get pt5G2T1;

  /// No description provided for @pt5G2T2.
  ///
  /// In ar, this message translates to:
  /// **'إعداد طرق الدفع والشحن'**
  String get pt5G2T2;

  /// No description provided for @pt5G3.
  ///
  /// In ar, this message translates to:
  /// **'التسويق والمبيعات'**
  String get pt5G3;

  /// No description provided for @pt5G3T1.
  ///
  /// In ar, this message translates to:
  /// **'خطة المحتوى والإطلاق الأول'**
  String get pt5G3T1;

  /// No description provided for @pt5G3T2.
  ///
  /// In ar, this message translates to:
  /// **'متابعة أول 10 عملاء وتحسين التجربة'**
  String get pt5G3T2;

  /// No description provided for @pt6Title.
  ///
  /// In ar, this message translates to:
  /// **'الاستعداد لموسم طاعة / رمضان'**
  String get pt6Title;

  /// No description provided for @pt6Desc.
  ///
  /// In ar, this message translates to:
  /// **'خطة شاملة لتهيئة القلب والقرآن والقيام والصدقات'**
  String get pt6Desc;

  /// No description provided for @pt6G1.
  ///
  /// In ar, this message translates to:
  /// **'تهيئة القلب والورد'**
  String get pt6G1;

  /// No description provided for @pt6G1T1.
  ///
  /// In ar, this message translates to:
  /// **'تحديد عدد الختمات المستهدفة'**
  String get pt6G1T1;

  /// No description provided for @pt6G1T2.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب أذكار الصباح والمساء والسنن'**
  String get pt6G1T2;

  /// No description provided for @pt6G2.
  ///
  /// In ar, this message translates to:
  /// **'الصيام والقيام'**
  String get pt6G2;

  /// No description provided for @pt6G2T1.
  ///
  /// In ar, this message translates to:
  /// **'صيام الإثنين والخميس للتهيئة'**
  String get pt6G2T1;

  /// No description provided for @pt6G2T2.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص ورد ثابت لقيام الليل'**
  String get pt6G2T2;

  /// No description provided for @pt6G3.
  ///
  /// In ar, this message translates to:
  /// **'الصدقة والأسرة'**
  String get pt6G3;

  /// No description provided for @pt6G3T1.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص ميزانية الصدقات وإفطار الصائمين'**
  String get pt6G3T1;

  /// No description provided for @pt6G3T2.
  ///
  /// In ar, this message translates to:
  /// **'جلسة أسرية أسبوعية للتدبر'**
  String get pt6G3T2;

  /// No description provided for @pt7Title.
  ///
  /// In ar, this message translates to:
  /// **'رحلة اللياقة وبناء الجسم'**
  String get pt7Title;

  /// No description provided for @pt7Desc.
  ///
  /// In ar, this message translates to:
  /// **'برنامج متكامل للتمارين والتغذية والنوم الصحي'**
  String get pt7Desc;

  /// No description provided for @pt7G1.
  ///
  /// In ar, this message translates to:
  /// **'خطة التمارين'**
  String get pt7G1;

  /// No description provided for @pt7G1T1.
  ///
  /// In ar, this message translates to:
  /// **'أداء 4 حصص تمرين أسبوعياً'**
  String get pt7G1T1;

  /// No description provided for @pt7G1T2.
  ///
  /// In ar, this message translates to:
  /// **'تحقيق 8000 خطوة يومياً'**
  String get pt7G1T2;

  /// No description provided for @pt7G2.
  ///
  /// In ar, this message translates to:
  /// **'التغذية والماء'**
  String get pt7G2;

  /// No description provided for @pt7G2T1.
  ///
  /// In ar, this message translates to:
  /// **'شرب 8 أكواب ماء يومياً'**
  String get pt7G2T1;

  /// No description provided for @pt7G2T2.
  ///
  /// In ar, this message translates to:
  /// **'تجهيز وجبات متوازنة وتقليل السكر'**
  String get pt7G2T2;

  /// No description provided for @pt7G3.
  ///
  /// In ar, this message translates to:
  /// **'النوم والاستشفاء'**
  String get pt7G3;

  /// No description provided for @pt7G3T1.
  ///
  /// In ar, this message translates to:
  /// **'النوم 7 ساعات مبكراً يومياً'**
  String get pt7G3T1;

  /// No description provided for @pt7G3T2.
  ///
  /// In ar, this message translates to:
  /// **'تمارين إطالة 10 دقائق بعد التمرين'**
  String get pt7G3T2;

  /// No description provided for @pt8Title.
  ///
  /// In ar, this message translates to:
  /// **'التفوق الدراسي واجتياز اختبار'**
  String get pt8Title;

  /// No description provided for @pt8Desc.
  ///
  /// In ar, this message translates to:
  /// **'تنظيم المصادر وجدول المذاكرة وحل النماذج بتركيز'**
  String get pt8Desc;

  /// No description provided for @pt8G1.
  ///
  /// In ar, this message translates to:
  /// **'تجميع المصادر'**
  String get pt8G1;

  /// No description provided for @pt8G1T1.
  ///
  /// In ar, this message translates to:
  /// **'حصر المنهج والملخصات المعتمدة'**
  String get pt8G1T1;

  /// No description provided for @pt8G1T2.
  ///
  /// In ar, this message translates to:
  /// **'تحديد نقاط القوة والضعف في المواد'**
  String get pt8G1T2;

  /// No description provided for @pt8G2.
  ///
  /// In ar, this message translates to:
  /// **'جدول المذاكرة'**
  String get pt8G2;

  /// No description provided for @pt8G2T1.
  ///
  /// In ar, this message translates to:
  /// **'جلسات تركيز 45 دقيقة يومياً'**
  String get pt8G2T1;

  /// No description provided for @pt8G2T2.
  ///
  /// In ar, this message translates to:
  /// **'تلخيص كل فصل بخريطة ذهنية'**
  String get pt8G2T2;

  /// No description provided for @pt8G3.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة والنماذج'**
  String get pt8G3;

  /// No description provided for @pt8G3T1.
  ///
  /// In ar, this message translates to:
  /// **'حل 3 نماذج اختبارات سابقة'**
  String get pt8G3T1;

  /// No description provided for @pt8G3T2.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الأخطاء الشائعة قبل الاختبار'**
  String get pt8G3T2;

  /// No description provided for @pt9Title.
  ///
  /// In ar, this message translates to:
  /// **'تنظيم الشؤون المالية والادخار'**
  String get pt9Title;

  /// No description provided for @pt9Desc.
  ///
  /// In ar, this message translates to:
  /// **'ضبط الميزانية وسداد الالتزامات وبناء صندوق الطوارئ'**
  String get pt9Desc;

  /// No description provided for @pt9G1.
  ///
  /// In ar, this message translates to:
  /// **'حصر الالتزامات'**
  String get pt9G1;

  /// No description provided for @pt9G1T1.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخل والمصروفات الثابتة'**
  String get pt9G1T1;

  /// No description provided for @pt9G1T2.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الاشتراكات غير الضرورية'**
  String get pt9G1T2;

  /// No description provided for @pt9G2.
  ///
  /// In ar, this message translates to:
  /// **'الميزانية والادخار'**
  String get pt9G2;

  /// No description provided for @pt9G2T1.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص نسبة ادخار شهرية ثابتة'**
  String get pt9G2T1;

  /// No description provided for @pt9G2T2.
  ///
  /// In ar, this message translates to:
  /// **'بناء صندوق طوارئ يكفي 3 أشهر'**
  String get pt9G2T2;

  /// No description provided for @pt9G3.
  ///
  /// In ar, this message translates to:
  /// **'الصدقة وتنمية الدخل'**
  String get pt9G3;

  /// No description provided for @pt9G3T1.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص صدقة شهرية منتظمة'**
  String get pt9G3T1;

  /// No description provided for @pt9G3T2.
  ///
  /// In ar, this message translates to:
  /// **'تطوير مصدر دخل إضافي أو مهارة'**
  String get pt9G3T2;

  /// No description provided for @pt10Title.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب وتجديد المنزل'**
  String get pt10Title;

  /// No description provided for @pt10Desc.
  ///
  /// In ar, this message translates to:
  /// **'خطة عملية للفرز والتخلص من الزوائد وتنظيم الغرف'**
  String get pt10Desc;

  /// No description provided for @pt10G1.
  ///
  /// In ar, this message translates to:
  /// **'الفرز والتخفيف'**
  String get pt10G1;

  /// No description provided for @pt10G1T1.
  ///
  /// In ar, this message translates to:
  /// **'فرز الملابس والتبرع بما لا يُستخدم'**
  String get pt10G1T1;

  /// No description provided for @pt10G1T2.
  ///
  /// In ar, this message translates to:
  /// **'التخلص من الأوراق والأدوات التالفة'**
  String get pt10G1T2;

  /// No description provided for @pt10G2.
  ///
  /// In ar, this message translates to:
  /// **'التنظيم والتخزين'**
  String get pt10G2;

  /// No description provided for @pt10G2T1.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب المكتب ومكان العمل والدراسة'**
  String get pt10G2T1;

  /// No description provided for @pt10G2T2.
  ///
  /// In ar, this message translates to:
  /// **'تنظيم الخزائن والمطبخ بصناديق واضحة'**
  String get pt10G2T2;

  /// No description provided for @pt10G3.
  ///
  /// In ar, this message translates to:
  /// **'الصيانة والتحسين'**
  String get pt10G3;

  /// No description provided for @pt10G3T1.
  ///
  /// In ar, this message translates to:
  /// **'إصلاح الأعطال البسيطة في المنزل'**
  String get pt10G3T1;

  /// No description provided for @pt10G3T2.
  ///
  /// In ar, this message translates to:
  /// **'إضافة لمسة جمالية وإضاءة مريحة'**
  String get pt10G3T2;

  /// No description provided for @at001.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الصباح'**
  String get at001;

  /// No description provided for @at002.
  ///
  /// In ar, this message translates to:
  /// **'حصن المسلم بعد صلاة الفجر حتى الشروق'**
  String get at002;

  /// No description provided for @at003.
  ///
  /// In ar, this message translates to:
  /// **'أذكار المساء'**
  String get at003;

  /// No description provided for @at004.
  ///
  /// In ar, this message translates to:
  /// **'حصن المسلم بعد صلاة العصر حتى المغرب'**
  String get at004;

  /// No description provided for @at005.
  ///
  /// In ar, this message translates to:
  /// **'أذكار النوم وسورة الملك'**
  String get at005;

  /// No description provided for @at006.
  ///
  /// In ar, this message translates to:
  /// **'الوضوء وقراءة سورة الملك وأذكار النوم'**
  String get at006;

  /// No description provided for @at007.
  ///
  /// In ar, this message translates to:
  /// **'صلاة الضحى'**
  String get at007;

  /// No description provided for @at008.
  ///
  /// In ar, this message translates to:
  /// **'صلاة الأوابين من ارتفاع الشمس حتى قبل الظهر'**
  String get at008;

  /// No description provided for @at009.
  ///
  /// In ar, this message translates to:
  /// **'ركعة'**
  String get at009;

  /// No description provided for @at010.
  ///
  /// In ar, this message translates to:
  /// **'السنن الرواتب (12 ركعة)'**
  String get at010;

  /// No description provided for @at011.
  ///
  /// In ar, this message translates to:
  /// **'بناء بيت في الجنة بالمحافظة على السنن القبلية والبعدية'**
  String get at011;

  /// No description provided for @at012.
  ///
  /// In ar, this message translates to:
  /// **'صلاة الوتر'**
  String get at012;

  /// No description provided for @at013.
  ///
  /// In ar, this message translates to:
  /// **'ختام صلاة الليل ولو بركعة واحدة'**
  String get at013;

  /// No description provided for @at015.
  ///
  /// In ar, this message translates to:
  /// **'سورة الكهف'**
  String get at015;

  /// No description provided for @at016.
  ///
  /// In ar, this message translates to:
  /// **'نور ما بين الجمعتين'**
  String get at016;

  /// No description provided for @at017.
  ///
  /// In ar, this message translates to:
  /// **'سورة'**
  String get at017;

  /// No description provided for @at018.
  ///
  /// In ar, this message translates to:
  /// **'ورد القرآن (تلاوة)'**
  String get at018;

  /// No description provided for @at019.
  ///
  /// In ar, this message translates to:
  /// **'قراءة جزء أو صفحات ثابتة بتدبر يومياً'**
  String get at019;

  /// No description provided for @at020.
  ///
  /// In ar, this message translates to:
  /// **'صفحة'**
  String get at020;

  /// No description provided for @at021.
  ///
  /// In ar, this message translates to:
  /// **'حفظ وجه جديد من القرآن'**
  String get at021;

  /// No description provided for @at022.
  ///
  /// In ar, this message translates to:
  /// **'حفظ صفحة جديدة وتثبيتها بعد الفجر'**
  String get at022;

  /// No description provided for @at023.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة المحفوظ من القرآن'**
  String get at023;

  /// No description provided for @at024.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت الحفظ السابق لتجنب التفلت'**
  String get at024;

  /// No description provided for @at025.
  ///
  /// In ar, this message translates to:
  /// **'صلاة قيام الليل'**
  String get at025;

  /// No description provided for @at026.
  ///
  /// In ar, this message translates to:
  /// **'شرف المؤمن ومناجاة في جوف الليل'**
  String get at026;

  /// No description provided for @at027.
  ///
  /// In ar, this message translates to:
  /// **'الاستغفار 100 مرة'**
  String get at027;

  /// No description provided for @at028.
  ///
  /// In ar, this message translates to:
  /// **'تفريج الهموم وتجديد التوبة يومياً'**
  String get at028;

  /// No description provided for @at029.
  ///
  /// In ar, this message translates to:
  /// **'مرة'**
  String get at029;

  /// No description provided for @at030.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة على النبي ﷺ'**
  String get at030;

  /// No description provided for @at031.
  ///
  /// In ar, this message translates to:
  /// **'الإكثار من الصلاة على الحبيب المصطفى'**
  String get at031;

  /// No description provided for @at032.
  ///
  /// In ar, this message translates to:
  /// **'صيام الإثنين والخميس'**
  String get at032;

  /// No description provided for @at033.
  ///
  /// In ar, this message translates to:
  /// **'إحياء سنة الصيام الأسبوعية'**
  String get at033;

  /// No description provided for @at034.
  ///
  /// In ar, this message translates to:
  /// **'صيام الأيام البيض'**
  String get at034;

  /// No description provided for @at035.
  ///
  /// In ar, this message translates to:
  /// **'صيام 13 و14 و15 من كل شهر هجري'**
  String get at035;

  /// No description provided for @at036.
  ///
  /// In ar, this message translates to:
  /// **'أيام'**
  String get at036;

  /// No description provided for @at037.
  ///
  /// In ar, this message translates to:
  /// **'جلسة عمل عميق (Deep Work)'**
  String get at037;

  /// No description provided for @at038.
  ///
  /// In ar, this message translates to:
  /// **'45 دقيقة تركيز خالص بدون أي مشتتات على أهم هدف'**
  String get at038;

  /// No description provided for @at039.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get at039;

  /// No description provided for @at040.
  ///
  /// In ar, this message translates to:
  /// **'تخطيط مهام الغد مساءً'**
  String get at040;

  /// No description provided for @at041.
  ///
  /// In ar, this message translates to:
  /// **'كتابة أهم 3 أولويات قبل النوم لتبدأ يومك بوضوح'**
  String get at041;

  /// No description provided for @at042.
  ///
  /// In ar, this message translates to:
  /// **'قراءة كتاب نافع'**
  String get at042;

  /// No description provided for @at043.
  ///
  /// In ar, this message translates to:
  /// **'قراءة 10 صفحات مركّزة مع تدوين فائدة واحدة'**
  String get at043;

  /// No description provided for @at044.
  ///
  /// In ar, this message translates to:
  /// **'تعلم لغة جديدة'**
  String get at044;

  /// No description provided for @at045.
  ///
  /// In ar, this message translates to:
  /// **'ممارسة الاستماع والمفردات 15 دقيقة يومياً'**
  String get at045;

  /// No description provided for @at046.
  ///
  /// In ar, this message translates to:
  /// **'كتابة اليوميات والتأمل'**
  String get at046;

  /// No description provided for @at047.
  ///
  /// In ar, this message translates to:
  /// **'تفريغ الأفكار وتوثيق النعم والدروس المستفادة'**
  String get at047;

  /// No description provided for @at048.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع لبودكاست أو درس علمي'**
  String get at048;

  /// No description provided for @at049.
  ///
  /// In ar, this message translates to:
  /// **'استثمار وقت المواصلات أو المشي في محتوى مثمر'**
  String get at049;

  /// No description provided for @at050.
  ///
  /// In ar, this message translates to:
  /// **'تعلم مهارة تقنية أو مهنية'**
  String get at050;

  /// No description provided for @at051.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق عملي لدرس واحد في مجال تخصصك'**
  String get at051;

  /// No description provided for @at052.
  ///
  /// In ar, this message translates to:
  /// **'درس'**
  String get at052;

  /// No description provided for @at053.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الإنجاز الأسبوعية'**
  String get at053;

  /// No description provided for @at054.
  ///
  /// In ar, this message translates to:
  /// **'تقييم ما أُنجز هذا الأسبوع وتعديل الخطة القادمة'**
  String get at054;

  /// No description provided for @at056.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الأهداف'**
  String get at056;

  /// No description provided for @at057.
  ///
  /// In ar, this message translates to:
  /// **'التخطيط لليوم التالي'**
  String get at057;

  /// No description provided for @at058.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدة فيديو تعليمي'**
  String get at058;

  /// No description provided for @at059.
  ///
  /// In ar, this message translates to:
  /// **'فيديو'**
  String get at059;

  /// No description provided for @at060.
  ///
  /// In ar, this message translates to:
  /// **'حل ألغاز ذهنية'**
  String get at060;

  /// No description provided for @at061.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تفكير إبداعي'**
  String get at061;

  /// No description provided for @at062.
  ///
  /// In ar, this message translates to:
  /// **'8000 خطوة يومياً'**
  String get at062;

  /// No description provided for @at063.
  ///
  /// In ar, this message translates to:
  /// **'نزهة مشي يومية لتنشيط الدورة الدموية وصفاء الذهن'**
  String get at063;

  /// No description provided for @at064.
  ///
  /// In ar, this message translates to:
  /// **'خطوة'**
  String get at064;

  /// No description provided for @at065.
  ///
  /// In ar, this message translates to:
  /// **'الذهاب للصالة الرياضية'**
  String get at065;

  /// No description provided for @at066.
  ///
  /// In ar, this message translates to:
  /// **'تمرين مقاومة ولياقة لبناء القوة البدنية'**
  String get at066;

  /// No description provided for @at067.
  ///
  /// In ar, this message translates to:
  /// **'المشي 30 دقيقة'**
  String get at067;

  /// No description provided for @at068.
  ///
  /// In ar, this message translates to:
  /// **'مشي منتظم في الهواء الطلق'**
  String get at068;

  /// No description provided for @at069.
  ///
  /// In ar, this message translates to:
  /// **'تمارين الإطالة والمرونة'**
  String get at069;

  /// No description provided for @at070.
  ///
  /// In ar, this message translates to:
  /// **'فك تيبس الظهر والرقبة بعد الجلوس الطويل'**
  String get at070;

  /// No description provided for @at071.
  ///
  /// In ar, this message translates to:
  /// **'الجري 15 دقيقة'**
  String get at071;

  /// No description provided for @at072.
  ///
  /// In ar, this message translates to:
  /// **'رفع اللياقة القلبية والتنفسية'**
  String get at072;

  /// No description provided for @at073.
  ///
  /// In ar, this message translates to:
  /// **'تمارين منزلية بوزن الجسم'**
  String get at073;

  /// No description provided for @at074.
  ///
  /// In ar, this message translates to:
  /// **'ضغط وعقلة وتمارين وسط في المنزل'**
  String get at074;

  /// No description provided for @at076.
  ///
  /// In ar, this message translates to:
  /// **'ركوب الدراجة'**
  String get at076;

  /// No description provided for @at077.
  ///
  /// In ar, this message translates to:
  /// **'السباحة'**
  String get at077;

  /// No description provided for @at078.
  ///
  /// In ar, this message translates to:
  /// **'تمارين استرخاء'**
  String get at078;

  /// No description provided for @at079.
  ///
  /// In ar, this message translates to:
  /// **'تمارين التنفس'**
  String get at079;

  /// No description provided for @at080.
  ///
  /// In ar, this message translates to:
  /// **'صعود السلم'**
  String get at080;

  /// No description provided for @at081.
  ///
  /// In ar, this message translates to:
  /// **'طابق'**
  String get at081;

  /// No description provided for @at082.
  ///
  /// In ar, this message translates to:
  /// **'شرب 8 أكواب ماء'**
  String get at082;

  /// No description provided for @at083.
  ///
  /// In ar, this message translates to:
  /// **'كوب'**
  String get at083;

  /// No description provided for @at084.
  ///
  /// In ar, this message translates to:
  /// **'تناول حصة خضروات'**
  String get at084;

  /// No description provided for @at085.
  ///
  /// In ar, this message translates to:
  /// **'حصة'**
  String get at085;

  /// No description provided for @at086.
  ///
  /// In ar, this message translates to:
  /// **'تناول حصة فواكه'**
  String get at086;

  /// No description provided for @at087.
  ///
  /// In ar, this message translates to:
  /// **'تجنب السكر المضاف'**
  String get at087;

  /// No description provided for @at088.
  ///
  /// In ar, this message translates to:
  /// **'تجنب الوجبات السريعة'**
  String get at088;

  /// No description provided for @at090.
  ///
  /// In ar, this message translates to:
  /// **'تناول وجبة إفطار صحية'**
  String get at090;

  /// No description provided for @at091.
  ///
  /// In ar, this message translates to:
  /// **'صيام متقطع (16 ساعة)'**
  String get at091;

  /// No description provided for @at092.
  ///
  /// In ar, this message translates to:
  /// **'ساعة'**
  String get at092;

  /// No description provided for @at093.
  ///
  /// In ar, this message translates to:
  /// **'شرب شاي أخضر'**
  String get at093;

  /// No description provided for @at094.
  ///
  /// In ar, this message translates to:
  /// **'تناول مكسرات نيئة'**
  String get at094;

  /// No description provided for @at095.
  ///
  /// In ar, this message translates to:
  /// **'حفنة'**
  String get at095;

  /// No description provided for @at096.
  ///
  /// In ar, this message translates to:
  /// **'الطبخ في المنزل'**
  String get at096;

  /// No description provided for @at097.
  ///
  /// In ar, this message translates to:
  /// **'الاطمئنان على الوالدين'**
  String get at097;

  /// No description provided for @at098.
  ///
  /// In ar, this message translates to:
  /// **'التواصل مع صديق'**
  String get at098;

  /// No description provided for @at099.
  ///
  /// In ar, this message translates to:
  /// **'صلة الرحم'**
  String get at099;

  /// No description provided for @at100.
  ///
  /// In ar, this message translates to:
  /// **'وقت جودة مع العائلة'**
  String get at100;

  /// No description provided for @at101.
  ///
  /// In ar, this message translates to:
  /// **'مساعدة شخص'**
  String get at101;

  /// No description provided for @at103.
  ///
  /// In ar, this message translates to:
  /// **'لعب مع الأطفال'**
  String get at103;

  /// No description provided for @at104.
  ///
  /// In ar, this message translates to:
  /// **'هدية بسيطة'**
  String get at104;

  /// No description provided for @at105.
  ///
  /// In ar, this message translates to:
  /// **'الكلمة الطيبة'**
  String get at105;

  /// No description provided for @at106.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع بإنصات'**
  String get at106;

  /// No description provided for @at107.
  ///
  /// In ar, this message translates to:
  /// **'زيارة مريض'**
  String get at107;

  /// No description provided for @at108.
  ///
  /// In ar, this message translates to:
  /// **'النوم 7 ساعات'**
  String get at108;

  /// No description provided for @at109.
  ///
  /// In ar, this message translates to:
  /// **'تنظيف الأسنان'**
  String get at109;

  /// No description provided for @at110.
  ///
  /// In ar, this message translates to:
  /// **'العناية بالبشرة'**
  String get at110;

  /// No description provided for @at111.
  ///
  /// In ar, this message translates to:
  /// **'الاستحمام'**
  String get at111;

  /// No description provided for @at112.
  ///
  /// In ar, this message translates to:
  /// **'راحة للعين من الشاشات'**
  String get at112;

  /// No description provided for @at114.
  ///
  /// In ar, this message translates to:
  /// **'الجلوس بوضعية صحيحة'**
  String get at114;

  /// No description provided for @at115.
  ///
  /// In ar, this message translates to:
  /// **'فحص طبي دوري'**
  String get at115;

  /// No description provided for @at116.
  ///
  /// In ar, this message translates to:
  /// **'استخدام خيط الأسنان'**
  String get at116;

  /// No description provided for @at117.
  ///
  /// In ar, this message translates to:
  /// **'غسل اليدين جيدًا'**
  String get at117;

  /// No description provided for @at118.
  ///
  /// In ar, this message translates to:
  /// **'التعرض للشمس'**
  String get at118;

  /// No description provided for @at119.
  ///
  /// In ar, this message translates to:
  /// **'يوم بدون تدخين'**
  String get at119;

  /// No description provided for @at120.
  ///
  /// In ar, this message translates to:
  /// **'تقليل الكافيين'**
  String get at120;

  /// No description provided for @at121.
  ///
  /// In ar, this message translates to:
  /// **'عدم تصفح الهاتف قبل النوم'**
  String get at121;

  /// No description provided for @at122.
  ///
  /// In ar, this message translates to:
  /// **'الامتناع عن الغيبة'**
  String get at122;

  /// No description provided for @at123.
  ///
  /// In ar, this message translates to:
  /// **'لا للسهر'**
  String get at123;

  /// No description provided for @at125.
  ///
  /// In ar, this message translates to:
  /// **'تقييد وسائل التواصل'**
  String get at125;

  /// No description provided for @at126.
  ///
  /// In ar, this message translates to:
  /// **'تجنب الغضب'**
  String get at126;

  /// No description provided for @at127.
  ///
  /// In ar, this message translates to:
  /// **'عدم قضم الأظافر'**
  String get at127;

  /// No description provided for @at128.
  ///
  /// In ar, this message translates to:
  /// **'لا للشراء الاندفاعي'**
  String get at128;

  /// No description provided for @at129.
  ///
  /// In ar, this message translates to:
  /// **'تجنب الشكوى'**
  String get at129;

  /// No description provided for @at130.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب السرير'**
  String get at130;

  /// No description provided for @at131.
  ///
  /// In ar, this message translates to:
  /// **'غسيل الأطباق'**
  String get at131;

  /// No description provided for @at132.
  ///
  /// In ar, this message translates to:
  /// **'تنظيف الغرفة 10 دقائق'**
  String get at132;

  /// No description provided for @at133.
  ///
  /// In ar, this message translates to:
  /// **'إخراج القمامة'**
  String get at133;

  /// No description provided for @at134.
  ///
  /// In ar, this message translates to:
  /// **'سقي النباتات'**
  String get at134;

  /// No description provided for @at136.
  ///
  /// In ar, this message translates to:
  /// **'تهوية المنزل'**
  String get at136;

  /// No description provided for @at137.
  ///
  /// In ar, this message translates to:
  /// **'تجهيز الملابس لغد'**
  String get at137;

  /// No description provided for @at138.
  ///
  /// In ar, this message translates to:
  /// **'تنظيم المكتب'**
  String get at138;

  /// No description provided for @at139.
  ///
  /// In ar, this message translates to:
  /// **'دفع الفواتير'**
  String get at139;

  /// No description provided for @at140.
  ///
  /// In ar, this message translates to:
  /// **'شراء حاجيات المنزل'**
  String get at140;

  /// No description provided for @at141.
  ///
  /// In ar, this message translates to:
  /// **'الاستيقاظ مبكرًا'**
  String get at141;

  /// No description provided for @at142.
  ///
  /// In ar, this message translates to:
  /// **'الامتنان لثلاثة أشياء'**
  String get at142;

  /// No description provided for @at143.
  ///
  /// In ar, this message translates to:
  /// **'ترشيد الاستهلاك'**
  String get at143;

  /// No description provided for @at144.
  ///
  /// In ar, this message translates to:
  /// **'التعلم من خطأ'**
  String get at144;

  /// No description provided for @at145.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص وقت هواية'**
  String get at145;

  /// No description provided for @at147.
  ///
  /// In ar, this message translates to:
  /// **'الابتعاد عن الأخبار السلبية'**
  String get at147;

  /// No description provided for @at148.
  ///
  /// In ar, this message translates to:
  /// **'متابعة المصروفات'**
  String get at148;

  /// No description provided for @at149.
  ///
  /// In ar, this message translates to:
  /// **'التنزه في الطبيعة'**
  String get at149;

  /// No description provided for @at150.
  ///
  /// In ar, this message translates to:
  /// **'التبرع بشيء لا تحتاجه'**
  String get at150;

  /// No description provided for @at151.
  ///
  /// In ar, this message translates to:
  /// **'الابتسامة'**
  String get at151;

  /// No description provided for @at152.
  ///
  /// In ar, this message translates to:
  /// **'صدقة يومية يسيرة'**
  String get at152;

  /// No description provided for @at153.
  ///
  /// In ar, this message translates to:
  /// **'ولو بشق تمرة أو تحويل يسير لصدقة جارية'**
  String get at153;

  /// No description provided for @at154.
  ///
  /// In ar, this message translates to:
  /// **'تتبع المصروفات اليومية'**
  String get at154;

  /// No description provided for @at155.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل كل مصروف لرفع الوعي المالي'**
  String get at155;

  /// No description provided for @at156.
  ///
  /// In ar, this message translates to:
  /// **'يوم بلا إنفاق كمالي'**
  String get at156;

  /// No description provided for @at157.
  ///
  /// In ar, this message translates to:
  /// **'الاكتفاء بالضروريات فقط وتجنب المشتريات العشوائية'**
  String get at157;

  /// No description provided for @at158.
  ///
  /// In ar, this message translates to:
  /// **'ادخار أسبوعي منظم'**
  String get at158;

  /// No description provided for @at159.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص مبلغ ثابت للطوارئ أو الاستثمار'**
  String get at159;

  /// No description provided for @at160.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الميزانية الشهرية'**
  String get at160;

  /// No description provided for @at161.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الدخل والمصروفات والالتزامات والصدقات'**
  String get at161;

  /// No description provided for @at162.
  ///
  /// In ar, this message translates to:
  /// **'تعلم مهارة مالية أو استثمارية'**
  String get at162;

  /// No description provided for @at163.
  ///
  /// In ar, this message translates to:
  /// **'قراءة مقال أو درس حول الإدارة المالية الحلال'**
  String get at163;

  /// No description provided for @at165.
  ///
  /// In ar, this message translates to:
  /// **'صباح بلا تصفح عشوائي'**
  String get at165;

  /// No description provided for @at166.
  ///
  /// In ar, this message translates to:
  /// **'عدم فتح مواقع التواصل أول 45 دقيقة بعد الاستيقاظ'**
  String get at166;

  /// No description provided for @at167.
  ///
  /// In ar, this message translates to:
  /// **'ترك الشاشات قبل النوم'**
  String get at167;

  /// No description provided for @at168.
  ///
  /// In ar, this message translates to:
  /// **'إبعاد الهاتف قبل النوم بـ 30 دقيقة لنوم أعمق'**
  String get at168;

  /// No description provided for @at169.
  ///
  /// In ar, this message translates to:
  /// **'قيلولة السُّنّة'**
  String get at169;

  /// No description provided for @at170.
  ///
  /// In ar, this message translates to:
  /// **'راحة خفيفة 20 دقيقة لتجديد النشاط بعد الظهر'**
  String get at170;

  /// No description provided for @at171.
  ///
  /// In ar, this message translates to:
  /// **'نوم مبكر منتظم'**
  String get at171;

  /// No description provided for @at172.
  ///
  /// In ar, this message translates to:
  /// **'الاستعداد للنوم قبل الساعة 11 مساءً للاستيقاظ للفجر'**
  String get at172;

  /// No description provided for @at173.
  ///
  /// In ar, this message translates to:
  /// **'تنظيف الإشعارات والتطبيقات'**
  String get at173;

  /// No description provided for @at174.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الإشعارات المشتتة ومتابعة الحسابات المفيدة فقط'**
  String get at174;

  /// No description provided for @at175.
  ///
  /// In ar, this message translates to:
  /// **'خلوة أسبوعية بلا إنترنت'**
  String get at175;

  /// No description provided for @at176.
  ///
  /// In ar, this message translates to:
  /// **'ساعتان للطبيعة أو العائلة أو القراءة الورقية'**
  String get at176;

  /// No description provided for @durPrayerNow.
  ///
  /// In ar, this message translates to:
  /// **'دخل وقت الصلاة'**
  String get durPrayerNow;

  /// No description provided for @durLessThanMin.
  ///
  /// In ar, this message translates to:
  /// **'أقل من دقيقة متبقية'**
  String get durLessThanMin;

  /// No description provided for @durRemainingShort.
  ///
  /// In ar, this message translates to:
  /// **'{time} متبقية'**
  String durRemainingShort(String time);

  /// No description provided for @durBetweenPrayers.
  ///
  /// In ar, this message translates to:
  /// **'بين أذان {current} و{next}: {duration}'**
  String durBetweenPrayers(String current, String next, String duration);

  /// No description provided for @aiChatNewTitle.
  ///
  /// In ar, this message translates to:
  /// **'محادثة جديدة'**
  String get aiChatNewTitle;

  /// No description provided for @aiChatPreviousTitle.
  ///
  /// In ar, this message translates to:
  /// **'محادثة سابقة'**
  String get aiChatPreviousTitle;

  /// No description provided for @aiNeedLocalModelFirst.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تنزيل واختيار نموذج محلي من الإعدادات أولاً لبدء المحادثة.'**
  String get aiNeedLocalModelFirst;

  /// No description provided for @aiNeedGroqKeyFirst.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إكمال إعداد مفتاح Groq API أولاً لتتمكن من بدء المحادثة.'**
  String get aiNeedGroqKeyFirst;

  /// No description provided for @aiGenerationStopped.
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف التوليد.'**
  String get aiGenerationStopped;

  /// No description provided for @aiEmptyReplyFallback.
  ///
  /// In ar, this message translates to:
  /// **'لم يصل رد من المساعد. حاول صياغة طلبك مرة أخرى.'**
  String get aiEmptyReplyFallback;

  /// No description provided for @aiPreparedActionPrompt.
  ///
  /// In ar, this message translates to:
  /// **'جهّزت لك الإجراء التالي للموافقة:'**
  String get aiPreparedActionPrompt;

  /// No description provided for @aiToolAmbiguousActivity.
  ///
  /// In ar, this message translates to:
  /// **'يوجد أكثر من نشاط يطابق \"{title}\". حدد الاسم الكامل بدقة.'**
  String aiToolAmbiguousActivity(String title);

  /// No description provided for @aiToolActivityNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يُعثر على نشاط باسم \"{title}\".'**
  String aiToolActivityNotFound(String title);

  /// No description provided for @aiSecureStorageError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الوصول إلى التخزين المشفر لحفظ مفتاح API بأمان. لم يُحفظ المفتاح كنص صريح.'**
  String get aiSecureStorageError;

  /// No description provided for @timeAmShort.
  ///
  /// In ar, this message translates to:
  /// **'ص'**
  String get timeAmShort;

  /// No description provided for @timePmShort.
  ///
  /// In ar, this message translates to:
  /// **'م'**
  String get timePmShort;

  /// No description provided for @projShareMenuLabel.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة المشروع'**
  String get projShareMenuLabel;

  /// No description provided for @projImportTooltip.
  ///
  /// In ar, this message translates to:
  /// **'استيراد مشروع مشارَك'**
  String get projImportTooltip;

  /// No description provided for @projShareSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة المشروع'**
  String get projShareSheetTitle;

  /// No description provided for @projShareSheetSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'شارك خطة «{name}» مع الآخرين ليُثبّتوها على أجهزتهم'**
  String projShareSheetSubtitle(String name);

  /// No description provided for @projSharePrivacyNotice.
  ///
  /// In ar, this message translates to:
  /// **'تُشارَك {tasks} مهام في {groups} مجموعات — بدون سجل إنجازاتك أو تنبيهاتك الشخصية.'**
  String projSharePrivacyNotice(int tasks, int groups);

  /// No description provided for @projShareAuthorLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المُرسِل (اختياري)'**
  String get projShareAuthorLabel;

  /// No description provided for @projShareAuthorHint.
  ///
  /// In ar, this message translates to:
  /// **'اتركه فارغاً للمشاركة كمجهول'**
  String get projShareAuthorHint;

  /// No description provided for @projShareNoteLabel.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة أو رسالة تحفيزية (اختياري)'**
  String get projShareNoteLabel;

  /// No description provided for @projShareNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'مثلاً: خطة متدرجة لحفظ جزء عمّ في شهر'**
  String get projShareNoteHint;

  /// No description provided for @projShareGroupsSection.
  ///
  /// In ar, this message translates to:
  /// **'المجموعات المشمولة'**
  String get projShareGroupsSection;

  /// No description provided for @projShareGeneralTasks.
  ///
  /// In ar, this message translates to:
  /// **'المهام العامة (بدون مجموعة)'**
  String get projShareGeneralTasks;

  /// No description provided for @projShareAsFile.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة كملف (.ribat)'**
  String get projShareAsFile;

  /// No description provided for @projShareCopyCode.
  ///
  /// In ar, this message translates to:
  /// **'نسخ كود المشاركة'**
  String get projShareCopyCode;

  /// No description provided for @projShareCodeCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ كود المشاركة إلى الحافظة'**
  String get projShareCodeCopied;

  /// No description provided for @projShareQrTitle.
  ///
  /// In ar, this message translates to:
  /// **'رمز QR للمشاركة المباشرة'**
  String get projShareQrTitle;

  /// No description provided for @projShareQrTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'المشروع كبير جداً لرمز QR — استخدم ملف (.ribat) أو كود المشاركة.'**
  String get projShareQrTooLarge;

  /// No description provided for @projShareNothingSelected.
  ///
  /// In ar, this message translates to:
  /// **'اختر مجموعة أو مهاماً واحدة على الأقل للمشاركة'**
  String get projShareNothingSelected;

  /// No description provided for @projShareFileError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إنشاء ملف المشاركة، حاول مجدداً'**
  String get projShareFileError;

  /// No description provided for @projImportSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'استيراد مشروع'**
  String get projImportSheetTitle;

  /// No description provided for @projImportSheetSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر ملف .ribat أو الصق كود المشاركة (RIBAT-1:...)'**
  String get projImportSheetSubtitle;

  /// No description provided for @projImportPickFile.
  ///
  /// In ar, this message translates to:
  /// **'اختيار ملف (.ribat)'**
  String get projImportPickFile;

  /// No description provided for @projImportPasteCodeLabel.
  ///
  /// In ar, this message translates to:
  /// **'أو الصق كود المشاركة هنا'**
  String get projImportPasteCodeLabel;

  /// No description provided for @projImportPasteHint.
  ///
  /// In ar, this message translates to:
  /// **'RIBAT-1:...'**
  String get projImportPasteHint;

  /// No description provided for @projImportPreviewBtn.
  ///
  /// In ar, this message translates to:
  /// **'معاينة المشروع'**
  String get projImportPreviewBtn;

  /// No description provided for @projImportFromClipboard.
  ///
  /// In ar, this message translates to:
  /// **'لصق من الحافظة'**
  String get projImportFromClipboard;

  /// No description provided for @projImportByAuthor.
  ///
  /// In ar, this message translates to:
  /// **'من إعداد: {author}'**
  String projImportByAuthor(String author);

  /// No description provided for @projImportNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المشروع بعد التثبيت'**
  String get projImportNameLabel;

  /// No description provided for @projImportConflictTitle.
  ///
  /// In ar, this message translates to:
  /// **'يوجد مشروع بهذا الاسم بالفعل'**
  String get projImportConflictTitle;

  /// No description provided for @projImportConflictCopy.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء نسخة جديدة'**
  String get projImportConflictCopy;

  /// No description provided for @projImportConflictMerge.
  ///
  /// In ar, this message translates to:
  /// **'دمج المهام الجديدة فقط'**
  String get projImportConflictMerge;

  /// No description provided for @projImportSelectTasksTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهام المراد تثبيتها ({selected}/{total})'**
  String projImportSelectTasksTitle(int selected, int total);

  /// No description provided for @projImportOnceDateHint.
  ///
  /// In ar, this message translates to:
  /// **'مهام «مرة واحدة» ستُضبط على تاريخ اليوم تلقائياً.'**
  String get projImportOnceDateHint;

  /// No description provided for @projImportInstallBtn.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت المشروع ({count})'**
  String projImportInstallBtn(int count);

  /// No description provided for @projImportBackBtn.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get projImportBackBtn;

  /// No description provided for @projImportSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تثبيت «{name}» ({count} مهام)'**
  String projImportSuccess(String name, int count);

  /// No description provided for @projImportMergeSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم دمج {count} مهام جديدة في «{name}»'**
  String projImportMergeSuccess(int count, String name);

  /// No description provided for @projImportUndone.
  ///
  /// In ar, this message translates to:
  /// **'تم التراجع عن استيراد المشروع'**
  String get projImportUndone;

  /// No description provided for @projImportErrEmpty.
  ///
  /// In ar, this message translates to:
  /// **'المدخل فارغ — اختر ملفاً أو الصق كود مشاركة.'**
  String get projImportErrEmpty;

  /// No description provided for @projImportErrTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'حجم الملف أو الكود أكبر من الحد المسموح به (512 كيلوبايت).'**
  String get projImportErrTooLarge;

  /// No description provided for @projImportErrInvalid.
  ///
  /// In ar, this message translates to:
  /// **'الملف أو الكود غير صالح أو تالف.'**
  String get projImportErrInvalid;

  /// No description provided for @projImportErrVersion.
  ///
  /// In ar, this message translates to:
  /// **'إصدار ملف المشاركة غير مدعوم في هذه النسخة من التطبيق.'**
  String get projImportErrVersion;

  /// No description provided for @projImportErrChecksum.
  ///
  /// In ar, this message translates to:
  /// **'فشل التحقق من سلامة الملف — يبدو أنه عُدّل أو بُتر.'**
  String get projImportErrChecksum;

  /// No description provided for @projImportErrTooMany.
  ///
  /// In ar, this message translates to:
  /// **'يحتوي المشروع على عدد مجموعات أو مهام يتجاوز الحد الآمن.'**
  String get projImportErrTooMany;

  /// No description provided for @projImportNoTasksSelected.
  ///
  /// In ar, this message translates to:
  /// **'اختر مهمة واحدة على الأقل للتثبيت'**
  String get projImportNoTasksSelected;

  /// No description provided for @projShareCopyMessage.
  ///
  /// In ar, this message translates to:
  /// **'نسخ رسالة المشاركة (تيليجرام / واتساب)'**
  String get projShareCopyMessage;

  /// No description provided for @projShareMessageCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ رسالة المشاركة المنسّقة'**
  String get projShareMessageCopied;

  /// No description provided for @projShareCopyRawCode.
  ///
  /// In ar, this message translates to:
  /// **'نسخ الكود الخام فقط'**
  String get projShareCopyRawCode;

  /// No description provided for @projShareQrShareImage.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة بطاقة QR كصورة'**
  String get projShareQrShareImage;

  /// No description provided for @projShareQrImageError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ صورة بطاقة QR، حاول مجدداً'**
  String get projShareQrImageError;

  /// No description provided for @projShareQrCompactToggle.
  ///
  /// In ar, this message translates to:
  /// **'QR مضغوط (بدون ملاحظة)'**
  String get projShareQrCompactToggle;

  /// No description provided for @projShareMessagePreviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'معاينة الرسالة'**
  String get projShareMessagePreviewTitle;

  /// No description provided for @projShareMsgHeader.
  ///
  /// In ar, this message translates to:
  /// **'مشروع «{name}» في تطبيق الرباط'**
  String projShareMsgHeader(String name);

  /// No description provided for @projShareMsgStats.
  ///
  /// In ar, this message translates to:
  /// **'{tasks} مهام • {groups} مجموعات'**
  String projShareMsgStats(int tasks, int groups);

  /// No description provided for @projShareMsgCta.
  ///
  /// In ar, this message translates to:
  /// **'انسخ الرسالة والصقها داخل «استيراد مشروع» في الرباط:'**
  String get projShareMsgCta;

  /// No description provided for @projImportPasteMessageHint.
  ///
  /// In ar, this message translates to:
  /// **'الصق رسالة المشاركة من تيليجرام/واتساب أو كود RIBAT-1:...'**
  String get projImportPasteMessageHint;

  /// No description provided for @projCloudSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'كود سحابي قصير (QR أنظف)'**
  String get projCloudSectionTitle;

  /// No description provided for @projCloudCreateBtn.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء كود قصير (RBT-...)'**
  String get projCloudCreateBtn;

  /// No description provided for @projCloudUpdateBtn.
  ///
  /// In ar, this message translates to:
  /// **'نشر تحديث للخطة'**
  String get projCloudUpdateBtn;

  /// No description provided for @projCloudPublishedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم نشر الكود السحابي: {code}'**
  String projCloudPublishedSnack(String code);

  /// No description provided for @projCloudUpdatedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الخطة السحابية (الإصدار {version})'**
  String projCloudUpdatedSnack(int version);

  /// No description provided for @projCloudInstallCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} تثبيت'**
  String projCloudInstallCount(int count);

  /// No description provided for @projCloudVersionBadge.
  ///
  /// In ar, this message translates to:
  /// **'إصدار {version}'**
  String projCloudVersionBadge(int version);

  /// No description provided for @projCloudShortCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'شارك هذا الكود فقط — وسيظهر رمز QR صغير وبسيط تماماً مثل تيليجرام.'**
  String get projCloudShortCodeHint;

  /// No description provided for @projCloudUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'النشر السحابي غير متاح على هذا الجهاز — يمكنك استخدام المشاركة الأوفلاين (الملف أو الكود أو QR).'**
  String get projCloudUnavailable;

  /// No description provided for @projCloudSignInRequired.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول بحساب Google من الإعدادات أولاً لإنشاء كود سحابي قصير.'**
  String get projCloudSignInRequired;

  /// No description provided for @projCloudErrInvalidCode.
  ///
  /// In ar, this message translates to:
  /// **'صيغة الكود القصير غير صحيحة (مثال: RBT-7X2K9M).'**
  String get projCloudErrInvalidCode;

  /// No description provided for @projCloudErrNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يُعثر على مشروع بهذا الكود القصير.'**
  String get projCloudErrNotFound;

  /// No description provided for @projCloudErrPermission.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك صلاحية لتعديل هذا المشروع السحابي.'**
  String get projCloudErrPermission;

  /// No description provided for @projCloudErrNetwork.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال بالسحابة حالياً، تحقّق من الإنترنت وحاول مجدداً.'**
  String get projCloudErrNetwork;

  /// No description provided for @projCloudFetching.
  ///
  /// In ar, this message translates to:
  /// **'جاري جلب المشروع من السحابة...'**
  String get projCloudFetching;

  /// No description provided for @projCommunityBtn.
  ///
  /// In ar, this message translates to:
  /// **'مكتبة المجتمع'**
  String get projCommunityBtn;

  /// No description provided for @projCommunityTitle.
  ///
  /// In ar, this message translates to:
  /// **'مكتبة قوالب المجتمع'**
  String get projCommunityTitle;

  /// No description provided for @projCommunitySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'خطط ومشاريع شاركها مستخدمو الرباط — معاينة وتثبيت بضغطة واحدة'**
  String get projCommunitySubtitle;

  /// No description provided for @projCommunitySearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في قوالب المجتمع...'**
  String get projCommunitySearchHint;

  /// No description provided for @projCommunityEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد قوالب منشورة في هذا التصنيف حالياً.'**
  String get projCommunityEmpty;

  /// No description provided for @projCommunityOfflineTitle.
  ///
  /// In ar, this message translates to:
  /// **'مكتبة المجتمع تحتاج اتصالاً بالسحابة'**
  String get projCommunityOfflineTitle;

  /// No description provided for @projCommunityOfflineDesc.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك دائماً استيراد أي مشروع أوفلاين باستخدام ملف .ribat أو كود المشاركة.'**
  String get projCommunityOfflineDesc;

  /// No description provided for @projCommunityImportOfflineBtn.
  ///
  /// In ar, this message translates to:
  /// **'استيراد ملف أو كود'**
  String get projCommunityImportOfflineBtn;

  /// No description provided for @projCommunityLoadMore.
  ///
  /// In ar, this message translates to:
  /// **'تحميل المزيد'**
  String get projCommunityLoadMore;

  /// No description provided for @projCommunityInstallBtn.
  ///
  /// In ar, this message translates to:
  /// **'معاينة وتثبيت'**
  String get projCommunityInstallBtn;

  /// No description provided for @projCommunityReportTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إبلاغ عن محتوى غير لائق'**
  String get projCommunityReportTooltip;

  /// No description provided for @projCommunityReportSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال البلاغ للمراجعة، جزاك الله خيراً'**
  String get projCommunityReportSent;

  /// No description provided for @projCommunityReportReasonSpam.
  ///
  /// In ar, this message translates to:
  /// **'محتوى مزعج أو إعلاني'**
  String get projCommunityReportReasonSpam;

  /// No description provided for @projCommunityReportReasonInappropriate.
  ///
  /// In ar, this message translates to:
  /// **'محتوى غير لائق'**
  String get projCommunityReportReasonInappropriate;

  /// No description provided for @projCommunityPublishToggle.
  ///
  /// In ar, this message translates to:
  /// **'نشر في مكتبة المجتمع'**
  String get projCommunityPublishToggle;

  /// No description provided for @projCommunityPublishDesc.
  ///
  /// In ar, this message translates to:
  /// **'يسمح للآخرين باكتشاف خطتك وتثبيتها من قسم قوالب المجتمع'**
  String get projCommunityPublishDesc;

  /// No description provided for @projCommunityPublishedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم نشر المشروع في مكتبة المجتمع'**
  String get projCommunityPublishedSnack;

  /// No description provided for @projCommunityUnpublishedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إخفاء المشروع من مكتبة المجتمع'**
  String get projCommunityUnpublishedSnack;

  /// No description provided for @settingsHomeProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'مهام المشاريع في الرئيسية'**
  String get settingsHomeProjectsTitle;

  /// No description provided for @settingsHomeProjectsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تحكم في إظهار أو إخفاء مهام المشاريع من الشاشة الرئيسية'**
  String get settingsHomeProjectsSubtitle;

  /// No description provided for @settingsHomeProjectsStatusHidden.
  ///
  /// In ar, this message translates to:
  /// **'مخفية'**
  String get settingsHomeProjectsStatusHidden;

  /// No description provided for @settingsHomeProjectsStatusShown.
  ///
  /// In ar, this message translates to:
  /// **'ظاهرة'**
  String get settingsHomeProjectsStatusShown;

  /// No description provided for @settingsHomeProjectsStatusCustom.
  ///
  /// In ar, this message translates to:
  /// **'{shown} من {total}'**
  String settingsHomeProjectsStatusCustom(int shown, int total);

  /// No description provided for @settingsHomeProjectsMasterTitle.
  ///
  /// In ar, this message translates to:
  /// **'إظهار مهام المشاريع في الرئيسية'**
  String get settingsHomeProjectsMasterTitle;

  /// No description provided for @settingsHomeProjectsMasterDesc.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الافتراضي هو الإخفاء لتبقى مهام المشاريع داخل تبويب المشاريع فقط. المهام العامة، الإشعارات، والإحصائيات لا تتأثر.'**
  String get settingsHomeProjectsMasterDesc;

  /// No description provided for @settingsHomeProjectsPerProjectHeader.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص لكل مشروع'**
  String get settingsHomeProjectsPerProjectHeader;

  /// No description provided for @settingsHomeProjectsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مشاريع حالياً. يمكنك تخصيص كل مشروع فور إنشائه.'**
  String get settingsHomeProjectsEmpty;

  /// No description provided for @settingsHomeProjectsResetBtn.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ضبط الاستثناءات'**
  String get settingsHomeProjectsResetBtn;

  /// No description provided for @settingsHomeProjectsResetSnack.
  ///
  /// In ar, this message translates to:
  /// **'تمت إعادة ضبط استثناءات المشاريع'**
  String get settingsHomeProjectsResetSnack;

  /// No description provided for @projectShowOnHomeLabel.
  ///
  /// In ar, this message translates to:
  /// **'إظهار في الرئيسية'**
  String get projectShowOnHomeLabel;

  /// No description provided for @projectHideFromHomeLabel.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء من الرئيسية'**
  String get projectHideFromHomeLabel;

  /// No description provided for @projectShownOnHomeSnack.
  ///
  /// In ar, this message translates to:
  /// **'سيظهر المشروع «{name}» في الشاشة الرئيسية'**
  String projectShownOnHomeSnack(String name);

  /// No description provided for @projectHiddenFromHomeSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم إخفاء المشروع «{name}» من الشاشة الرئيسية'**
  String projectHiddenFromHomeSnack(String name);

  /// No description provided for @brainDumpAiRequiredMsg.
  ///
  /// In ar, this message translates to:
  /// **'الفرز الذكي يعمل بالذكاء الاصطناعي فقط. أعدّ نموذجاً سحابياً أو محلياً أولاً.'**
  String get brainDumpAiRequiredMsg;

  /// No description provided for @brainDumpAiSetupAction.
  ///
  /// In ar, this message translates to:
  /// **'إعداد الذكاء'**
  String get brainDumpAiSetupAction;

  /// No description provided for @brainDumpAiFailedMsg.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إتمام الفرز الذكي عبر الذكاء الاصطناعي، تحقق من الاتصال أو الإعدادات.'**
  String get brainDumpAiFailedMsg;

  /// No description provided for @brainDumpAiEmptyMsg.
  ///
  /// In ar, this message translates to:
  /// **'لم يُرجع الذكاء الاصطناعي اقتراحات واضحة. حاول صياغة النص بشكل أوضح.'**
  String get brainDumpAiEmptyMsg;

  /// No description provided for @brainDumpTriagedByCloud.
  ///
  /// In ar, this message translates to:
  /// **'تم الفرز عبر السحابي (Groq)'**
  String get brainDumpTriagedByCloud;

  /// No description provided for @brainDumpTriagedByLocal.
  ///
  /// In ar, this message translates to:
  /// **'تم الفرز عبر النموذج المحلي'**
  String get brainDumpTriagedByLocal;

  /// No description provided for @aiStatusReady.
  ///
  /// In ar, this message translates to:
  /// **'جاهز للاستخدام'**
  String get aiStatusReady;

  /// No description provided for @aiStatusNeedsSetup.
  ///
  /// In ar, this message translates to:
  /// **'يحتاج إعداداً'**
  String get aiStatusNeedsSetup;

  /// No description provided for @aiActiveEngineLabel.
  ///
  /// In ar, this message translates to:
  /// **'المحرك النشط حالياً'**
  String get aiActiveEngineLabel;

  /// No description provided for @aiGlobalSettingsHeader.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات عامة للمساعد'**
  String get aiGlobalSettingsHeader;

  /// No description provided for @aiSmartTriageStatusTitle.
  ///
  /// In ar, this message translates to:
  /// **'الفرز الذكي (التفريغ الذهني)'**
  String get aiSmartTriageStatusTitle;

  /// No description provided for @aiSmartTriageStatusReady.
  ///
  /// In ar, this message translates to:
  /// **'مربوط الآن بالمحرك: {engine}'**
  String aiSmartTriageStatusReady(String engine);

  /// No description provided for @aiSmartTriageStatusOff.
  ///
  /// In ar, this message translates to:
  /// **'غير جاهز — أكمل إعداد السحابي أو المحلي لتفعيل الفرز الذكي.'**
  String get aiSmartTriageStatusOff;

  /// No description provided for @aiToolCompleteActivity.
  ///
  /// In ar, this message translates to:
  /// **'إنجاز «{title}» لليوم'**
  String aiToolCompleteActivity(String title);

  /// No description provided for @aiToolStartFocus.
  ///
  /// In ar, this message translates to:
  /// **'بدء جلسة تركيز: {title}'**
  String aiToolStartFocus(String title);

  /// No description provided for @aiToolFocusDuration.
  ///
  /// In ar, this message translates to:
  /// **'{minutes} دقيقة'**
  String aiToolFocusDuration(int minutes);

  /// No description provided for @aiToolAddReflection.
  ///
  /// In ar, this message translates to:
  /// **'حفظ تأمل جديد'**
  String get aiToolAddReflection;

  /// No description provided for @aiToolToggleProjectHome.
  ///
  /// In ar, this message translates to:
  /// **'تحديث ظهور «{name}» في الرئيسية'**
  String aiToolToggleProjectHome(String name);

  /// No description provided for @aiToolUpdateTheme.
  ///
  /// In ar, this message translates to:
  /// **'تغيير المظهر إلى: {mode}'**
  String aiToolUpdateTheme(String mode);

  /// No description provided for @aiToolAdjustBtn.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get aiToolAdjustBtn;

  /// No description provided for @aiToolExecuteAllBtn.
  ///
  /// In ar, this message translates to:
  /// **'تنفيذ الكل ({count})'**
  String aiToolExecuteAllBtn(int count);

  /// No description provided for @aiToolAdjustPrompt.
  ///
  /// In ar, this message translates to:
  /// **'عدّل اقتراح «{title}» بحيث يصبح: '**
  String aiToolAdjustPrompt(String title);

  /// No description provided for @aiQuickAddTaskChip.
  ///
  /// In ar, this message translates to:
  /// **'+ مهمة'**
  String get aiQuickAddTaskChip;

  /// No description provided for @aiQuickNewProjectChip.
  ///
  /// In ar, this message translates to:
  /// **'خطة مشروع'**
  String get aiQuickNewProjectChip;

  /// No description provided for @aiQuickFocusChip.
  ///
  /// In ar, this message translates to:
  /// **'جلسة تركيز'**
  String get aiQuickFocusChip;

  /// No description provided for @aiQuickReflectChip.
  ///
  /// In ar, this message translates to:
  /// **'تأمل جديد'**
  String get aiQuickReflectChip;

  /// No description provided for @aiQuickAddTaskPrompt.
  ///
  /// In ar, this message translates to:
  /// **'أضف لي مهمة جديدة مناسبة لوقتي اليوم'**
  String get aiQuickAddTaskPrompt;

  /// No description provided for @aiQuickNewProjectPrompt.
  ///
  /// In ar, this message translates to:
  /// **'اقترح لي خطة مشروع متكاملة بمهام واضحة'**
  String get aiQuickNewProjectPrompt;

  /// No description provided for @aiQuickFocusPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ لي جلسة تركيز 25 دقيقة'**
  String get aiQuickFocusPrompt;

  /// No description provided for @aiQuickReflectPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ساعدني أكتب تأملاً قصيراً عن يومي'**
  String get aiQuickReflectPrompt;

  /// No description provided for @aiToolBtnStartFocus.
  ///
  /// In ar, this message translates to:
  /// **'بدء الجلسة'**
  String get aiToolBtnStartFocus;

  /// No description provided for @aiToolBtnDelete.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الحذف'**
  String get aiToolBtnDelete;

  /// No description provided for @aiToolBtnComplete.
  ///
  /// In ar, this message translates to:
  /// **'إنجاز الآن'**
  String get aiToolBtnComplete;

  /// No description provided for @aiToolBtnSaveReflection.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التأمل'**
  String get aiToolBtnSaveReflection;

  /// No description provided for @aiToolBtnCreateProject.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء المشروع'**
  String get aiToolBtnCreateProject;

  /// No description provided for @aiToolBtnApplyEdit.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق التعديل'**
  String get aiToolBtnApplyEdit;

  /// No description provided for @aiToolBtnApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get aiToolBtnApply;

  /// No description provided for @aiToolOpenBtn.
  ///
  /// In ar, this message translates to:
  /// **'فتح'**
  String get aiToolOpenBtn;

  /// No description provided for @aiStyleSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'أسلوب التواصل والذاكرة'**
  String get aiStyleSectionTitle;

  /// No description provided for @aiToneLabel.
  ///
  /// In ar, this message translates to:
  /// **'نبرة المساعد'**
  String get aiToneLabel;

  /// No description provided for @aiToneAuto.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get aiToneAuto;

  /// No description provided for @aiToneGentle.
  ///
  /// In ar, this message translates to:
  /// **'لين'**
  String get aiToneGentle;

  /// No description provided for @aiToneBalanced.
  ///
  /// In ar, this message translates to:
  /// **'متوازن'**
  String get aiToneBalanced;

  /// No description provided for @aiToneFirm.
  ///
  /// In ar, this message translates to:
  /// **'حازم'**
  String get aiToneFirm;

  /// No description provided for @aiVerbosityLabel.
  ///
  /// In ar, this message translates to:
  /// **'طول الردود'**
  String get aiVerbosityLabel;

  /// No description provided for @aiVerbosityConcise.
  ///
  /// In ar, this message translates to:
  /// **'مختصر'**
  String get aiVerbosityConcise;

  /// No description provided for @aiVerbosityNormal.
  ///
  /// In ar, this message translates to:
  /// **'متوازن'**
  String get aiVerbosityNormal;

  /// No description provided for @aiVerbosityDetailed.
  ///
  /// In ar, this message translates to:
  /// **'مفصّل'**
  String get aiVerbosityDetailed;

  /// No description provided for @aiMemoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات تعلّمها المساعد'**
  String get aiMemoryTitle;

  /// No description provided for @aiMemoryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملاحظات أسلوبية محفوظة بعد. يمكنك إخباره أثناء المحادثة (مثلاً: كن حازماً معي).'**
  String get aiMemoryEmpty;

  /// No description provided for @aiMemoryResetBtn.
  ///
  /// In ar, this message translates to:
  /// **'مسح الذاكرة الأسلوبية'**
  String get aiMemoryResetBtn;

  /// No description provided for @aiMemoryResetSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم مسح الذاكرة الأسلوبية بنجاح'**
  String get aiMemoryResetSnack;

  /// No description provided for @aiToolUpdateUserStyle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث أسلوب التواصل'**
  String get aiToolUpdateUserStyle;

  /// No description provided for @aiToolBtnSavePreference.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التفضيل'**
  String get aiToolBtnSavePreference;

  /// No description provided for @syncDriveMeta.
  ///
  /// In ar, this message translates to:
  /// **'آخر نسخة: {date} • {size}'**
  String syncDriveMeta(String date, String size);

  /// No description provided for @syncDriveNoBackupYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نسخة محفوظة على Drive بعد'**
  String get syncDriveNoBackupYet;

  /// No description provided for @syncImportPreviewSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{activities} نشاط • {reflections} تأمل • {projects} مشروع'**
  String syncImportPreviewSubtitle(
      int activities, int projects, int reflections);

  /// No description provided for @syncIcsRangeTitle.
  ///
  /// In ar, this message translates to:
  /// **'نطاق التصدير (.ics)'**
  String get syncIcsRangeTitle;

  /// No description provided for @syncIcsRangeToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم فقط'**
  String get syncIcsRangeToday;

  /// No description provided for @syncIcsRangeWeek.
  ///
  /// In ar, this message translates to:
  /// **'7 أيام (مع التكرار)'**
  String get syncIcsRangeWeek;

  /// No description provided for @syncIcsRangeMonth.
  ///
  /// In ar, this message translates to:
  /// **'30 يوماً (مع التكرار)'**
  String get syncIcsRangeMonth;

  /// No description provided for @syncGcalAutoSwitchTitle.
  ///
  /// In ar, this message translates to:
  /// **'مزامنة تلقائية مع Google Calendar'**
  String get syncGcalAutoSwitchTitle;

  /// No description provided for @syncGcalLastSync.
  ///
  /// In ar, this message translates to:
  /// **'آخر مزامنة: {date}'**
  String syncGcalLastSync(String date);

  /// No description provided for @projectsImportSharedTitle.
  ///
  /// In ar, this message translates to:
  /// **'استيراد مشروع مشترك'**
  String get projectsImportSharedTitle;

  /// No description provided for @projectsImportSharedSub.
  ///
  /// In ar, this message translates to:
  /// **'افتح ملف .ribat أو الصق كوداً أو امسح رمز QR'**
  String get projectsImportSharedSub;

  /// No description provided for @projectsStarterSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ بقالب جاهز'**
  String get projectsStarterSectionTitle;

  /// No description provided for @projectsSeeAllTemplates.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get projectsSeeAllTemplates;

  /// No description provided for @projectsMenuTitle.
  ///
  /// In ar, this message translates to:
  /// **'خيارات المشاريع'**
  String get projectsMenuTitle;

  /// No description provided for @projectsBulkAssignCountSub.
  ///
  /// In ar, this message translates to:
  /// **'{count} مهمة عامة غير مرتبطة بمشروع'**
  String projectsBulkAssignCountSub(int count);

  /// No description provided for @homeHeaderAiLabel.
  ///
  /// In ar, this message translates to:
  /// **'مساعد'**
  String get homeHeaderAiLabel;

  /// No description provided for @onboardingSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك'**
  String get onboardingStart;

  /// No description provided for @onboardingReplayTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة مشاهدة مقدمة التطبيق'**
  String get onboardingReplayTitle;

  /// No description provided for @onboardingReplaySub.
  ///
  /// In ar, this message translates to:
  /// **'استعرض جولة الترحيب ومزايا الرباط من جديد'**
  String get onboardingReplaySub;

  /// No description provided for @onboardingS1Title.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك في الرباط'**
  String get onboardingS1Title;

  /// No description provided for @onboardingS1Body.
  ///
  /// In ar, this message translates to:
  /// **'اجعل الصلاة مركز يومك؛ قسّم مهامك بين الأذانين واستثمر وقتك بهدوء وإتقان.'**
  String get onboardingS1Body;

  /// No description provided for @onboardingS1Hadith.
  ///
  /// In ar, this message translates to:
  /// **'«وَانْتِظَارُ الصَّلَاةِ بَعْدَ الصَّلَاةِ فَذَلِكُمُ الرِّبَاطُ»'**
  String get onboardingS1Hadith;

  /// No description provided for @onboardingS2Title.
  ///
  /// In ar, this message translates to:
  /// **'تركيز عميق وتأملات هادئة'**
  String get onboardingS2Title;

  /// No description provided for @onboardingS2Body.
  ///
  /// In ar, this message translates to:
  /// **'جلسات تركيز مربوطة بمواقيت الصلاة، ومساحة دافئة لتدوين خواطرك وتأملاتك ومشاركتها بجمال.'**
  String get onboardingS2Body;

  /// No description provided for @onboardingS3Title.
  ///
  /// In ar, this message translates to:
  /// **'مشاريعك ومشاركتها بسهولة'**
  String get onboardingS3Title;

  /// No description provided for @onboardingS3Body.
  ///
  /// In ar, this message translates to:
  /// **'قسّم أهدافك الكبرى إلى مجموعات ومهام واضحة، وابدأ بقوالب جاهزة أو شارك مشروعك بملف .ribat أو رمز QR.'**
  String get onboardingS3Body;

  /// No description provided for @onboardingS3SharePill.
  ///
  /// In ar, this message translates to:
  /// **'ملف .ribat · QR'**
  String get onboardingS3SharePill;

  /// No description provided for @onboardingS4Title.
  ///
  /// In ar, this message translates to:
  /// **'خصوصيتك وتجربة على مقاسك'**
  String get onboardingS4Title;

  /// No description provided for @onboardingS4Body.
  ///
  /// In ar, this message translates to:
  /// **'أوفلاين بالكامل، بدون إعلانات أو تتبّع، مع دعم 6 لغات، الوضع الفاتح والداكن، وقفل محلي لحماية بياناتك.'**
  String get onboardingS4Body;

  /// No description provided for @onboardingPillOffline.
  ///
  /// In ar, this message translates to:
  /// **'أوفلاين بالكامل'**
  String get onboardingPillOffline;

  /// No description provided for @onboardingPillNoAds.
  ///
  /// In ar, this message translates to:
  /// **'بدون إعلانات'**
  String get onboardingPillNoAds;

  /// No description provided for @onboardingPillPrivate.
  ///
  /// In ar, this message translates to:
  /// **'حماية وخصوصية'**
  String get onboardingPillPrivate;

  /// No description provided for @onboardingPillLanguages.
  ///
  /// In ar, this message translates to:
  /// **'6 لغات'**
  String get onboardingPillLanguages;

  /// No description provided for @onboardingPillTheme.
  ///
  /// In ar, this message translates to:
  /// **'فاتح وداكن'**
  String get onboardingPillTheme;

  /// No description provided for @onboardingS5Title.
  ///
  /// In ar, this message translates to:
  /// **'جاهز للانطلاق'**
  String get onboardingS5Title;

  /// No description provided for @onboardingS5Body.
  ///
  /// In ar, this message translates to:
  /// **'اختر موقعك تلقائياً أو يدوياً وفعّل تنبيهات الصلاة الآن لحساب أدق، أو اضبطها لاحقاً من الإعدادات.'**
  String get onboardingS5Body;

  /// No description provided for @onboardingEnableLocation.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الموقع تلقائياً'**
  String get onboardingEnableLocation;

  /// No description provided for @onboardingEnableLocationDone.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد الموقع بنجاح'**
  String get onboardingEnableLocationDone;

  /// No description provided for @onboardingEnableLocationManual.
  ///
  /// In ar, this message translates to:
  /// **'اختيار المدينة يدوياً'**
  String get onboardingEnableLocationManual;

  /// No description provided for @onboardingEnableNotif.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل تنبيهات الصلاة'**
  String get onboardingEnableNotif;

  /// No description provided for @onboardingEnableNotifDone.
  ///
  /// In ar, this message translates to:
  /// **'تم تفعيل التنبيهات'**
  String get onboardingEnableNotifDone;

  /// No description provided for @notifSummaryChannelName.
  ///
  /// In ar, this message translates to:
  /// **'ملخصات اليوم'**
  String get notifSummaryChannelName;

  /// No description provided for @notifPrayerEntryTitle1.
  ///
  /// In ar, this message translates to:
  /// **'حان وقت صلاة {prayer}'**
  String notifPrayerEntryTitle1(String prayer);

  /// No description provided for @notifPrayerEntryTitle2.
  ///
  /// In ar, this message translates to:
  /// **'أرحنا بها — وقت {prayer}'**
  String notifPrayerEntryTitle2(String prayer);

  /// No description provided for @notifPrayerEntryTitle3.
  ///
  /// In ar, this message translates to:
  /// **'وقتك الأهم الآن: {prayer}'**
  String notifPrayerEntryTitle3(String prayer);

  /// No description provided for @notifPrayerEntryBody.
  ///
  /// In ar, this message translates to:
  /// **'دقائق هادئة تُرتّب يومك؛ اضغط للتأكيد بعد فراغك.'**
  String get notifPrayerEntryBody;

  /// No description provided for @notifPrayerCheckTitle1.
  ///
  /// In ar, this message translates to:
  /// **'هل أدّيت صلاة {prayer}؟'**
  String notifPrayerCheckTitle1(String prayer);

  /// No description provided for @notifPrayerCheckTitle2.
  ///
  /// In ar, this message translates to:
  /// **'تذكير لطيف بصلاة {prayer}'**
  String notifPrayerCheckTitle2(String prayer);

  /// No description provided for @notifPrayerCheckBody.
  ///
  /// In ar, this message translates to:
  /// **'دقيقتان من السكينة تكفيان — يُلغى فوراً عند التأكيد.'**
  String get notifPrayerCheckBody;

  /// No description provided for @notifActionPrayed.
  ///
  /// In ar, this message translates to:
  /// **'صليت ✓'**
  String get notifActionPrayed;

  /// No description provided for @notifActionSnooze15.
  ///
  /// In ar, this message translates to:
  /// **'بعد 15 د'**
  String get notifActionSnooze15;

  /// No description provided for @notifActionDone.
  ///
  /// In ar, this message translates to:
  /// **'تمت ✓'**
  String get notifActionDone;

  /// No description provided for @notifActionSnooze30.
  ///
  /// In ar, this message translates to:
  /// **'تأجيل 30 د'**
  String get notifActionSnooze30;

  /// No description provided for @notifActionBreak5.
  ///
  /// In ar, this message translates to:
  /// **'استراحة 5 د'**
  String get notifActionBreak5;

  /// No description provided for @notifActionWriteNote.
  ///
  /// In ar, this message translates to:
  /// **'دوّن خاطرة'**
  String get notifActionWriteNote;

  /// No description provided for @notifActionStartDay.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ يومك'**
  String get notifActionStartDay;

  /// No description provided for @notifActionWriteReflection.
  ///
  /// In ar, this message translates to:
  /// **'دوّن تأملك'**
  String get notifActionWriteReflection;

  /// No description provided for @notifTaskBodyDefault.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لإنجازها أو تأجيلها بهدوء.'**
  String get notifTaskBodyDefault;

  /// No description provided for @notifFocusEndedTitleMin.
  ///
  /// In ar, this message translates to:
  /// **'انتهت جلستك · {minutes} د'**
  String notifFocusEndedTitleMin(int minutes);

  /// No description provided for @notifMorningTitle.
  ///
  /// In ar, this message translates to:
  /// **'صباح السكينة — أول يومك'**
  String get notifMorningTitle;

  /// No description provided for @notifMorningBody.
  ///
  /// In ar, this message translates to:
  /// **'لديك {count} مهام اليوم · القادم: {nextPrayer}.'**
  String notifMorningBody(int count, String nextPrayer);

  /// No description provided for @notifEveningTitle.
  ///
  /// In ar, this message translates to:
  /// **'ختام يومك — لمحة هادئة'**
  String get notifEveningTitle;

  /// No description provided for @notifEveningBody.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة {prayed}/5 · المهام {tasks} · التركيز {focusMin} د.'**
  String notifEveningBody(int prayed, int tasks, int focusMin);

  /// No description provided for @notifSoundCalm.
  ///
  /// In ar, this message translates to:
  /// **'سكون'**
  String get notifSoundCalm;

  /// No description provided for @notifSoundChime.
  ///
  /// In ar, this message translates to:
  /// **'صفاء'**
  String get notifSoundChime;

  /// No description provided for @notifSoundBreeze.
  ///
  /// In ar, this message translates to:
  /// **'نسيم'**
  String get notifSoundBreeze;

  /// No description provided for @notifSoundResonant.
  ///
  /// In ar, this message translates to:
  /// **'وقار'**
  String get notifSoundResonant;

  /// No description provided for @notifSoundSystem.
  ///
  /// In ar, this message translates to:
  /// **'نغمة النظام'**
  String get notifSoundSystem;

  /// No description provided for @notifSoundSilent.
  ///
  /// In ar, this message translates to:
  /// **'صامت'**
  String get notifSoundSilent;

  /// No description provided for @notifSoundCustom.
  ///
  /// In ar, this message translates to:
  /// **'ملف صوتي مخصّص'**
  String get notifSoundCustom;

  /// No description provided for @notifSoundPickFile.
  ///
  /// In ar, this message translates to:
  /// **'اختر ملفاً صوتياً من الهاتف'**
  String get notifSoundPickFile;

  /// No description provided for @notifSoundImportFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ الملف الصوتي. جرّب ملفاً أصغر (MP3 / OGG / WAV).'**
  String get notifSoundImportFailed;

  /// No description provided for @notifSendTestTitle.
  ///
  /// In ar, this message translates to:
  /// **'جرّب إشعاراً الآن'**
  String get notifSendTestTitle;

  /// No description provided for @notifSendTestSub.
  ///
  /// In ar, this message translates to:
  /// **'استمع للنغمة وجرّب أزرار «صليت ✓» والتأجيل'**
  String get notifSendTestSub;

  /// No description provided for @notifTestSentToast.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال إشعار تجريبي'**
  String get notifTestSentToast;

  /// No description provided for @notifPrayerEntryToggleTitle.
  ///
  /// In ar, this message translates to:
  /// **'إشعار دخول وقت الصلاة'**
  String get notifPrayerEntryToggleTitle;

  /// No description provided for @notifPrayerEntryToggleSub.
  ///
  /// In ar, this message translates to:
  /// **'مع أزرار «صليت ✓» وتأجيل 15 دقيقة'**
  String get notifPrayerEntryToggleSub;

  /// No description provided for @notifPrayerSoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'نغمة الصلاة'**
  String get notifPrayerSoundTitle;

  /// No description provided for @notifFocusSectionHeader.
  ///
  /// In ar, this message translates to:
  /// **'التركيز العميق'**
  String get notifFocusSectionHeader;

  /// No description provided for @notifFocusCompleteToggleTitle.
  ///
  /// In ar, this message translates to:
  /// **'إشعار انتهاء جلسة التركيز'**
  String get notifFocusCompleteToggleTitle;

  /// No description provided for @notifFocusCompleteToggleSub.
  ///
  /// In ar, this message translates to:
  /// **'مع أزرار الاستراحة وتدوين خاطرة'**
  String get notifFocusCompleteToggleSub;

  /// No description provided for @notifFocusSoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'نغمة التركيز'**
  String get notifFocusSoundTitle;

  /// No description provided for @notifTasksSectionHeader.
  ///
  /// In ar, this message translates to:
  /// **'المهام والأنشطة'**
  String get notifTasksSectionHeader;

  /// No description provided for @notifTasksToggleTitle.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات المهام'**
  String get notifTasksToggleTitle;

  /// No description provided for @notifTasksToggleSub.
  ///
  /// In ar, this message translates to:
  /// **'مختصرة مع أزرار «تمت ✓» وتأجيل 30 دقيقة'**
  String get notifTasksToggleSub;

  /// No description provided for @notifMuteInPrayerTitle.
  ///
  /// In ar, this message translates to:
  /// **'احترام نافذة الصلاة'**
  String get notifMuteInPrayerTitle;

  /// No description provided for @notifMuteInPrayerSub.
  ///
  /// In ar, this message translates to:
  /// **'تأجيل تذكيرات المهام تلقائياً حتى تنتهي الصلاة'**
  String get notifMuteInPrayerSub;

  /// No description provided for @notifTaskSoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'نغمة المهام'**
  String get notifTaskSoundTitle;

  /// No description provided for @notifSummarySectionHeader.
  ///
  /// In ar, this message translates to:
  /// **'ملخصات اليوم'**
  String get notifSummarySectionHeader;

  /// No description provided for @notifMorningSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص أول اليوم'**
  String get notifMorningSummaryTitle;

  /// No description provided for @notifEveningSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص نهاية اليوم'**
  String get notifEveningSummaryTitle;

  /// No description provided for @notifSummaryTimingTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير التوقيت (ثابت / مرتبط بالصلاة)'**
  String get notifSummaryTimingTitle;

  /// No description provided for @notifAfterFajrSub.
  ///
  /// In ar, this message translates to:
  /// **'بعد الفجر بـ {minutes} دقيقة'**
  String notifAfterFajrSub(int minutes);

  /// No description provided for @notifAfterIshaSub.
  ///
  /// In ar, this message translates to:
  /// **'بعد العشاء بـ {minutes} دقيقة'**
  String notifAfterIshaSub(int minutes);

  /// No description provided for @widgetDayMapTitle.
  ///
  /// In ar, this message translates to:
  /// **'خريطة اليوم'**
  String get widgetDayMapTitle;

  /// No description provided for @widgetPrayersTitle.
  ///
  /// In ar, this message translates to:
  /// **'صلوات اليوم'**
  String get widgetPrayersTitle;

  /// No description provided for @widgetPrayersSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لتأكيد الأداء مباشرة'**
  String get widgetPrayersSubtitle;

  /// No description provided for @widgetTasksTitle.
  ///
  /// In ar, this message translates to:
  /// **'مهام اليوم'**
  String get widgetTasksTitle;

  /// No description provided for @widgetTasksEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام لليوم'**
  String get widgetTasksEmpty;

  /// No description provided for @widgetNowBadge.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get widgetNowBadge;

  /// No description provided for @widgetNoTasksLinked.
  ///
  /// In ar, this message translates to:
  /// **'وقت هادئ للرباط'**
  String get widgetNoTasksLinked;

  /// No description provided for @widgetNextPrayerLabel.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة القادمة'**
  String get widgetNextPrayerLabel;

  /// No description provided for @widgetRemainingPrefix.
  ///
  /// In ar, this message translates to:
  /// **'متبقٍ'**
  String get widgetRemainingPrefix;

  /// No description provided for @widgetFocusTitle.
  ///
  /// In ar, this message translates to:
  /// **'تركيز'**
  String get widgetFocusTitle;

  /// No description provided for @widgetFocusStart25.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ 25 د'**
  String get widgetFocusStart25;

  /// No description provided for @widgetFocusRunning.
  ///
  /// In ar, this message translates to:
  /// **'جلسة جارية'**
  String get widgetFocusRunning;

  /// No description provided for @widgetFocusPaused.
  ///
  /// In ar, this message translates to:
  /// **'متوقفة مؤقتاً'**
  String get widgetFocusPaused;

  /// No description provided for @widgetRingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'توازن اليوم'**
  String get widgetRingsTitle;

  /// No description provided for @widgetRingsPrayers.
  ///
  /// In ar, this message translates to:
  /// **'الصلوات'**
  String get widgetRingsPrayers;

  /// No description provided for @widgetRingsTasks.
  ///
  /// In ar, this message translates to:
  /// **'المهام'**
  String get widgetRingsTasks;

  /// No description provided for @widgetRingsFocus.
  ///
  /// In ar, this message translates to:
  /// **'التركيز'**
  String get widgetRingsFocus;

  /// No description provided for @widgetRingsMinShort.
  ///
  /// In ar, this message translates to:
  /// **'د'**
  String get widgetRingsMinShort;

  /// No description provided for @widgetHeroPriority.
  ///
  /// In ar, this message translates to:
  /// **'الأولوية الآن'**
  String get widgetHeroPriority;

  /// No description provided for @widgetHeroStartFocus.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التركيز'**
  String get widgetHeroStartFocus;

  /// No description provided for @widgetHeroDone.
  ///
  /// In ar, this message translates to:
  /// **'تمت ✓'**
  String get widgetHeroDone;

  /// No description provided for @widgetHeroAllClear.
  ///
  /// In ar, this message translates to:
  /// **'يومك هادئ ومنظّم'**
  String get widgetHeroAllClear;

  /// No description provided for @widgetGridTitle.
  ///
  /// In ar, this message translates to:
  /// **'إيقاع 28 يوماً'**
  String get widgetGridTitle;

  /// No description provided for @widgetGridSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'خطوات صغيرة ثابتة'**
  String get widgetGridSubtitle;

  /// No description provided for @widgetReflectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأمل اليوم'**
  String get widgetReflectionTitle;

  /// No description provided for @widgetReflectionMotto.
  ///
  /// In ar, this message translates to:
  /// **'« فذلكم الرباط »'**
  String get widgetReflectionMotto;

  /// No description provided for @widgetReflectionWrite.
  ///
  /// In ar, this message translates to:
  /// **'دوّن خاطرة'**
  String get widgetReflectionWrite;

  /// No description provided for @widgetReflectionFallback.
  ///
  /// In ar, this message translates to:
  /// **'«ما أعطيته لوقتك بين الصلاتين بصدقٍ وحضور، يبارك الله لك في بقية يومك.»'**
  String get widgetReflectionFallback;

  /// No description provided for @widgetProjectEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ أول مشروع'**
  String get widgetProjectEmptyTitle;

  /// No description provided for @widgetProjectEmptySub.
  ///
  /// In ar, this message translates to:
  /// **'قسّم هدفك إلى محطات واضحة'**
  String get widgetProjectEmptySub;

  /// No description provided for @widgetProjectContinue.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get widgetProjectContinue;

  /// No description provided for @supportRibbonTitle.
  ///
  /// In ar, this message translates to:
  /// **'ادعم استمرار الرباط'**
  String get supportRibbonTitle;

  /// No description provided for @supportRibbonSub.
  ///
  /// In ar, this message translates to:
  /// **'مجاني 100% وبدون إعلانات · مساهمتك الطوعية تُعين على التطوير'**
  String get supportRibbonSub;

  /// No description provided for @supportScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'ادعم استمرار الرباط'**
  String get supportScreenTitle;

  /// No description provided for @supportHeroTitle.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق مجاني بالكامل لك'**
  String get supportHeroTitle;

  /// No description provided for @supportHeroBadge.
  ///
  /// In ar, this message translates to:
  /// **'بدون إعلانات · بدون اشتراكات مقفلة'**
  String get supportHeroBadge;

  /// No description provided for @supportHeroBody.
  ///
  /// In ar, this message translates to:
  /// **'بُني «الرباط» ليبقى متاحاً للجميع بدون إعلانات أو حجب لأي ميزة. إن نفعك وأردت المساهمة في تغطية تكاليف التطوير والاستمرار، فلك خالص الشكر، وإن لم تتمكن فدعاؤك ومشاركتك للتطبيق أكبر دعم.'**
  String get supportHeroBody;

  /// No description provided for @supportOpenHubButton.
  ///
  /// In ar, this message translates to:
  /// **'المساهمة عبر صفحة الدعم الرسمية'**
  String get supportOpenHubButton;

  /// No description provided for @supportHubMethodsNote.
  ///
  /// In ar, this message translates to:
  /// **'تشمل PayPal وPatreon وInstaPay وVodafone Cash'**
  String get supportHubMethodsNote;

  /// No description provided for @supportFreeWaysHeader.
  ///
  /// In ar, this message translates to:
  /// **'طرق دعم مجانية لا تقلّ أثراً'**
  String get supportFreeWaysHeader;

  /// No description provided for @supportShareTitle.
  ///
  /// In ar, this message translates to:
  /// **'شارك الرباط مع من تحب'**
  String get supportShareTitle;

  /// No description provided for @supportShareSub.
  ///
  /// In ar, this message translates to:
  /// **'انسخ رابط الموقع الرسمي وشاركه مع صديق'**
  String get supportShareSub;

  /// No description provided for @supportLinkCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ رابط الرباط ✓'**
  String get supportLinkCopied;

  /// No description provided for @supportFeedbackTitle.
  ///
  /// In ar, this message translates to:
  /// **'أرسل اقتراحاً أو ملاحظة'**
  String get supportFeedbackTitle;

  /// No description provided for @supportFeedbackSub.
  ///
  /// In ar, this message translates to:
  /// **'رأيك يساعدنا على تطوير التطبيق باستمرار'**
  String get supportFeedbackSub;

  /// No description provided for @supportSuggestMethodTitle.
  ///
  /// In ar, this message translates to:
  /// **'اقترح وسيلة دعم أخرى'**
  String get supportSuggestMethodTitle;

  /// No description provided for @supportSuggestMethodSub.
  ///
  /// In ar, this message translates to:
  /// **'أخبرنا بوسيلة الدفع الأنسب لك'**
  String get supportSuggestMethodSub;

  /// No description provided for @supportClosingNote.
  ///
  /// In ar, this message translates to:
  /// **'جزاك الله خيراً على استخدامك للرباط — كل دعم اختياري بالكامل ولا يقفل أو يفتح أي ميزة داخل التطبيق.'**
  String get supportClosingNote;

  /// No description provided for @diagPromptTitle.
  ///
  /// In ar, this message translates to:
  /// **'ساعدنا في تحسين الرباط'**
  String get diagPromptTitle;

  /// No description provided for @diagPromptBody.
  ///
  /// In ar, this message translates to:
  /// **'هل ترغب في تفعيل حفظ سجلات الأخطاء التقنية محلياً على جهازك؟ هذا الخيار اختياري تماماً ولا يتم فيه أي تتبع أو رفع تلقائي.'**
  String get diagPromptBody;

  /// No description provided for @diagPromptIncluded.
  ///
  /// In ar, this message translates to:
  /// **'يُحفظ فقط: نوع الخطأ، وقته، إصدار التطبيق، ونوع النظام.'**
  String get diagPromptIncluded;

  /// No description provided for @diagPromptExcluded.
  ///
  /// In ar, this message translates to:
  /// **'لا يُحفظ أبداً: أنشطتك، تأملاتك، موقعك، أو أي بيانات شخصية.'**
  String get diagPromptExcluded;

  /// No description provided for @diagPromptEnable.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل (اختياري)'**
  String get diagPromptEnable;

  /// No description provided for @diagPromptSkip.
  ///
  /// In ar, this message translates to:
  /// **'ليس الآن'**
  String get diagPromptSkip;

  /// No description provided for @diagSettingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجلات التشخيص'**
  String get diagSettingsTitle;

  /// No description provided for @diagSettingsSub.
  ///
  /// In ar, this message translates to:
  /// **'اختياري · محلي بالكامل وبلا تتبع'**
  String get diagSettingsSub;

  /// No description provided for @diagToggleTitle.
  ///
  /// In ar, this message translates to:
  /// **'حفظ سجلات الأخطاء محلياً'**
  String get diagToggleTitle;

  /// No description provided for @diagToggleSub.
  ///
  /// In ar, this message translates to:
  /// **'تُحفظ على جهازك فقط لمشاركتها يدوياً عند مواجهة مشكلة'**
  String get diagToggleSub;

  /// No description provided for @diagEntriesCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد السجلات المحفوظة: {count}'**
  String diagEntriesCount(int count);

  /// No description provided for @diagShareBtn.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة ملف السجلات (.txt)'**
  String get diagShareBtn;

  /// No description provided for @diagTelegramBtn.
  ///
  /// In ar, this message translates to:
  /// **'إرسال عبر مجتمع الرباط (تليجرام)'**
  String get diagTelegramBtn;

  /// No description provided for @diagTelegramHint.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك إرفاق ملف السجلات في رسائل أو تعليقات القناة الرسمية للمساعدة في إصلاح المشكلة.'**
  String get diagTelegramHint;

  /// No description provided for @diagClearBtn.
  ///
  /// In ar, this message translates to:
  /// **'مسح السجلات'**
  String get diagClearBtn;

  /// No description provided for @diagClearedSnack.
  ///
  /// In ar, this message translates to:
  /// **'تم مسح سجلات التشخيص'**
  String get diagClearedSnack;

  /// No description provided for @diagEmptyPreview.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد سجلات أخطاء محفوظة حالياً.'**
  String get diagEmptyPreview;

  /// No description provided for @diagPreviewHeader.
  ///
  /// In ar, this message translates to:
  /// **'معاينة السجلات الأخيرة'**
  String get diagPreviewHeader;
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
