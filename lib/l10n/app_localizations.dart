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
