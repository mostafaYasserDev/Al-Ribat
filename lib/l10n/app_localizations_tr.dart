// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Ribat';

  @override
  String get appTagline => 'Namazlar arası dingin düzen';

  @override
  String get navProjects => 'Projeler';

  @override
  String get navFocus => 'Odak';

  @override
  String get navToday => 'Bugün';

  @override
  String get navReflections => 'Tefekkür';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get navAddActivity => 'Ekle';

  @override
  String get actionSave => 'Kaydet';

  @override
  String get actionCancel => 'İptal';

  @override
  String get actionDelete => 'Sil';

  @override
  String get actionUndo => 'Geri Al';

  @override
  String get actionSelectAll => 'Tümünü seç';

  @override
  String get actionClearAll => 'Temizle';

  @override
  String get actionSearch => 'Ara...';

  @override
  String get actionDone => 'Tamam';

  @override
  String get actionClose => 'Kapat';

  @override
  String get homeYesterday => 'Dün';

  @override
  String get homeTomorrow => 'Yarın';

  @override
  String get homeReturnToToday => 'Bugüne Dön';

  @override
  String get homePreviousDay => 'Önceki gün';

  @override
  String get homeNextDay => 'Sonraki gün';

  @override
  String homePastArchiveDays(int days) {
    return 'Geçmiş · $days gün önce';
  }

  @override
  String homeFuturePlanDays(int days) {
    return 'Gelecek planı · $days gün sonra';
  }

  @override
  String get prayerFajr => 'Sabah';

  @override
  String get prayerDhuhr => 'Öğle';

  @override
  String get prayerAsr => 'İkindi';

  @override
  String get prayerMaghrib => 'Akşam';

  @override
  String get prayerIsha => 'Yatsı';

  @override
  String get brainDumpTitle => 'Zihni Boşalt';

  @override
  String get brainDumpInbox => 'Gelen Kutusu';

  @override
  String get brainDumpQuickCapture => 'Hızlı Not';

  @override
  String get brainDumpAction => 'Kaydet';

  @override
  String get projectsTitle => 'Projeler ve Hedefler';

  @override
  String get projectsEmptyTitle => 'Henüz proje eklenmedi';

  @override
  String get projectsEmptySubtitle =>
      'Büyük hedeflerini her gün huzurla\ntakip edebileceğin küçük adımlara böl.';

  @override
  String get projectsTemplatesButton => 'Şablonlar';

  @override
  String get projectsNewButton => 'Yeni Proje';

  @override
  String get projectsGeneralTasks => 'Genel Görevler';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsAppearanceSection => 'Görünüm';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsThemeSystem => 'Otomatik';

  @override
  String get settingsTypographyTitle => 'Dil, Yazı Tipi ve Görünüm';

  @override
  String get settingsLanguageLabel => 'Uygulama Dili';

  @override
  String get settingsLanguageSystem => 'Cihaz dilini kullan';

  @override
  String get settingsFontLabel => 'Yazı Tipi';

  @override
  String get settingsTextSizeLabel => 'Yazı Boyutu';

  @override
  String get settingsNumeralsLabel => 'Rakam Biçimi';

  @override
  String get settingsNumeralsHint => 'Saat, tarih ve sayaçlarda uygulanır';

  @override
  String get settingsShowHijri => 'Hicri Tarihi Göster';

  @override
  String get settingsShowHijriHint =>
      'Ana tarihin altında sade biçimde görünür';

  @override
  String get settingsLivePreview => 'Canlı Önizleme';

  @override
  String settingsPreviewSample(String time) {
    return 'Ribat — günlük virdini canlı tut $time';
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
  String get fontCustom => 'Özel Yazı Tipi';

  @override
  String get scaleCompact => 'Küçük';

  @override
  String get scaleNormal => 'Normal';

  @override
  String get scaleComfortable => 'Rahat';

  @override
  String get scaleLarge => 'Büyük';
}
