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
  String get brainDumpPromptContact => 'Hubungi';

  @override
  String get brainDumpPromptContactPrefix => 'Hubungi ';

  @override
  String get brainDumpPromptErrand => 'Keperluan';

  @override
  String get brainDumpPromptErrandPrefix => 'Beli ';

  @override
  String get brainDumpPromptIdea => 'Ide';

  @override
  String get brainDumpPromptIdeaPrefix => 'Ide: ';

  @override
  String get brainDumpPromptResearch => 'Riset';

  @override
  String get brainDumpPromptResearchPrefix => 'Baca & riset: ';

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
  String get triageKindTask => 'Tugas';

  @override
  String get triageKindContact => 'Hubungi';

  @override
  String get triageKindThought => 'Refleksi';

  @override
  String get triageKindThoughtFull => 'Refleksi / Catatan';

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
  String get aboutFeedbackSub => 'Membuka formulir eksternal (Google Forms)';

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
  String get aboutPrivacyHeading => 'Kebijakan Privasi Al-Ribat';

  @override
  String get aboutPrivacyBody =>
      '1. Perlindungan data lokal\nData pribadi Anda adalah milik Anda. Semua aktivitas, suasana hati, dan refleksi disimpan secara lokal di perangkat Anda secara bawaan.\n\n2. Cadangan cloud opsional (Google Drive)\nAnda dapat masuk dengan Google untuk menyimpan cadangan pribadi di folder tersembunyi Google Drive (appDataFolder). Fitur ini sepenuhnya opsional.\n\n3. Asisten cerdas (RibatAI)\nRibatAI berjalan lokal tanpa internet atau melalui Groq Cloud dengan kunci API Anda sendiri yang tersimpan aman di perangkat.\n\n4. Izin yang diperlukan\n• Lokasi: hanya untuk menghitung jadwal salat yang akurat.\n• Notifikasi & alarm: untuk pengingat salat dan aktivitas.\n\n5. Pihak ketiga\nAplikasi bebas iklan dan pelacak, serta hanya menghubungi server luar bila Anda mengaktifkan sinkronisasi atau AI cloud.\n\n6. Pembaruan kebijakan\nVersi terbaru tersedia di al-ribat.netlify.app/privacy.html.';

  @override
  String get aboutTermsBody =>
      '1. Persetujuan\nDengan menggunakan Al-Ribat, Anda menyetujui ketentuan ini.\n\n2. Penggunaan wajar\nAplikasi ini untuk penggunaan pribadi non-komersial. Mohon tidak melakukan rekayasa balik atau mengganggu aplikasi.\n\n3. Tanggung jawab\nKami berupaya menyajikan jadwal salat seakurat mungkin, namun aplikasi disediakan \"sebagaimana adanya\". Perbedaan kecil perhitungan antar wilayah mungkin terjadi.\n\n4. Hak kekayaan intelektual\nSeluruh hak desain dan gagasan dimiliki pengembang Al-Ribat.\n\n5. Dukungan\nUntuk pertanyaan atau kendala, gunakan formulir masukan di dalam aplikasi.';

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
}
