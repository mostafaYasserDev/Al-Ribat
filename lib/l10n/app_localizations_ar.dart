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
  String get projectsTitle => 'المشاريع والأهداف';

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
  String get fontCustom => 'خط مخصص';

  @override
  String get scaleCompact => 'صغير';

  @override
  String get scaleNormal => 'عادي';

  @override
  String get scaleComfortable => 'مريح';

  @override
  String get scaleLarge => 'كبير';
}
