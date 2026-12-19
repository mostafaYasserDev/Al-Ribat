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

  @override
  String get settingsSectionPersonalization => 'Personalisasi';

  @override
  String get settingsSectionPrayer => 'Salat & Pengingat';

  @override
  String get settingsSectionAi => 'Asisten AI';

  @override
  String get settingsSectionDataSecurity => 'Data & Keamanan';

  @override
  String get settingsSectionAbout => 'Tentang';

  @override
  String get settingsAppearanceTitle => 'Tampilan & Font';

  @override
  String get settingsQuotesTitle => 'Kutipan Harian';

  @override
  String get settingsQuotesSubtitle => 'Pengingat pilihan dan kustom';

  @override
  String get settingsPrayerLocationTitle => 'Salat & Lokasi';

  @override
  String get settingsNotificationsTitle => 'Notifikasi & Fokus';

  @override
  String get settingsNotificationsSubtitle => 'Pengingat azan dan mode tenang';

  @override
  String get settingsAiTitle => 'Ribat AI';

  @override
  String get settingsAiSubtitle => 'Pengaturan penyedia dan privasi';

  @override
  String get settingsSyncTitle => 'Sinkron & Cadangan';

  @override
  String get settingsSyncSubtitle => 'Google Cloud dan file JSON';

  @override
  String get settingsAppLockTitle => 'Kunci Aplikasi';

  @override
  String get settingsAppLockSubtitle => 'Lindungi data dengan PIN 4 digit';

  @override
  String get settingsAboutTitle => 'Tentang Ribat';

  @override
  String get settingsAboutSubtitle => 'Versi, kontak, dan kebijakan privasi';

  @override
  String get settingsLocalBackupLabel => 'Ribat — Penyimpanan Lokal';

  @override
  String get settingsLocalBackupHint => 'Cadangan JSON lokal tersedia';

  @override
  String get statusEnabled => 'Aktif';

  @override
  String get statusDisabled => 'Nonaktif';

  @override
  String get statusActive => 'Aktif';

  @override
  String get statusInactive => 'Nonaktif';

  @override
  String get settingsLanguageSubtitleSystem =>
      'Otomatis mengikuti bahasa perangkat';

  @override
  String get settingsLanguageSubtitleRtl => 'Tata letak kanan ke kiri';

  @override
  String get settingsLanguageSubtitleLtr => 'Tata letak kiri ke kanan';

  @override
  String get settingsFontPickFromDevice =>
      'Pilih font dari perangkat (TTF / OTF)';

  @override
  String get settingsFontPickHint => 'Gunakan font pilihan di seluruh aplikasi';

  @override
  String get settingsFontCustomSaved => 'Font kustom tersimpan di perangkat';

  @override
  String get settingsFontRemoved => 'Font kustom dihapus';

  @override
  String get settingsFontError =>
      'Gagal memuat font. Pastikan berformat TTF atau OTF.';

  @override
  String get homeNoPhaseTasksTitle => 'Belum ada agenda untuk waktu ini';

  @override
  String get homeNoPhaseTasksSubtitle =>
      'Tambahkan wirid, sunah, atau tugas dengan tenang.';

  @override
  String get homeAddActivityNow => 'Tambah aktivitas';

  @override
  String get homeIndependentTasks => 'Tugas Bebas (Sepanjang Hari)';

  @override
  String get homeAllDone => 'Selesai';

  @override
  String get homeAdd => 'Tambah';

  @override
  String get brainDumpSubtitle => 'Tulis pikiran atau tugas apa saja';

  @override
  String homeRibatAfterPrayer(String prayer) {
    return 'Setelah $prayer';
  }

  @override
  String homeRemainingToPrayer(String remaining, String prayer) {
    return '$remaining menuju $prayer';
  }

  @override
  String homeFromToPrayer(String from, String to) {
    return '$from ke $to: ';
  }

  @override
  String homeRemainingShort(String remaining) {
    return 'Sisa $remaining';
  }

  @override
  String homePrayerWindowTasks(String prayer) {
    return 'Agenda $prayer';
  }

  @override
  String homeAddToPrayer(String prayer) {
    return 'Tambah ke $prayer';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get focusFullScreen => 'Layar penuh';

  @override
  String get focusHistory => 'Riwayat sesi';

  @override
  String get reflectionsNew => 'Catatan baru';

  @override
  String get locationManual => 'Manual';

  @override
  String get locationAutoGps => 'GPS Otomatis';

  @override
  String get accountGoogle => 'Akun Google';

  @override
  String get accountCloudConnected => 'Sinkronisasi cloud aktif';

  @override
  String get accountTapToConnect => 'Ketuk untuk hubungkan Google';

  @override
  String get homeActivityAdded => 'Aktivitas ditambahkan';

  @override
  String homeActivityAddedForDay(String date) {
    return 'Ditambahkan untuk $date';
  }

  @override
  String get homeNoPrayerData => 'Jadwal salat belum tersedia hari ini.';

  @override
  String get commonRefresh => 'Muat ulang';

  @override
  String get projectsBulkAssignTooltip => 'Atur tugas ke proyek';

  @override
  String get projectsTemplatesTooltip => 'Templat siap pakai';

  @override
  String projectsCreatedMessage(String name) {
    return 'Proyek \"$name\" dibuat.';
  }

  @override
  String deleteActivityTitle(String title) {
    return 'Hapus \"$title\"';
  }

  @override
  String get deleteActivitySubtitle => 'Pilih cara menghapus aktivitas ini:';

  @override
  String get deleteSkipTodayTitle => 'Lewati hari ini saja';

  @override
  String get deleteSkipTodaySubtitle => 'Tersembunyi hari ini, muncul besok';

  @override
  String get deleteEndFutureTitle => 'Hentikan mulai hari ini';

  @override
  String get deleteEndFutureSubtitle => 'Riwayat lama tetap aman';

  @override
  String get deleteForeverTitle => 'Hapus permanen';

  @override
  String get deleteForeverSubtitle => 'Hapus aktivitas beserta seluruh riwayat';

  @override
  String get statsGuideTitle => 'Cara Membaca Statistik';

  @override
  String get statsGuideRingTitle => 'Cincin Komitmen Mingguan';

  @override
  String get statsGuideRingDesc =>
      'Mengukur pencapaianmu dibanding seluruh target minggu ini.';

  @override
  String get statsGuideStreakTitle => 'Rangkaian Konsisten';

  @override
  String get statsGuideStreakDesc =>
      'Jumlah hari beruntun kamu menyelesaikan target.';

  @override
  String get statsGuideMapTitle => 'Denyut Mingguan & Peta Salat';

  @override
  String get statsGuideMapDesc =>
      'Menunjukkan hari terbaik dan waktu salat paling produktif.';

  @override
  String get statsGuideSkipTitle => 'Paling Sering Dilewati';

  @override
  String get statsGuideSkipDesc =>
      'Sinyal untuk menyederhanakan atau memindahkan jadwal tugas ini.';

  @override
  String get focusMiniPaused => 'Dijeda · Ketuk untuk membuka';

  @override
  String get focusMiniActive => 'Sesi fokus berjalan';

  @override
  String get focusZenNoSession => 'Tidak ada sesi aktif';

  @override
  String get focusZenBack => 'Kembali';

  @override
  String get focusZenPaused => 'Dijeda';

  @override
  String get focusZenActive => 'Mode Fokus';

  @override
  String focusZenLinked(String title) {
    return 'Terkait: $title';
  }

  @override
  String get focusModeUntilPrayer => 'Hingga Azan';

  @override
  String get focusModeTimer => 'Timer';

  @override
  String get focusModeOpen => 'Bebas';

  @override
  String focusModeUntilDesc(String prayer, String time, String remaining) {
    return 'Fokus hingga $prayer ($time) · sisa $remaining';
  }

  @override
  String get focusModeUntilFallback =>
      'Otomatis menghitung mundur ke waktu salat berikutnya';

  @override
  String get focusModeTimerDesc => 'Pilih durasi cepat atau atur sendiri';

  @override
  String get focusModeOpenDesc => 'Hitung maju bebas tanpa batas waktu';

  @override
  String get focusEndTitle => 'Akhiri Sesi';

  @override
  String get focusEndMessage =>
      'Simpan waktu yang sudah berjalan atau buang sesi ini?';

  @override
  String get focusEndSave => 'Simpan & selesai';

  @override
  String get focusEndSaveSubtitle => 'Catat waktu selesai ke riwayat sesi';

  @override
  String get focusEndDiscard => 'Buang tanpa menyimpan';

  @override
  String get focusEndKeepGoing => 'Lanjutkan fokus';

  @override
  String get focusResume => 'Lanjutkan';

  @override
  String get focusPause => 'Jeda';

  @override
  String get focusFinish => 'Selesai';

  @override
  String get focusHistoryTitle => 'Riwayat Fokus';

  @override
  String focusHistoryToday(String duration) {
    return 'Hari ini: $duration';
  }

  @override
  String get focusHistoryEmptyTitle => 'Belum ada sesi tercatat';

  @override
  String get focusHistoryEmptySubtitle =>
      'Mulai sesi fokus pertamamu agar tampil di sini.';

  @override
  String focusHistoryDeleted(String name) {
    return 'Sesi \"$name\" dihapus.';
  }

  @override
  String focusTileActualPlanned(String actual, String planned) {
    return 'Selesai: $actual · Rencana: $planned';
  }

  @override
  String focusTileDuration(String actual) {
    return 'Durasi: $actual';
  }

  @override
  String get focusTileDeleteTooltip => 'Hapus sesi';

  @override
  String get focusCompleteAutoNote => 'Menyelesaikan sesi fokus dengan tenang';

  @override
  String focusCompleteContextPrefix(String name) {
    return 'Fokus: $name';
  }

  @override
  String get focusCompleteTitleTarget => 'Selamat! Sesi selesai';

  @override
  String get focusCompleteTitleSaved => 'Sesi tersimpan';

  @override
  String focusCompleteSummary(String duration, String name) {
    return 'Kamu fokus selama $duration pada \"$name\"';
  }

  @override
  String focusCompleteLinkedBadge(String title) {
    return '✓ Terkait: $title';
  }

  @override
  String get focusCompleteLinkButton => 'Hubungkan ke tugas hari ini';

  @override
  String focusCompleteMeasurableNote(String unit) {
    return 'Catatan: tugas ini dihitung dalam $unit; sesi dicatat tanpa mengubah angkanya.';
  }

  @override
  String get focusCompleteMoodPrompt =>
      'Bagaimana perasaanmu selama sesi ini? (opsional)';

  @override
  String get focusCompleteNoteHint => 'Tulis renungan atau ide singkat...';

  @override
  String get reflectionEditHistoryTitle => 'Riwayat perubahan';

  @override
  String get reflectionEditHistoryEmpty => 'Belum ada perubahan sebelumnya.';

  @override
  String get reflectionFullViewTitle => 'Renungan lengkap';

  @override
  String get reflectionHistoryButton => 'Riwayat';

  @override
  String get reflectionDeleteTitle => 'Hapus catatan?';

  @override
  String get reflectionDeleteMessage =>
      'Catatan ini akan dihapus. Kamu bisa mengurungkannya sesaat setelah itu.';

  @override
  String get reflectionQuickHint => 'Tulis renungan atau ide sekarang…';

  @override
  String get reflectionCardTodayTitle => 'Renungan hari ini';

  @override
  String get reflectionCardNoNotes => 'Belum ada catatan teks.';

  @override
  String get reflectionCardEdit => 'Ubah renungan';

  @override
  String get reflectionCardEndOfDayTitle => 'Renungan akhir hari';

  @override
  String reflectionCardStreak(int count) {
    return 'Seri: $count';
  }

  @override
  String get reflectionCardMoodPrompt => 'Bagaimana perasaanmu hari ini?';

  @override
  String get reflectionCardNotesPrompt =>
      'Apa pencapaian atau pelajaran hari ini?';

  @override
  String get reflectionCardNotesHint =>
      'Tulis syukur, capaian, atau pelajaran hari ini...';

  @override
  String get reflectionCardSave => 'Simpan renungan';

  @override
  String get reflectionMoodPickerTitle => 'Pilih suasana hati';

  @override
  String get reflectionMoodPickerHint => 'Pilih satu atau lebih';

  @override
  String reflectionMoodPickerCount(int selected, int total) {
    return '$selected dari $total dipilih';
  }

  @override
  String get reflectionMoodPickerClear => 'Hapus';

  @override
  String get reflectionProjectLinkTitle => 'Tautkan ke proyek';

  @override
  String get reflectionProjectUnlink => 'Lepas tautan proyek';

  @override
  String get reflectionProjectLinkedBadge => 'Tertaut saat ini ✓';

  @override
  String get projectCreateAction => 'Buat';

  @override
  String get projectNameHint => 'Nama proyek (mis. Target Al-Qur\'an)…';

  @override
  String get projectDescHint => 'Deskripsi atau tujuan (opsional)';

  @override
  String get projectIconColorLabel => 'Ikon & Warna';
}
