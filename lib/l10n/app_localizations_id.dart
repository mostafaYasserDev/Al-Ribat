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
  String get brainDumpTitle => 'Kosongkan Pikiran';

  @override
  String get brainDumpInbox => 'Kotak Masuk';

  @override
  String get brainDumpQuickCapture => 'Tulis Bebas';

  @override
  String get brainDumpAction => 'Catat';

  @override
  String get projectsTitle => 'Proyek';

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
  String get fontRubik => 'Rubik';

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
  String get settingsHubPersonalizationSub =>
      'Bahasa, font, kutipan, dan visibilitas proyek';

  @override
  String get settingsHubPrayerAlertsSub =>
      'Lokasi, metode perhitungan, dan peringatan';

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
  String homeUntilAdhanLabel(String prayer) {
    return 'menuju $prayer';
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
  String get focusModeOpen => 'Fokus bebas';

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
  String get focusCompleteAddReflection =>
      'Tambah perasaan atau catatan (opsional)';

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

  @override
  String get moodHappy => 'Bahagia';

  @override
  String get moodCalm => 'Tenang';

  @override
  String get moodGrateful => 'Bersyukur';

  @override
  String get moodExcited => 'Bersemangat';

  @override
  String get moodTired => 'Lelah';

  @override
  String get moodStressed => 'Tegang';

  @override
  String get moodSad => 'Sedih';

  @override
  String get moodPeaceful => 'Tenteram';

  @override
  String get moodReverent => 'Khusyuk';

  @override
  String get moodOptimistic => 'Optimis';

  @override
  String get moodDistracted => 'Terpecah';

  @override
  String get moodRegretful => 'Menyesal';

  @override
  String get reflectionPrompt1 =>
      'Nikmat apa yang paling Anda syukuri kepada Allah hari ini?';

  @override
  String get reflectionPrompt2 =>
      'Kapan Anda merasakan ketenangan di antara waktu salat?';

  @override
  String get reflectionPrompt3 =>
      'Pelajaran apa hari ini yang ingin selalu Anda ingat?';

  @override
  String get reflectionPrompt4 =>
      'Doa apa yang sedang memenuhi hati Anda akhir-akhir ini?';

  @override
  String get reflectionPrompt5 =>
      'Bagaimana agar esok hari lebih dekat dengan rida Allah?';

  @override
  String get reflectionEntryOptionsTitle => 'Opsi refleksi';

  @override
  String get reflectionEntryPin => 'Sematkan refleksi';

  @override
  String get reflectionEntryUnpin => 'Lepas sematan';

  @override
  String get reflectionEntryCopy => 'Salin teks';

  @override
  String get reflectionEntryShare => 'Bagikan refleksi';

  @override
  String get reflectionEntryCopied => 'Refleksi disalin.';

  @override
  String get reflectionEntryCopiedForShare =>
      'Refleksi disalin untuk dibagikan.';

  @override
  String get reflectionEntryMoodLogOnly => 'Catatan suasana hati';

  @override
  String get reflectionEditorNewAutosave => 'Refleksi baru · Simpan otomatis';

  @override
  String reflectionEditorPrayerPrefix(Object phase) {
    return 'Waktu $phase';
  }

  @override
  String get reflectionEditorBackTooltip => 'Kembali dan simpan';

  @override
  String get reflectionEditorPinTooltip => 'Sematkan di atas';

  @override
  String get reflectionEditorHistorySubtitle => 'Lihat versi sebelumnya';

  @override
  String get reflectionEditorDeleteTitle => 'Hapus refleksi';

  @override
  String get reflectionEditorDeleteSubtitle => 'Hapus refleksi secara permanen';

  @override
  String get reflectionEditorDeleted => 'Refleksi dihapus.';

  @override
  String get reflectionEditorTitleHint => 'Judul (opsional)';

  @override
  String get reflectionEditorBodyHint =>
      'Tuliskan refleksi Anda dengan tenang…';

  @override
  String reflectionEditorMoodsCount(Object count) {
    return 'Suasana hati ($count)';
  }

  @override
  String get reflectionEditorAddMood => 'Tambah suasana';

  @override
  String get reflectionEditorProjectSelected => 'Proyek ✓';

  @override
  String get reflectionEditorLinkProject => 'Tautkan proyek';

  @override
  String get reflectionEditorSaving => 'Menyimpan…';

  @override
  String get reflectionEditorEditing => 'Mengedit…';

  @override
  String get reflectionEditorSaved => 'Tersimpan';

  @override
  String reflectionEditorWordCount(int count) {
    return '$count kata';
  }

  @override
  String get reflectionStarterPrompt1 =>
      'Nikmat apa yang Anda syukuri hari ini?';

  @override
  String get reflectionStarterPrompt2 =>
      'Pelajaran atau gagasan yang berkesan hari ini';

  @override
  String get reflectionStarterPrompt3 => 'Doa atau niat di hati Anda saat ini';

  @override
  String get reflectionShareTitle => 'Bagikan refleksi';

  @override
  String get reflectionShareSubtitle =>
      'Desain kartu elegan atau salin sebagai teks rapi';

  @override
  String get reflectionShareStyleCream => 'Kertas Hangat';

  @override
  String get reflectionShareStyleEmerald => 'Zamrud Ribat';

  @override
  String get reflectionShareStyleMidnight => 'Malam Tenang';

  @override
  String get reflectionShareStyleMood => 'Warna Perasaan';

  @override
  String get reflectionShareStyleMinimal => 'Minimal Murni';

  @override
  String get reflectionShareRatioAuto => 'Otomatis';

  @override
  String get reflectionShareRatioSquare => 'Persegi 1:1';

  @override
  String get reflectionShareRatioStory => 'Story 9:16';

  @override
  String get reflectionShareShowTitle => 'Judul';

  @override
  String get reflectionShareShowDate => 'Tanggal';

  @override
  String get reflectionShareShowPrayer => 'Salat';

  @override
  String get reflectionShareShowMood => 'Perasaan';

  @override
  String get reflectionShareShowProject => 'Proyek';

  @override
  String get reflectionShareShowBrand => 'Tanda Ribat';

  @override
  String get reflectionShareAsImageBtn => 'Bagikan sebagai gambar PNG';

  @override
  String get reflectionShareAsTextBtn => 'Bagikan teks';

  @override
  String get reflectionShareCopyTextBtn => 'Salin teks';

  @override
  String get reflectionShareImageErr =>
      'Gagal membuat gambar kartu di perangkat ini.';

  @override
  String get reflectionSharePreviewSection => 'Pratinjau langsung';

  @override
  String get reflectionShareTemplateSection => 'Templat & ukuran';

  @override
  String get reflectionSharePrivacySection => 'Tampilkan saat berbagi';

  @override
  String get reflectionHistoryViewModeTitle => 'Tata letak tampilan';

  @override
  String get reflectionHistorySearchHint =>
      'Cari catatan, judul, proyek, atau salat…';

  @override
  String reflectionHistorySearchCount(Object count) {
    return 'Hasil: $count';
  }

  @override
  String get reflectionHistoryFilterAll => 'Semua';

  @override
  String get reflectionHistoryFilterPinned => 'Disematkan';

  @override
  String get reflectionHistorySectionOther => 'Lainnya';

  @override
  String get reflectionHistoryNoResults => 'Tidak ada refleksi yang cocok.';

  @override
  String get reflectionHistoryClearSearch => 'Hapus pencarian';

  @override
  String get reflectionHistoryEmptyTitle =>
      'Ketuk \"Tulis refleksi\" di atas untuk mulai';

  @override
  String get reflectionHistoryEmptySubtitle =>
      'Ruang tenang untuk refleksi harian Anda di antara waktu salat.';

  @override
  String get reflectionViewGrid => 'Kisi';

  @override
  String get reflectionViewGridSub => 'Kartu berdampingan dua kolom';

  @override
  String get reflectionViewList => 'Daftar';

  @override
  String get reflectionViewListSub => 'Kartu lebar penuh yang nyaman dibaca';

  @override
  String get reflectionViewTimeline => 'Linimasa';

  @override
  String get reflectionViewTimelineSub =>
      'Dikelompokkan berdasarkan hari dan salat';

  @override
  String get reflectionViewCompact => 'Ringkas';

  @override
  String get reflectionViewCompactSub => 'Judul cepat dalam daftar terkelompok';

  @override
  String get reflectionDefaultLabel => 'Refleksi';

  @override
  String get dayToday => 'Hari ini';

  @override
  String get dayYesterday => 'Kemarin';

  @override
  String get brainDumpCloseTooltip => 'Tutup';

  @override
  String get brainDumpTabCapture => 'Catat cepat';

  @override
  String get brainDumpTabInbox => 'Kotak masuk';

  @override
  String brainDumpTabInboxCount(Object count) {
    return 'Kotak masuk ($count)';
  }

  @override
  String get brainDumpHint =>
      'Tuangkan semua isi pikiran tanpa perlu rapi…\nContoh: Hubungi Ahmad setelah Asar, beli charger besok, ide video baru';

  @override
  String get brainDumpEmptyWarning => 'Tulis isi pikiran Anda terlebih dahulu.';

  @override
  String get brainDumpSavedInbox => 'Disimpan ke Kotak masuk.';

  @override
  String get brainDumpTriageEmptyWarning =>
      'Tulis setidaknya satu kata untuk dipilah.';

  @override
  String get brainDumpTriageUnclearWarning =>
      'Tulis teks yang lebih jelas untuk dipilah.';

  @override
  String brainDumpAppliedAll(Object count) {
    return 'Berhasil memilah & menambahkan $count item ✨';
  }

  @override
  String brainDumpApprovedSingle(Object title) {
    return '«$title» ditambahkan ✓';
  }

  @override
  String brainDumpApprovedCount(Object count) {
    return '$count item ditambahkan ✓';
  }

  @override
  String get brainDumpTimeNow => 'Baru saja';

  @override
  String brainDumpTimeMinsAgo(Object count) {
    return '$count mnt lalu';
  }

  @override
  String brainDumpTimeHoursAgo(Object count) {
    return '$count jam lalu';
  }

  @override
  String get brainDumpBtnSave => 'Simpan';

  @override
  String get brainDumpBtnAnalyzing => 'Memilah…';

  @override
  String get brainDumpBtnSmartTriageAi => 'Pilah cerdas (AI)';

  @override
  String get brainDumpBtnSmartTriage => 'Pilah cerdas';

  @override
  String brainDumpSuggestionsTitle(Object count) {
    return 'Saran pembagian ($count)';
  }

  @override
  String get brainDumpSourceAi => 'AI cerdas';

  @override
  String get brainDumpSourceFallback => 'Lokal (AI gagal)';

  @override
  String get brainDumpSourceLocal => 'Pilah lokal cepat';

  @override
  String get brainDumpBtnApplying => 'Menambahkan…';

  @override
  String brainDumpBtnApplyAll(Object count) {
    return 'Setujui & tambah semua ($count)';
  }

  @override
  String get brainDumpInboxEmptyTitle => 'Kotak masuk kosong';

  @override
  String get brainDumpInboxEmptySubtitle =>
      'Catatan sementara dari Catat cepat akan muncul di sini untuk dipilah dengan tenang.';

  @override
  String brainDumpInboxTriageAll(Object count) {
    return 'Pilah semua sekaligus ($count)';
  }

  @override
  String get brainDumpInboxDeleted => 'Item dihapus.';

  @override
  String get brainDumpInboxApprove => 'Setujui';

  @override
  String get brainDumpInboxTriage => 'Pilah';

  @override
  String get brainDumpEditSavedTitle => 'Ubah teks tersimpan';

  @override
  String get triageNoPrayer => 'Tanpa salat';

  @override
  String get triageNoPrayerLong => 'Tidak terkait salat';

  @override
  String triageBeforePrayer(Object phase) {
    return 'Sebelum $phase';
  }

  @override
  String triageAfterPrayer(Object phase) {
    return 'Setelah $phase';
  }

  @override
  String get triageScheduleDaily => 'Harian';

  @override
  String get triageScheduleWeekly => 'Mingguan';

  @override
  String triageScheduleWeeklyCount(Object count) {
    return 'Mingguan ($count)';
  }

  @override
  String get triageScheduleWeeklyPick => 'Mingguan (pilih hari)';

  @override
  String get triageScheduleMonthly => 'Bulanan';

  @override
  String get triageScheduleOpen => 'Terbuka';

  @override
  String get triageScheduleOpenLong => 'Terbuka (tanpa jadwal)';

  @override
  String get triageScheduleTomorrow => 'Besok';

  @override
  String get triageScheduleTodayOnce => 'Hari ini (sekali)';

  @override
  String get triageScheduleTomorrowOnce => 'Besok (sekali)';

  @override
  String get triageProjectLabel => 'Proyek';

  @override
  String get triageNoProject => 'Tanpa proyek';

  @override
  String get triageCreateProject => 'Buat proyek baru';

  @override
  String get triageProjectNameHint => 'Nama proyek…';

  @override
  String get triageEditTextTitle => 'Ubah teks';

  @override
  String get triageEditTextHint => 'Tulis teks…';

  @override
  String get weekdaySatShort => 'S';

  @override
  String get weekdaySunShort => 'M';

  @override
  String get weekdayMonShort => 'S';

  @override
  String get weekdayTueShort => 'S';

  @override
  String get weekdayWedShort => 'R';

  @override
  String get weekdayThuShort => 'K';

  @override
  String get weekdayFriShort => 'J';

  @override
  String focusStartRibatTitle(Object context) {
    return 'Ribat: $context';
  }

  @override
  String focusStartUntilPrayerTitle(Object prayer) {
    return 'Fokus hingga $prayer';
  }

  @override
  String get focusStartSessionDefault => 'Sesi fokus';

  @override
  String focusStartPomodoroPrefix(Object context) {
    return 'Pomodoro: $context';
  }

  @override
  String get focusStartPomodoroDefault => 'Fokus Pomodoro';

  @override
  String get focusStartOpenDefault => 'Fokus bebas';

  @override
  String get focusStartButton => 'Mulai fokus sekarang';

  @override
  String get focusTodaySummaryEmpty => 'Belum ada sesi fokus hari ini';

  @override
  String focusTodaySummaryCount(Object count, Object minutes) {
    return 'Hari ini: $count sesi · $minutes mnt fokus';
  }

  @override
  String get focusLinkButtonDefault => 'Tautkan sesi ke tugas atau proyek';

  @override
  String focusLinkTasksTab(Object count) {
    return 'Hari ini ($count)';
  }

  @override
  String focusLinkProjectsTab(Object count) {
    return 'Proyek ($count)';
  }

  @override
  String get focusLinkNoTasks => 'Belum ada tugas untuk hari ini';

  @override
  String get focusLinkNoProjects => 'Belum ada proyek ditambahkan';

  @override
  String focusLinkGoalPrefix(Object target, Object unit) {
    return 'Target: $target $unit';
  }

  @override
  String get focusLinkGoalTimeHint => ' (waktu terlacak otomatis)';

  @override
  String get focusLinkGoalLogHint => ' (dicatat ke riwayat)';

  @override
  String get focusLinkDailyTaskFallback => 'Tugas harian';

  @override
  String focusLinkProjectCountOne(Object count) {
    return '$count tugas tertaut';
  }

  @override
  String focusLinkProjectCountMany(Object count) {
    return '$count tugas tertaut';
  }

  @override
  String get focusLinkedProjectLabel => 'Proyek tertaut';

  @override
  String get focusLinkedTaskLabel => 'Tugas tertaut';

  @override
  String get focusUnlinkTooltip => 'Lepas tautan';

  @override
  String get focusPreset15m => '15m';

  @override
  String get focusPreset25mPomo => '25m Pomodoro';

  @override
  String get focusPreset45m => '45m';

  @override
  String get focusPreset1h => '1j';

  @override
  String get focusPreset1h30m => '1j 30m';

  @override
  String get focusPreset2h => '2j';

  @override
  String get focusCustomDurationTitle => 'Atur durasi sesi';

  @override
  String get focusUnitHours => 'Jam';

  @override
  String get focusUnitMinutes => 'Menit';

  @override
  String get focusUnitSeconds => 'Detik';

  @override
  String get focusApplyDuration => 'Terapkan durasi';

  @override
  String get focusCustomizeDurationBtn => 'Atur jam, menit & detik';

  @override
  String get focusHeaderActiveDefault => 'Sesi fokus sedang berjalan';

  @override
  String focusHeaderUntilPrayer(Object prayer) {
    return 'Fokus hingga salat $prayer';
  }

  @override
  String get focusHeaderUntilAdhan => 'Fokus hingga Azan';

  @override
  String get focusHeaderOpenStopwatch => 'Stopwatch bebas';

  @override
  String get focusHeaderPomodoroSmart =>
      'Pomodoro cerdas (25m fokus + 5m istirahat)';

  @override
  String get focusHeaderCustomTimer => 'Pengatur waktu khusus';

  @override
  String get focusSubOpenActive => 'Waktu bebas — tetap fokus hingga selesai';

  @override
  String get focusSubPausedHint => 'Ketuk lanjutkan untuk meneruskan';

  @override
  String get focusSubActiveNow => 'Sesi sedang aktif';

  @override
  String focusSubAdhanDuration(Object duration, Object time) {
    return 'Azan $time · Durasi: $duration';
  }

  @override
  String get focusSubOpenIdle => 'Menghitung waktu maju tanpa batas';

  @override
  String focusSubSelectedDuration(Object duration) {
    return 'Durasi dipilih: $duration';
  }

  @override
  String focusShortHour(Object n) {
    return '${n}j';
  }

  @override
  String focusShortMinute(Object n) {
    return '${n}m';
  }

  @override
  String focusShortSecond(Object n) {
    return '${n}d';
  }

  @override
  String get statsYourConsistency => 'Konsistensi';

  @override
  String get statsWeeklyConsistencyTitle => 'Konsistensi mingguan';

  @override
  String get statsNoDueThisWeek => 'Belum ada tugas terjadwal minggu ini';

  @override
  String statsDoneOfDue(Object done, Object due) {
    return 'Selesai $done dari $due tugas';
  }

  @override
  String statsStreakDays(Object count) {
    return 'Rangkaian: $count hari';
  }

  @override
  String get statsSmartInsightsTitle => 'Wawasan cerdas';

  @override
  String statsMostProductiveTime(Object phase) {
    return 'Waktu paling produktif & berkah: $phase';
  }

  @override
  String statsMostSkippedHint(Object title) {
    return 'Paling sering dilewati: «$title» — coba perkecil target atau ubah waktunya';
  }

  @override
  String get statsWeeklyPulseTitle => 'Detak minggu ini';

  @override
  String get statsWeeklyActivitiesTitle => 'Aktivitas minggu ini';

  @override
  String statsMonthPrefix(Object count) {
    return 'Bulan ini: $count';
  }

  @override
  String get statsFocusMinutesTitle => 'Menit fokus';

  @override
  String statsSessionsCompleted(Object count) {
    return '$count sesi selesai';
  }

  @override
  String get statsMonthlyReflectionsTitle => 'Refleksi bulan ini';

  @override
  String get statsMonthlyReflectionsSub => 'Catatan & evaluasi';

  @override
  String get statsIndependentTitle => 'Aktivitas bebas';

  @override
  String get statsIndependentSub => 'Di luar waktu salat';

  @override
  String get statsPrayerDistributionTitle => 'Distribusi per waktu salat';

  @override
  String get statsScopeProjects => 'Proyek';

  @override
  String get statsScopeActivities => 'Aktivitas';

  @override
  String get statsNoProjectsTitle => 'Belum ada proyek';

  @override
  String get statsNoProjectsSub =>
      'Buat proyek atau tautkan aktivitas untuk melihat statistiknya.';

  @override
  String statsProjectWeeklySummary(Object done, Object due, Object total) {
    return '$total tugas • Selesai $done dari $due minggu ini';
  }

  @override
  String statsProjectMonthlyTotal(Object count) {
    return 'Total bulan ini: $count selesai';
  }

  @override
  String get statsProjectGroupsDistribution => 'Distribusi per kelompok';

  @override
  String get statsNoActivitiesTitle => 'Belum ada aktivitas';

  @override
  String get statsNoActivitiesSub =>
      'Tambahkan aktivitas atau kebiasaan harian untuk melihat detailnya.';

  @override
  String get statsSearchActivityHint => 'Cari nama aktivitas...';

  @override
  String get statsSearchActivityShortHint => 'Cari aktivitas…';

  @override
  String get statsNoMatchingActivitiesTitle => 'Tidak ada aktivitas yang cocok';

  @override
  String get statsNoMatchingActivitiesSub =>
      'Coba kata lain atau bersihkan pencarian.';

  @override
  String statsActivityWeeklyDone(Object done, Object due) {
    return 'Selesai $done dari $due minggu ini';
  }

  @override
  String statsTotalCompletedAllTime(Object count) {
    return 'Total selesai: $count';
  }

  @override
  String statsTotalSkippedAllTime(Object count) {
    return 'Dilewati: $count';
  }

  @override
  String get statsWeeklyNumericProgress => 'Progres angka minggu ini';

  @override
  String get projectGroupAddTitle => 'Tambah kelompok atau bidang';

  @override
  String get projectGroupNameLabel => 'Nama kelompok *';

  @override
  String get projectGroupNameHint => 'Contoh: Teknis, Pemasaran...';

  @override
  String get projectGroupDescLabel => 'Deskripsi (opsional)';

  @override
  String get projectGroupDescHint => 'Contoh: Semua terkait pengembangan...';

  @override
  String get projectGroupAdding => 'Menambahkan…';

  @override
  String get projectGroupAddBtn => 'Tambah';

  @override
  String get projectRenameEmptyErr => 'Masukkan nama proyek baru.';

  @override
  String get projectRenameDuplicateErr => 'Proyek lain sudah memakai nama ini.';

  @override
  String get projectRenameFailedErr => 'Gagal mengubah nama proyek. Coba lagi.';

  @override
  String get projectRenameTitle => 'Ubah nama proyek';

  @override
  String get projectRenameNewLabel => 'Nama baru';

  @override
  String get projectRenameSaving => 'Menyimpan…';

  @override
  String get projectDeleteWithTasksDone => 'Proyek dan semua tugasnya dihapus.';

  @override
  String get projectDeleteKeepTasksDone =>
      'Proyek dihapus; tugas dijadikan umum.';

  @override
  String projectDeleteTitle(Object name) {
    return 'Hapus \"$name\"';
  }

  @override
  String get projectDeleteChooseMsg => 'Pilih tindakan untuk tugas proyek ini:';

  @override
  String get projectDeleteKeepTasksBtn => 'Hapus proyek & simpan tugas';

  @override
  String get projectDeleteDeleting => 'Menghapus…';

  @override
  String get projectDeleteAllTasksBtn => 'Hapus proyek beserta semua tugasnya';

  @override
  String get activityRepOnce => 'Sekali';

  @override
  String get activityRepOpenLong => 'Terbuka (hingga selesai)';

  @override
  String get activityUndoDone => 'Batalkan selesai';

  @override
  String get activityMarkDone => 'Tandai selesai';

  @override
  String get activityAddProgress => 'Tambah progres';

  @override
  String get activityUnskip => 'Batal lewati';

  @override
  String get activitySkipToday => 'Lewati hari ini';

  @override
  String get activityEdit => 'Ubah aktivitas';

  @override
  String get activityDelete => 'Hapus aktivitas';

  @override
  String activityDoneSnack(Object title) {
    return 'Selesai: \"$title\" ✓';
  }

  @override
  String activityUndoneSnack(Object title) {
    return 'Dibatalkan: \"$title\"';
  }

  @override
  String activityProgressAddedSnack(Object title, Object unit, Object value) {
    return 'Ditambahkan $value $unit ke \"$title\"';
  }

  @override
  String activitySkippedTodaySnack(Object title) {
    return '\"$title\" dilewati hari ini.';
  }

  @override
  String activityStoppedFutureSnack(Object title) {
    return '\"$title\" dihentikan untuk ke depan.';
  }

  @override
  String activityDeletedSnack(Object title) {
    return '\"$title\" dihapus.';
  }

  @override
  String get activityFreeTask => 'Aktivitas bebas';

  @override
  String get activityNewTitle => 'Aktivitas baru';

  @override
  String get activityTemplatesBtn => 'Templat';

  @override
  String activityAddPastNotice(Object date) {
    return 'Aktivitas ini akan dicatat pada $date';
  }

  @override
  String activityAddFutureNotice(Object date) {
    return 'Aktivitas ini akan dimulai pada $date';
  }

  @override
  String get activityTitleHint => 'Nama aktivitas atau tugas…';

  @override
  String get activityNotesHint => 'Catatan tambahan atau niat (opsional)';

  @override
  String get activitySectionPrayerTime => 'Salat & waktu';

  @override
  String get activityAfterPrayer => 'Setelah salat';

  @override
  String get activityBeforePrayer => 'Sebelum salat';

  @override
  String get activityFreeTimeTitle => 'Waktu aktivitas bebas';

  @override
  String get activitySectionRepeat => 'Jadwal pengulangan';

  @override
  String get activitySectionExtra => 'Opsi tambahan';

  @override
  String get activityMeasurableTitle => 'Target angka terukur';

  @override
  String get activityMeasurableSub => 'Contoh: 20 halaman, 15 menit';

  @override
  String get activityCustomReminderTitle => 'Pengingat khusus';

  @override
  String get activityCustomReminderTimeTitle => 'Waktu pengingat khusus';

  @override
  String activityCustomReminderValue(Object time) {
    return 'Pukul $time  (ubah)';
  }

  @override
  String get activityLinkProjectTitle => 'Tautkan ke proyek';

  @override
  String get activityAppearanceTitle => 'Ikon & warna';

  @override
  String get activityOpenRepeatDesc =>
      'Tugas terbuka — tampil setiap hari hingga selesai';

  @override
  String activityOnceRepeatDate(Object date) {
    return 'Tampil pada: $date';
  }

  @override
  String get wordBefore => 'Sebelum';

  @override
  String get wordAfter => 'Setelah';

  @override
  String projectRenamedSnack(Object name) {
    return 'Nama proyek diubah menjadi «$name».';
  }

  @override
  String get projectNotFound => 'Proyek tidak ditemukan atau sudah dihapus.';

  @override
  String get projectAddExistingTasks => 'Tambah tugas yang ada';

  @override
  String get projectDeleteMenuLabel => 'Hapus proyek';

  @override
  String get projectEmptyGroupsTitle => 'Belum ada kelompok di proyek ini';

  @override
  String get projectEmptyGroupsSub =>
      'Tambahkan kelompok pertama untuk menata tugas';

  @override
  String get projectGeneralTasks => 'Tugas umum';

  @override
  String get projectGeneralTasksSub => 'Tugas tanpa kelompok tertentu';

  @override
  String projectTaskAddedTo(Object target) {
    return 'Tugas ditambahkan ke $target.';
  }

  @override
  String projectGroupRenamedSnack(Object name) {
    return 'Nama kelompok diubah menjadi «$name»';
  }

  @override
  String get projectGroupDeletedSnack =>
      'Kelompok dihapus; tugas dipindah ke Umum.';

  @override
  String get projectGroupEditTitle => 'Ubah nama kelompok';

  @override
  String get projectGroupNewNameHint => 'Nama kelompok baru…';

  @override
  String get projectGroupDeleteTooltip => 'Hapus kelompok (simpan tugas)';

  @override
  String get projectAddNewGroupCard => 'Tambah kelompok baru';

  @override
  String get bulkAssignPickProjectErr =>
      'Pilih proyek atau ketik nama baru terlebih dahulu.';

  @override
  String get bulkAssignPickTaskErr =>
      'Pilih minimal satu tugas untuk dipindahkan.';

  @override
  String bulkAssignDoneSnack(Object count, Object project) {
    return '$count tugas dipindahkan ke «$project».';
  }

  @override
  String get bulkAssignTitle => 'Atur tugas ke proyek';

  @override
  String get bulkAssignSubtitle =>
      'Pilih tugas dan pindahkan sekaligus tanpa menghapus riwayat';

  @override
  String get bulkAssignTargetProject => 'Proyek tujuan';

  @override
  String get bulkAssignNewProject => 'Proyek baru';

  @override
  String get bulkAssignNewProjectHint =>
      'Nama proyek baru (cth: Hafalan Qur\'an)';

  @override
  String get bulkAssignGroupLabel => 'Kelompok dalam proyek';

  @override
  String get bulkAssignSearchHint => 'Cari tugas atau proyek...';

  @override
  String get bulkAssignClearUnassigned => 'Hapus belum tertata';

  @override
  String bulkAssignUnassignedCount(Object count) {
    return 'Belum tertata ($count)';
  }

  @override
  String get bulkAssignClearAll => 'Hapus semua';

  @override
  String get bulkAssignSelectAll => 'Pilih semua';

  @override
  String bulkAssignSelectedCount(Object count) {
    return '$count dipilih';
  }

  @override
  String get bulkAssignEmpty => 'Tidak ada tugas untuk dipindahkan saat ini';

  @override
  String get bulkAssignMoving => 'Memindahkan...';

  @override
  String get bulkAssignChooseTasks => 'Pilih tugas untuk dipindah';

  @override
  String bulkAssignMoveCount(Object count) {
    return 'Pindahkan ($count) ke proyek';
  }

  @override
  String get tplFilterLinkedPrayer => 'Terkait salat';

  @override
  String get tplFilterMeasurable => 'Target angka';

  @override
  String get tplFilterPeriodic => 'Mingguan & Bulanan';

  @override
  String get tplTitle => 'Templat aktivitas';

  @override
  String get tplSubtitle =>
      'Pilih templat siap pakai untuk memulai dengan mudah';

  @override
  String get tplSearchHint =>
      'Cari wirid, sunnah, kerja fokus, sedekah, tidur...';

  @override
  String get tplNoResults => 'Tidak ada templat yang cocok';

  @override
  String get tplFreeTaskBadge => 'Tugas bebas';

  @override
  String get tplCatWorship => 'Ibadah & Zikir';

  @override
  String get tplCatSelfDev => 'Pengembangan diri';

  @override
  String get tplCatDigitalCalm => 'Tenang digital & tidur';

  @override
  String get tplCatHealth => 'Kesehatan & olahraga';

  @override
  String get tplCatFinance => 'Keuangan & sedekah';

  @override
  String get tplCatDiet => 'Pola makan & diet';

  @override
  String get tplCatRelations => 'Hubungan';

  @override
  String get tplCatBodyCare => 'Perawatan tubuh';

  @override
  String get tplCatQuitHabits => 'Hentikan kebiasaan buruk';

  @override
  String get tplCatHome => 'Rumah';

  @override
  String get tplCatLifestyle => 'Gaya hidup';

  @override
  String get prayerMethodMwl => 'Liga Dunia Islam (MWL)';

  @override
  String get prayerMethodEgyptian => 'Otoritas Umum Mesir';

  @override
  String get prayerMethodEgyptianShort => 'Mesir';

  @override
  String get prayerMethodKarachi => 'Univ. Ilmu Islam Karachi';

  @override
  String get prayerMethodKarachiShort => 'Karachi';

  @override
  String get prayerMethodUmmAlQura => 'Ummul Qura';

  @override
  String get prayerMethodDubai => 'Dubai';

  @override
  String get locGpsDisabled => 'GPS mati. Aktifkan atau pilih mode manual.';

  @override
  String get locDesktopApprox =>
      'Lokasi otomatis perkiraan untuk desktop diaktifkan.';

  @override
  String get locUnavailableUseManual =>
      'Layanan lokasi tidak tersedia di sini; gunakan mode manual.';

  @override
  String get locPermissionDeniedForever =>
      'Izin lokasi ditolak permanen. Buka pengaturan aplikasi untuk mengaktifkan.';

  @override
  String get locPermissionDenied => 'Izin lokasi belum diberikan.';

  @override
  String locUpdatedCoords(Object lat, Object lon) {
    return 'Lokasi diperbarui ($lat, $lon); metode & mazhab tetap dipertahankan.';
  }

  @override
  String get locUpdatedSchedule => 'Jadwal salat diperbarui.';

  @override
  String get locSearchNotFound =>
      'Lokasi tidak ditemukan. Coba kota, kecamatan, atau negara.';

  @override
  String get locSearchFailed => 'Gagal mencari lokasi. Coba lagi.';

  @override
  String locSetSnack(Object label, Object method) {
    return 'Lokasi diatur: $label • $method';
  }

  @override
  String get locSourceHeader => 'Sumber lokasi geografis';

  @override
  String get locModeAuto => 'Otomatis (GPS)';

  @override
  String get locModeManual => 'Manual';

  @override
  String get locAsrMadhabHeader => 'Mazhab waktu salat Asar';

  @override
  String get locMadhabShafi => 'Syafi\'i / Standar';

  @override
  String get locMadhabHanafi => 'Hanafi';

  @override
  String get locMadhabFooter =>
      'Hanya memengaruhi waktu masuk salat Asar (sedikit lebih akhir pada Hanafi).';

  @override
  String get locMethodHeader => 'Metode perhitungan';

  @override
  String get locMethodFooter =>
      'Metode berbeda pada sudut fajar dan isya di tiap wilayah.';

  @override
  String locCurrentCoords(Object lat, Object lon) {
    return 'Koordinat saat ini: $lat, $lon';
  }

  @override
  String get locAutoHint =>
      'Jadwal salat diperbarui otomatis saat lokasi atau jaringan tersedia.';

  @override
  String get locRefreshBtn => 'Perbarui';

  @override
  String get locNoCityWarning =>
      'Kota belum dipilih — menggunakan bawaan sementara. Cari kota Anda atau pilih kota populer.';

  @override
  String get locSearchHint => 'Cari kota atau daerah (cth: Jakarta, Indonesia)';

  @override
  String get locSearching => 'Mencari…';

  @override
  String get locSearchBtn => 'Cari';

  @override
  String get locPopularCitiesBtn => 'Kota populer';

  @override
  String get locPickResultLabel => 'Pilih hasil yang sesuai:';

  @override
  String get notifPlatformUnsupported =>
      'Notifikasi lokal hanya didukung di Android, iOS, dan macOS.';

  @override
  String get notifPermissionNeeded =>
      'Izinkan notifikasi di pengaturan sistem untuk mengaktifkan pengingat.';

  @override
  String get notifSectionTitle => 'Notifikasi';

  @override
  String get notifEnableTitle => 'Aktifkan notifikasi';

  @override
  String get notifEnableSubSupported =>
      'Pengingat azan dan aktivitas terkait salat';

  @override
  String get notifEnableSubUnsupported => 'Tersedia di Android, iOS, dan macOS';

  @override
  String get notifPhasePromptsTitle => 'Pengingat setelah salat';

  @override
  String get notifPhasePromptsSub =>
      'Pengingat lembut untuk memilih aktivitas seusai salat';

  @override
  String get notifExactAlarmTitle => 'Izin alarm tepat waktu';

  @override
  String get notifExactAlarmSub => 'Memastikan azan berbunyi akurat di Android';

  @override
  String get notifGranted => 'Diizinkan';

  @override
  String get notifNeedsEnable => 'Perlu aktifkan';

  @override
  String get notifBatteryTitle => 'Pengecualian optimasi baterai';

  @override
  String get notifBatterySub =>
      'Mencegah sistem mematikan notifikasi di latar belakang';

  @override
  String get notifEnabled => 'Aktif';

  @override
  String get notifDisabled => 'Nonaktif';

  @override
  String get notifPrepHeader => 'Persiapan sebelum salat';

  @override
  String get notifQuietModeTitle => 'Mode tenang sebelum salat';

  @override
  String get notifQuietModeSub =>
      'Kirim pengingat persiapan batin sebelum waktu salat masuk';

  @override
  String get notifLeadLabel => 'Ingatkan sebelum salat';

  @override
  String notifMinutesValue(Object n) {
    return '$n menit';
  }

  @override
  String notifMinShort(Object n) {
    return '${n}m';
  }

  @override
  String get notifWindowHeader => 'Jendela salat';

  @override
  String get notifSlotDurationTitle => 'Durasi bawaan salat';

  @override
  String get notifSlotDurationFooter =>
      'Digunakan untuk menghitung pengingat «setelah salat» (bawaan 20 menit).';

  @override
  String get notifReliabilityHeader => 'Keandalan latar belakang';

  @override
  String get notifBatteryExemptTitle => 'Kecualikan dari penghemat baterai';

  @override
  String get notifBatteryExemptSub =>
      'Penting pada Xiaomi, Huawei & Oppo agar pengingat tepat waktu';

  @override
  String get notifBatteryMobileOnly =>
      'Pengaturan baterai hanya tersedia di ponsel (Android / iOS).';

  @override
  String get notifOpenSettingsFailed =>
      'Gagal membuka pengaturan. Buka secara manual di pengaturan perangkat.';

  @override
  String get notifOpenSettingsUnavailable =>
      'Pengaturan aplikasi tidak dapat dibuka di perangkat ini.';

  @override
  String get lockTimeoutImmediate => 'Segera';

  @override
  String lockTimeoutSec(Object n) {
    return '${n}d';
  }

  @override
  String lockTimeoutMin(Object n) {
    return '${n}m';
  }

  @override
  String lockTooManyAttempts(Object sec) {
    return 'Terlalu banyak percobaan salah. Tunggu $sec detik.';
  }

  @override
  String get lockWrongCurrentPin => 'PIN saat ini salah.';

  @override
  String get lockEmptyNewPin => 'Masukkan PIN baru atau ketuk hapus kunci.';

  @override
  String get lockPinMustBe4Digits => 'PIN harus terdiri dari 4 angka.';

  @override
  String get lockPinMismatch => 'PIN tidak cocok.';

  @override
  String get lockPinSaved => 'PIN berhasil disimpan.';

  @override
  String get lockPinRemoved => 'Kunci aplikasi dinonaktifkan.';

  @override
  String get lockCurrentPinLabel => 'PIN saat ini';

  @override
  String get lockNewPinLabel => 'PIN baru';

  @override
  String get lockNewPasscodeLabel => 'Kode sandi baru';

  @override
  String get lockConfirmPinLabel => 'Konfirmasi PIN';

  @override
  String get lockBiometricTitle => 'Buka dengan sidik jari / wajah';

  @override
  String get lockBiometricSub => 'Verifikasi cepat saat membuka aplikasi';

  @override
  String get lockAutoTimeoutLabel => 'Batas waktu kunci otomatis';

  @override
  String get lockUpdatePinBtn => 'Perbarui PIN';

  @override
  String get lockEnablePinBtn => 'Aktifkan kunci';

  @override
  String get lockRemovePinBtn => 'Hapus kunci permanen';

  @override
  String get lockManageTitle => 'Kelola kunci aplikasi';

  @override
  String get lockSetTitle => 'Atur kode sandi';

  @override
  String get lockHeaderSub => 'PIN 4 angka untuk menjaga privasi Anda';

  @override
  String get lockShowDigits => 'Tampilkan angka';

  @override
  String get lockHideDigits => 'Sembunyikan angka';

  @override
  String get quotesDuplicateSnack => 'Kalimat ini sudah ada di daftar Anda.';

  @override
  String get quotesAddedSnack => 'Kalimat ditambahkan ke daftar Anda.';

  @override
  String get quotesPinnedSnack => 'Kalimat pilihan disematkan.';

  @override
  String get quotesTitle => 'Kutipan motivasi';

  @override
  String get quotesDisplayHeader => 'Tampilan & pergantian';

  @override
  String get quotesShowBannerTitle => 'Tampilkan kutipan di Beranda';

  @override
  String get quotesShowBannerSub =>
      'Kartu tenang di atas Beranda sebagai pengingat tujuan';

  @override
  String get quotesModeRotating => 'Ganti otomatis';

  @override
  String get quotesModePinned => 'Sematkan satu';

  @override
  String get quotesAddOwnHeader => 'Tambahkan kutipan Anda';

  @override
  String get quotesInputHint => 'Tulis kutipan atau ubah saran…';

  @override
  String get quotesCustomListHeader => 'Daftar khusus Anda';

  @override
  String get quotesPinTooltip => 'Sematkan kutipan ini';

  @override
  String get quotesSuggestionsHeader =>
      'Saran siap pakai (ketuk untuk ubah/sematkan)';

  @override
  String get quotesCopyEditTooltip => 'Salin untuk diubah';

  @override
  String get quotesPinShortTooltip => 'Sematkan';

  @override
  String get aboutAppName => 'Al-Ribat';

  @override
  String get aboutTagline =>
      'Pendamping Anda menata hidup di sekitar waktu salat';

  @override
  String aboutVersion(Object version) {
    return 'Versi $version';
  }

  @override
  String get aboutConceptHeader => 'Gagasan aplikasi';

  @override
  String get aboutConceptBody =>
      'Al-Ribat membantu Muslim menata waktu dan tugas harian berdasarkan waktu salat, sehingga menghadirkan keberkahan dan ketenangan dalam produktivitas.';

  @override
  String get aboutFeaturesList =>
      '• Kelola aktivitas terkait waktu salat\n• Jadwal salat akurat & pengingat khusus\n• Sesi fokus & wawasan cerdas\n• Pelacak suasana hati & refleksi harian';

  @override
  String get aboutSupportHeader => 'Dukungan & kebijakan';

  @override
  String get aboutFeedbackTitle => 'Kritik & saran';

  @override
  String get aboutFeedbackSub => 'Membuka halaman masukan dan saran';

  @override
  String get aboutFeedbackOpenErr =>
      'Gagal membuka formulir masukan di perangkat ini.';

  @override
  String get aboutLinkOpenErr => 'Gagal membuka tautan. Coba lagi nanti.';

  @override
  String get aboutPrivacyTitle => 'Kebijakan privasi';

  @override
  String get aboutTermsTitle => 'Ketentuan penggunaan';

  @override
  String get aboutLastUpdated => 'Terakhir diperbarui: Desember 2026';

  @override
  String get aboutFeatPrayer =>
      'Atur aktivitas dan kebiasaan di sekitar lima waktu salat';

  @override
  String get aboutFeatProjects =>
      'Proyek dan berbagi templat (.ribat, QR, dan Komunitas)';

  @override
  String get aboutFeatFocus => 'Sesi fokus, statistik, dan laporan pintar';

  @override
  String get aboutFeatAi =>
      'Asisten RibatAI (lokal offline atau cloud dengan kunci API Anda)';

  @override
  String get aboutFeatReflections =>
      'Refleksi harian dan pelacakan suasana hati';

  @override
  String get aboutFeatCustomize =>
      '6 bahasa dan font Arab kustom (termasuk Thmanyah)';

  @override
  String get aboutPrivacyHeading => 'Kebijakan Privasi Al-Ribat';

  @override
  String get aboutPrivacyBody =>
      '1. Perlindungan Data Lokal (Offline-First)\nKami percaya data pribadi Anda sepenuhnya milik Anda. Semua data yang Anda masukkan (aktivitas, proyek, suasana hati, refleksi, dan preferensi gaya AI) disimpan secara lokal di perangkat Anda secara default.\n\n2. Sinkronisasi Cloud Opsional (Google Drive)\nAnda dapat memilih masuk dengan Google untuk menyimpan cadangan pribadi di folder tersembunyi Google Drive (appDataFolder). Fitur ini sepenuhnya opsional dan pengembang tidak dapat mengaksesnya.\n\n3. Berbagi Proyek & Pusat Komunitas (.ribat & Cloud Firestore)\nEkspor dan impor file .ribat bekerja sepenuhnya offline dengan validasi keamanan ketat (batas 512 KB dan penyaringan karakter berbahaya). Saat Anda secara eksplisit memilih menerbitkan proyek melalui kode pendek (RBT-XXXXXX) atau ke Pusat Templat Komunitas, hanya cetak biru proyek (judul, ikon, grup, nama dan jadwal tugas) yang diunggah—tanpa riwayat penyelesaian, refleksi, lokasi salat, atau pengingat. Autentikasi anonim Firebase hanya digunakan untuk melindungi penerbitan dan pelaporan.\n\n4. Asisten Pintar (RibatAI)\nRibatAI berjalan secara lokal di perangkat tanpa internet (model GGUF), atau secara opsional melalui Groq Cloud menggunakan kunci API Anda sendiri yang disimpan terenkripsi secara lokal.\n\n5. Izin yang Diperlukan\n• Lokasi: hanya untuk menghitung waktu salat secara akurat.\n• Notifikasi & Alarm: untuk mengingatkan waktu salat dan aktivitas.\n• Layanan Latar Depan (specialUse): menjaga akurasi penghitung sesi fokus.\n\n6. Tanpa Iklan & Pelacakan\nAplikasi bebas iklan dan alat pelacakan (tanpa firebase-analytics dan tanpa AD_ID).\n\n7. Pembaruan Kebijakan\nKebijakan ini dapat diperbarui seiring waktu. Versi resmi tersedia di al-ribat.pages.dev/privacy.';

  @override
  String get aboutTermsBody =>
      '1. Penerimaan Ketentuan\nDengan menggunakan aplikasi \"Al-Ribat\", Anda setuju untuk mematuhi ketentuan ini.\n\n2. Penggunaan Pribadi yang Wajar\nAplikasi dirancang untuk penggunaan pribadi non-komersial. Mohon tidak melakukan rekayasa balik atau mengganggu layanan aplikasi.\n\n3. Akurasi Waktu Salat & Penafian\nMeskipun kami berupaya menyediakan waktu salat yang akurat, aplikasi disediakan \"sebagaimana adanya\". Pengembang tidak bertanggung jawab secara hukum atas perbedaan kecil perhitungan astronomis.\n\n4. Proyek Bersama & Templat Komunitas\nSaat menerbitkan proyek atau templat, Anda menyatakan konten tidak melanggar hukum atau menyesatkan. Tersedia fitur pelaporan dan pengembang berhak menghapus konten yang melanggar.\n\n5. Asisten Pintar (RibatAI)\nRibatAI hanyalah alat bantu produktivitas dan sarannya bukan fatwa agama, nasihat medis, atau nasihat hukum.\n\n6. Hak Kekayaan Intelektual\nSeluruh hak nama, desain, dan identitas dimiliki oleh pengembang Al-Ribat.\n\n7. Kontak & Dukungan\nUntuk pertanyaan, keluhan, atau saran, kunjungi: mostafayasser.online/feedback.';

  @override
  String get syncRestoreModeSub => 'Pilih cara menangani data Anda saat ini:';

  @override
  String get syncMergeTitle => 'Gabungkan dengan data saat ini';

  @override
  String get syncMergeSub => 'Menyimpan data lama dan menambahkan isi berkas';

  @override
  String get syncReplaceTitle => 'Ganti data saat ini';

  @override
  String get syncReplaceSub =>
      'Menghapus data saat ini dan memulihkan berkas saja';

  @override
  String get syncSignInOk => 'Berhasil masuk.';

  @override
  String get syncCloudRestoreTitle => 'Pulihkan dari Google Drive';

  @override
  String get syncCloudMergedOk => 'Cadangan cloud berhasil digabungkan.';

  @override
  String get syncCloudRestoredOk => 'Berhasil dipulihkan dari cloud.';

  @override
  String syncGcalOk(Object count) {
    return '$count acara disinkronkan ke Google Calendar.';
  }

  @override
  String get syncGcalErr => 'Gagal sinkronisasi dengan Google Calendar.';

  @override
  String get syncIcsOk => 'Berkas kalender (.ics) siap.';

  @override
  String get syncIcsErr => 'Gagal mengekspor berkas kalender.';

  @override
  String get syncImportTitle => 'Impor cadangan';

  @override
  String get syncImportMergedOk => 'Data impor berhasil digabungkan.';

  @override
  String get syncImportReplacedOk => 'Data berhasil diganti dengan cadangan.';

  @override
  String get syncImportErr => 'Gagal mengimpor cadangan.';

  @override
  String get syncShareMobileOk => 'Berkas siap dibagikan.';

  @override
  String get syncShareDesktopOk => 'Salinan berkas disimpan.';

  @override
  String get syncShareErr => 'Gagal membagikan berkas.';

  @override
  String get syncLocationMenuTitle => 'Lokasi berkas otomatis';

  @override
  String get syncLocationChangeTitle => 'Ubah lokasi berkas';

  @override
  String get syncLocationChangeSub =>
      'Pilih folder atau lokasi baru untuk berkas';

  @override
  String get syncLocationOpenTitle => 'Buka folder saat ini';

  @override
  String get syncLocationOpenSub => 'Tampilkan berkas di pengelola berkas';

  @override
  String get syncLocationResetTitle => 'Kembali ke jalur bawaan';

  @override
  String get syncLocationResetSub => 'Gunakan folder bawaan aplikasi';

  @override
  String get syncFolderOpenedOk => 'Folder dibuka.';

  @override
  String get syncPathResetOk => 'Jalur bawaan dipulihkan.';

  @override
  String get syncPickFileTitle => 'Pilih lokasi simpan otomatis';

  @override
  String get syncPickFolderTitle => 'Pilih folder simpan otomatis';

  @override
  String get syncPathChangedOk => 'Lokasi berkas diperbarui dan disimpan.';

  @override
  String get syncPathChangeErr =>
      'Gagal mengubah lokasi berkas di perangkat ini.';

  @override
  String get syncResetMenuTitle => 'Atur ulang & hapus';

  @override
  String get syncResetMenuSub => 'Pilih cakupan pengaturan ulang:';

  @override
  String get syncResetSettingsOnlyTitle => 'Atur ulang pengaturan saja';

  @override
  String get syncResetSettingsOnlySub =>
      'Tema, salat & notifikasi tanpa menghapus data';

  @override
  String get syncResetDataOnlyTitle => 'Hapus semua data saja';

  @override
  String get syncResetDataOnlySub =>
      'Aktivitas, proyek, refleksi, fokus & chat AI';

  @override
  String get syncResetFactoryTitle => 'Hapus data & atur ulang semua';

  @override
  String get syncResetFactorySub => 'Reset pabrik penuh (termasuk kunci PIN)';

  @override
  String get syncResetSettingsDone => 'Pengaturan dikembalikan ke bawaan.';

  @override
  String get syncResetFactoryConfirmTitle => 'Reset pabrik penuh?';

  @override
  String get syncResetDataConfirmTitle => 'Hapus semua data?';

  @override
  String get syncResetFactoryConfirmMsg =>
      'Semua aktivitas, proyek, refleksi, sesi fokus, chat AI, kunci API, PIN, dan pengaturan akan dihapus permanen.';

  @override
  String get syncResetDataConfirmMsg =>
      'Semua data aktivitas, proyek, refleksi, fokus, dan chat AI akan dihapus sambil mempertahankan pengaturan dan PIN Anda.';

  @override
  String get syncResetFactoryConfirmBtn => 'Konfirmasi reset pabrik';

  @override
  String get syncResetDataConfirmBtn => 'Konfirmasi hapus data';

  @override
  String get syncResetFactoryDone => 'Aplikasi berhasil direset ke awal.';

  @override
  String get syncResetDataDone =>
      'Semua data dihapus; pengaturan dipertahankan.';

  @override
  String get syncCloudHeader => 'Sinkronisasi cloud (Google)';

  @override
  String get syncGoogleAccountFallback => 'Akun Google';

  @override
  String get syncNotConnected => 'Belum terhubung ke cloud';

  @override
  String get syncAvailable => 'Sinkronisasi tersedia';

  @override
  String get syncSignInPrompt =>
      'Masuk untuk menyimpan cadangan cloud yang aman';

  @override
  String get syncUnavailableDevice =>
      'Sinkronisasi cloud tidak tersedia di perangkat ini. Data tersimpan lokal.';

  @override
  String get syncSignInBtn => 'Masuk dengan Google';

  @override
  String get syncUploadedOk => 'Cadangan diunggah ke Google Drive.';

  @override
  String get syncUploadDriveBtn => 'Unggah ke Drive';

  @override
  String get syncRestoreBtn => 'Pulihkan';

  @override
  String get syncSignedOutOk => 'Berhasil keluar.';

  @override
  String get syncSignOutBtn => 'Keluar';

  @override
  String get syncCalendarHeader => 'Integrasi kalender';

  @override
  String get syncGcalTileTitle => 'Sinkronkan jadwal ke Google Calendar';

  @override
  String get syncGcalTileSubSignedIn =>
      'Membuat kalender terpisah «Al-Ribat — Waktu Salat»';

  @override
  String get syncGcalTileSubSignedOut =>
      'Perlu masuk dengan akun Google terlebih dahulu';

  @override
  String get syncGcalSignInFirst =>
      'Silakan masuk dengan Google terlebih dahulu untuk menyinkronkan kalender.';

  @override
  String get syncIcsTileTitle => 'Ekspor jadwal hari ini (.ics)';

  @override
  String get syncIcsTileSub =>
      'Cocok dengan Apple, Outlook & Google Calendar tanpa masuk';

  @override
  String get syncLocalHeader => 'Cadangan lokal (JSON)';

  @override
  String get syncExportTitle => 'Ekspor cadangan';

  @override
  String get syncExportSub =>
      'Simpan aktivitas, refleksi, sesi & pengaturan ke berkas';

  @override
  String get syncExportOk => 'Cadangan disimpan.';

  @override
  String get syncExportErr => 'Gagal menyiapkan cadangan.';

  @override
  String get syncImportSub => 'Gabungkan atau ganti data dari berkas JSON';

  @override
  String get syncAutoHeader => 'Simpan otomatis lokal instan';

  @override
  String get syncAutoFooter =>
      'Memperbarui berkas secara langsung setiap ada perubahan agar data aman secara lokal.';

  @override
  String get syncManageHeader => 'Kelola pengaturan';

  @override
  String get syncResetTileTitle => 'Atur ulang ke bawaan';

  @override
  String get syncResetTileSub =>
      'Pulihkan pengaturan tanpa menghapus aktivitas atau refleksi';

  @override
  String get syncNeverSaved => 'Belum tersimpan';

  @override
  String get syncAutoSwitchTitle => 'Aktifkan simpan otomatis instan';

  @override
  String get syncAutoSwitchSub =>
      'Perbarui berkas lokal segera setelah ada perubahan';

  @override
  String syncLastUpdated(Object time) {
    return 'Pembaruan terakhir: $time';
  }

  @override
  String get syncStatusActive => 'Aktif';

  @override
  String get syncStatusStopped => 'Berhenti';

  @override
  String syncSaveErrorPrefix(Object err) {
    return 'Gagal menyimpan ke jalur terpilih: $err';
  }

  @override
  String get syncSaveNowBtn => 'Simpan sekarang';

  @override
  String get syncSavedNowOk => 'Berkas lokal diperbarui sekarang.';

  @override
  String get syncShareBtn => 'Bagikan';

  @override
  String get syncFileLocationBtn => 'Lokasi berkas';

  @override
  String get aiStarterPrompt1 =>
      'Evaluasi pembagian tugasku di antara waktu salat hari ini';

  @override
  String get aiStarterPrompt2 =>
      'Apakah ada jadwal bentrok atau padat antara Magrib dan Isya?';

  @override
  String get aiStarterPrompt3 =>
      'Sarankan rencana sederhana untuk meningkatkan konsistensiku pekan ini';

  @override
  String aiModelCloudPrefix(String name) {
    return 'Cloud · $name';
  }

  @override
  String aiModelLocalPrefix(String name) {
    return 'Lokal · $name';
  }

  @override
  String get aiModelLocalUnset => 'Lokal · Belum dipilih';

  @override
  String get aiManageModelsAndSettings => 'Kelola model & pengaturan';

  @override
  String get aiMenuNewChat => 'Obrolan baru';

  @override
  String aiMenuPreviousChatsCount(int count) {
    return 'Obrolan sebelumnya ($count)';
  }

  @override
  String get aiMenuSettingsAndPermissions => 'Pengaturan & izin';

  @override
  String get aiMenuPreviewReflectionSummary => 'Pratinjau ringkasan refleksi';

  @override
  String get aiMenuDeleteCurrentChat => 'Hapus obrolan ini';

  @override
  String get aiPreviousChatsTitle => 'Obrolan sebelumnya';

  @override
  String aiMessagesCount(int count) {
    return '$count pesan';
  }

  @override
  String get aiOptionsTooltip => 'Opsi';

  @override
  String get aiLoadHistoryError => 'Tidak dapat memuat obrolan sebelumnya.';

  @override
  String get aiEmptyStateGreeting =>
      'Bagaimana saya bisa membantu menata waktumu hari ini?';

  @override
  String get aiInputHint => 'Tulis pesan untuk asisten…';

  @override
  String get aiSettingsTitle => 'Asisten AI';

  @override
  String get aiProviderSectionTitle => 'Penyedia AI';

  @override
  String get aiProviderCloudLabel => 'Cloud (Groq)';

  @override
  String get aiProviderLocalLabel => 'Lokal (Di perangkat)';

  @override
  String get aiPermissionsSectionTitle => 'Izin Akses Data';

  @override
  String get aiPermissionsCloudTab => 'Izin Cloud';

  @override
  String get aiPermissionsLocalTab => 'Izin Lokal';

  @override
  String get aiPermProactiveAlertsTitle => 'Pengingat proaktif cerdas';

  @override
  String get aiPermProactiveAlertsSubtitle =>
      'Analisis lokal untuk mengingatkan jadwal padat atau konsistensi yang menurun';

  @override
  String get aiPermActivitiesTitle => 'Tugas & aktivitas';

  @override
  String get aiPermActivitiesSubtitle =>
      'Lihat tugas dan status penyelesaian harianmu';

  @override
  String get aiPermPrayerTitle => 'Waktu salat';

  @override
  String get aiPermPrayerSubtitle =>
      'Atur tugas di sekitar waktu salat dan deteksi jeda yang sempit';

  @override
  String get aiPermProjectsTitle => 'Proyek';

  @override
  String get aiPermProjectsSubtitle =>
      'Bagikan nama proyek dan progres penyelesaiannya';

  @override
  String get aiPermFocusTitle => 'Sesi fokus';

  @override
  String get aiPermFocusSubtitle => 'Bagikan durasi sesi fokus mingguan';

  @override
  String get aiPermReflectionsFullTitle => 'Refleksi lengkap (teks asli)';

  @override
  String get aiPermReflectionsFullSubtitle =>
      'Sensitif — membagikan teks catatanmu secara langsung';

  @override
  String get aiPermReflectionSummaryTitle => 'Ringkasan refleksi lokal';

  @override
  String get aiPermReflectionSummarySubtitle =>
      'Dirangkum di perangkat tanpa teks asli; kamu tinjau sebelum dibagikan';

  @override
  String get aiPermissionsFooter =>
      'Kategori data yang dimatikan di atas tidak pernah dikirim ke asisten.';

  @override
  String get aiGroqSectionTitle => 'Pengaturan Kunci Groq Gratis';

  @override
  String get aiGroqApiKeyLabel => 'Kunci API Groq';

  @override
  String get aiGetFreeKey => 'Dapatkan kunci gratis';

  @override
  String get aiKeySaved => 'Tersimpan';

  @override
  String get aiSaveKey => 'Simpan kunci';

  @override
  String get aiGroqStepsGuide =>
      '1. Buka console.groq.com dan masuk dengan email.\n2. Pilih API Keys lalu Create API Key (gratis tanpa kartu).\n3. Salin kunci berawalan gsk_ dan tempel di sini.';

  @override
  String get aiGroqModelLabel => 'Model Groq yang digunakan';

  @override
  String get aiGroqModelBest => 'Qwen 3.8 27B (Terbaik)';

  @override
  String get aiGroqModelFast => 'GPT-OSS 20B (Lebih cepat)';

  @override
  String get aiLocalModelsSectionTitle => 'Model Lokal di Perangkat';

  @override
  String aiLocalModelSpecsLine(
      int sizeMb, String ramGb, String quality, String speed) {
    return 'Ukuran: $sizeMb MB · RAM: $ramGb GB · Arab: $quality · $speed';
  }

  @override
  String get aiLocalModelActive => 'Aktif ✓';

  @override
  String aiLocalModelDownloadingPct(int pct) {
    return 'Mengunduh ($pct%)…';
  }

  @override
  String get aiLocalModelActivate => 'Aktifkan model ini';

  @override
  String aiLocalModelDownloadSize(int sizeMb) {
    return 'Unduh · $sizeMb MB';
  }

  @override
  String get aiCloudBullet1 =>
      '• Gratis dengan kunci pribadimu tanpa kartu kredit';

  @override
  String get aiCloudBullet2 =>
      '• Datamu tidak digunakan untuk melatih model cloud';

  @override
  String get aiCloudBullet3 =>
      '• Sangat cepat dengan kualitas bahasa yang tinggi';

  @override
  String get aiCloudBullet4 => '• Memerlukan koneksi internet';

  @override
  String get aiLocalBullet1 =>
      '• Privasi penuh: tidak ada data yang keluar dari perangkat';

  @override
  String get aiLocalBullet2 => '• Berfungsi offline setelah model diunduh';

  @override
  String get aiLocalBullet3 =>
      '• Memakai lebih banyak penyimpanan dan RAM saat berjalan';

  @override
  String get aiLocalBullet4 =>
      '• Model dijalankan sepenuhnya di dalam aplikasi';

  @override
  String get aiWelcomeTitle => 'Selamat datang di RibatAI';

  @override
  String get aiWelcomeBody =>
      'Asisten pribadimu untuk menata tugas di sekitar waktu salat, mendeteksi jadwal bentrok, dan mengusulkan proyek baru — dengan kendali privasi penuh.';

  @override
  String get aiStartSetupCta => 'Mulai pengaturan (4 langkah cepat)';

  @override
  String get aiChooseProviderTitle => 'Pilih cara menjalankan asisten';

  @override
  String get aiProviderCloudRecommended => 'Cloud (Groq) — direkomendasikan';

  @override
  String get aiProviderLocalOffline => 'Lokal di perangkat (offline)';

  @override
  String get aiSetupCloudBullet1 => 'Gratis dengan kunci pribadi (tanpa kartu)';

  @override
  String get aiSetupCloudBullet2 => 'Groq tidak melatih model dengan datamu';

  @override
  String get aiSetupCloudBullet3 =>
      'Sangat cepat di perangkat mana pun yang terhubung';

  @override
  String get aiSetupLocalBullet1 =>
      'Privasi 100% — tidak ada yang keluar dari ponselmu';

  @override
  String get aiSetupLocalBullet2 => 'Berfungsi offline setelah mengunduh model';

  @override
  String get aiSetupLocalBullet3 =>
      'Memerlukan ruang simpan dan RAM yang cukup';

  @override
  String get aiLocalModelsIntro =>
      'Model lokal yang tersedia (cek penyimpanan & RAM sebelum mengunduh):';

  @override
  String aiSetupLocalSpecLine(int sizeMb, String ramGb, String quality) {
    return 'Ukuran: $sizeMb MB · RAM: $ramGb GB · Arab: $quality';
  }

  @override
  String get aiDownloadBtn => 'Unduh';

  @override
  String get aiUseGroqForNow => 'Gunakan Groq dulu';

  @override
  String get aiEnterGroqKeyTitle => 'Masukkan kunci Groq gratismu';

  @override
  String get aiEnterGroqKeySteps =>
      '1. Buka console.groq.com dan masuk dengan email.\n2. Buat API Key gratis lalu tempel di sini.';

  @override
  String get aiOpenGroqConsole => 'Buka console.groq.com';

  @override
  String get aiSetLocalPermissionsTitle => 'Atur izin model lokal';

  @override
  String get aiSetCloudPermissionsTitle => 'Atur izin model cloud';

  @override
  String get aiPermReflectionSummaryShort =>
      'Ringkasan refleksi lokal (ditinjau olehmu)';

  @override
  String get aiAllPermissionsAndSettings => 'Semua izin & pengaturan';

  @override
  String get aiSaveKeyAndStart => 'Simpan kunci & mulai';

  @override
  String get aiStepNext => 'Lanjut';

  @override
  String get aiStepBack => 'Kembali';

  @override
  String get aiReflectionReviewTitle =>
      'Tinjau ringkasan refleksi sebelum dibagikan';

  @override
  String get aiReflectionReviewBody =>
      'Refleksimu dirangkum di perangkat tanpa teks asli. Inilah teks yang akan diterima asisten:';

  @override
  String get aiDoNotShare => 'Jangan bagikan';

  @override
  String get aiApproveAndShare => 'Setuju & bagikan';

  @override
  String get aiTyping => 'Mengetik…';

  @override
  String get aiReplyCopied => 'Balasan disalin';

  @override
  String get aiCopyBtn => 'Salin';

  @override
  String aiToolAddActivity(String title) {
    return 'Tambah aktivitas: $title';
  }

  @override
  String aiToolInProject(String name) {
    return 'Dalam proyek: $name';
  }

  @override
  String get aiToolSuggestedByAi => 'Disarankan asisten';

  @override
  String aiToolEditActivity(String title) {
    return 'Ubah aktivitas: $title';
  }

  @override
  String aiToolNewName(String name) {
    return 'Nama baru: $name';
  }

  @override
  String get aiToolUpdateSchedule => 'Perbarui waktu atau pengulangan';

  @override
  String aiToolDeleteActivity(String title) {
    return 'Hapus aktivitas: $title';
  }

  @override
  String get aiToolDeleteRequiresConfirm =>
      'Perlu konfirmasimu sebelum dihapus permanen';

  @override
  String aiToolCreateProject(String name) {
    return 'Buat proyek: $name';
  }

  @override
  String get aiToolNewProject => 'Proyek baru';

  @override
  String aiToolIncludesTasks(int count) {
    return 'Berisi $count tugas';
  }

  @override
  String get aiToolIgnore => 'Abaikan';

  @override
  String get aiToolConfirmAndAdd => 'Konfirmasi & tambah';

  @override
  String get aiToolExecuted => 'Berhasil diterapkan';

  @override
  String get aiToolDismissed => 'Saran diabaikan';

  @override
  String aiDlResourceWarning(int sizeMb, String ramGb) {
    return '⚠️ Peringatan sumber daya sebelum mengunduh:\n• Ruang simpan dibutuhkan: $sizeMb MB\n• RAM yang disarankan: $ramGb GB\n• Disarankan menggunakan Wi-Fi';
  }

  @override
  String aiDlProgressMb(String received, String total) {
    return '$received / $total MB';
  }

  @override
  String aiDlSpeedMb(String speed) {
    return '$speed MB/d';
  }

  @override
  String get aiDlResumeLater => 'Lanjutkan nanti';

  @override
  String get aiDlContinueBg => 'Lanjut di latar belakang';

  @override
  String get aiDlStartBtn => 'Mulai unduh';

  @override
  String get aiDlCompletedReady => 'Unduhan selesai & siap dipakai';

  @override
  String aiDlPausedAtPct(int pct) {
    return 'Dijeda di $pct% · Ketuk untuk lanjut';
  }

  @override
  String aiDlSpeedWithPct(int pct, String speed) {
    return '$pct% · $speed MB/d';
  }

  @override
  String get aiDlResumeBtn => 'Lanjut';

  @override
  String get aiDlPauseBtn => 'Jeda';

  @override
  String get aiProactiveDismissToday => 'Sembunyikan hari ini';

  @override
  String get aiProactiveDiscussCta => 'Bahas bersama asisten';

  @override
  String get actDetailsRepeat => 'Pengulangan';

  @override
  String get actDetailsLinkedPrayer => 'Terhubung salat';

  @override
  String get actDetailsProject => 'Proyek';

  @override
  String get actDetailsEdit => 'Ubah';

  @override
  String get actDetailsUndoDone => 'Batalkan selesai';

  @override
  String get actDetailsMarkDone => 'Tandai selesai hari ini';

  @override
  String get actDetailsUndoSkip => 'Batalkan lewati';

  @override
  String get actDetailsSkipToday => 'Lewati hari ini';

  @override
  String actDetailsDailyGoal(int target, String unit) {
    return 'Target harian: $target $unit';
  }

  @override
  String actDetailsAchieved(int current, String unit) {
    return 'Tercapai: $current $unit';
  }

  @override
  String get actDetailsLogProgress => 'Catat progres';

  @override
  String get actRepeatOnce => 'Sekali';

  @override
  String get actRepeatDaily => 'Harian';

  @override
  String get actRepeatWeekly => 'Mingguan';

  @override
  String get actRepeatMonthly => 'Bulanan';

  @override
  String get actRepeatOpenUntilDone => 'Terbuka (hingga selesai)';

  @override
  String actProgressTitle(String title) {
    return 'Tambah progres: $title';
  }

  @override
  String actProgressCurrent(int current, int target, String unit) {
    return 'Tercatat: $current dari $target $unit';
  }

  @override
  String actProgressAmountLabel(String unit) {
    return 'Jumlah yang ditambahkan ($unit)';
  }

  @override
  String get actProgressHintExample => 'mis. 10';

  @override
  String get actProgressSubmit => 'Simpan progres';

  @override
  String get addActCreateNewProject => 'Buat proyek baru';

  @override
  String get addActGeneralGroup => 'Umum (tanpa bagian)';

  @override
  String get addActAddGroupHint => 'Tambah bagian baru…';

  @override
  String get addActGroupLabel => 'Bagian';

  @override
  String get addActGeneralShort => 'Umum';

  @override
  String get addActFreeLabel => 'Bebas';

  @override
  String get addActRepeatOnceShort => 'Sekali';

  @override
  String get addActSetExactTime => 'Atur jam tertentu';

  @override
  String addActTimeAtChange(String time) {
    return 'Pukul $time  (ubah)';
  }

  @override
  String get addActUnitPage => 'halaman';

  @override
  String get addActUnitMinute => 'menit';

  @override
  String get addActUnitTime => 'kali';

  @override
  String get addActCustomUnitTitle => 'Satuan khusus';

  @override
  String get addActCustomUnitHint => 'mis. rakaat, ayat, gelas, jam…';

  @override
  String get addActCustomShort => 'Khusus';

  @override
  String get addActGoalLabel => 'Target:';

  @override
  String get actFreeTasksTitle => 'Tugas bebas (tanpa salat)';

  @override
  String actFreeTasksCount(int count) {
    return '$count aktivitas';
  }

  @override
  String get actFreeTasksEmpty => 'Belum ada tugas bebas';

  @override
  String get projTaskActionsTitle => 'Opsi tugas';

  @override
  String get projTaskScheduleToday => 'Jadwalkan hari ini';

  @override
  String get projTaskDetails => 'Detail tugas';

  @override
  String get projTaskEdit => 'Ubah tugas';

  @override
  String get projTaskDelete => 'Hapus tugas';

  @override
  String get projTaskMoveGroup => 'Pindah ke bagian lain';

  @override
  String get projTaskDone => 'Selesai';

  @override
  String get projTaskDeletedSnack => 'Tugas dihapus';

  @override
  String get projTaskScheduledSnack => 'Tugas dijadwalkan hari ini';

  @override
  String get projTaskEmptyGroup => 'Kosong';

  @override
  String get projTaskAddTooltip => 'Tambah tugas';

  @override
  String get projTaskAddFirst => 'Tambahkan tugas pertama di bagian ini';

  @override
  String get projTaskAddNewTitle => 'Tambah tugas baru';

  @override
  String projGroupsCount(int count) {
    return '$count bagian';
  }

  @override
  String get projOverviewTitle => 'Ringkasan Proyek';

  @override
  String projCountPill(int count) {
    return '$count proyek';
  }

  @override
  String projDonePill(int count) {
    return '$count selesai';
  }

  @override
  String projRemainingPill(int count) {
    return '$count tersisa';
  }

  @override
  String get projAddFromTemplates => 'Tambah dari templat';

  @override
  String projHeaderStats(int groups, int done, int total) {
    return '$groups bagian • $done dari $total tugas selesai';
  }

  @override
  String get locManualTitle => 'Atur lokasi manual';

  @override
  String get locNoResults =>
      'Tidak ada hasil. Coba ketik nama kota atau negara.';

  @override
  String get locPopularCities => 'Kota populer:';

  @override
  String get locOrSearchHint => 'Atau cari kota atau daerah:';

  @override
  String get locSearchExample => 'mis. Jakarta, Indonesia atau Paris';

  @override
  String prayerRemainingUntilAdhan(String remaining) {
    return '$remaining menuju azan';
  }

  @override
  String prayerTimeNowEndsAt(String endTime) {
    return 'Waktu salat tiba — berakhir $endTime';
  }

  @override
  String get prayerTimePassed => 'Waktu salat ini telah berlalu';

  @override
  String get welcomeTitle => 'Selamat datang di Al-Ribat';

  @override
  String get welcomeLocBody =>
      'Untuk menghitung waktu salat akurat di kotamu, pilih cara menentukan lokasi:';

  @override
  String get welcomeLocAuto => 'Deteksi otomatis';

  @override
  String get welcomeLocManual => 'Pilih kota manual';

  @override
  String get welcomeGpsDisabled =>
      'Lokasi (GPS) nonaktif. Aktifkan atau pilih kota secara manual.';

  @override
  String get welcomeGpsUnavailable =>
      'Layanan lokasi tidak tersedia di sini. Pilih kota manual.';

  @override
  String get welcomeGpsPermission =>
      'Izin lokasi diperlukan untuk deteksi otomatis.';

  @override
  String welcomeLocSetSnack(String place) {
    return 'Lokasi diatur: $place';
  }

  @override
  String get appLockReason => 'Verifikasi untuk membuka Al-Ribat';

  @override
  String get appLockWrongPin => 'Kode sandi salah';

  @override
  String appLockTooMany(int seconds) {
    return 'Terlalu banyak percobaan. Tunggu ${seconds}d';
  }

  @override
  String get appLockAppName => 'Al-Ribat';

  @override
  String get appLockEnterPin => 'Masukkan kode sandi untuk lanjut';

  @override
  String get iconCatWorship => 'Ibadah';

  @override
  String get iconCatWork => 'Ilmu & Kerja';

  @override
  String get iconCatHealth => 'Kesehatan';

  @override
  String get iconCatLife => 'Hidup & Kebiasaan';

  @override
  String iconSearchCurrent(String name) {
    return 'Cari (saat ini: $name)…';
  }

  @override
  String get iconSearchHint => 'Cari ikon berdasarkan nama…';

  @override
  String get iconNoMatch => 'Tidak ada ikon yang cocok';

  @override
  String get timeAmFull => 'AM';

  @override
  String get timePmFull => 'PM';

  @override
  String get timePickerTitle => 'Atur waktu';

  @override
  String get timeAmBtn => 'Pagi (AM)';

  @override
  String get timePmBtn => 'Sore (PM)';

  @override
  String get timeConfirmBtn => 'Konfirmasi waktu';

  @override
  String get dayTomorrow => 'Besok';

  @override
  String get actionRetry => 'Coba lagi';

  @override
  String get failGoogleSha1 =>
      'Gagal masuk dengan Google (periksa sidik jari SHA-1 dan pengaturan Google Play/Firebase).';

  @override
  String get failNoInternet =>
      'Tidak ada koneksi internet. Periksa jaringan lalu coba lagi.';

  @override
  String get failInvalidData =>
      'Data tidak valid. Periksa file lalu coba lagi.';

  @override
  String get failStorage => 'Gagal menyimpan data. Silakan coba lagi.';

  @override
  String get failLocation =>
      'Gagal mendeteksi lokasi. Kamu bisa memasukkan kota secara manual di Pengaturan.';

  @override
  String get failPermission =>
      'Izin ditolak. Aktifkan di pengaturan aplikasi lalu coba lagi.';

  @override
  String get failNotification =>
      'Gagal mengatur notifikasi. Pastikan notifikasi aplikasi aktif.';

  @override
  String get failSync =>
      'Sinkronisasi gagal. Datamu aman di perangkat — coba lagi nanti.';

  @override
  String get failUnknown => 'Terjadi kesalahan tak terduga. Silakan coba lagi.';

  @override
  String projTaskDoneSnack(String title) {
    return 'Selesai \"$title\" ✓';
  }

  @override
  String projTaskUndoDoneSnack(String title) {
    return 'Membatalkan \"$title\"';
  }

  @override
  String projTaskDeletedTitleSnack(String title) {
    return 'Menghapus \"$title\".';
  }

  @override
  String projTaskSkippedTitleSnack(String title) {
    return 'Melewati \"$title\" hari ini.';
  }

  @override
  String projTaskEndedTitleSnack(String title) {
    return 'Menghentikan \"$title\" ke depannya.';
  }

  @override
  String projTaskAddedProgressSnack(String value, String unit, String title) {
    return 'Menambahkan $value $unit ke \"$title\"';
  }

  @override
  String get syncFirebaseNotConfigured =>
      'Firebase belum dikonfigurasi di perangkat ini.';

  @override
  String get syncSignInRequired =>
      'Masuk terlebih dahulu untuk menyinkronkan data.';

  @override
  String get syncNoCloudBackup => 'Tidak ada cadangan cloud untuk akun ini.';

  @override
  String get googleSignInCancelled => 'Masuk Google dibatalkan.';

  @override
  String get googleAccountMismatch =>
      'Akun Google yang dipilih berbeda dengan akun yang masuk. Pilih akun yang sama.';

  @override
  String get googleScopeDenied =>
      'Izin Google yang diperlukan tidak diberikan.';

  @override
  String driveAccessFailed(int code) {
    return 'Gagal mengakses Google Drive ($code).';
  }

  @override
  String driveUpdateFailed(int code) {
    return 'Gagal memperbarui cadangan di Google Drive ($code).';
  }

  @override
  String driveUploadFailed(int code) {
    return 'Gagal mengunggah cadangan ke Google Drive ($code).';
  }

  @override
  String driveDownloadFailed(int code) {
    return 'Gagal mengunduh cadangan dari Google Drive ($code).';
  }

  @override
  String get gcalTitle => 'Al-Ribat — Waktu Salat';

  @override
  String get gcalDesc => 'Waktu salat dan aktivitas terjadwal dari Al-Ribat';

  @override
  String gcalCreateFailed(int code) {
    return 'Gagal membuat kalender Al-Ribat di Google ($code).';
  }

  @override
  String get gcalMissingId => 'Google tidak mengembalikan ID kalender baru.';

  @override
  String get gcalSyncFailed =>
      'Gagal menyinkronkan jadwal hari ini ke Google Kalender. Cek koneksi & izin.';

  @override
  String icsPrayerSummary(String prayer) {
    return 'Salat $prayer';
  }

  @override
  String icsPrayerDesc(String prayer) {
    return 'Waktu salat $prayer — Al-Ribat';
  }

  @override
  String get icsActivityDesc => 'Aktivitas terjadwal — Al-Ribat';

  @override
  String get icsShareSubject => 'Jadwal Al-Ribat (.ics)';

  @override
  String get icsSaveTitle => 'Ekspor jadwal hari ini (.ics)';

  @override
  String get backupSaveDialog => 'Simpan cadangan';

  @override
  String get backupPickDialog => 'Pilih file cadangan';

  @override
  String get backupEmptyFile => 'File kosong atau tidak terbaca.';

  @override
  String get backupInvalidSchema => 'Struktur file cadangan tidak valid.';

  @override
  String get backupUnsupportedVersion => 'Versi cadangan tidak didukung.';

  @override
  String get autoBackupSaveDialog => 'Simpan salinan cadangan otomatis';

  @override
  String get autoBackupMissing => 'Belum ada file cadangan otomatis.';

  @override
  String get autoBackupEmpty => 'File cadangan otomatis kosong.';

  @override
  String get statsFeedbackGreat =>
      'Pekan yang seimbang antara aktivitas dan fokus — pertahankan.';

  @override
  String get statsFeedbackGood =>
      'Ritme yang baik. Coba tambah satu sesi fokus singkat.';

  @override
  String get statsFeedbackStart =>
      'Mulai dengan langkah kecil setelah setiap salat; konsistensi membuat perubahan.';

  @override
  String get statsGeneralNoGroup => 'Tugas umum (tanpa bagian)';

  @override
  String get fgPause => 'Jeda';

  @override
  String get fgResume => 'Lanjut';

  @override
  String get fgChannelName => 'Sesi Fokus — Al-Ribat';

  @override
  String get fgChannelDesc =>
      'Menampilkan sisa waktu dengan tombol jeda, lanjut, batal, dan simpan.';

  @override
  String get fgDefaultTitle => 'Sesi fokus';

  @override
  String get fgPausedText =>
      'Dijeda · Ketuk Lanjut untuk meneruskan atau Simpan (setelah 10m)';

  @override
  String get fgActiveText => 'Sesi fokus aktif · Jeda atau simpan kapan saja';

  @override
  String notifAiDlTitle(String model, int pct) {
    return 'Mengunduh $model ($pct%)';
  }

  @override
  String notifAiDlBody(String rec, String tot, String speed) {
    return '$rec / $tot MB · $speed MB/d';
  }

  @override
  String get notifAiDlChannel => 'Unduhan Model RibatAI';

  @override
  String get notifAiDlChannelDesc => 'Pantau progres unduhan model AI lokal.';

  @override
  String notifAiDlPausedTitle(String model, int pct) {
    return 'Unduhan $model dijeda ($pct%)';
  }

  @override
  String notifAiDlPausedBody(String rec) {
    return '$rec MB tersimpan · Buka aplikasi untuk melanjutkan';
  }

  @override
  String notifAiDlDoneTitle(String model) {
    return 'Unduhan $model selesai';
  }

  @override
  String get notifAiDlDoneBody => 'Model siap digunakan secara offline.';

  @override
  String get notifAiAlertsChannel => 'Peringatan Cerdas RibatAI';

  @override
  String get notifActsChannel => 'Pengingat Aktivitas & Kebiasaan';

  @override
  String get notifActsChannelDesc =>
      'Notifikasi untuk jadwal tugas dan kebiasaanmu.';

  @override
  String get notifPrePrayerChannel => 'Pengingat Jelang Salat';

  @override
  String get notifPrePrayerChannelDesc =>
      'Pengingat tenang menjelang waktu salat.';

  @override
  String get notifPostPrayerChannel => 'Waktu Salat & Fase Hari';

  @override
  String get notifPostPrayerChannelDesc =>
      'Pesan singkat setelah salat untuk menata fase berikutnya.';

  @override
  String notifPrePrayerTitle(String prayer) {
    return 'Waktu $prayer semakin dekat';
  }

  @override
  String get notifPrePrayerQuietBody =>
      'Mode tenang aktif. Selesaikan tugas dan bersiaplah salat.';

  @override
  String get notifPrePrayerReadyBody =>
      'Bersiaplah dengan tenang untuk salat berikutnya';

  @override
  String notifPostPrayerTitle(String prayer) {
    return 'Fase $prayer telah dimulai';
  }

  @override
  String get notifPostPrayerBody =>
      'Tugas atau aktivitas apa yang ingin kamu kerjakan sekarang?';

  @override
  String notifActivityDueTitle(String title) {
    return 'Waktunya: $title';
  }

  @override
  String get notifFocusEndedTitle => 'Sesi fokus selesai';

  @override
  String get notifFocusEndedChannel => 'Akhir Sesi Fokus';

  @override
  String get hijriMonth1 => 'Muharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabiul Awal';

  @override
  String get hijriMonth4 => 'Rabiul Akhir';

  @override
  String get hijriMonth5 => 'Jumadil Awal';

  @override
  String get hijriMonth6 => 'Jumadil Akhir';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Syakban';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Syawal';

  @override
  String get hijriMonth11 => 'Zulkaidah';

  @override
  String get hijriMonth12 => 'Zulhijah';

  @override
  String get hijriYearSuffix => 'H';

  @override
  String get quoteActive01 =>
      'Langkah kecil hari ini membangun kebiasaan esok.';

  @override
  String get quoteActive02 =>
      'Konsistensi lebih berharga dari tergesa; lanjutkan dengan tenang.';

  @override
  String get quoteActive03 =>
      'Niat yang tulus membuat amal terasa lebih ringan.';

  @override
  String get quoteActive04 =>
      'Jangan tunda hal yang menguatkan jiwamu meski semenit.';

  @override
  String get quoteActive05 =>
      'Siapa bersungguh-sungguh akan berhasil; yang menanam akan menuai.';

  @override
  String get quoteActive06 =>
      'Semoga Allah memberkahi waktumu; mulai sekarang.';

  @override
  String get quoteActive07 =>
      'Kebiasaan baik adalah sedekah harian untuk dirimu.';

  @override
  String get quoteActive08 =>
      'Tak akan kecewa orang yang berserah pada Allah lalu berusaha.';

  @override
  String get quoteActive09 =>
      'Sedikit namun istiqamah lebih baik dari banyak namun terputus.';

  @override
  String get quoteActive10 => 'Konsistensi melahirkan keajaiban.';

  @override
  String get quoteActive11 => 'Bersegeralah selagi waktu masih ada.';

  @override
  String get quoteIdle01 =>
      'Waktumu berharga, investasikan pada aktivitas yang bermanfaat.';

  @override
  String get quoteIdle02 =>
      'Waktu luang adalah peluang menanam kebiasaan baru.';

  @override
  String get quoteIdle03 =>
      'Jangan biarkan hari berlalu tanpa amal, tambah aktivitas sekarang!';

  @override
  String get quoteIdle04 =>
      'Bagaimana jika menambah satu kebiasaan kecil hari ini?';

  @override
  String get quoteIdle05 =>
      'Manfaatkan ketenangan ini untuk menetapkan satu target ringan.';

  @override
  String get quoteIdle06 =>
      'Hari ini lembaran putih; kamu yang menentukan isinya.';

  @override
  String get quoteIdle07 =>
      'Istirahat itu perlu, namun jadikan langkah setelahnya bermakna.';

  @override
  String get aiQualityAcceptable => 'Cukup';

  @override
  String get aiQualityGood => 'Baik';

  @override
  String get aiQualityExcellent => 'Sangat baik';

  @override
  String get aiModelBadgeLight => 'Ringan';

  @override
  String get aiModelDescLight =>
      'Tingkat minimum untuk kualitas bahasa Arab yang padu dan kecepatan baik di ponsel menengah.';

  @override
  String get aiModelBadgeBalanced => 'Seimbang';

  @override
  String get aiModelDescBalanced =>
      'Stabil dan kuat dalam bahasa Arab baku, dialek, dan mengikuti instruksi tanpa berpikir panjang.';

  @override
  String get aiModelBadgeSmart => 'Cerdas';

  @override
  String get aiModelDescSmart =>
      'Satu-satunya model lokal terpilih untuk kualitas bahasa Arab unggul, pemahaman mendalam, dan aksi aplikasi; butuh perangkat kuat dengan RAM 8 GB atau lebih.';

  @override
  String get aiLocalLowRamTip =>
      'Model lokal yang andal memerlukan perangkat yang kuat. Jika perangkat Anda terbatas, gunakan penyedia cloud gratis dan cepat (Groq) untuk sementara sembari kami menyiapkan model ringan dan kuat.';

  @override
  String get aiModelSpeedFast => 'Cepat';

  @override
  String get aiModelSpeedMedium => 'Sedang';

  @override
  String aiAlertBusyTitle(String label) {
    return 'Jadwal padat $label';
  }

  @override
  String aiAlertBusyBody(int count, int minutes) {
    return 'Ada $count tugas dalam ~$minutes menit. Mau ditata ulang?';
  }

  @override
  String aiAlertBusyPrompt(
      int count, String label, int minutes, String titles) {
    return 'Saya punya $count tugas $label ($minutes menit): $titles. Sarankan pembagian yang lebih lega.';
  }

  @override
  String aiAlertFullDayTitle(int count) {
    return 'Hari padat ($count tugas)';
  }

  @override
  String get aiAlertFullDayBody =>
      'Belum ada tugas selesai menjelang sore. Mau susun prioritas utama?';

  @override
  String aiAlertFullDayPrompt(int count) {
    return 'Ada $count tugas tersisa hari ini. Bantu urutkan prioritas realistis sebelum tidur.';
  }

  @override
  String get aiErrMissingGroqKey => 'Masukkan kunci API Groq terlebih dahulu.';

  @override
  String get aiErrInvalidGroqKey =>
      'Kunci Groq tidak valid atau kedaluwarsa. Periksa di Pengaturan.';

  @override
  String get aiErrGroqRateLimit =>
      'Batas permintaan Groq tercapai. Tunggu sebentar lalu coba lagi.';

  @override
  String get aiErrGroqModelUnavailable =>
      'Model Groq tidak tersedia (404). Coba model lain di Pengaturan.';

  @override
  String aiErrGroqStatus(int code) {
    return 'Gagal terhubung ke Groq (kode $code).';
  }

  @override
  String get aiErrNoInternetRetry =>
      'Tidak ada koneksi internet. Cek jaringan lalu coba lagi.';

  @override
  String get aiErrGroqTimeout => 'Waktu koneksi Groq habis. Silakan coba lagi.';

  @override
  String get aiErrLocalModelMissing =>
      'File model lokal tidak ditemukan. Unduh ulang di Pengaturan.';

  @override
  String get aiErrLocalModelRun =>
      'Gagal menjalankan model lokal. Coba model lebih ringan atau Cloud.';

  @override
  String get aiErrLocalModelUnexpected =>
      'Terjadi kesalahan saat menjalankan model lokal.';

  @override
  String aiErrDlStatus(int code) {
    return 'Gagal mengunduh model (kode $code).';
  }

  @override
  String get aiErrDlInterrupted =>
      'Unduhan terhenti. Kamu dapat melanjutkan nanti.';

  @override
  String get aiErrDlCorrupt =>
      'File unduhan rusak atau tidak lengkap (format GGUF tidak valid).';

  @override
  String get aiErrDlNoInternet =>
      'Tidak ada koneksi internet untuk menyelesaikan unduhan.';

  @override
  String get unitHourShort => 'j';

  @override
  String get unitMinShort => 'm';

  @override
  String get unitSecShort => 'd';

  @override
  String get focusModeRibat => 'Hingga azan';

  @override
  String get focusModePomodoro => 'Pomodoro cerdas';

  @override
  String get focusModeCustom => 'Timer khusus';

  @override
  String get focusBreakOverTitle => 'Istirahat selesai ☕';

  @override
  String get focusBreakOverBody => 'Siap untuk sesi fokus berikutnya?';

  @override
  String get focusShortBreakTitle => 'Istirahat singkat ☕';

  @override
  String get focusShortBreakBody => 'Sesi fokus selesai! Istirahat 5 menit.';

  @override
  String get projTplCatAll => 'Semua';

  @override
  String get projTplCatFaith => 'Iman & Ilmu';

  @override
  String get projTplCatTech => 'Teknologi & Kerja';

  @override
  String get projTplCatLife => 'Hidup & Sehat';

  @override
  String get projTplSheetTitle => 'Templat Proyek Pilihan';

  @override
  String get projTplSheetSubtitle =>
      'Pilih templat, tinjau tahapnya, atau sesuaikan';

  @override
  String get projTplSearchHint => 'Cari: Quran, aplikasi, bahasa, keuangan...';

  @override
  String get projTplEmpty => 'Tidak ada templat proyek yang cocok';

  @override
  String projTplGroupsBadge(int count) {
    return '$count bagian';
  }

  @override
  String projTplTasksBadge(int count) {
    return '$count tugas';
  }

  @override
  String get projTplNameLabel => 'Nama proyek';

  @override
  String get projTplNameHint => 'Tulis nama proyek...';

  @override
  String get projTplIncludeGroups => 'Sertakan bagian & tugas bawaan';

  @override
  String get projTplPickBelow => 'Pilih tugas yang sesuai di bawah';

  @override
  String get projTplEmptyNotice =>
      'Proyek dibuat kosong hanya dengan nama & ikon';

  @override
  String get projTplDeselectAll => 'Hapus semua';

  @override
  String get projTplSelectAll => 'Pilih semua';

  @override
  String projTplCreateSelected(int count) {
    return 'Buat dengan pilihan ($count)';
  }

  @override
  String get projTplCreateEmpty => 'Buat proyek kosong';

  @override
  String get pt1Title => 'Khatam & Tadabur Al-Qur\'an';

  @override
  String get pt1Desc => 'Tahapan menghafal, murojaah, dan tadabur Al-Qur\'an';

  @override
  String get pt1G1 => 'Hafalan & Murojaah';

  @override
  String get pt1G1T1 => 'Hafal 5 juz pertama dengan mutqin';

  @override
  String get pt1G1T2 => 'Murojaah hafalan setiap hari';

  @override
  String get pt1G1T3 => 'Setoran seperempat hizb setiap hari';

  @override
  String get pt1G2 => 'Tafsir & Tadabur';

  @override
  String get pt1G2T1 => 'Baca tafsir surah yang ditentukan';

  @override
  String get pt1G2T2 => 'Catat faedah dan tadabur mingguan';

  @override
  String get pt1G3 => 'Tilawah Harian';

  @override
  String get pt1G3T1 => 'Tilawah 1 juz setiap hari dengan tartil';

  @override
  String get pt1G3T2 => 'Simak qari tepercaya untuk perbaiki bacaan';

  @override
  String get pt2Title => 'Bangun & Rilis Aplikasi';

  @override
  String get pt2Desc => 'Tahapan membangun aplikasi dari rencana hingga rilis';

  @override
  String get pt2G1 => 'Perencanaan & Struktur';

  @override
  String get pt2G1T1 => 'Tentukan kebutuhan dan skema data';

  @override
  String get pt2G1T2 => 'Bagi tugas ke beberapa rilis bertahap';

  @override
  String get pt2G2 => 'Desain & UX';

  @override
  String get pt2G2T1 => 'Rancang identitas visual & ikon aplikasi';

  @override
  String get pt2G2T2 => 'Gambar alur layar utama';

  @override
  String get pt2G3 => 'Pengembangan & Pengujian';

  @override
  String get pt2G3T1 => 'Bangun tampilan layar';

  @override
  String get pt2G3T2 => 'Hubungkan logika & basis data';

  @override
  String get pt2G3T3 => 'Tulis pengujian & perbaiki bug';

  @override
  String get pt2G4 => 'Rilis & Pemasaran';

  @override
  String get pt2G4T1 => 'Siapkan tangkapan layar & deskripsi toko';

  @override
  String get pt2G4T2 => 'Rilis versi pertama & kumpulkan masukan';

  @override
  String get pt3Title => 'Proyek Membaca & Wawasan';

  @override
  String get pt3Desc =>
      'Rencana praktis membaca, merangkum, dan mengamalkan buku';

  @override
  String get pt3G1 => 'Daftar Buku';

  @override
  String get pt3G1T1 => 'Pilih 3 buku sirah, pemikiran & manajemen';

  @override
  String get pt3G1T2 => 'Target baca 15 halaman per hari';

  @override
  String get pt3G2 => 'Baca & Rangkum';

  @override
  String get pt3G2T1 => 'Rangkum 10 ide utama dari tiap buku';

  @override
  String get pt3G2T2 => 'Simpan kutipan pilihan di Refleksi';

  @override
  String get pt3G3 => 'Praktik Nyata';

  @override
  String get pt3G3T1 => 'Terapkan satu kebiasaan bermanfaat tiap pekan';

  @override
  String get pt4Title => 'Kuasai Bahasa Baru';

  @override
  String get pt4Desc =>
      'Jalur seimbang kosakata, menyimak, tata bahasa & bicara';

  @override
  String get pt4G1 => 'Kosakata & Menyimak';

  @override
  String get pt4G1T1 => 'Hafal 15 kata baru harian dalam konteks';

  @override
  String get pt4G1T2 => 'Dengar podcast belajar 20 menit';

  @override
  String get pt4G2 => 'Tata Bahasa & Latihan';

  @override
  String get pt4G2T1 => 'Selesaikan satu pelajaran tata bahasa';

  @override
  String get pt4G2T2 => 'Tulis satu paragraf singkat tiap hari';

  @override
  String get pt4G3 => 'Bicara & Membaca';

  @override
  String get pt4G3T1 => 'Baca satu artikel ringan per pekan';

  @override
  String get pt4G3T2 => 'Latihan bicara lantang 10 menit';

  @override
  String get pt5Title => 'Luncurkan Toko atau Usaha';

  @override
  String get pt5Desc =>
      'Langkah memulai usaha dari riset pasar hingga penjualan';

  @override
  String get pt5G1 => 'Riset Pasar & Produk';

  @override
  String get pt5G1T1 => 'Tentukan target pasar dan masalah';

  @override
  String get pt5G1T2 => 'Pilih pemasok dan tetapkan harga';

  @override
  String get pt5G2 => 'Identitas & Persiapan';

  @override
  String get pt5G2T1 => 'Rancang logo & siapkan toko daring';

  @override
  String get pt5G2T2 => 'Atur metode pembayaran & pengiriman';

  @override
  String get pt5G3 => 'Pemasaran & Penjualan';

  @override
  String get pt5G3T1 => 'Susun rencana konten & peluncuran';

  @override
  String get pt5G3T2 => 'Tindak lanjuti 10 pelanggan pertama';

  @override
  String get pt6Title => 'Persiapan Ramadan & Musim Taat';

  @override
  String get pt6Desc => 'Rencana menata hati, Qur\'an, qiyam & sedekah';

  @override
  String get pt6G1 => 'Persiapan Hati & Wirid';

  @override
  String get pt6G1T1 => 'Tentukan target khatam Al-Qur\'an';

  @override
  String get pt6G1T2 => 'Rapikan zikir pagi/petang & sunah';

  @override
  String get pt6G2 => 'Puasa & Qiyam';

  @override
  String get pt6G2T1 => 'Puasa Senin-Kamis sebagai latihan';

  @override
  String get pt6G2T2 => 'Tetapkan jadwal rutin qiyamul lail';

  @override
  String get pt6G3 => 'Sedekah & Keluarga';

  @override
  String get pt6G3T1 => 'Siapkan anggaran sedekah & iftar';

  @override
  String get pt6G3T2 => 'Kajian keluarga mingguan bersama';

  @override
  String get pt7Title => 'Perjalanan Kebugaran';

  @override
  String get pt7Desc => 'Program terpadu latihan, nutrisi & tidur sehat';

  @override
  String get pt7G1 => 'Rencana Latihan';

  @override
  String get pt7G1T1 => 'Lakukan 4 sesi latihan per pekan';

  @override
  String get pt7G1T2 => 'Capai 8.000 langkah tiap hari';

  @override
  String get pt7G2 => 'Nutrisi & Air';

  @override
  String get pt7G2T1 => 'Minum 8 gelas air per hari';

  @override
  String get pt7G2T2 => 'Siapkan makan seimbang & kurangi gula';

  @override
  String get pt7G3 => 'Tidur & Pemulihan';

  @override
  String get pt7G3T1 => 'Tidur 7 jam lebih awal tiap malam';

  @override
  String get pt7G3T2 => 'Peregangan 10 menit usai latihan';

  @override
  String get pt8Title => 'Sukses Belajar & Ujian';

  @override
  String get pt8Desc => 'Atur materi, jadwal belajar & latihan soal';

  @override
  String get pt8G1 => 'Kumpulkan Materi';

  @override
  String get pt8G1T1 => 'Data silabus & ringkasan utama';

  @override
  String get pt8G1T2 => 'Petakan kekuatan & kelemahan materi';

  @override
  String get pt8G2 => 'Jadwal Belajar';

  @override
  String get pt8G2T1 => 'Sesi fokus belajar 45 menit harian';

  @override
  String get pt8G2T2 => 'Buat peta konsep tiap bab';

  @override
  String get pt8G3 => 'Ulasan & Latihan';

  @override
  String get pt8G3T1 => 'Kerjakan 3 paket soal tahun lalu';

  @override
  String get pt8G3T2 => 'Tinjau kesalahan umum sebelum ujian';

  @override
  String get pt9Title => 'Atur Keuangan & Tabungan';

  @override
  String get pt9Desc => 'Atur anggaran, kewajiban & dana darurat';

  @override
  String get pt9G1 => 'Data Kewajiban';

  @override
  String get pt9G1T1 => 'Catat pemasukan & tagihan tetap';

  @override
  String get pt9G1T2 => 'Hentikan langganan tak terpakai';

  @override
  String get pt9G2 => 'Anggaran & Tabungan';

  @override
  String get pt9G2T1 => 'Tetapkan porsi tabungan bulanan';

  @override
  String get pt9G2T2 => 'Bangun dana darurat 3 bulan';

  @override
  String get pt9G3 => 'Sedekah & Tambah Income';

  @override
  String get pt9G3T1 => 'Sisihkan sedekah rutin bulanan';

  @override
  String get pt9G3T2 => 'Kembangkan keahlian atau income tambahan';

  @override
  String get pt10Title => 'Rapikan & Segarkan Rumah';

  @override
  String get pt10Desc => 'Rencana praktis memilah & menata ruangan';

  @override
  String get pt10G1 => 'Pilah & Kurangi';

  @override
  String get pt10G1T1 => 'Pilah baju & donasikan yang tak terpakai';

  @override
  String get pt10G1T2 => 'Buang kertas & barang rusak';

  @override
  String get pt10G2 => 'Tata & Simpan';

  @override
  String get pt10G2T1 => 'Rapikan meja kerja & belajar';

  @override
  String get pt10G2T2 => 'Atur lemari & dapur dengan kotak rapi';

  @override
  String get pt10G3 => 'Perawatan & Sentuhan';

  @override
  String get pt10G3T1 => 'Perbaiki kerusakan kecil di rumah';

  @override
  String get pt10G3T2 => 'Tambah sentuhan hangat & pencahayaan nyaman';

  @override
  String get at001 => 'Zikir Pagi';

  @override
  String get at002 => 'Benteng zikir selepas Subuh hingga terbit matahari';

  @override
  String get at003 => 'Zikir Petang';

  @override
  String get at004 => 'Benteng zikir selepas Asar hingga Magrib';

  @override
  String get at005 => 'Zikir Tidur & Surah Al-Mulk';

  @override
  String get at006 => 'Wudu, membaca Surah Al-Mulk & zikir sebelum tidur';

  @override
  String get at007 => 'Salat Duha';

  @override
  String get at008 =>
      'Salat sunah pagi sejak matahari meninggi hingga jelang Zuhur';

  @override
  String get at009 => 'rakaat';

  @override
  String get at010 => 'Salat Sunah Rawatib (12 rakaat)';

  @override
  String get at011 => 'Istiqamah menjaga salat sunah sebelum dan sesudah fardu';

  @override
  String get at012 => 'Salat Witir';

  @override
  String get at013 => 'Penutup salat malam walau hanya satu rakaat';

  @override
  String get at015 => 'Surah Al-Kahfi';

  @override
  String get at016 => 'Cahaya di antara dua Jumat';

  @override
  String get at017 => 'surah';

  @override
  String get at018 => 'Tilawah Al-Qur\'an Harian';

  @override
  String get at019 => 'Baca satu juz atau beberapa halaman rutin setiap hari';

  @override
  String get at020 => 'halaman';

  @override
  String get at021 => 'Hafal 1 halaman baru Al-Qur\'an';

  @override
  String get at022 => 'Hafal dan kuatkan satu halaman baru selepas Subuh';

  @override
  String get at023 => 'Murojaah Hafalan Al-Qur\'an';

  @override
  String get at024 => 'Jaga hafalan lama agar tetap kuat';

  @override
  String get at025 => 'Qiyamul Lail';

  @override
  String get at026 => 'Kemuliaan mukmin dan munajat di sepertiga malam';

  @override
  String get at027 => 'Istigfar 100 kali';

  @override
  String get at028 => 'Melapangkan hati dan memperbarui tobat setiap hari';

  @override
  String get at029 => 'kali';

  @override
  String get at030 => 'Selawat kepada Nabi ﷺ';

  @override
  String get at031 => 'Perbanyak selawat atas Baginda Nabi ﷺ';

  @override
  String get at032 => 'Puasa Senin & Kamis';

  @override
  String get at033 => 'Menghidupkan sunah puasa mingguan';

  @override
  String get at034 => 'Puasa Ayyamul Bidh';

  @override
  String get at035 => 'Puasa tanggal 13, 14, dan 15 setiap bulan Hijriah';

  @override
  String get at036 => 'hari';

  @override
  String get at037 => 'Sesi Fokus Mendalam (Deep Work)';

  @override
  String get at038 => '45 menit fokus penuh tanpa gangguan pada target utama';

  @override
  String get at039 => 'menit';

  @override
  String get at040 => 'Rencanakan tugas esok malam ini';

  @override
  String get at041 =>
      'Tulis 3 prioritas utama sebelum tidur agar pagi lebih terarah';

  @override
  String get at042 => 'Baca buku bermanfaat';

  @override
  String get at043 => 'Baca 10 halaman fokus dan catat satu pelajaran';

  @override
  String get at044 => 'Belajar bahasa baru';

  @override
  String get at045 => 'Latihan menyimak & kosakata 15 menit harian';

  @override
  String get at046 => 'Menulis jurnal & refleksi';

  @override
  String get at047 => 'Tuangkan pikiran dan catat nikmat serta hikmah';

  @override
  String get at048 => 'Dengar podcast atau kajian';

  @override
  String get at049 => 'Manfaatkan perjalanan atau jalan kaki untuk belajar';

  @override
  String get at050 => 'Asah keahlian kerja/teknis';

  @override
  String get at051 => 'Praktikkan satu materi sesuai bidangmu';

  @override
  String get at052 => 'pelajaran';

  @override
  String get at053 => 'Evaluasi pekanan';

  @override
  String get at054 => 'Tinjau capaian pekan ini dan rapikan rencana depan';

  @override
  String get at056 => 'Tinjau target';

  @override
  String get at057 => 'Rencanakan hari esok';

  @override
  String get at058 => 'Tonton video edukasi';

  @override
  String get at059 => 'video';

  @override
  String get at060 => 'Latihan teka-teki otak';

  @override
  String get at061 => 'Sesi ide kreatif';

  @override
  String get at062 => '8.000 langkah harian';

  @override
  String get at063 =>
      'Jalan santai harian untuk kebugaran dan kejernihan pikiran';

  @override
  String get at064 => 'langkah';

  @override
  String get at065 => 'Pergi ke gym';

  @override
  String get at066 => 'Latihan kekuatan dan kebugaran tubuh';

  @override
  String get at067 => 'Jalan kaki 30 menit';

  @override
  String get at068 => 'Jalan santai rutin di luar ruangan';

  @override
  String get at069 => 'Latihan peregangan';

  @override
  String get at070 => 'Kurangi kaku punggung & leher usai duduk lama';

  @override
  String get at071 => 'Lari 15 menit';

  @override
  String get at072 => 'Tingkatkan kebugaran jantung & napas';

  @override
  String get at073 => 'Latihan beban tubuh di rumah';

  @override
  String get at074 => 'Push-up, pull-up & latihan inti di rumah';

  @override
  String get at076 => 'Bersepeda';

  @override
  String get at077 => 'Berenang';

  @override
  String get at078 => 'Latihan relaksasi';

  @override
  String get at079 => 'Latihan pernapasan';

  @override
  String get at080 => 'Naik tangga';

  @override
  String get at081 => 'lantai';

  @override
  String get at082 => 'Minum 8 gelas air';

  @override
  String get at083 => 'gelas';

  @override
  String get at084 => 'Makan satu porsi sayur';

  @override
  String get at085 => 'porsi';

  @override
  String get at086 => 'Makan satu porsi buah';

  @override
  String get at087 => 'Hindari gula tambahan';

  @override
  String get at088 => 'Hindari makanan cepat saji';

  @override
  String get at090 => 'Sarapan sehat';

  @override
  String get at091 => 'Puasa intermiten (16 jam)';

  @override
  String get at092 => 'jam';

  @override
  String get at093 => 'Minum teh hijau';

  @override
  String get at094 => 'Makan kacang mentah';

  @override
  String get at095 => 'genggam';

  @override
  String get at096 => 'Masak di rumah';

  @override
  String get at097 => 'Kabari & doakan orang tua';

  @override
  String get at098 => 'Sapa seorang teman';

  @override
  String get at099 => 'Menyambung silaturahmi';

  @override
  String get at100 => 'Waktu berkualitas bersama keluarga';

  @override
  String get at101 => 'Bantu seseorang';

  @override
  String get at103 => 'Bermain bersama anak';

  @override
  String get at104 => 'Berikan hadiah kecil';

  @override
  String get at105 => 'Ucapkan kata yang baik';

  @override
  String get at106 => 'Dengarkan dengan penuh perhatian';

  @override
  String get at107 => 'Menjenguk orang sakit';

  @override
  String get at108 => 'Tidur 7 jam';

  @override
  String get at109 => 'Sikat gigi';

  @override
  String get at110 => 'Perawatan kulit';

  @override
  String get at111 => 'Mandi segar';

  @override
  String get at112 => 'Istirahatkan mata dari layar';

  @override
  String get at114 => 'Duduk dengan postur benar';

  @override
  String get at115 => 'Cek kesehatan rutin';

  @override
  String get at116 => 'Pakai benang gigi';

  @override
  String get at117 => 'Cuci tangan dengan bersih';

  @override
  String get at118 => 'Berjemur sinar matahari pagi';

  @override
  String get at119 => 'Sehari tanpa merokok';

  @override
  String get at120 => 'Kurangi kafein';

  @override
  String get at121 => 'Hindari ponsel sebelum tidur';

  @override
  String get at122 => 'Hindari ghibah';

  @override
  String get at123 => 'Jangan begadang';

  @override
  String get at125 => 'Batasi media sosial';

  @override
  String get at126 => 'Tahan amarah';

  @override
  String get at127 => 'Hentikan menggigit kuku';

  @override
  String get at128 => 'Hindari belanja impulsif';

  @override
  String get at129 => 'Kurangi mengeluh';

  @override
  String get at130 => 'Rapikan tempat tidur';

  @override
  String get at131 => 'Cuci piring';

  @override
  String get at132 => 'Rapikan kamar 10 menit';

  @override
  String get at133 => 'Buang sampah';

  @override
  String get at134 => 'Siram tanaman';

  @override
  String get at136 => 'Buka ventilasi rumah';

  @override
  String get at137 => 'Siapkan pakaian esok';

  @override
  String get at138 => 'Rapikan meja kerja';

  @override
  String get at139 => 'Bayar tagihan';

  @override
  String get at140 => 'Belanja kebutuhan rumah';

  @override
  String get at141 => 'Bangun pagi';

  @override
  String get at142 => 'Syukuri tiga hal';

  @override
  String get at143 => 'Hemat konsumsi';

  @override
  String get at144 => 'Belajar dari kesalahan';

  @override
  String get at145 => 'Luangkan waktu hobi';

  @override
  String get at147 => 'Hindari berita negatif';

  @override
  String get at148 => 'Pantau pengeluaran';

  @override
  String get at149 => 'Nikmati alam terbuka';

  @override
  String get at150 => 'Donasikan barang tak terpakai';

  @override
  String get at151 => 'Tebar senyuman';

  @override
  String get at152 => 'Sedekah ringan harian';

  @override
  String get at153 => 'Walau sedikit atau transfer kecil untuk amal jariyah';

  @override
  String get at154 => 'Catat pengeluaran harian';

  @override
  String get at155 => 'Catat tiap pengeluaran demi kesadaran finansial';

  @override
  String get at156 => 'Sehari tanpa belanja tersier';

  @override
  String get at157 => 'Cukup kebutuhan pokok, hindari belanja impulsif';

  @override
  String get at158 => 'Menabung rutin pekanan';

  @override
  String get at159 => 'Sisihkan dana tetap untuk darurat atau investasi';

  @override
  String get at160 => 'Evaluasi anggaran bulanan';

  @override
  String get at161 => 'Tinjau pemasukan, pengeluaran, kewajiban & sedekah';

  @override
  String get at162 => 'Belajar literasi keuangan halal';

  @override
  String get at163 => 'Baca satu materi tentang pengelolaan harta halal';

  @override
  String get at165 => 'Pagi tanpa scroll acak';

  @override
  String get at166 => 'Jangan buka medsos 45 menit pertama bangun tidur';

  @override
  String get at167 => 'Lepas layar sebelum tidur';

  @override
  String get at168 => 'Jauhkan ponsel 30 menit sebelum tidur';

  @override
  String get at169 => 'Qailulah (Tidur Siang Sunah)';

  @override
  String get at170 => 'Istirahat ringan 20 menit selepas Zuhur';

  @override
  String get at171 => 'Tidur awal secara rutin';

  @override
  String get at172 => 'Bersiap tidur sebelum jam 11 malam demi Subuh segar';

  @override
  String get at173 => 'Rapikan notifikasi & aplikasi';

  @override
  String get at174 => 'Matikan notifikasi pengganggu & sisakan yang bermanfaat';

  @override
  String get at175 => 'Rehat offline mingguan';

  @override
  String get at176 => 'Dua jam untuk alam, keluarga, atau membaca buku cetak';

  @override
  String get durPrayerNow => 'Waktu salat telah tiba';

  @override
  String get durLessThanMin => 'Kurang dari 1 menit lagi';

  @override
  String durRemainingShort(String time) {
    return '$time lagi';
  }

  @override
  String durBetweenPrayers(String current, String next, String duration) {
    return 'Antara $current & $next: $duration';
  }

  @override
  String get aiChatNewTitle => 'Obrolan baru';

  @override
  String get aiChatPreviousTitle => 'Obrolan sebelumnya';

  @override
  String get aiNeedLocalModelFirst =>
      'Unduh dan pilih model lokal di Pengaturan terlebih dahulu.';

  @override
  String get aiNeedGroqKeyFirst =>
      'Lengkapi kunci API Groq di Pengaturan terlebih dahulu.';

  @override
  String get aiGenerationStopped => 'Pembuatan jawaban dihentikan.';

  @override
  String get aiEmptyReplyFallback =>
      'Tidak ada respons. Coba ulangi pertanyaanmu.';

  @override
  String get aiPreparedActionPrompt =>
      'Saya siapkan tindakan berikut untuk persetujuanmu:';

  @override
  String aiToolAmbiguousActivity(String title) {
    return 'Lebih dari satu aktivitas cocok dengan \"$title\". Sebutkan nama lengkapnya.';
  }

  @override
  String aiToolActivityNotFound(String title) {
    return 'Aktivitas \"$title\" tidak ditemukan.';
  }

  @override
  String get aiSecureStorageError =>
      'Gagal mengakses penyimpanan terenkripsi untuk menyimpan kunci API. Kunci tidak disimpan sebagai teks biasa.';

  @override
  String get timeAmShort => 'AM';

  @override
  String get timePmShort => 'PM';

  @override
  String get projShareMenuLabel => 'Bagikan Proyek';

  @override
  String get projImportTooltip => 'Impor Proyek Bersama';

  @override
  String get projShareSheetTitle => 'Bagikan Proyek';

  @override
  String projShareSheetSubtitle(String name) {
    return 'Bagikan rencana \"$name\" agar orang lain dapat memasangnya di perangkat mereka';
  }

  @override
  String projSharePrivacyNotice(int tasks, int groups) {
    return '$tasks tugas dalam $groups grup akan dibagikan — tanpa riwayat pencapaian atau pengingat pribadi Anda.';
  }

  @override
  String get projShareAuthorLabel => 'Nama Pengirim (Opsional)';

  @override
  String get projShareAuthorHint => 'Kosongkan untuk berbagi secara anonim';

  @override
  String get projShareNoteLabel => 'Catatan atau Pesan Motivasi (Opsional)';

  @override
  String get projShareNoteHint =>
      'Misal: Rencana bertahap menghafal Juz \'Amma dalam sebulan';

  @override
  String get projShareGroupsSection => 'Grup yang Disertakan';

  @override
  String get projShareGeneralTasks => 'Tugas Umum (Tanpa Grup)';

  @override
  String get projShareAsFile => 'Bagikan sebagai File (.ribat)';

  @override
  String get projShareCopyCode => 'Salin Kode Berbagi';

  @override
  String get projShareCodeCopied => 'Kode berbagi disalin ke papan klip';

  @override
  String get projShareQrTitle => 'Kode QR untuk Berbagi Langsung';

  @override
  String get projShareQrTooLarge =>
      'Proyek terlalu besar untuk kode QR — gunakan file (.ribat) atau kode berbagi.';

  @override
  String get projShareNothingSelected =>
      'Pilih setidaknya satu grup atau tugas untuk dibagikan';

  @override
  String get projShareFileError =>
      'Gagal membuat file berbagi, silakan coba lagi';

  @override
  String get projImportSheetTitle => 'Impor Proyek';

  @override
  String get projImportSheetSubtitle =>
      'Pilih file .ribat atau tempel kode berbagi (RIBAT-1:...)';

  @override
  String get projImportPickFile => 'Pilih File (.ribat)';

  @override
  String get projImportPasteCodeLabel => 'Atau tempel kode berbagi di sini';

  @override
  String get projImportPasteHint => 'RIBAT-1:...';

  @override
  String get projImportPreviewBtn => 'Pratinjau Proyek';

  @override
  String get projImportFromClipboard => 'Tempel dari Papan Klip';

  @override
  String projImportByAuthor(String author) {
    return 'Disusun oleh: $author';
  }

  @override
  String get projImportNameLabel => 'Nama Proyek Setelah Dipasang';

  @override
  String get projImportConflictTitle => 'Proyek dengan nama ini sudah ada';

  @override
  String get projImportConflictCopy => 'Buat Salinan Baru';

  @override
  String get projImportConflictMerge => 'Gabungkan Tugas Baru Saja';

  @override
  String projImportSelectTasksTitle(int selected, int total) {
    return 'Tugas untuk Dipasang ($selected/$total)';
  }

  @override
  String get projImportOnceDateHint =>
      'Tugas sekali jalan akan otomatis dijadwalkan untuk hari ini.';

  @override
  String projImportInstallBtn(int count) {
    return 'Pasang Proyek ($count)';
  }

  @override
  String get projImportBackBtn => 'Kembali';

  @override
  String projImportSuccess(String name, int count) {
    return 'Berhasil memasang \"$name\" ($count tugas)';
  }

  @override
  String projImportMergeSuccess(int count, String name) {
    return '$count tugas baru digabungkan ke \"$name\"';
  }

  @override
  String get projImportUndone => 'Impor proyek dibatalkan';

  @override
  String get projImportErrEmpty =>
      'Masukan kosong — pilih file atau tempel kode berbagi.';

  @override
  String get projImportErrTooLarge =>
      'Ukuran file atau kode melebihi batas yang diizinkan (512 KB).';

  @override
  String get projImportErrInvalid => 'File atau kode tidak valid atau rusak.';

  @override
  String get projImportErrVersion =>
      'Versi file berbagi ini tidak didukung oleh versi aplikasi ini.';

  @override
  String get projImportErrChecksum =>
      'Pemeriksaan integritas file gagal — tampaknya telah diubah atau terpotong.';

  @override
  String get projImportErrTooMany =>
      'Proyek ini melebihi batas aman jumlah grup atau tugas.';

  @override
  String get projImportNoTasksSelected =>
      'Pilih setidaknya satu tugas untuk dipasang';

  @override
  String get projShareCopyMessage =>
      'Salin Pesan Berbagi (Telegram / WhatsApp)';

  @override
  String get projShareMessageCopied => 'Pesan berbagi terformat disalin';

  @override
  String get projShareCopyRawCode => 'Salin kode mentah saja';

  @override
  String get projShareQrShareImage => 'Bagikan Kartu QR sebagai Gambar';

  @override
  String get projShareQrImageError =>
      'Gagal menyimpan gambar kartu QR, silakan coba lagi';

  @override
  String get projShareQrCompactToggle => 'QR ringkas (tanpa catatan)';

  @override
  String get projShareMessagePreviewTitle => 'Pratinjau Pesan';

  @override
  String projShareMsgHeader(String name) {
    return 'Rencana \"$name\" di Al-Ribat';
  }

  @override
  String projShareMsgStats(int tasks, int groups) {
    return '$tasks tugas • $groups grup';
  }

  @override
  String get projShareMsgCta =>
      'Salin pesan ini dan tempelkan ke \"Impor Proyek\" di Al-Ribat:';

  @override
  String get projImportPasteMessageHint =>
      'Tempel pesan Telegram/WhatsApp atau kode RIBAT-1:...';

  @override
  String get projCloudSectionTitle => 'Kode Pendek Cloud (QR Paling Bersih)';

  @override
  String get projCloudCreateBtn => 'Buat Kode Pendek (RBT-...)';

  @override
  String get projCloudUpdateBtn => 'Terbitkan Pembaruan Rencana';

  @override
  String projCloudPublishedSnack(String code) {
    return 'Kode cloud diterbitkan: $code';
  }

  @override
  String projCloudUpdatedSnack(int version) {
    return 'Rencana cloud diperbarui (v$version)';
  }

  @override
  String projCloudInstallCount(int count) {
    return '$count pemasangan';
  }

  @override
  String projCloudVersionBadge(int version) {
    return 'v$version';
  }

  @override
  String get projCloudShortCodeHint =>
      'Bagikan kode ini saja — QR Anda menjadi sangat bersih dan sederhana seperti Telegram.';

  @override
  String get projCloudUnavailable =>
      'Publikasi cloud tidak tersedia di perangkat ini — berbagi offline (file, kode, QR) tetap berfungsi.';

  @override
  String get projCloudSignInRequired =>
      'Masuk dengan Google dari Pengaturan terlebih dahulu untuk membuat kode pendek cloud.';

  @override
  String get projCloudErrInvalidCode =>
      'Format kode pendek tidak valid (contoh: RBT-7X2K9M).';

  @override
  String get projCloudErrNotFound =>
      'Tidak ditemukan proyek bersama untuk kode pendek ini.';

  @override
  String get projCloudErrPermission =>
      'Anda tidak memiliki izin untuk mengubah proyek cloud ini.';

  @override
  String get projCloudErrNetwork =>
      'Tidak dapat menghubungi cloud saat ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get projCloudFetching => 'Mengambil proyek dari cloud...';

  @override
  String get projCommunityBtn => 'Pustaka Komunitas';

  @override
  String get projCommunityTitle => 'Templat Komunitas';

  @override
  String get projCommunitySubtitle =>
      'Rencana yang dibagikan pengguna Al-Ribat — pratinjau dan pasang sekali ketuk';

  @override
  String get projCommunitySearchHint => 'Cari templat komunitas...';

  @override
  String get projCommunityEmpty =>
      'Belum ada templat yang diterbitkan dalam kategori ini.';

  @override
  String get projCommunityOfflineTitle =>
      'Pustaka Komunitas memerlukan akses cloud';

  @override
  String get projCommunityOfflineDesc =>
      'Anda selalu dapat mengimpor proyek secara offline menggunakan file .ribat atau kode berbagi.';

  @override
  String get projCommunityImportOfflineBtn => 'Impor File atau Kode';

  @override
  String get projCommunityLoadMore => 'Muat Lebih Banyak';

  @override
  String get projCommunityInstallBtn => 'Pratinjau & Pasang';

  @override
  String get projCommunityReportTooltip => 'Laporkan konten tidak pantas';

  @override
  String get projCommunityReportSent =>
      'Laporan telah dikirim untuk ditinjau, terima kasih';

  @override
  String get projCommunityReportReasonSpam => 'Spam atau iklan';

  @override
  String get projCommunityReportReasonInappropriate => 'Konten tidak pantas';

  @override
  String get projCommunityPublishToggle => 'Terbitkan ke Pustaka Komunitas';

  @override
  String get projCommunityPublishDesc =>
      'Memungkinkan orang lain menemukan dan memasang rencana Anda dari Templat Komunitas';

  @override
  String get projCommunityPublishedSnack =>
      'Proyek diterbitkan ke Pustaka Komunitas';

  @override
  String get projCommunityUnpublishedSnack =>
      'Proyek dihapus dari Pustaka Komunitas';

  @override
  String get settingsHomeProjectsTitle => 'Tugas Proyek di Beranda';

  @override
  String get settingsHomeProjectsSubtitle =>
      'Atur apakah tugas proyek ditampilkan di layar Beranda';

  @override
  String get settingsHomeProjectsStatusHidden => 'Tersembunyi';

  @override
  String get settingsHomeProjectsStatusShown => 'Ditampilkan';

  @override
  String settingsHomeProjectsStatusCustom(int shown, int total) {
    return '$shown dari $total';
  }

  @override
  String get settingsHomeProjectsMasterTitle =>
      'Tampilkan tugas proyek di Beranda';

  @override
  String get settingsHomeProjectsMasterDesc =>
      'Tersembunyi secara default agar tugas proyek tetap di tab Proyek. Tugas umum, notifikasi, dan statistik tidak terpengaruh.';

  @override
  String get settingsHomeProjectsPerProjectHeader => 'Pengaturan per Proyek';

  @override
  String get settingsHomeProjectsEmpty =>
      'Belum ada proyek. Anda dapat menyesuaikan setiap proyek setelah dibuat.';

  @override
  String get settingsHomeProjectsResetBtn => 'Atur Ulang Pengecualian';

  @override
  String get settingsHomeProjectsResetSnack =>
      'Pengecualian visibilitas proyek diatur ulang';

  @override
  String get projectShowOnHomeLabel => 'Tampilkan di Beranda';

  @override
  String get projectHideFromHomeLabel => 'Sembunyikan dari Beranda';

  @override
  String projectShownOnHomeSnack(String name) {
    return '\"$name\" sekarang akan tampil di Beranda';
  }

  @override
  String projectHiddenFromHomeSnack(String name) {
    return '\"$name\" sekarang disembunyikan dari Beranda';
  }

  @override
  String get brainDumpAiRequiredMsg =>
      'Pemilahan Cerdas memerlukan AI. Siapkan model Cloud atau Lokal terlebih dahulu.';

  @override
  String get brainDumpAiSetupAction => 'Atur AI';

  @override
  String get brainDumpAiFailedMsg =>
      'Pemilahan Cerdas melalui AI gagal. Periksa koneksi atau pengaturan AI Anda.';

  @override
  String get brainDumpAiEmptyMsg =>
      'AI tidak mengembalikan saran yang jelas. Coba rumuskan teks lebih jelas.';

  @override
  String get brainDumpTriagedByCloud => 'Dipilah via Cloud (Groq)';

  @override
  String get brainDumpTriagedByLocal => 'Dipilah via Model Lokal';

  @override
  String get aiStatusReady => 'Siap digunakan';

  @override
  String get aiStatusNeedsSetup => 'Perlu pengaturan';

  @override
  String get aiActiveEngineLabel => 'Mesin Aktif';

  @override
  String get aiGlobalSettingsHeader => 'Pengaturan Umum Asisten';

  @override
  String get aiSmartTriageStatusTitle => 'Pemilahan Cerdas (Brain Dump)';

  @override
  String aiSmartTriageStatusReady(String engine) {
    return 'Terhubung ke: $engine';
  }

  @override
  String get aiSmartTriageStatusOff =>
      'Belum siap — selesaikan pengaturan Cloud atau Lokal untuk mengaktifkan Pemilahan Cerdas.';

  @override
  String aiToolCompleteActivity(String title) {
    return 'Tandai \"$title\" selesai hari ini';
  }

  @override
  String aiToolStartFocus(String title) {
    return 'Mulai sesi fokus: $title';
  }

  @override
  String aiToolFocusDuration(int minutes) {
    return '$minutes menit';
  }

  @override
  String get aiToolAddReflection => 'Simpan refleksi baru';

  @override
  String aiToolToggleProjectHome(String name) {
    return 'Perbarui visibilitas \"$name\" di Beranda';
  }

  @override
  String aiToolUpdateTheme(String mode) {
    return 'Ubah tema ke: $mode';
  }

  @override
  String get aiToolAdjustBtn => 'Ubah';

  @override
  String aiToolExecuteAllBtn(int count) {
    return 'Terapkan Semua ($count)';
  }

  @override
  String aiToolAdjustPrompt(String title) {
    return 'Ubah saran \"$title\" agar menjadi: ';
  }

  @override
  String get aiQuickAddTaskChip => '+ Tugas';

  @override
  String get aiQuickNewProjectChip => 'Rencana Proyek';

  @override
  String get aiQuickFocusChip => 'Sesi Fokus';

  @override
  String get aiQuickReflectChip => 'Refleksi Baru';

  @override
  String get aiQuickAddTaskPrompt =>
      'Tambahkan tugas baru yang cocok dengan jadwal saya hari ini';

  @override
  String get aiQuickNewProjectPrompt =>
      'Sarankan rencana proyek lengkap dengan tugas yang jelas';

  @override
  String get aiQuickFocusPrompt => 'Mulai sesi fokus 25 menit untuk saya';

  @override
  String get aiQuickReflectPrompt =>
      'Bantu saya menulis refleksi singkat tentang hari saya';

  @override
  String get aiToolBtnStartFocus => 'Mulai Sesi';

  @override
  String get aiToolBtnDelete => 'Konfirmasi Hapus';

  @override
  String get aiToolBtnComplete => 'Tandai Selesai';

  @override
  String get aiToolBtnSaveReflection => 'Simpan Refleksi';

  @override
  String get aiToolBtnCreateProject => 'Buat Proyek';

  @override
  String get aiToolBtnApplyEdit => 'Terapkan Perubahan';

  @override
  String get aiToolBtnApply => 'Terapkan';

  @override
  String get aiToolOpenBtn => 'Buka';

  @override
  String get aiStyleSectionTitle => 'Gaya Komunikasi & Memori';

  @override
  String get aiToneLabel => 'Nada Asisten';

  @override
  String get aiToneAuto => 'Otomatis';

  @override
  String get aiToneGentle => 'Lembut';

  @override
  String get aiToneBalanced => 'Seimbang';

  @override
  String get aiToneFirm => 'Tegas';

  @override
  String get aiVerbosityLabel => 'Panjang Balasan';

  @override
  String get aiVerbosityConcise => 'Ringkas';

  @override
  String get aiVerbosityNormal => 'Normal';

  @override
  String get aiVerbosityDetailed => 'Rinci';

  @override
  String get aiMemoryTitle => 'Catatan Gaya yang Dipelajari';

  @override
  String get aiMemoryEmpty =>
      'Belum ada catatan gaya yang disimpan. Anda dapat memberi tahu Ribat saat mengobrol.';

  @override
  String get aiMemoryResetBtn => 'Hapus Memori Gaya';

  @override
  String get aiMemoryResetSnack => 'Memori gaya dihapus';

  @override
  String get aiToolUpdateUserStyle => 'Perbarui gaya komunikasi';

  @override
  String get aiToolBtnSavePreference => 'Simpan Preferensi';

  @override
  String syncDriveMeta(String date, String size) {
    return 'Cadangan terakhir: $date • $size';
  }

  @override
  String get syncDriveNoBackupYet => 'Belum ada cadangan di Drive';

  @override
  String syncImportPreviewSubtitle(
      int activities, int projects, int reflections) {
    return '$activities aktivitas • $reflections refleksi • $projects proyek';
  }

  @override
  String get syncIcsRangeTitle => 'Rentang ekspor (.ics)';

  @override
  String get syncIcsRangeToday => 'Hari ini saja';

  @override
  String get syncIcsRangeWeek => '7 hari (dengan pengulangan)';

  @override
  String get syncIcsRangeMonth => '30 hari (dengan pengulangan)';

  @override
  String get syncGcalAutoSwitchTitle => 'Sinkronisasi otomatis Google Calendar';

  @override
  String syncGcalLastSync(String date) {
    return 'Sinkronisasi terakhir: $date';
  }

  @override
  String get projectsImportSharedTitle => 'Impor proyek bersama';

  @override
  String get projectsImportSharedSub =>
      'Buka file .ribat, tempel kode, atau pindai QR';

  @override
  String get projectsStarterSectionTitle => 'Mulai dari templat';

  @override
  String get projectsSeeAllTemplates => 'Lihat semua';

  @override
  String get projectsMenuTitle => 'Opsi proyek';

  @override
  String projectsBulkAssignCountSub(int count) {
    return '$count tugas umum belum terhubung ke proyek';
  }

  @override
  String get homeHeaderAiLabel => 'AI';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingNext => 'Berikutnya';

  @override
  String get onboardingStart => 'Mulai perjalananmu';

  @override
  String get onboardingReplayTitle => 'Putar ulang intro aplikasi';

  @override
  String get onboardingReplaySub =>
      'Lihat kembali tur sambutan dan fitur utama';

  @override
  String get onboardingS1Title => 'Selamat datang di Al-Ribat';

  @override
  String get onboardingS1Body =>
      'Jadikan salat pusat harimu; atur tugas di antara azan dengan tenang dan jelas.';

  @override
  String get onboardingS1Hadith =>
      '“Menunggu salat setelah salat — itulah Ribat.”';

  @override
  String get onboardingS2Title => 'Fokus mendalam & refleksi tenang';

  @override
  String get onboardingS2Body =>
      'Sesi fokus selaras waktu salat, ditambah ruang tenang untuk menulis dan berbagi refleksi indah.';

  @override
  String get onboardingS3Title => 'Proyek & berbagi dengan mudah';

  @override
  String get onboardingS3Body =>
      'Pecah tujuan besar jadi grup dan tugas jelas, mulai dari templat, atau bagikan lewat file .ribat atau QR.';

  @override
  String get onboardingS3SharePill => 'File .ribat · QR';

  @override
  String get onboardingS4Title => 'Privat & sesuai keinginanmu';

  @override
  String get onboardingS4Body =>
      '100% offline tanpa iklan atau pelacakan, 6 bahasa, tema terang & gelap, dan kunci lokal.';

  @override
  String get onboardingPillOffline => '100% Offline';

  @override
  String get onboardingPillNoAds => 'Tanpa Iklan';

  @override
  String get onboardingPillPrivate => 'Aman & Privat';

  @override
  String get onboardingPillLanguages => '6 Bahasa';

  @override
  String get onboardingPillTheme => 'Terang & Gelap';

  @override
  String get onboardingS5Title => 'Siap memulai';

  @override
  String get onboardingS5Body =>
      'Pilih lokasi otomatis atau manual dan aktifkan pengingat salat sekarang, atau nanti di Pengaturan.';

  @override
  String get onboardingEnableLocation => 'Deteksi lokasi otomatis';

  @override
  String get onboardingEnableLocationDone => 'Lokasi berhasil dideteksi';

  @override
  String get onboardingEnableLocationManual => 'Pilih kota secara manual';

  @override
  String get onboardingEnableNotif => 'Aktifkan pengingat salat';

  @override
  String get onboardingEnableNotifDone => 'Pengingat diaktifkan';

  @override
  String get notifSummaryChannelName => 'Ringkasan Harian';

  @override
  String notifPrayerEntryTitle1(String prayer) {
    return 'Waktu salat $prayer telah tiba';
  }

  @override
  String notifPrayerEntryTitle2(String prayer) {
    return 'Tenangkan hati dengan $prayer';
  }

  @override
  String notifPrayerEntryTitle3(String prayer) {
    return 'Momen terpentingmu sekarang: $prayer';
  }

  @override
  String get notifPrayerEntryBody =>
      'Beberapa menit tenang yang menata harimu; ketuk untuk konfirmasi.';

  @override
  String notifPrayerCheckTitle1(String prayer) {
    return 'Sudahkah kamu salat $prayer?';
  }

  @override
  String notifPrayerCheckTitle2(String prayer) {
    return 'Pengingat lembut untuk $prayer';
  }

  @override
  String get notifPrayerCheckBody =>
      'Dua menit tenang sudah cukup — langsung hilang saat dikonfirmasi.';

  @override
  String get notifActionPrayed => 'Sudah ✓';

  @override
  String get notifActionSnooze15 => '15m lagi';

  @override
  String get notifActionDone => 'Selesai ✓';

  @override
  String get notifActionSnooze30 => 'Tunda 30m';

  @override
  String get notifActionBreak5 => 'Istirahat 5m';

  @override
  String get notifActionWriteNote => 'Tulis catatan';

  @override
  String get notifActionStartDay => 'Mulai hari';

  @override
  String get notifActionWriteReflection => 'Tulis refleksi';

  @override
  String get notifTaskBodyDefault => 'Ketuk untuk menyelesaikan atau menunda.';

  @override
  String notifFocusEndedTitleMin(int minutes) {
    return 'Sesi selesai · ${minutes}m';
  }

  @override
  String get notifMorningTitle => 'Pagi penuh tenang — Awal harimu';

  @override
  String notifMorningBody(int count, String nextPrayer) {
    return '$count tugas hari ini · Berikutnya: $nextPrayer.';
  }

  @override
  String get notifEveningTitle => 'Akhir hari — Ringkasan tenang';

  @override
  String notifEveningBody(int prayed, int tasks, int focusMin) {
    return 'Salat $prayed/5 · Tugas $tasks · Fokus ${focusMin}m.';
  }

  @override
  String get notifSoundCalm => 'Tenang';

  @override
  String get notifSoundChime => 'Jernih';

  @override
  String get notifSoundBreeze => 'Sepoi';

  @override
  String get notifSoundResonant => 'Khidmat';

  @override
  String get notifSoundSystem => 'Bawaan sistem';

  @override
  String get notifSoundSilent => 'Senyap';

  @override
  String get notifSoundCustom => 'File audio kustom';

  @override
  String get notifSoundPickFile => 'Pilih file audio dari perangkat';

  @override
  String get notifSoundImportFailed =>
      'Gagal menyimpan file audio. Coba MP3 / OGG / WAV yang lebih kecil.';

  @override
  String get notifSendTestTitle => 'Kirim notifikasi uji';

  @override
  String get notifSendTestSub =>
      'Dengar nadanya dan uji tombol Sudah ✓ & tunda';

  @override
  String get notifTestSentToast => 'Notifikasi uji terkirim';

  @override
  String get notifPrayerEntryToggleTitle => 'Peringatan masuk waktu salat';

  @override
  String get notifPrayerEntryToggleSub =>
      'Dengan tombol Sudah ✓ dan tunda 15 menit';

  @override
  String get notifPrayerSoundTitle => 'Nada salat';

  @override
  String get notifFocusSectionHeader => 'Fokus Mendalam';

  @override
  String get notifFocusCompleteToggleTitle => 'Peringatan selesai fokus';

  @override
  String get notifFocusCompleteToggleSub =>
      'Dengan tombol istirahat dan catatan cepat';

  @override
  String get notifFocusSoundTitle => 'Nada fokus';

  @override
  String get notifTasksSectionHeader => 'Tugas & Kebiasaan';

  @override
  String get notifTasksToggleTitle => 'Pengingat tugas';

  @override
  String get notifTasksToggleSub =>
      'Ringkas dengan tombol Selesai ✓ dan tunda 30m';

  @override
  String get notifMuteInPrayerTitle => 'Hormati waktu salat';

  @override
  String get notifMuteInPrayerSub =>
      'Geser pengingat tugas otomatis hingga salat selesai';

  @override
  String get notifTaskSoundTitle => 'Nada tugas';

  @override
  String get notifSummarySectionHeader => 'Ringkasan Harian';

  @override
  String get notifMorningSummaryTitle => 'Ringkasan awal hari';

  @override
  String get notifEveningSummaryTitle => 'Ulasan akhir hari';

  @override
  String get notifSummaryTimingTitle => 'Ubah waktu (tetap / terkait salat)';

  @override
  String notifAfterFajrSub(int minutes) {
    return '$minutes menit setelah Subuh';
  }

  @override
  String notifAfterIshaSub(int minutes) {
    return '$minutes menit setelah Isya';
  }

  @override
  String get widgetDayMapTitle => 'Peta Hari';

  @override
  String get widgetPrayersTitle => 'Salat Hari Ini';

  @override
  String get widgetPrayersSubtitle => 'Ketuk untuk konfirmasi salat';

  @override
  String get widgetTasksTitle => 'Tugas Hari Ini';

  @override
  String get widgetTasksEmpty => 'Tidak ada tugas hari ini';

  @override
  String get widgetNowBadge => 'Sekarang';

  @override
  String get widgetNoTasksLinked => 'Waktu tenang untuk Ribat';

  @override
  String get widgetNextPrayerLabel => 'Salat Berikutnya';

  @override
  String get widgetRemainingPrefix => 'Tersisa';

  @override
  String get widgetFocusTitle => 'Fokus';

  @override
  String get widgetFocusStart25 => 'Mulai 25m';

  @override
  String get widgetFocusRunning => 'Sedang berjalan';

  @override
  String get widgetFocusPaused => 'Dijeda';

  @override
  String get widgetRingsTitle => 'Keseimbangan';

  @override
  String get widgetRingsPrayers => 'Salat';

  @override
  String get widgetRingsTasks => 'Tugas';

  @override
  String get widgetRingsFocus => 'Fokus';

  @override
  String get widgetRingsMinShort => 'm';

  @override
  String get widgetHeroPriority => 'Prioritas kini';

  @override
  String get widgetHeroStartFocus => 'Mulai Fokus';

  @override
  String get widgetHeroDone => 'Selesai ✓';

  @override
  String get widgetHeroAllClear => 'Hari tenang & teratur';

  @override
  String get widgetGridTitle => 'Ritme 28 hari';

  @override
  String get widgetGridSubtitle => 'Langkah kecil konsisten';

  @override
  String get widgetReflectionTitle => 'Refleksi Hari';

  @override
  String get widgetReflectionMotto => '“Itulah Ribat”';

  @override
  String get widgetReflectionWrite => 'Tulis catatan';

  @override
  String get widgetReflectionFallback =>
      '“Apa yang kamu berikan dengan tulus di antara dua salat membawa berkah bagi sisa harimu.”';

  @override
  String get widgetProjectEmptyTitle => 'Mulai proyek pertama';

  @override
  String get widgetProjectEmptySub => 'Bagi tujuan menjadi langkah jelas';

  @override
  String get widgetProjectContinue => 'Lanjutkan';

  @override
  String get supportRibbonTitle => 'Dukung Al-Ribat';

  @override
  String get supportRibbonSub =>
      '100% gratis & tanpa iklan · Dukungan sukarela membantu pengembangan';

  @override
  String get supportScreenTitle => 'Dukung Al-Ribat';

  @override
  String get supportHeroTitle => 'Sepenuhnya gratis untuk Anda';

  @override
  String get supportHeroBadge => 'Tanpa iklan · Tanpa fitur terkunci';

  @override
  String get supportHeroBody =>
      'Al-Ribat dibangun agar tetap terbuka untuk semua tanpa iklan atau batas berbayar. Jika aplikasi ini bermanfaat dan Anda ingin mendukung pengembangannya, terima kasih banyak. Doa dan berbagi aplikasi juga sangat berarti.';

  @override
  String get supportOpenHubButton => 'Kontribusi via Halaman Dukungan Resmi';

  @override
  String get supportHubMethodsNote =>
      'Tersedia PayPal, Patreon, InstaPay & Vodafone Cash';

  @override
  String get supportFreeWaysHeader => 'Cara gratis yang sangat berarti';

  @override
  String get supportShareTitle => 'Bagikan Al-Ribat ke orang terdekat';

  @override
  String get supportShareSub => 'Salin tautan situs resmi untuk dibagikan';

  @override
  String get supportLinkCopied => 'Tautan Al-Ribat disalin ✓';

  @override
  String get supportFeedbackTitle => 'Kirim saran atau masukan';

  @override
  String get supportFeedbackSub => 'Masukan Anda membantu pembaruan berikutnya';

  @override
  String get supportSuggestMethodTitle => 'Usulkan metode dukungan lain';

  @override
  String get supportSuggestMethodSub =>
      'Beri tahu kami metode yang paling mudah untuk Anda';

  @override
  String get supportClosingNote =>
      'Terima kasih telah menggunakan Al-Ribat — semua dukungan sepenuhnya sukarela dan tidak mengunci atau membuka fitur apa pun.';

  @override
  String get diagPromptTitle => 'Bantu Tingkatkan Al-Ribat';

  @override
  String get diagPromptBody =>
      'Apakah Anda ingin menyimpan log kesalahan teknis secara lokal di perangkat Anda? Opsi ini sepenuhnya sukarela tanpa pelacakan atau unggahan otomatis.';

  @override
  String get diagPromptIncluded =>
      'Hanya disimpan: jenis kesalahan, waktu, versi aplikasi, dan sistem operasi.';

  @override
  String get diagPromptExcluded =>
      'Tidak pernah disimpan: aktivitas, refleksi, lokasi, atau data pribadi Anda.';

  @override
  String get diagPromptEnable => 'Aktifkan (Opsional)';

  @override
  String get diagPromptSkip => 'Nanti Saja';

  @override
  String get diagSettingsTitle => 'Log Diagnostik';

  @override
  String get diagSettingsSub => 'Opsional · Lokal saja tanpa pelacakan';

  @override
  String get diagToggleTitle => 'Simpan Log Kesalahan secara Lokal';

  @override
  String get diagToggleSub =>
      'Disimpan di perangkat Anda saja agar bisa dibagikan secara manual saat melaporkan masalah';

  @override
  String diagEntriesCount(int count) {
    return 'Jumlah entri log tersimpan: $count';
  }

  @override
  String get diagShareBtn => 'Bagikan Berkas Log (.txt)';

  @override
  String get diagTelegramBtn => 'Kirim via Komunitas Al-Ribat (Telegram)';

  @override
  String get diagTelegramHint =>
      'Anda dapat melampirkan berkas log di pesan atau komentar kanal resmi untuk membantu kami memperbaiki masalah.';

  @override
  String get diagClearBtn => 'Hapus Log';

  @override
  String get diagClearedSnack => 'Log diagnostik berhasil dihapus';

  @override
  String get diagEmptyPreview =>
      'Tidak ada log kesalahan yang tersimpan saat ini.';

  @override
  String get diagPreviewHeader => 'Pratinjau Log Terbaru';
}
