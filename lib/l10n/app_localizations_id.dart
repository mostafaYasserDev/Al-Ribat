// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Ribat';

  @override
  String get appTagline => 'Istiqomah di antara waktu salat';

  @override
  String get navProjects => 'Proyek';

  @override
  String get navFocus => 'Fokus';

  @override
  String get navToday => 'Hari Ini';

  @override
  String get navReflections => 'Renungan';

  @override
  String get navSettings => 'Setelan';

  @override
  String get navAddActivity => 'Tambah';

  @override
  String get actionSave => 'Simpan';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionDelete => 'Hapus';

  @override
  String get actionUndo => 'Urungkan';

  @override
  String get actionSelectAll => 'Pilih semua';

  @override
  String get actionClearAll => 'Kosongkan';

  @override
  String get actionSearch => 'Cari...';

  @override
  String get actionDone => 'Selesai';

  @override
  String get actionClose => 'Tutup';

  @override
  String get homeYesterday => 'Kemarin';

  @override
  String get homeTomorrow => 'Besok';

  @override
  String get homeReturnToToday => 'Kembali ke Hari Ini';

  @override
  String get homePreviousDay => 'Hari sebelumnya';

  @override
  String get homeNextDay => 'Hari berikutnya';

  @override
  String homePastArchiveDays(int days) {
    return 'Arsip · $days hari lalu';
  }

  @override
  String homeFuturePlanDays(int days) {
    return 'Rencana · $days hari lagi';
  }

  @override
  String get prayerFajr => 'Subuh';

  @override
  String get prayerDhuhr => 'Zuhur';

  @override
  String get prayerAsr => 'Asar';

  @override
  String get prayerMaghrib => 'Magrib';

  @override
  String get prayerIsha => 'Isya';

  @override
  String get brainDumpTitle => 'Catat Cepat';

  @override
  String get brainDumpInbox => 'Kotak Masuk';

  @override
  String get brainDumpQuickCapture => 'Tulis Bebas';

  @override
  String get brainDumpAction => 'Catat';

  @override
  String get projectsTitle => 'Proyek & Target';

  @override
  String get projectsEmptyTitle => 'Belum ada proyek';

  @override
  String get projectsEmptySubtitle =>
      'Pecah target besarmu menjadi langkah ringan\nyang tenang dijalani setiap hari.';

  @override
  String get projectsTemplatesButton => 'Templat';

  @override
  String get projectsNewButton => 'Proyek Baru';

  @override
  String get projectsGeneralTasks => 'Tugas Umum';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get settingsAppearanceSection => 'Tampilan';

  @override
  String get settingsThemeLight => 'Terang';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsThemeSystem => 'Otomatis';

  @override
  String get settingsTypographyTitle => 'Bahasa, Font & Tampilan';

  @override
  String get settingsLanguageLabel => 'Bahasa Aplikasi';

  @override
  String get settingsLanguageSystem => 'Ikuti perangkat';

  @override
  String get settingsFontLabel => 'Jenis Font';

  @override
  String get settingsTextSizeLabel => 'Ukuran Teks';

  @override
  String get settingsNumeralsLabel => 'Format Angka';

  @override
  String get settingsNumeralsHint => 'Berlaku pada jam, tanggal, dan hitungan';

  @override
  String get settingsShowHijri => 'Tampilkan Tanggal Hijriah';

  @override
  String get settingsShowHijriHint => 'Muncul lembut di bawah tanggal utama';

  @override
  String get settingsLivePreview => 'Pratinjau Langsung';

  @override
  String settingsPreviewSample(String time) {
    return 'Ribat — jaga wirid harianmu $time';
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
  String get fontCustom => 'Font Kustom';

  @override
  String get scaleCompact => 'Kecil';

  @override
  String get scaleNormal => 'Normal';

  @override
  String get scaleComfortable => 'Nyaman';

  @override
  String get scaleLarge => 'Besar';
}
