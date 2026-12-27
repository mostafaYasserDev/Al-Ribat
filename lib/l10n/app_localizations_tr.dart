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
  String get actionUndo => 'Geri al';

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
  String get brainDumpTitle => 'Zihin Boşaltma';

  @override
  String get brainDumpInbox => 'Gelen Kutusu';

  @override
  String get brainDumpQuickCapture => 'Hızlı Not';

  @override
  String get brainDumpAction => 'Kaydet';

  @override
  String get projectsTitle => 'Projeler';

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
  String get fontRubik => 'Rubik';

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

  @override
  String get settingsSectionPersonalization => 'Kişiselleştirme';

  @override
  String get settingsSectionPrayer => 'Namaz ve Bildirimler';

  @override
  String get settingsHubPersonalizationSub =>
      'Dil, yazı tipi, sözler ve proje görünürlüğü';

  @override
  String get settingsHubPrayerAlertsSub =>
      'Konum, hesaplama yöntemi ve uyarılar';

  @override
  String get settingsSectionAi => 'Yapay Zeka';

  @override
  String get settingsSectionDataSecurity => 'Veri ve Güvenlik';

  @override
  String get settingsSectionAbout => 'Hakkında';

  @override
  String get settingsAppearanceTitle => 'Görünüm ve Yazı Tipi';

  @override
  String get settingsQuotesTitle => 'İlham Sözleri';

  @override
  String get settingsQuotesSubtitle => 'Hazır ve özel hatırlatmalar';

  @override
  String get settingsPrayerLocationTitle => 'Namaz ve Konum';

  @override
  String get settingsNotificationsTitle => 'Bildirimler ve Odak';

  @override
  String get settingsNotificationsSubtitle => 'Ezan uyarıları ve sessiz mod';

  @override
  String get settingsAiTitle => 'Ribat AI';

  @override
  String get settingsAiSubtitle => 'Sağlayıcı ve gizlilik ayarları';

  @override
  String get settingsSyncTitle => 'Eşitleme ve Yedek';

  @override
  String get settingsSyncSubtitle => 'Google Bulut ve JSON yedekleri';

  @override
  String get settingsAppLockTitle => 'Uygulama Kilidi';

  @override
  String get settingsAppLockSubtitle => 'Verilerini 4 haneli PIN ile koru';

  @override
  String get settingsAboutTitle => 'Ribat Hakkında';

  @override
  String get settingsAboutSubtitle => 'Sürüm, iletişim ve gizlilik politikası';

  @override
  String get settingsLocalBackupLabel => 'Ribat — Yerel Kayıt';

  @override
  String get settingsLocalBackupHint => 'Yerel JSON yedekleme kullanılabilir';

  @override
  String get statusEnabled => 'Açık';

  @override
  String get statusDisabled => 'Kapalı';

  @override
  String get statusActive => 'Açık';

  @override
  String get statusInactive => 'Kapalı';

  @override
  String get settingsLanguageSubtitleSystem =>
      'Cihaz dilini otomatik takip eder';

  @override
  String get settingsLanguageSubtitleRtl => 'Sağdan sola düzen';

  @override
  String get settingsLanguageSubtitleLtr => 'Soldan sağa düzen';

  @override
  String get settingsFontPickFromDevice => 'Cihazdan yazı tipi seç (TTF / OTF)';

  @override
  String get settingsFontPickHint => 'Kendi yazı tipini tüm uygulamaya uygula';

  @override
  String get settingsFontCustomSaved =>
      'Özel yazı tipi yerel olarak kaydedildi';

  @override
  String get settingsFontRemoved => 'Özel yazı tipi kaldırıldı';

  @override
  String get settingsFontError => 'Yazı tipi yüklenemedi. TTF veya OTF olmalı.';

  @override
  String get homeNoPhaseTasksTitle => 'Bu vakit için görev yok';

  @override
  String get homeNoPhaseTasksSubtitle =>
      'Vaktini düzenlemek için bir vird veya görev ekle.';

  @override
  String get homeAddActivityNow => 'Görev ekle';

  @override
  String get homeIndependentTasks => 'Günlük Serbest Görevler';

  @override
  String get homeAllDone => 'Tamamlandı';

  @override
  String get homeAdd => 'Ekle';

  @override
  String get brainDumpSubtitle => 'Aklına gelenleri sırasızca yaz';

  @override
  String homeRibatAfterPrayer(String prayer) {
    return '$prayer Sonrası';
  }

  @override
  String homeRemainingToPrayer(String remaining, String prayer) {
    return '$prayer vaktine $remaining';
  }

  @override
  String homeUntilAdhanLabel(String prayer) {
    return '$prayer vaktine';
  }

  @override
  String homeFromToPrayer(String from, String to) {
    return '$from - $to: ';
  }

  @override
  String homeRemainingShort(String remaining) {
    return '$remaining kaldı';
  }

  @override
  String homePrayerWindowTasks(String prayer) {
    return '$prayer Görevleri';
  }

  @override
  String homeAddToPrayer(String prayer) {
    return '$prayer için ekle';
  }

  @override
  String get statsTitle => 'İstatistikler';

  @override
  String get focusFullScreen => 'Tam ekran';

  @override
  String get focusHistory => 'Geçmiş oturumlar';

  @override
  String get reflectionsNew => 'Yeni not';

  @override
  String get locationManual => 'Manuel';

  @override
  String get locationAutoGps => 'Otomatik GPS';

  @override
  String get accountGoogle => 'Google Hesabı';

  @override
  String get accountCloudConnected => 'Bulut eşitleme bağlı';

  @override
  String get accountTapToConnect => 'Google\'ı bağlamak için dokun';

  @override
  String get homeActivityAdded => 'Görev eklendi';

  @override
  String homeActivityAddedForDay(String date) {
    return '$date için eklendi';
  }

  @override
  String get homeNoPrayerData => 'Bugün için namaz vakti bulunamadı.';

  @override
  String get commonRefresh => 'Yenile';

  @override
  String get projectsBulkAssignTooltip => 'Görevleri projelere dağıt';

  @override
  String get projectsTemplatesTooltip => 'Hazır şablonlar';

  @override
  String projectsCreatedMessage(String name) {
    return '\"$name\" projesi oluşturuldu.';
  }

  @override
  String deleteActivityTitle(String title) {
    return '\"$title\" silinsin mi?';
  }

  @override
  String get deleteActivitySubtitle => 'Bu görevle nasıl devam etmek istersin:';

  @override
  String get deleteSkipTodayTitle => 'Sadece bugün atla';

  @override
  String get deleteSkipTodaySubtitle => 'Bugün gizlenir, yarın geri gelir';

  @override
  String get deleteEndFutureTitle => 'Bugünden itibaren durdur';

  @override
  String get deleteEndFutureSubtitle => 'Geçmiş kayıtlar korunur';

  @override
  String get deleteForeverTitle => 'Kalıcı olarak sil';

  @override
  String get deleteForeverSubtitle => 'Görev ve tüm geçmişi silinir';

  @override
  String get statsGuideTitle => 'İstatistik Rehberi';

  @override
  String get statsGuideRingTitle => 'Haftalık İstikrar Halkası';

  @override
  String get statsGuideRingDesc =>
      'Bu hafta tamamladığın görevlerin oranını gösterir.';

  @override
  String get statsGuideStreakTitle => 'Seri';

  @override
  String get statsGuideStreakDesc =>
      'Üst üste ilerleme kaydettiğin gün sayısı.';

  @override
  String get statsGuideMapTitle => 'Haftalık Nabız ve Namaz Haritası';

  @override
  String get statsGuideMapDesc =>
      'En verimli günlerini ve vakitlerini görmeni sağlar.';

  @override
  String get statsGuideSkipTitle => 'En Çok Atlanan';

  @override
  String get statsGuideSkipDesc =>
      'Bu görevi sadeleştirmek veya başka vakte almak için bir ipucu.';

  @override
  String get focusMiniPaused => 'Duraklatıldı · Büyütmek için dokun';

  @override
  String get focusMiniActive => 'Odak oturumu sürüyor';

  @override
  String get focusZenNoSession => 'Aktif oturum yok';

  @override
  String get focusZenBack => 'Geri dön';

  @override
  String get focusZenPaused => 'Duraklatıldı';

  @override
  String get focusZenActive => 'Odak Modu';

  @override
  String focusZenLinked(String title) {
    return 'Bağlı: $title';
  }

  @override
  String get focusModeUntilPrayer => 'Ezana Kadar';

  @override
  String get focusModeTimer => 'Zamanlayıcı';

  @override
  String get focusModeOpen => 'Serbest odak';

  @override
  String focusModeUntilDesc(String prayer, String time, String remaining) {
    return '$prayer vaktine kadar ($time) · $remaining kaldı';
  }

  @override
  String get focusModeUntilFallback =>
      'Bir sonraki namaza kadar otomatik ayarlanır';

  @override
  String get focusModeTimerDesc => 'Hazır süre seç veya saat ve dakika belirle';

  @override
  String get focusModeOpenDesc => 'Süre sınırı olmadan serbest sayım';

  @override
  String get focusEndTitle => 'Oturumu Bitir';

  @override
  String get focusEndMessage =>
      'Şimdiye kadar geçen süreyi kaydetmek mi yoksa iptal etmek mi istersin?';

  @override
  String get focusEndSave => 'Kaydet ve bitir';

  @override
  String get focusEndSaveSubtitle => 'Tamamlanan süreyi geçmişe ekle';

  @override
  String get focusEndDiscard => 'Kaydetmeden iptal et';

  @override
  String get focusEndKeepGoing => 'Odaklanmaya devam';

  @override
  String get focusResume => 'Devam et';

  @override
  String get focusPause => 'Duraklat';

  @override
  String get focusFinish => 'Bitir';

  @override
  String get focusHistoryTitle => 'Odak Geçmişi';

  @override
  String focusHistoryToday(String duration) {
    return 'Bugün: $duration';
  }

  @override
  String get focusHistoryEmptyTitle => 'Henüz kayıtlı oturum yok';

  @override
  String get focusHistoryEmptySubtitle =>
      'Burada görünmesi için ilk odak oturumunu başlat.';

  @override
  String focusHistoryDeleted(String name) {
    return '\"$name\" oturumu silindi.';
  }

  @override
  String focusTileActualPlanned(String actual, String planned) {
    return 'Yapılan: $actual · Planlanan: $planned';
  }

  @override
  String focusTileDuration(String actual) {
    return 'Süre: $actual';
  }

  @override
  String get focusTileDeleteTooltip => 'Oturumu sil';

  @override
  String get focusCompleteAutoNote => 'Verimli bir odak oturumu tamamlandı';

  @override
  String focusCompleteContextPrefix(String name) {
    return 'Odak: $name';
  }

  @override
  String get focusCompleteTitleTarget => 'Tebrikler! Oturum tamamlandı';

  @override
  String get focusCompleteTitleSaved => 'Oturum kaydedildi';

  @override
  String focusCompleteSummary(String duration, String name) {
    return '\"$name\" üzerinde $duration odaklandın';
  }

  @override
  String focusCompleteLinkedBadge(String title) {
    return '✓ Bağlı: $title';
  }

  @override
  String get focusCompleteLinkButton => 'Bugünkü bir göreve bağla';

  @override
  String focusCompleteMeasurableNote(String unit) {
    return 'Not: Bu görev $unit ile ölçülür; oturum sayaç değişmeden kaydedilir.';
  }

  @override
  String get focusCompleteMoodPrompt =>
      'Bu oturumda nasıl hissettin? (isteğe bağlı)';

  @override
  String get focusCompleteNoteHint => 'Aklına gelen kısa bir not yaz...';

  @override
  String get focusCompleteAddReflection => 'Duygu veya not ekle (isteğe bağlı)';

  @override
  String get reflectionEditHistoryTitle => 'Düzenleme geçmişi';

  @override
  String get reflectionEditHistoryEmpty =>
      'Bu kayıt için önceki düzenleme yok.';

  @override
  String get reflectionFullViewTitle => 'Tam metin';

  @override
  String get reflectionHistoryButton => 'Geçmiş';

  @override
  String get reflectionDeleteTitle => 'Not silinsin mi?';

  @override
  String get reflectionDeleteMessage =>
      'Bu not günlüğünden kaldırılır. Hemen ardından geri alabilirsin.';

  @override
  String get reflectionQuickHint => 'Şimdi bir düşünce veya tefekkür yaz…';

  @override
  String get reflectionCardTodayTitle => 'Bugünkü tefekkürün';

  @override
  String get reflectionCardNoNotes => 'Metin notu eklenmedi.';

  @override
  String get reflectionCardEdit => 'Düzenle';

  @override
  String get reflectionCardEndOfDayTitle => 'Gün sonu tefekkürü';

  @override
  String reflectionCardStreak(int count) {
    return 'Seri: $count';
  }

  @override
  String get reflectionCardMoodPrompt => 'Bugün nasıl hissediyorsun?';

  @override
  String get reflectionCardNotesPrompt =>
      'Bugün neler başardın veya fark ettin?';

  @override
  String get reflectionCardNotesHint =>
      'Başarılarını, şükür anlarını veya öğrendiklerini yaz...';

  @override
  String get reflectionCardSave => 'Kaydet';

  @override
  String get reflectionMoodPickerTitle => 'Duygu seç';

  @override
  String get reflectionMoodPickerHint => 'Bir veya daha fazla seç';

  @override
  String reflectionMoodPickerCount(int selected, int total) {
    return '$total içinden $selected seçildi';
  }

  @override
  String get reflectionMoodPickerClear => 'Temizle';

  @override
  String get reflectionProjectLinkTitle => 'Notu projeye bağla';

  @override
  String get reflectionProjectUnlink => 'Proje bağlantısını kaldır';

  @override
  String get reflectionProjectLinkedBadge => 'Şu an bağlı ✓';

  @override
  String get projectCreateAction => 'Oluştur';

  @override
  String get projectNameHint => 'Proje adı (örn. Kur\'an Hedefi)…';

  @override
  String get projectDescHint => 'Açıklama veya hedef (isteğe bağlı)';

  @override
  String get projectIconColorLabel => 'Simge ve Renk';

  @override
  String get moodHappy => 'Mutlu';

  @override
  String get moodCalm => 'Sakin';

  @override
  String get moodGrateful => 'Şükreden';

  @override
  String get moodExcited => 'Heyecanlı';

  @override
  String get moodTired => 'Yorgun';

  @override
  String get moodStressed => 'Gergin';

  @override
  String get moodSad => 'Üzgün';

  @override
  String get moodPeaceful => 'Huzurlu';

  @override
  String get moodReverent => 'Huşu Dolu';

  @override
  String get moodOptimistic => 'Umutlu';

  @override
  String get moodDistracted => 'Dağınık';

  @override
  String get moodRegretful => 'Pişman';

  @override
  String get reflectionPrompt1 =>
      'Bugün Allah\'a en çok şükrettiğin nimet nedir?';

  @override
  String get reflectionPrompt2 =>
      'Namazlar arasında en çok huzur bulduğun an hangisiydi?';

  @override
  String get reflectionPrompt3 =>
      'Bugün öğrendiğin ve hep hatırlamak istediğin şey nedir?';

  @override
  String get reflectionPrompt4 => 'Bu günlerde kalbinde en çok hangi dua var?';

  @override
  String get reflectionPrompt5 =>
      'Yarını Allah\'ın rızasına nasıl daha yakın kılabilirsin?';

  @override
  String get reflectionEntryOptionsTitle => 'Tefekkür seçenekleri';

  @override
  String get reflectionEntryPin => 'Sabitle';

  @override
  String get reflectionEntryUnpin => 'Sabitlemeyi kaldır';

  @override
  String get reflectionEntryCopy => 'Metni kopyala';

  @override
  String get reflectionEntryShare => 'Paylaş';

  @override
  String get reflectionEntryCopied => 'Tefekkür kopyalandı.';

  @override
  String get reflectionEntryCopiedForShare => 'Paylaşım için kopyalandı.';

  @override
  String get reflectionEntryMoodLogOnly => 'Duygu kaydı';

  @override
  String get reflectionEditorNewAutosave => 'Yeni tefekkür · Otomatik kayıt';

  @override
  String reflectionEditorPrayerPrefix(Object phase) {
    return '$phase vakti';
  }

  @override
  String get reflectionEditorBackTooltip => 'Geri dön ve kaydet';

  @override
  String get reflectionEditorPinTooltip => 'Üste sabitle';

  @override
  String get reflectionEditorHistorySubtitle => 'Önceki sürümleri görüntüle';

  @override
  String get reflectionEditorDeleteTitle => 'Tefekkürü sil';

  @override
  String get reflectionEditorDeleteSubtitle => 'Kalıcı olarak kaldır';

  @override
  String get reflectionEditorDeleted => 'Tefekkür silindi.';

  @override
  String get reflectionEditorTitleHint => 'Başlık (isteğe bağlı)';

  @override
  String get reflectionEditorBodyHint => 'Tefekkürünü sakince yaz…';

  @override
  String reflectionEditorMoodsCount(Object count) {
    return 'Duygular ($count)';
  }

  @override
  String get reflectionEditorAddMood => 'Duygu ekle';

  @override
  String get reflectionEditorProjectSelected => 'Proje ✓';

  @override
  String get reflectionEditorLinkProject => 'Proje bağla';

  @override
  String get reflectionEditorSaving => 'Kaydediliyor…';

  @override
  String get reflectionEditorEditing => 'Düzenleniyor…';

  @override
  String get reflectionEditorSaved => 'Kaydedildi';

  @override
  String reflectionEditorWordCount(int count) {
    return '$count kelime';
  }

  @override
  String get reflectionStarterPrompt1 => 'Bugün şükrettiğiniz bir nimet nedir?';

  @override
  String get reflectionStarterPrompt2 =>
      'Bugün dikkatinizi çeken bir ders veya düşünce';

  @override
  String get reflectionStarterPrompt3 =>
      'Şu an kalbinizdeki bir dua veya niyet';

  @override
  String get reflectionShareTitle => 'Tefekkürü paylaş';

  @override
  String get reflectionShareSubtitle =>
      'Şık bir kart tasarla veya düzenli metin olarak kopyala';

  @override
  String get reflectionShareStyleCream => 'Sıcak Kâğıt';

  @override
  String get reflectionShareStyleEmerald => 'Ribat Zümrüt';

  @override
  String get reflectionShareStyleMidnight => 'Gece Sükûneti';

  @override
  String get reflectionShareStyleMood => 'Ruh Hali Rengi';

  @override
  String get reflectionShareStyleMinimal => 'Sade Minimal';

  @override
  String get reflectionShareRatioAuto => 'Otomatik';

  @override
  String get reflectionShareRatioSquare => 'Kare 1:1';

  @override
  String get reflectionShareRatioStory => 'Hikâye 9:16';

  @override
  String get reflectionShareShowTitle => 'Başlık';

  @override
  String get reflectionShareShowDate => 'Tarih';

  @override
  String get reflectionShareShowPrayer => 'Namaz';

  @override
  String get reflectionShareShowMood => 'Ruh Hali';

  @override
  String get reflectionShareShowProject => 'Proje';

  @override
  String get reflectionShareShowBrand => 'Ribat imzası';

  @override
  String get reflectionShareAsImageBtn => 'PNG görseli olarak paylaş';

  @override
  String get reflectionShareAsTextBtn => 'Metin paylaş';

  @override
  String get reflectionShareCopyTextBtn => 'Metni kopyala';

  @override
  String get reflectionShareImageErr =>
      'Bu cihazda kart görseli oluşturulamadı.';

  @override
  String get reflectionSharePreviewSection => 'Canlı önizleme';

  @override
  String get reflectionShareTemplateSection => 'Şablon ve boyut';

  @override
  String get reflectionSharePrivacySection => 'Paylaşımda göster';

  @override
  String get reflectionHistoryViewModeTitle => 'Görünüm düzeni';

  @override
  String get reflectionHistorySearchHint =>
      'Notlarda, başlıklarda, projelerde veya namazda ara…';

  @override
  String reflectionHistorySearchCount(Object count) {
    return 'Sonuç: $count';
  }

  @override
  String get reflectionHistoryFilterAll => 'Tümü';

  @override
  String get reflectionHistoryFilterPinned => 'Sabitlenen';

  @override
  String get reflectionHistorySectionOther => 'Diğerleri';

  @override
  String get reflectionHistoryNoResults => 'Eşleşen sonuç bulunamadı.';

  @override
  String get reflectionHistoryClearSearch => 'Aramayı temizle';

  @override
  String get reflectionHistoryEmptyTitle =>
      'Başlamak için yukarıdan \"Tefekkür yaz\"a dokun';

  @override
  String get reflectionHistoryEmptySubtitle =>
      'Namaz vakitlerine bağlı günlük tefekkürlerin için sakin bir alan.';

  @override
  String get reflectionViewGrid => 'Izgara';

  @override
  String get reflectionViewGridSub => 'İki sütunlu yan yana kartlar';

  @override
  String get reflectionViewList => 'Liste';

  @override
  String get reflectionViewListSub => 'Rahat okuma için tam genişlik kartlar';

  @override
  String get reflectionViewTimeline => 'Zaman çizelgesi';

  @override
  String get reflectionViewTimelineSub =>
      'Günlere ve namaz vakitlerine göre sıralı';

  @override
  String get reflectionViewCompact => 'Kompakt';

  @override
  String get reflectionViewCompactSub => 'Gruplanmış listede hızlı başlıklar';

  @override
  String get reflectionDefaultLabel => 'Tefekkür';

  @override
  String get dayToday => 'Bugün';

  @override
  String get dayYesterday => 'Dün';

  @override
  String get brainDumpCloseTooltip => 'Kapat';

  @override
  String get brainDumpTabCapture => 'Hızlı not';

  @override
  String get brainDumpTabInbox => 'Gelen kutusu';

  @override
  String brainDumpTabInboxCount(Object count) {
    return 'Gelen kutusu ($count)';
  }

  @override
  String get brainDumpHint =>
      'Aklındaki her şeyi düzensizce yaz…\nÖrn: İkindiden sonra Ahmet\'i ara, yarın şarj aleti al, yeni video fikri';

  @override
  String get brainDumpEmptyWarning => 'Önce aklındakileri yaz.';

  @override
  String get brainDumpSavedInbox => 'Gelen kutusuna kaydedildi.';

  @override
  String get brainDumpTriageEmptyWarning =>
      'Sınıflandırmak için en az bir kelime yaz.';

  @override
  String get brainDumpTriageUnclearWarning => 'Lütfen daha net bir metin yaz.';

  @override
  String brainDumpAppliedAll(Object count) {
    return '$count öğe başarıyla ayrıştırıldı ve eklendi ✨';
  }

  @override
  String brainDumpApprovedSingle(Object title) {
    return '«$title» eklendi ✓';
  }

  @override
  String brainDumpApprovedCount(Object count) {
    return '$count öğe eklendi ✓';
  }

  @override
  String get brainDumpTimeNow => 'Şimdi';

  @override
  String brainDumpTimeMinsAgo(Object count) {
    return '$count dk önce';
  }

  @override
  String brainDumpTimeHoursAgo(Object count) {
    return '$count sa önce';
  }

  @override
  String get brainDumpBtnSave => 'Kaydet';

  @override
  String get brainDumpBtnAnalyzing => 'Ayrıştırılıyor…';

  @override
  String get brainDumpBtnSmartTriageAi => 'Akıllı ayrıştır (AI)';

  @override
  String get brainDumpBtnSmartTriage => 'Akıllı ayrıştır';

  @override
  String brainDumpSuggestionsTitle(Object count) {
    return 'Önerilen dağılım ($count)';
  }

  @override
  String get brainDumpSourceAi => 'Yapay zekâ';

  @override
  String get brainDumpSourceFallback => 'Yerel (AI yok)';

  @override
  String get brainDumpSourceLocal => 'Hızlı yerel ayrıştırma';

  @override
  String get brainDumpBtnApplying => 'Ekleniyor…';

  @override
  String brainDumpBtnApplyAll(Object count) {
    return 'Tümünü onayla ve ekle ($count)';
  }

  @override
  String get brainDumpInboxEmptyTitle => 'Gelen kutusu boş';

  @override
  String get brainDumpInboxEmptySubtitle =>
      'Hızlı not sekmesinde geçici kaydettiğin her şey burada toplanır.';

  @override
  String brainDumpInboxTriageAll(Object count) {
    return 'Tümünü birlikte ayrıştır ($count)';
  }

  @override
  String get brainDumpInboxDeleted => 'Öğe silindi.';

  @override
  String get brainDumpInboxApprove => 'Onayla';

  @override
  String get brainDumpInboxTriage => 'Ayrıştır';

  @override
  String get brainDumpEditSavedTitle => 'Kayıtlı metni düzenle';

  @override
  String get triageNoPrayer => 'Namazsız';

  @override
  String get triageNoPrayerLong => 'Namaza bağlı değil';

  @override
  String triageBeforePrayer(Object phase) {
    return '$phase öncesi';
  }

  @override
  String triageAfterPrayer(Object phase) {
    return '$phase sonrası';
  }

  @override
  String get triageScheduleDaily => 'Günlük';

  @override
  String get triageScheduleWeekly => 'Haftalık';

  @override
  String triageScheduleWeeklyCount(Object count) {
    return 'Haftalık ($count)';
  }

  @override
  String get triageScheduleWeeklyPick => 'Haftalık (gün seç)';

  @override
  String get triageScheduleMonthly => 'Aylık';

  @override
  String get triageScheduleOpen => 'Açık';

  @override
  String get triageScheduleOpenLong => 'Açık (tarihsiz)';

  @override
  String get triageScheduleTomorrow => 'Yarın';

  @override
  String get triageScheduleTodayOnce => 'Bugün (tek sefer)';

  @override
  String get triageScheduleTomorrowOnce => 'Yarın (tek sefer)';

  @override
  String get triageProjectLabel => 'Proje';

  @override
  String get triageNoProject => 'Proje yok';

  @override
  String get triageCreateProject => 'Yeni proje oluştur';

  @override
  String get triageProjectNameHint => 'Proje adı…';

  @override
  String get triageEditTextTitle => 'Metni düzenle';

  @override
  String get triageEditTextHint => 'Metin yaz…';

  @override
  String get weekdaySatShort => 'C';

  @override
  String get weekdaySunShort => 'P';

  @override
  String get weekdayMonShort => 'P';

  @override
  String get weekdayTueShort => 'S';

  @override
  String get weekdayWedShort => 'Ç';

  @override
  String get weekdayThuShort => 'P';

  @override
  String get weekdayFriShort => 'C';

  @override
  String focusStartRibatTitle(Object context) {
    return 'Ribat: $context';
  }

  @override
  String focusStartUntilPrayerTitle(Object prayer) {
    return '$prayer vaktine kadar odaklan';
  }

  @override
  String get focusStartSessionDefault => 'Odaklanma oturumu';

  @override
  String focusStartPomodoroPrefix(Object context) {
    return 'Pomodoro: $context';
  }

  @override
  String get focusStartPomodoroDefault => 'Pomodoro odağı';

  @override
  String get focusStartOpenDefault => 'Serbest odak';

  @override
  String get focusStartButton => 'Şimdi odaklanmaya başla';

  @override
  String get focusTodaySummaryEmpty => 'Bugün henüz odaklanma oturumu yok';

  @override
  String focusTodaySummaryCount(Object count, Object minutes) {
    return 'Bugün: $count oturum · $minutes dk odak';
  }

  @override
  String get focusLinkButtonDefault => 'Oturumu görev veya projeye bağla';

  @override
  String focusLinkTasksTab(Object count) {
    return 'Bugün ($count)';
  }

  @override
  String focusLinkProjectsTab(Object count) {
    return 'Projeler ($count)';
  }

  @override
  String get focusLinkNoTasks => 'Bugün için kayıtlı görev yok';

  @override
  String get focusLinkNoProjects => 'Henüz proje eklenmedi';

  @override
  String focusLinkGoalPrefix(Object target, Object unit) {
    return 'Hedef: $target $unit';
  }

  @override
  String get focusLinkGoalTimeHint => ' (otomatik süre takibi)';

  @override
  String get focusLinkGoalLogHint => ' (geçmişe kaydedilir)';

  @override
  String get focusLinkDailyTaskFallback => 'Günlük görev';

  @override
  String focusLinkProjectCountOne(Object count) {
    return '$count bağlı görev';
  }

  @override
  String focusLinkProjectCountMany(Object count) {
    return '$count bağlı görev';
  }

  @override
  String get focusLinkedProjectLabel => 'Bağlı proje';

  @override
  String get focusLinkedTaskLabel => 'Bağlı görev';

  @override
  String get focusUnlinkTooltip => 'Bağlantıyı kaldır';

  @override
  String get focusPreset15m => '15dk';

  @override
  String get focusPreset25mPomo => '25dk Pomodoro';

  @override
  String get focusPreset45m => '45dk';

  @override
  String get focusPreset1h => '1sa';

  @override
  String get focusPreset1h30m => '1sa 30dk';

  @override
  String get focusPreset2h => '2sa';

  @override
  String get focusCustomDurationTitle => 'Oturum süresini ayarla';

  @override
  String get focusUnitHours => 'Saat';

  @override
  String get focusUnitMinutes => 'Dakika';

  @override
  String get focusUnitSeconds => 'Saniye';

  @override
  String get focusApplyDuration => 'Süreyi uygula';

  @override
  String get focusCustomizeDurationBtn => 'Saat, dakika ve saniye seç';

  @override
  String get focusHeaderActiveDefault => 'Odaklanma oturumu sürüyor';

  @override
  String focusHeaderUntilPrayer(Object prayer) {
    return '$prayer namazına kadar odak';
  }

  @override
  String get focusHeaderUntilAdhan => 'Ezana kadar odak';

  @override
  String get focusHeaderOpenStopwatch => 'Serbest kronometre';

  @override
  String get focusHeaderPomodoroSmart =>
      'Akıllı Pomodoro (25dk odak + 5dk mola)';

  @override
  String get focusHeaderCustomTimer => 'Özel zamanlayıcı';

  @override
  String get focusSubOpenActive =>
      'Serbest süre — görevi bitirene kadar odaklan';

  @override
  String get focusSubPausedHint => 'Devam etmek için devam et\'e dokun';

  @override
  String get focusSubActiveNow => 'Oturum şu an aktif';

  @override
  String focusSubAdhanDuration(Object duration, Object time) {
    return 'Ezan $time · Süre: $duration';
  }

  @override
  String get focusSubOpenIdle => 'Sınır olmadan geçen süreyi sayar';

  @override
  String focusSubSelectedDuration(Object duration) {
    return 'Seçilen süre: $duration';
  }

  @override
  String focusShortHour(Object n) {
    return '$n sa';
  }

  @override
  String focusShortMinute(Object n) {
    return '$n dk';
  }

  @override
  String focusShortSecond(Object n) {
    return '$n sn';
  }

  @override
  String get statsYourConsistency => 'İstikrar';

  @override
  String get statsWeeklyConsistencyTitle => 'Haftalık istikrar oranı';

  @override
  String get statsNoDueThisWeek => 'Bu hafta planlanmış görev yok';

  @override
  String statsDoneOfDue(Object done, Object due) {
    return '$due görevden $done tanesi tamamlandı';
  }

  @override
  String statsStreakDays(Object count) {
    return 'Seri: $count gün';
  }

  @override
  String get statsSmartInsightsTitle => 'Akıllı özet';

  @override
  String statsMostProductiveTime(Object phase) {
    return 'En bereketli ve verimli vakit: $phase';
  }

  @override
  String statsMostSkippedHint(Object title) {
    return 'En çok atlanan: «$title» — hedefi küçültmeyi veya vaktini değiştirmeyi dene';
  }

  @override
  String get statsWeeklyPulseTitle => 'Haftanın nabzı';

  @override
  String get statsWeeklyActivitiesTitle => 'Haftalık etkinlikler';

  @override
  String statsMonthPrefix(Object count) {
    return 'Bu ay: $count';
  }

  @override
  String get statsFocusMinutesTitle => 'Odak dakikaları';

  @override
  String statsSessionsCompleted(Object count) {
    return '$count oturum tamamlandı';
  }

  @override
  String get statsMonthlyReflectionsTitle => 'Aylık tefekkürler';

  @override
  String get statsMonthlyReflectionsSub => 'Yazım ve değerlendirme';

  @override
  String get statsIndependentTitle => 'Serbest görevler';

  @override
  String get statsIndependentSub => 'Namaz vakti dışında';

  @override
  String get statsPrayerDistributionTitle => 'Namaz vakitlerine göre dağılım';

  @override
  String get statsScopeProjects => 'Projeler';

  @override
  String get statsScopeActivities => 'Etkinlikler';

  @override
  String get statsNoProjectsTitle => 'Henüz proje yok';

  @override
  String get statsNoProjectsSub =>
      'İstatistikleri görmek için proje oluştur veya görev bağla.';

  @override
  String statsProjectWeeklySummary(Object done, Object due, Object total) {
    return '$total görev • Bu hafta $done/$due';
  }

  @override
  String statsProjectMonthlyTotal(Object count) {
    return 'Aylık toplam: $count tamamlama';
  }

  @override
  String get statsProjectGroupsDistribution => 'Gruplara göre dağılım';

  @override
  String get statsNoActivitiesTitle => 'Henüz etkinlik yok';

  @override
  String get statsNoActivitiesSub =>
      'Detaylı istatistikler için bir etkinlik veya alışkanlık ekle.';

  @override
  String get statsSearchActivityHint => 'Etkinlik adıyla ara...';

  @override
  String get statsSearchActivityShortHint => 'Etkinlik ara…';

  @override
  String get statsNoMatchingActivitiesTitle => 'Eşleşen etkinlik bulunamadı';

  @override
  String get statsNoMatchingActivitiesSub =>
      'Farklı kelimeler dene veya aramayı temizle.';

  @override
  String statsActivityWeeklyDone(Object done, Object due) {
    return 'Bu hafta $done/$due tamamlandı';
  }

  @override
  String statsTotalCompletedAllTime(Object count) {
    return 'Toplam tamamlama: $count';
  }

  @override
  String statsTotalSkippedAllTime(Object count) {
    return 'Atlanan: $count';
  }

  @override
  String get statsWeeklyNumericProgress => 'Bu haftaki sayısal ilerleme';

  @override
  String get projectGroupAddTitle => 'Grup veya alan ekle';

  @override
  String get projectGroupNameLabel => 'Grup adı *';

  @override
  String get projectGroupNameHint => 'Örn: Teknik, Pazarlama...';

  @override
  String get projectGroupDescLabel => 'Açıklama (isteğe bağlı)';

  @override
  String get projectGroupDescHint =>
      'Örn: Yazılım ve geliştirmeye dair her şey...';

  @override
  String get projectGroupAdding => 'Ekleniyor…';

  @override
  String get projectGroupAddBtn => 'Ekle';

  @override
  String get projectRenameEmptyErr => 'Lütfen yeni proje adını gir.';

  @override
  String get projectRenameDuplicateErr => 'Bu adda başka bir proje zaten var.';

  @override
  String get projectRenameFailedErr =>
      'Proje adı değiştirilemedi. Tekrar dene.';

  @override
  String get projectRenameTitle => 'Proje adını düzenle';

  @override
  String get projectRenameNewLabel => 'Yeni ad';

  @override
  String get projectRenameSaving => 'Kaydediliyor…';

  @override
  String get projectDeleteWithTasksDone => 'Proje ve tüm görevleri silindi.';

  @override
  String get projectDeleteKeepTasksDone =>
      'Proje silindi; görevler genel olarak korundu.';

  @override
  String projectDeleteTitle(Object name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get projectDeleteChooseMsg =>
      'Bu projenin görevleriyle ne yapılacağını seç:';

  @override
  String get projectDeleteKeepTasksBtn => 'Projeyi sil ve görevleri ayır';

  @override
  String get projectDeleteDeleting => 'Siliniyor…';

  @override
  String get projectDeleteAllTasksBtn => 'Projeyi tüm görevleriyle sil';

  @override
  String get activityRepOnce => 'Tek sefer';

  @override
  String get activityRepOpenLong => 'Açık (tamamlanana kadar)';

  @override
  String get activityUndoDone => 'Tamamlamayı geri al';

  @override
  String get activityMarkDone => 'Tamamlandı';

  @override
  String get activityAddProgress => 'İlerleme ekle';

  @override
  String get activityUnskip => 'Atlamayı geri al';

  @override
  String get activitySkipToday => 'Bugünü atla';

  @override
  String get activityEdit => 'Etkinliği düzenle';

  @override
  String get activityDelete => 'Etkinliği sil';

  @override
  String activityDoneSnack(Object title) {
    return '\"$title\" tamamlandı ✓';
  }

  @override
  String activityUndoneSnack(Object title) {
    return '\"$title\" geri alındı';
  }

  @override
  String activityProgressAddedSnack(Object title, Object unit, Object value) {
    return '\"$title\" hedefine $value $unit eklendi';
  }

  @override
  String activitySkippedTodaySnack(Object title) {
    return '«$title» bugünlük atlandı.';
  }

  @override
  String activityStoppedFutureSnack(Object title) {
    return '«$title» sonraki günler için durduruldu.';
  }

  @override
  String activityDeletedSnack(Object title) {
    return '«$title» silindi.';
  }

  @override
  String get activityFreeTask => 'Serbest etkinlik';

  @override
  String get activityNewTitle => 'Yeni etkinlik';

  @override
  String get activityTemplatesBtn => 'Şablonlar';

  @override
  String activityAddPastNotice(Object date) {
    return 'Bu etkinlik $date kaydına eklenecek';
  }

  @override
  String activityAddFutureNotice(Object date) {
    return 'Bu etkinlik $date tarihinde başlayacak';
  }

  @override
  String get activityTitleHint => 'Etkinlik veya görev adı…';

  @override
  String get activityNotesHint => 'Ek not veya niyet (isteğe bağlı)';

  @override
  String get activitySectionPrayerTime => 'Namaz ve zamanlama';

  @override
  String get activityAfterPrayer => 'Namazdan sonra';

  @override
  String get activityBeforePrayer => 'Namazdan önce';

  @override
  String get activityFreeTimeTitle => 'Serbest etkinlik saati';

  @override
  String get activitySectionRepeat => 'Tekrar sıklığı';

  @override
  String get activitySectionExtra => 'Ek seçenekler';

  @override
  String get activityMeasurableTitle => 'Ölçülebilir sayısal hedef';

  @override
  String get activityMeasurableSub => 'Örn: 20 sayfa, 15 dakika';

  @override
  String get activityCustomReminderTitle => 'Özel hatırlatıcı';

  @override
  String get activityCustomReminderTimeTitle => 'Özel hatırlatıcı saati';

  @override
  String activityCustomReminderValue(Object time) {
    return 'Saat $time  (düzenle)';
  }

  @override
  String get activityLinkProjectTitle => 'Projeye bağla';

  @override
  String get activityAppearanceTitle => 'Simge ve renk';

  @override
  String get activityOpenRepeatDesc =>
      'Açık görev — tamamlanana kadar her gün görünür';

  @override
  String activityOnceRepeatDate(Object date) {
    return 'Görüneceği tarih: $date';
  }

  @override
  String get wordBefore => 'Önce';

  @override
  String get wordAfter => 'Sonra';

  @override
  String projectRenamedSnack(Object name) {
    return 'Proje adı «$name» olarak güncellendi.';
  }

  @override
  String get projectNotFound => 'Proje bulunamadı veya silinmiş.';

  @override
  String get projectAddExistingTasks => 'Mevcut görevleri ekle';

  @override
  String get projectDeleteMenuLabel => 'Projeyi sil';

  @override
  String get projectEmptyGroupsTitle => 'Bu projede henüz grup yok';

  @override
  String get projectEmptyGroupsSub =>
      'Görevleri düzenlemek için ilk grubunu ekle';

  @override
  String get projectGeneralTasks => 'Genel görevler';

  @override
  String get projectGeneralTasksSub =>
      'Belirli bir gruba bağlı olmayan görevler';

  @override
  String projectTaskAddedTo(Object target) {
    return 'Görev $target bölümüne eklendi.';
  }

  @override
  String projectGroupRenamedSnack(Object name) {
    return 'Grup adı «$name» oldu';
  }

  @override
  String get projectGroupDeletedSnack =>
      'Grup silindi; görevler Genel\'e taşındı.';

  @override
  String get projectGroupEditTitle => 'Grup adını düzenle';

  @override
  String get projectGroupNewNameHint => 'Yeni grup adı…';

  @override
  String get projectGroupDeleteTooltip => 'Grubu sil (görevleri koru)';

  @override
  String get projectAddNewGroupCard => 'Yeni grup veya alan ekle';

  @override
  String get bulkAssignPickProjectErr => 'Önce bir proje seç veya yeni ad yaz.';

  @override
  String get bulkAssignPickTaskErr => 'Taşımak için en az bir görev seç.';

  @override
  String bulkAssignDoneSnack(Object count, Object project) {
    return '$count görev «$project» projesine taşındı.';
  }

  @override
  String get bulkAssignTitle => 'Görevleri projeye dağıt';

  @override
  String get bulkAssignSubtitle => 'Geçmişi koruyarak görevleri topluca taşı';

  @override
  String get bulkAssignTargetProject => 'Hedef proje';

  @override
  String get bulkAssignNewProject => 'Yeni proje';

  @override
  String get bulkAssignNewProjectHint => 'Yeni proje adı (örn: Kur\'an Ezberi)';

  @override
  String get bulkAssignGroupLabel => 'Proje içindeki grup';

  @override
  String get bulkAssignSearchHint => 'Görev veya proje ara...';

  @override
  String get bulkAssignClearUnassigned => 'Sınıfsızları temizle';

  @override
  String bulkAssignUnassignedCount(Object count) {
    return 'Sınıfsız ($count)';
  }

  @override
  String get bulkAssignClearAll => 'Tümünü kaldır';

  @override
  String get bulkAssignSelectAll => 'Tümünü seç';

  @override
  String bulkAssignSelectedCount(Object count) {
    return '$count seçili';
  }

  @override
  String get bulkAssignEmpty => 'Şu an taşınabilecek görev yok';

  @override
  String get bulkAssignMoving => 'Taşınıyor...';

  @override
  String get bulkAssignChooseTasks => 'Taşınacak görevleri seç';

  @override
  String bulkAssignMoveCount(Object count) {
    return '($count) görevi projeye taşı';
  }

  @override
  String get tplFilterLinkedPrayer => 'Namaza bağlı';

  @override
  String get tplFilterMeasurable => 'Hedefli';

  @override
  String get tplFilterPeriodic => 'Haftalık ve Aylık';

  @override
  String get tplTitle => 'Hazır etkinlik şablonları';

  @override
  String get tplSubtitle => 'Kolayca başlamak için bir şablon seç veya düzenle';

  @override
  String get tplSearchHint => 'Vird, sünnet, derin odak, sadaka, uyku ara...';

  @override
  String get tplNoResults => 'Eşleşen şablon bulunamadı';

  @override
  String get tplFreeTaskBadge => 'Serbest görev';

  @override
  String get tplCatWorship => 'İbadet ve Zikir';

  @override
  String get tplCatSelfDev => 'Kişisel gelişim';

  @override
  String get tplCatDigitalCalm => 'Dijital sakinlik ve uyku';

  @override
  String get tplCatHealth => 'Sağlık ve spor';

  @override
  String get tplCatFinance => 'Finans ve sadaka';

  @override
  String get tplCatDiet => 'Beslenme ve diyet';

  @override
  String get tplCatRelations => 'İlişkiler';

  @override
  String get tplCatBodyCare => 'Kişisel bakım';

  @override
  String get tplCatQuitHabits => 'Kötü alışkanlıkları bırakma';

  @override
  String get tplCatHome => 'Ev';

  @override
  String get tplCatLifestyle => 'Yaşam tarzı';

  @override
  String get prayerMethodMwl => 'Dünya İslam Birliği (MWL)';

  @override
  String get prayerMethodEgyptian => 'Mısır Genel Kurumu';

  @override
  String get prayerMethodEgyptianShort => 'Mısır';

  @override
  String get prayerMethodKarachi => 'Karaçi İslam Bilimleri Üniv.';

  @override
  String get prayerMethodKarachiShort => 'Karaçi';

  @override
  String get prayerMethodUmmAlQura => 'Ümmü\'l-Kura';

  @override
  String get prayerMethodDubai => 'Dubai';

  @override
  String get locGpsDisabled => 'GPS kapalı. Açın veya manuel moda geçin.';

  @override
  String get locDesktopApprox =>
      'Masaüstü için yaklaşık otomatik konum açıldı.';

  @override
  String get locUnavailableUseManual =>
      'Konum servisi burada yok; manuel modu kullanın.';

  @override
  String get locPermissionDeniedForever =>
      'Konum izni kalıcı olarak reddedildi. Uygulama ayarlarından açın.';

  @override
  String get locPermissionDenied => 'Konum izni verilmedi.';

  @override
  String locUpdatedCoords(Object lat, Object lon) {
    return 'Konum güncellendi ($lat, $lon); yöntem ve mezhep korundu.';
  }

  @override
  String get locUpdatedSchedule => 'Namaz vakitleri yenilendi.';

  @override
  String get locSearchNotFound =>
      'Konum bulunamadı. Şehir, ilçe veya ülke deneyin.';

  @override
  String get locSearchFailed => 'Konum aranamadı. Tekrar deneyin.';

  @override
  String locSetSnack(Object label, Object method) {
    return 'Konum ayarlandı: $label • $method';
  }

  @override
  String get locSourceHeader => 'Konum kaynağı';

  @override
  String get locModeAuto => 'Otomatik (GPS)';

  @override
  String get locModeManual => 'Manuel';

  @override
  String get locAsrMadhabHeader => 'İkindi namazı mezhebi';

  @override
  String get locMadhabShafi => 'Şafii / Standart';

  @override
  String get locMadhabHanafi => 'Hanefi';

  @override
  String get locMadhabFooter =>
      'Sadece ikindi vaktini etkiler (Hanefi mezhebinde biraz daha geç girer).';

  @override
  String get locMethodHeader => 'Hesaplama yöntemi';

  @override
  String get locMethodFooter =>
      'Yöntemler her bölgede kullanılan fecir ve yatsı açılarına göre değişir.';

  @override
  String locCurrentCoords(Object lat, Object lon) {
    return 'Mevcut koordinatlar: $lat, $lon';
  }

  @override
  String get locAutoHint =>
      'Konum veya ağ olduğunda vakitler otomatik güncellenir.';

  @override
  String get locRefreshBtn => 'Yenile';

  @override
  String get locNoCityWarning =>
      'Henüz şehir seçilmedi — geçici varsayılan kullanılıyor. Şehrinizi arayın.';

  @override
  String get locSearchHint => 'Şehir veya semt ara (örn: İstanbul, Türkiye)';

  @override
  String get locSearching => 'Aranıyor…';

  @override
  String get locSearchBtn => 'Ara';

  @override
  String get locPopularCitiesBtn => 'Popüler şehirler';

  @override
  String get locPickResultLabel => 'Uygun sonucu seç:';

  @override
  String get notifPlatformUnsupported =>
      'Yerel bildirimler yalnızca Android, iOS ve macOS\'ta desteklenir.';

  @override
  String get notifPermissionNeeded =>
      'Uyarıları açmak için sistem ayarlarından bildirim izni verin.';

  @override
  String get notifSectionTitle => 'Bildirimler';

  @override
  String get notifEnableTitle => 'Bildirimleri etkinleştir';

  @override
  String get notifEnableSubSupported =>
      'Ezan ve namaza bağlı etkinlik hatırlatmaları';

  @override
  String get notifEnableSubUnsupported =>
      'Android, iOS ve macOS\'ta kullanılabilir';

  @override
  String get notifPhasePromptsTitle => 'Namaz sonrası hatırlatmalar';

  @override
  String get notifPhasePromptsSub =>
      'Namazdan sonra etkinliğini seçmen için nazik uyarı';

  @override
  String get notifExactAlarmTitle => 'Tam zamanlı alarm izni';

  @override
  String get notifExactAlarmSub =>
      'Android\'de ezan uyarılarının tam vaktinde gelmesini sağlar';

  @override
  String get notifGranted => 'Verildi';

  @override
  String get notifNeedsEnable => 'İzin gerekli';

  @override
  String get notifBatteryTitle => 'Pil optimizasyonu muafiyeti';

  @override
  String get notifBatterySub =>
      'Sistemin arka plan bildirimlerini durdurmasını önler';

  @override
  String get notifEnabled => 'Açık';

  @override
  String get notifDisabled => 'Kapalı';

  @override
  String get notifPrepHeader => 'Namaz öncesi hazırlık';

  @override
  String get notifQuietModeTitle => 'Namaz öncesi sakin mod';

  @override
  String get notifQuietModeSub =>
      'Vakit girmeden zihinsel hazırlık hatırlatması gönder';

  @override
  String get notifLeadLabel => 'Namazdan önce uyar';

  @override
  String notifMinutesValue(Object n) {
    return '$n dk';
  }

  @override
  String notifMinShort(Object n) {
    return '$n dk';
  }

  @override
  String get notifWindowHeader => 'Namaz aralığı';

  @override
  String get notifSlotDurationTitle => 'Varsayılan namaz süresi';

  @override
  String get notifSlotDurationFooter =>
      'Planlı görevlerin «namazdan sonra» uyarıları için kullanılır (varsayılan 20 dk).';

  @override
  String get notifReliabilityHeader => 'Arka plan güvenilirliği';

  @override
  String get notifBatteryExemptTitle => 'Pil tasarrufundan muaf tut';

  @override
  String get notifBatteryExemptSub =>
      'Xiaomi, Huawei ve Oppo\'da vakit uyarılarının gecikmemesi için önemlidir';

  @override
  String get notifBatteryMobileOnly =>
      'Pil ayarları mobil cihazlarda (Android / iOS) kullanılabilir.';

  @override
  String get notifOpenSettingsFailed =>
      'Uygulama ayarları açılamadı. Cihaz ayarlarından elle açın.';

  @override
  String get notifOpenSettingsUnavailable =>
      'Bu cihazda uygulama ayarları açılamadı.';

  @override
  String get lockTimeoutImmediate => 'Anında';

  @override
  String lockTimeoutSec(Object n) {
    return '$n sn';
  }

  @override
  String lockTimeoutMin(Object n) {
    return '$n dk';
  }

  @override
  String lockTooManyAttempts(Object sec) {
    return 'Çok fazla hatalı deneme. $sec saniye bekle.';
  }

  @override
  String get lockWrongCurrentPin => 'Mevcut PIN hatalı.';

  @override
  String get lockEmptyNewPin => 'Yeni PIN gir veya kilidi kaldır.';

  @override
  String get lockPinMustBe4Digits => 'PIN 4 rakamdan oluşmalıdır.';

  @override
  String get lockPinMismatch => 'PIN\'ler eşleşmiyor.';

  @override
  String get lockPinSaved => 'PIN başarıyla kaydedildi.';

  @override
  String get lockPinRemoved => 'Uygulama kilidi kaldırıldı.';

  @override
  String get lockCurrentPinLabel => 'Mevcut PIN';

  @override
  String get lockNewPinLabel => 'Yeni PIN';

  @override
  String get lockNewPasscodeLabel => 'Yeni şifre';

  @override
  String get lockConfirmPinLabel => 'PIN\'i onayla';

  @override
  String get lockBiometricTitle => 'Biyometrik ile aç';

  @override
  String get lockBiometricSub => 'Uygulamayı açarken hızlı doğrulama';

  @override
  String get lockAutoTimeoutLabel => 'Çıkıştan sonra otomatik kilit süresi';

  @override
  String get lockUpdatePinBtn => 'PIN\'i güncelle';

  @override
  String get lockEnablePinBtn => 'Kilidi etkinleştir';

  @override
  String get lockRemovePinBtn => 'Kilidi kalıcı kaldır';

  @override
  String get lockManageTitle => 'Uygulama kilidini yönet';

  @override
  String get lockSetTitle => 'Şifre belirle';

  @override
  String get lockHeaderSub => 'Gizliliğin için 4 haneli PIN';

  @override
  String get lockShowDigits => 'Rakamları göster';

  @override
  String get lockHideDigits => 'Rakamları gizle';

  @override
  String get quotesDuplicateSnack => 'Bu söz zaten listende var.';

  @override
  String get quotesAddedSnack => 'Söz listene eklendi.';

  @override
  String get quotesPinnedSnack => 'Seçilen söz sabitlendi.';

  @override
  String get quotesTitle => 'İlham verici sözler';

  @override
  String get quotesDisplayHeader => 'Görünüm ve değişim';

  @override
  String get quotesShowBannerTitle => 'Ana sayfada söz kartını göster';

  @override
  String get quotesShowBannerSub => 'Hedefini hatırlatan sakin bir üst kart';

  @override
  String get quotesModeRotating => 'Otomatik değişim';

  @override
  String get quotesModePinned => 'Sabit söz';

  @override
  String get quotesAddOwnHeader => 'Kendi sözünü ekle';

  @override
  String get quotesInputHint => 'Bir söz yaz veya öneriyi düzenle…';

  @override
  String get quotesCustomListHeader => 'Özel listen';

  @override
  String get quotesPinTooltip => 'Bu sözü sabitle';

  @override
  String get quotesSuggestionsHeader =>
      'Hazır öneriler (düzenlemek veya sabitlemek için dokun)';

  @override
  String get quotesCopyEditTooltip => 'Düzenlemek için kopyala';

  @override
  String get quotesPinShortTooltip => 'Sabitle';

  @override
  String get aboutAppName => 'Al-Ribat';

  @override
  String get aboutTagline =>
      'Hayatını namaz vakitleri etrafında düzenleyen yol arkadaşın';

  @override
  String aboutVersion(Object version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutConceptHeader => 'Uygulamanın fikri';

  @override
  String get aboutConceptBody =>
      'Al-Ribat, Müslümanların günlerini ve görevlerini katı saatler yerine namaz vakitlerine göre planlamasına yardımcı olur; zamana bereket ve huzur katar.';

  @override
  String get aboutFeaturesList =>
      '• Namaz vakitlerine bağlı etkinlik yönetimi\n• Doğru namaz vakitleri ve özel uyarılar\n• Odaklanma oturumları ve akıllı istatistikler\n• Duygu takibi ve günlük tefekkürler';

  @override
  String get aboutSupportHeader => 'Destek ve politikalar';

  @override
  String get aboutFeedbackTitle => 'Görüş ve öneriler';

  @override
  String get aboutFeedbackSub => 'Geri bildirim ve öneri sayfasını açar';

  @override
  String get aboutFeedbackOpenErr =>
      'Geri bildirim formu bu cihazda açılamadı.';

  @override
  String get aboutLinkOpenErr =>
      'Bağlantı açılamadı. Daha sonra tekrar deneyin.';

  @override
  String get aboutPrivacyTitle => 'Gizlilik politikası';

  @override
  String get aboutTermsTitle => 'Kullanım koşulları';

  @override
  String get aboutLastUpdated => 'Son güncelleme: Aralık 2026';

  @override
  String get aboutFeatPrayer =>
      'Etkinlikleri ve alışkanlıkları beş vakit namaz etrafında düzenleyin';

  @override
  String get aboutFeatProjects =>
      'Projeler ve şablon paylaşımı (.ribat, QR ve Topluluk)';

  @override
  String get aboutFeatFocus =>
      'Odaklanma oturumları, istatistikler ve akıllı raporlar';

  @override
  String get aboutFeatAi =>
      'RibatAI asistanı (cihaz içi çevrimdışı veya kendi API anahtarınızla bulut)';

  @override
  String get aboutFeatReflections =>
      'Günlük tefekkür notları ve ruh hali takibi';

  @override
  String get aboutFeatCustomize =>
      '6 dil ve özel Arapça yazı tipleri (Thmanyah dahil)';

  @override
  String get aboutPrivacyHeading => 'Al-Ribat Gizlilik Politikası';

  @override
  String get aboutPrivacyBody =>
      '1. Yerel Öncelikli Veri Koruması\nKişisel verilerinizin yalnızca size ait olduğuna inanıyoruz. Girdiğiniz tüm veriler (etkinlikler, projeler, ruh halleri, tefekkür notları ve yapay zeka stil tercihleri) varsayılan olarak cihazınızda yerel olarak saklanır.\n\n2. İsteğe Bağlı Bulut Eşitleme (Google Drive)\nGoogle ile giriş yaparak Google Drive\'daki gizli uygulama klasöründe (appDataFolder) özel bir yedek saklamayı seçebilirsiniz. Bu özellik tamamen isteğe bağlıdır ve geliştiriciler yedeklerinize erişemez.\n\n3. Proje Paylaşımı ve Topluluk Merkezi (.ribat ve Cloud Firestore)\n.ribat dosyalarını dışa ve içe aktarma tamamen çevrimdışı çalışır ve sıkı güvenlik doğrulamasından geçer (512 KB sınırı ve zararlı karakter temizliği). Kısa kod (RBT-XXXXXX) veya Topluluk Şablonları Merkezi ile bir proje yayınlamayı açıkça seçtiğinizde yalnızca proje yapısı (başlık, simge, gruplar, görev başlıkları ve zamanlamaları) yüklenir; tamamlama geçmişi, notlar, konum veya hatırlatıcılar asla yüklenmez. Anonim Firebase kimlik doğrulaması yalnızca yayınlama ve bildirimleri korumak için kullanılır.\n\n4. Akıllı Asistan (RibatAI)\nRibatAI cihazınızda çevrimdışı (GGUF modelleri) veya isteğe bağlı olarak yerel şifreli depolamada saklanan kendi API anahtarınızla Groq Cloud üzerinden çalışır.\n\n5. Gerekli İzinler\n• Konum: yalnızca namaz vakitlerini doğru hesaplamak için kullanılır.\n• Bildirimler ve Alarmlar: namaz ve etkinlik hatırlatmaları için kullanılır.\n• Ön Plan Hizmeti (specialUse): odaklanma sayacını arka planda doğru tutar.\n\n6. Reklam ve İzleme Yok\nUygulama tamamen reklamsızdır ve reklam analitiği içermez (firebase-analytics ve AD_ID yoktur).\n\n7. Politika Güncellemeleri\nBu politika zamanla güncellenebilir. Yayınlanan sürüm al-ribat.pages.dev/privacy adresinde yer alır.';

  @override
  String get aboutTermsBody =>
      '1. Şartların Kabulü\n\"Al-Ribat\" uygulamasını kullanarak bu şartları kabul etmiş olursunuz.\n\n2. Adil Kişisel Kullanım\nUygulama kişisel ve ticari olmayan kullanım için tasarlanmıştır. Lütfen tersine mühendislik yapmayın veya hizmetleri aksatmaya çalışmayın.\n\n3. Namaz Vakti Doğruluğu ve Sorumluluk Reddi\nDoğru vakitler sunmaya çalışsak da uygulama \"olduğu gibi\" sunulur. Hesaplama yöntemlerinden kaynaklanan küçük farklılıklardan geliştiriciler sorumlu tutulamaz.\n\n4. Paylaşılan Projeler ve Topluluk Şablonları\nBir proje yayınladığınızda zararlı veya yanıltıcı içerik içermediğini onaylarsınız. İhlal eden şablonlar bildirilebilir ve geliştiriciler tarafından kaldırılabilir.\n\n5. Akıllı Asistan (RibatAI)\nRibatAI yalnızca üretkenlik aracıdır; önerileri dini fetva, tıbbi veya hukuki tavsiye yerine geçmez.\n\n6. Fikri Mülkiyet\nİsim, tasarım ve kimlik hakları Al-Ribat geliştiricilerine aittir.\n\n7. İletişim ve Destek\nHer türlü soru, şikayet ve öneriniz için: mostafayasser.online/feedback.';

  @override
  String get syncRestoreModeSub =>
      'Mevcut verilerle nasıl işlem yapılacağını seç:';

  @override
  String get syncMergeTitle => 'Mevcut verilerle birleştir';

  @override
  String get syncMergeSub => 'Verilerini korur ve dosya içeriğini ekler';

  @override
  String get syncReplaceTitle => 'Mevcut verileri değiştir';

  @override
  String get syncReplaceSub =>
      'Mevcut verileri siler ve yalnızca dosyayı yükler';

  @override
  String get syncSignInOk => 'Başarıyla giriş yapıldı.';

  @override
  String get syncCloudRestoreTitle => 'Google Drive\'dan geri yükle';

  @override
  String get syncCloudMergedOk => 'Bulut yedeği başarıyla birleştirildi.';

  @override
  String get syncCloudRestoredOk => 'Buluttan başarıyla geri yüklendi.';

  @override
  String syncGcalOk(Object count) {
    return '$count etkinlik Google Takvim\'e senkronize edildi.';
  }

  @override
  String get syncGcalErr => 'Google Takvim ile senkronize edilemedi.';

  @override
  String get syncIcsOk => 'Takvim dosyası (.ics) hazır.';

  @override
  String get syncIcsErr => 'Takvim dosyası dışa aktarılamadı.';

  @override
  String get syncImportTitle => 'Yedek içe aktar';

  @override
  String get syncImportMergedOk => 'İçe aktarılan veriler birleştirildi.';

  @override
  String get syncImportReplacedOk => 'Veriler yedekle değiştirildi.';

  @override
  String get syncImportErr => 'Yedek içe aktarılamadı.';

  @override
  String get syncShareMobileOk => 'Dosya paylaşıma hazır.';

  @override
  String get syncShareDesktopOk => 'Dosyanın bir kopyası kaydedildi.';

  @override
  String get syncShareErr => 'Dosya paylaşılamadı.';

  @override
  String get syncLocationMenuTitle => 'Otomatik yedek konumu';

  @override
  String get syncLocationChangeTitle => 'Dosya konumunu değiştir';

  @override
  String get syncLocationChangeSub => 'Dosya için yeni bir klasör veya yol seç';

  @override
  String get syncLocationOpenTitle => 'Mevcut klasörü aç';

  @override
  String get syncLocationOpenSub => 'Dosyayı dosya yöneticisinde göster';

  @override
  String get syncLocationResetTitle => 'Varsayılan yola dön';

  @override
  String get syncLocationResetSub => 'Uygulamanın varsayılan klasörünü kullan';

  @override
  String get syncFolderOpenedOk => 'Klasör açıldı.';

  @override
  String get syncPathResetOk => 'Varsayılan yol geri yüklendi.';

  @override
  String get syncPickFileTitle => 'Otomatik yedek konumunu seç';

  @override
  String get syncPickFolderTitle => 'Otomatik yedek klasörünü seç';

  @override
  String get syncPathChangedOk => 'Dosya konumu güncellendi ve kaydedildi.';

  @override
  String get syncPathChangeErr => 'Bu cihazda dosya konumu değiştirilemedi.';

  @override
  String get syncResetMenuTitle => 'Sıfırlama ve silme';

  @override
  String get syncResetMenuSub => 'İstediğin sıfırlama kapsamını seç:';

  @override
  String get syncResetSettingsOnlyTitle => 'Yalnızca ayarları sıfırla';

  @override
  String get syncResetSettingsOnlySub =>
      'Verileri silmeden tema, namaz ve bildirimler';

  @override
  String get syncResetDataOnlyTitle => 'Yalnızca tüm verileri sil';

  @override
  String get syncResetDataOnlySub =>
      'Etkinlikler, projeler, tefekkürler, odak ve AI sohbetleri';

  @override
  String get syncResetFactoryTitle => 'Verileri sil ve ayarları sıfırla';

  @override
  String get syncResetFactorySub =>
      'Tam fabrika sıfırlaması (PIN dahil her şeyi siler)';

  @override
  String get syncResetSettingsDone => 'Ayarlar varsayılana döndürüldü.';

  @override
  String get syncResetFactoryConfirmTitle => 'Tam fabrika sıfırlaması?';

  @override
  String get syncResetDataConfirmTitle => 'Tüm veriler silinsin mi?';

  @override
  String get syncResetFactoryConfirmMsg =>
      'Tüm etkinlikler, projeler, tefekkürler, odak oturumları, AI sohbetleri, API anahtarı, PIN kilidi ve ayarlar silinecek. Geri alınamaz.';

  @override
  String get syncResetDataConfirmMsg =>
      'Ayarların ve PIN kilidin korunarak tüm veriler silinecek. Geri alınamaz.';

  @override
  String get syncResetFactoryConfirmBtn => 'Fabrika sıfırlamasını onayla';

  @override
  String get syncResetDataConfirmBtn => 'Verileri silmeyi onayla';

  @override
  String get syncResetFactoryDone =>
      'Uygulama tamamen fabrika ayarlarına döndürüldü.';

  @override
  String get syncResetDataDone => 'Ayarların korunarak tüm veriler silindi.';

  @override
  String get syncCloudHeader => 'Bulut senkronizasyonu (Google)';

  @override
  String get syncGoogleAccountFallback => 'Google Hesabı';

  @override
  String get syncNotConnected => 'Buluta bağlı değil';

  @override
  String get syncAvailable => 'Senkronizasyon hazır';

  @override
  String get syncSignInPrompt => 'Güvenli bulut yedeği için giriş yap';

  @override
  String get syncUnavailableDevice =>
      'Bu cihazda bulut senkronizasyonu kullanılamıyor. Verilerin yerel olarak saklanır.';

  @override
  String get syncSignInBtn => 'Google ile giriş yap';

  @override
  String get syncUploadedOk => 'Yedek Google Drive\'a yüklendi.';

  @override
  String get syncUploadDriveBtn => 'Drive\'a yükle';

  @override
  String get syncRestoreBtn => 'Geri yükle';

  @override
  String get syncSignedOutOk => 'Çıkış yapıldı.';

  @override
  String get syncSignOutBtn => 'Çıkış yap';

  @override
  String get syncCalendarHeader => 'Takvim entegrasyonu';

  @override
  String get syncGcalTileTitle => 'Bugünü Google Takvim\'e aktar';

  @override
  String get syncGcalTileSubSignedIn =>
      'Ayrı bir «Al-Ribat — Namaz Vakitleri» takvimi oluşturur';

  @override
  String get syncGcalTileSubSignedOut => 'Önce Google hesabıyla giriş gerekir';

  @override
  String get syncGcalSignInFirst =>
      'Takvim senkronizasyonu için önce Google ile giriş yap.';

  @override
  String get syncIcsTileTitle => 'Bugünün programını dışa aktar (.ics)';

  @override
  String get syncIcsTileSub =>
      'Giriş yapmadan Apple, Outlook ve Google Takvim ile çalışır';

  @override
  String get syncLocalHeader => 'Yerel yedek (JSON)';

  @override
  String get syncExportTitle => 'Yedek dışa aktar';

  @override
  String get syncExportSub =>
      'Etkinlikleri, tefekkürleri, oturumları ve ayarları kaydet';

  @override
  String get syncExportOk => 'Yedek kaydedildi.';

  @override
  String get syncExportErr => 'Yedek hazırlanamadı.';

  @override
  String get syncImportSub =>
      'Önceki bir JSON dosyasından birleştir veya değiştir';

  @override
  String get syncAutoHeader => 'Anlık yerel otomatik yedek';

  @override
  String get syncAutoFooter =>
      'Her değişiklikte yerel dosyayı anında güncelleyerek verilerini güvende tutar.';

  @override
  String get syncManageHeader => 'Ayarları yönet';

  @override
  String get syncResetTileTitle => 'Ayarları varsayılana döndür';

  @override
  String get syncResetTileSub =>
      'Etkinliklerini silmeden varsayılan ayarları geri yükle';

  @override
  String get syncNeverSaved => 'Henüz kaydedilmedi';

  @override
  String get syncAutoSwitchTitle => 'Anlık otomatik yedeği aç';

  @override
  String get syncAutoSwitchSub =>
      'Her düzenlemede yerel yedek dosyasını anında güncelle';

  @override
  String syncLastUpdated(Object time) {
    return 'Son güncelleme: $time';
  }

  @override
  String get syncStatusActive => 'Aktif';

  @override
  String get syncStatusStopped => 'Durduruldu';

  @override
  String syncSaveErrorPrefix(Object err) {
    return 'Seçilen yola kaydedilemedi: $err';
  }

  @override
  String get syncSaveNowBtn => 'Şimdi kaydet';

  @override
  String get syncSavedNowOk => 'Yerel dosya şimdi güncellendi.';

  @override
  String get syncShareBtn => 'Paylaş';

  @override
  String get syncFileLocationBtn => 'Konum';

  @override
  String get aiStarterPrompt1 =>
      'Bugün görevlerimin namaz vakitlerine dağılımını değerlendir';

  @override
  String get aiStarterPrompt2 =>
      'Akşam ile yatsı arasında çakışma veya yoğunluk var mı?';

  @override
  String get aiStarterPrompt3 =>
      'Bu hafta düzenimi güçlendirecek sade bir plan öner';

  @override
  String aiModelCloudPrefix(String name) {
    return 'Bulut · $name';
  }

  @override
  String aiModelLocalPrefix(String name) {
    return 'Yerel · $name';
  }

  @override
  String get aiModelLocalUnset => 'Yerel · Seçilmedi';

  @override
  String get aiManageModelsAndSettings => 'Modelleri ve ayarları yönet';

  @override
  String get aiMenuNewChat => 'Yeni sohbet';

  @override
  String aiMenuPreviousChatsCount(int count) {
    return 'Önceki sohbetler ($count)';
  }

  @override
  String get aiMenuSettingsAndPermissions => 'Ayarlar ve izinler';

  @override
  String get aiMenuPreviewReflectionSummary => 'Tefekkür özetini önizle';

  @override
  String get aiMenuDeleteCurrentChat => 'Mevcut sohbeti sil';

  @override
  String get aiPreviousChatsTitle => 'Önceki sohbetler';

  @override
  String aiMessagesCount(int count) {
    return '$count mesaj';
  }

  @override
  String get aiOptionsTooltip => 'Seçenekler';

  @override
  String get aiLoadHistoryError => 'Önceki sohbetler yüklenemedi.';

  @override
  String get aiEmptyStateGreeting =>
      'Bugün vaktini düzenlemende nasıl yardımcı olabilirim?';

  @override
  String get aiInputHint => 'Asistanına bir mesaj yaz…';

  @override
  String get aiSettingsTitle => 'Yapay Zeka Asistanı';

  @override
  String get aiProviderSectionTitle => 'Yapay Zeka Sağlayıcısı';

  @override
  String get aiProviderCloudLabel => 'Bulut (Groq)';

  @override
  String get aiProviderLocalLabel => 'Yerel (Cihazda)';

  @override
  String get aiPermissionsSectionTitle => 'Veri Erişim İzinleri';

  @override
  String get aiPermissionsCloudTab => 'Bulut izinleri';

  @override
  String get aiPermissionsLocalTab => 'Yerel izinler';

  @override
  String get aiPermProactiveAlertsTitle => 'Akıllı proaktif uyarılar';

  @override
  String get aiPermProactiveAlertsSubtitle =>
      'Yoğun programı veya düşen düzeni cihazda analiz ederek uyarır';

  @override
  String get aiPermActivitiesTitle => 'Görevler ve etkinlikler';

  @override
  String get aiPermActivitiesSubtitle =>
      'Görevlerini ve günlük tamamlanma durumlarını görür';

  @override
  String get aiPermPrayerTitle => 'Namaz vakitleri';

  @override
  String get aiPermPrayerSubtitle =>
      'Görevleri namazların etrafına dengeler ve dar aralıkları fark eder';

  @override
  String get aiPermProjectsTitle => 'Projeler';

  @override
  String get aiPermProjectsSubtitle =>
      'Proje adlarını ve tamamlanma oranlarını paylaşır';

  @override
  String get aiPermFocusTitle => 'Odaklanma oturumları';

  @override
  String get aiPermFocusSubtitle => 'Haftalık odaklanma sürelerini paylaşır';

  @override
  String get aiPermReflectionsFullTitle => 'Tam tefekkürler (ham metin)';

  @override
  String get aiPermReflectionsFullSubtitle =>
      'Hassas — günlük notlarını doğrudan paylaşır';

  @override
  String get aiPermReflectionSummaryTitle => 'Yerel tefekkür özeti';

  @override
  String get aiPermReflectionSummarySubtitle =>
      'Ham metin olmadan cihazda özetlenir; paylaşmadan önce onaylarsın';

  @override
  String get aiPermissionsFooter =>
      'Yukarıda kapatılan hiçbir veri türü asistana gönderilmez.';

  @override
  String get aiGroqSectionTitle => 'Ücretsiz Groq Anahtarı Kurulumu';

  @override
  String get aiGroqApiKeyLabel => 'Groq API anahtarı';

  @override
  String get aiGetFreeKey => 'Ücretsiz anahtar al';

  @override
  String get aiKeySaved => 'Kaydedildi';

  @override
  String get aiSaveKey => 'Anahtarı kaydet';

  @override
  String get aiGroqStepsGuide =>
      '1. console.groq.com adresini açıp e-posta ile giriş yap.\n2. API Keys → Create API Key seç (ücretsiz, kart gerekmez).\n3. gsk_ ile başlayan anahtarı kopyalayıp buraya yapıştır.';

  @override
  String get aiGroqModelLabel => 'Kullanılan Groq modeli';

  @override
  String get aiGroqModelBest => 'Qwen 3.8 27B (En iyi)';

  @override
  String get aiGroqModelFast => 'GPT-OSS 20B (Daha hızlı)';

  @override
  String get aiLocalModelsSectionTitle => 'Cihaz Üzerindeki Yerel Modeller';

  @override
  String aiLocalModelSpecsLine(
      int sizeMb, String ramGb, String quality, String speed) {
    return 'Boyut: $sizeMb MB · RAM: $ramGb GB · Arapça: $quality · $speed';
  }

  @override
  String get aiLocalModelActive => 'Etkin ✓';

  @override
  String aiLocalModelDownloadingPct(int pct) {
    return 'İndiriliyor (%$pct)…';
  }

  @override
  String get aiLocalModelActivate => 'Bu modeli kullan';

  @override
  String aiLocalModelDownloadSize(int sizeMb) {
    return 'İndir · $sizeMb MB';
  }

  @override
  String get aiCloudBullet1 =>
      '• Kişisel anahtarınla ücretsiz, kredi kartı gerekmez';

  @override
  String get aiCloudBullet2 =>
      '• Verilerin bulut modellerini eğitmek için kullanılmaz';

  @override
  String get aiCloudBullet3 => '• Çok hızlı ve yüksek dil kalitesi';

  @override
  String get aiCloudBullet4 => '• İnternet bağlantısı gerektirir';

  @override
  String get aiLocalBullet1 => '• Tam gizlilik: hiçbir veri cihazından çıkmaz';

  @override
  String get aiLocalBullet2 => '• Model indirildikten sonra çevrimdışı çalışır';

  @override
  String get aiLocalBullet3 =>
      '• Çalışırken daha fazla depolama ve RAM kullanır';

  @override
  String get aiLocalBullet4 =>
      '• Model tamamen uygulama içinde yerel olarak çalışır';

  @override
  String get aiWelcomeTitle => 'RibatAI\'ye Hoş Geldin';

  @override
  String get aiWelcomeBody =>
      'Görevlerini namazlara göre düzenleyen, çakışmaları yakalayan ve tek dokunuşla projeler öneren kişisel asistanın — tam gizlilik kontrolüyle.';

  @override
  String get aiStartSetupCta => 'Kuruluma başla (4 hızlı adım)';

  @override
  String get aiChooseProviderTitle => 'Sana uygun çalışma biçimini seç';

  @override
  String get aiProviderCloudRecommended => 'Bulut (Groq) — önerilen';

  @override
  String get aiProviderLocalOffline => 'Cihazda yerel (çevrimdışı)';

  @override
  String get aiSetupCloudBullet1 =>
      'Kişisel anahtarla ücretsiz (kart gerekmez)';

  @override
  String get aiSetupCloudBullet2 =>
      'Groq verilerini model eğitiminde kullanmaz';

  @override
  String get aiSetupCloudBullet3 =>
      'İnternete bağlı her cihazda çok hızlı çalışır';

  @override
  String get aiSetupLocalBullet1 =>
      '%100 gizli — hiçbir şey telefonundan çıkmaz';

  @override
  String get aiSetupLocalBullet2 =>
      'Model indirildikten sonra çevrimdışı çalışır';

  @override
  String get aiSetupLocalBullet3 => 'Yeterli depolama ve RAM gerektirir';

  @override
  String get aiLocalModelsIntro =>
      'Kullanılabilir yerel modeller (indirmeden önce depolama ve RAM\'i kontrol et):';

  @override
  String aiSetupLocalSpecLine(int sizeMb, String ramGb, String quality) {
    return 'Boyut: $sizeMb MB · RAM: $ramGb GB · Arapça: $quality';
  }

  @override
  String get aiDownloadBtn => 'İndir';

  @override
  String get aiUseGroqForNow => 'Şimdilik Groq kullan';

  @override
  String get aiEnterGroqKeyTitle => 'Ücretsiz Groq anahtarını gir';

  @override
  String get aiEnterGroqKeySteps =>
      '1. console.groq.com adresini aç ve e-posta ile giriş yap.\n2. Ücretsiz bir API anahtarı oluşturup buraya yapıştır.';

  @override
  String get aiOpenGroqConsole => 'console.groq.com\'u aç';

  @override
  String get aiSetLocalPermissionsTitle => 'Yerel model izinlerini belirle';

  @override
  String get aiSetCloudPermissionsTitle => 'Bulut model izinlerini belirle';

  @override
  String get aiPermReflectionSummaryShort =>
      'Yerel tefekkür özeti (senin onayınla)';

  @override
  String get aiAllPermissionsAndSettings => 'Tüm izinler ve ayarlar';

  @override
  String get aiSaveKeyAndStart => 'Anahtarı kaydet ve başla';

  @override
  String get aiStepNext => 'İleri';

  @override
  String get aiStepBack => 'Geri';

  @override
  String get aiReflectionReviewTitle =>
      'Paylaşmadan önce tefekkür özetini incele';

  @override
  String get aiReflectionReviewBody =>
      'Tefekkürlerin ham metin olmadan cihazda özetlendi. Asistanın alacağı metin tam olarak şudur:';

  @override
  String get aiDoNotShare => 'Paylaşma';

  @override
  String get aiApproveAndShare => 'Onayla ve paylaş';

  @override
  String get aiTyping => 'Yazıyor…';

  @override
  String get aiReplyCopied => 'Yanıt kopyalandı';

  @override
  String get aiCopyBtn => 'Kopyala';

  @override
  String aiToolAddActivity(String title) {
    return 'Etkinlik ekle: $title';
  }

  @override
  String aiToolInProject(String name) {
    return 'Proje içinde: $name';
  }

  @override
  String get aiToolSuggestedByAi => 'Asistan önerisi';

  @override
  String aiToolEditActivity(String title) {
    return 'Etkinliği düzenle: $title';
  }

  @override
  String aiToolNewName(String name) {
    return 'Yeni ad: $name';
  }

  @override
  String get aiToolUpdateSchedule => 'Zaman veya tekrarı güncelle';

  @override
  String aiToolDeleteActivity(String title) {
    return 'Etkinliği sil: $title';
  }

  @override
  String get aiToolDeleteRequiresConfirm =>
      'Kalıcı silmeden önce onayını gerektirir';

  @override
  String aiToolCreateProject(String name) {
    return 'Proje oluştur: $name';
  }

  @override
  String get aiToolNewProject => 'Yeni proje';

  @override
  String aiToolIncludesTasks(int count) {
    return '$count görev içerir';
  }

  @override
  String get aiToolIgnore => 'Yoksay';

  @override
  String get aiToolConfirmAndAdd => 'Onayla ve ekle';

  @override
  String get aiToolExecuted => 'Başarıyla uygulandı';

  @override
  String get aiToolDismissed => 'Öneri yoksayıldı';

  @override
  String aiDlResourceWarning(int sizeMb, String ramGb) {
    return '⚠️ İndirmeden önce kaynak uyarısı:\n• Gereken depolama: $sizeMb MB\n• Önerilen RAM: $ramGb GB\n• Wi-Fi üzerinden indirilmesi önerilir';
  }

  @override
  String aiDlProgressMb(String received, String total) {
    return '$received / $total MB';
  }

  @override
  String aiDlSpeedMb(String speed) {
    return '$speed MB/sn';
  }

  @override
  String get aiDlResumeLater => 'Sonra devam et';

  @override
  String get aiDlContinueBg => 'Arka planda devam et';

  @override
  String get aiDlStartBtn => 'İndirmeyi başlat';

  @override
  String get aiDlCompletedReady => 'İndirme tamamlandı ve kullanıma hazır';

  @override
  String aiDlPausedAtPct(int pct) {
    return '%$pct düzeyinde duraklatıldı · Devam için dokun';
  }

  @override
  String aiDlSpeedWithPct(int pct, String speed) {
    return '%$pct · $speed MB/sn';
  }

  @override
  String get aiDlResumeBtn => 'Devam';

  @override
  String get aiDlPauseBtn => 'Duraklat';

  @override
  String get aiProactiveDismissToday => 'Bugün gizle';

  @override
  String get aiProactiveDiscussCta => 'Çözüm için asistana danış';

  @override
  String get actDetailsRepeat => 'Tekrar';

  @override
  String get actDetailsLinkedPrayer => 'Bağlı namaz';

  @override
  String get actDetailsProject => 'Proje';

  @override
  String get actDetailsEdit => 'Düzenle';

  @override
  String get actDetailsUndoDone => 'Tamamlamayı geri al';

  @override
  String get actDetailsMarkDone => 'Bugün tamamlandı';

  @override
  String get actDetailsUndoSkip => 'Atlamayı geri al';

  @override
  String get actDetailsSkipToday => 'Bugünü atla';

  @override
  String actDetailsDailyGoal(int target, String unit) {
    return 'Günlük hedef: $target $unit';
  }

  @override
  String actDetailsAchieved(int current, String unit) {
    return 'Gerçekleşen: $current $unit';
  }

  @override
  String get actDetailsLogProgress => 'İlerleme kaydet';

  @override
  String get actRepeatOnce => 'Bir kez';

  @override
  String get actRepeatDaily => 'Her gün';

  @override
  String get actRepeatWeekly => 'Haftalık';

  @override
  String get actRepeatMonthly => 'Aylık';

  @override
  String get actRepeatOpenUntilDone => 'Açık (tamamlanana kadar)';

  @override
  String actProgressTitle(String title) {
    return 'İlerleme ekle: $title';
  }

  @override
  String actProgressCurrent(int current, int target, String unit) {
    return 'Mevcut: $current / $target $unit';
  }

  @override
  String actProgressAmountLabel(String unit) {
    return 'Eklenecek miktar ($unit)';
  }

  @override
  String get actProgressHintExample => 'örn. 10';

  @override
  String get actProgressSubmit => 'İlerlemeyi kaydet';

  @override
  String get addActCreateNewProject => 'Yeni proje oluştur';

  @override
  String get addActGeneralGroup => 'Genel (bölümsüz)';

  @override
  String get addActAddGroupHint => 'Yeni bölüm ekle…';

  @override
  String get addActGroupLabel => 'Bölüm';

  @override
  String get addActGeneralShort => 'Genel';

  @override
  String get addActFreeLabel => 'Serbest';

  @override
  String get addActRepeatOnceShort => 'Tek';

  @override
  String get addActSetExactTime => 'Saat belirle';

  @override
  String addActTimeAtChange(String time) {
    return 'Saat $time  (değiştir)';
  }

  @override
  String get addActUnitPage => 'sayfa';

  @override
  String get addActUnitMinute => 'dk';

  @override
  String get addActUnitTime => 'kez';

  @override
  String get addActCustomUnitTitle => 'Özel birim';

  @override
  String get addActCustomUnitHint => 'örn. rekat, ayet, bardak, saat…';

  @override
  String get addActCustomShort => 'Özel';

  @override
  String get addActGoalLabel => 'Hedef:';

  @override
  String get actFreeTasksTitle => 'Serbest görevler (namazsız)';

  @override
  String actFreeTasksCount(int count) {
    return '$count etkinlik';
  }

  @override
  String get actFreeTasksEmpty => 'Henüz serbest görev yok';

  @override
  String get projTaskActionsTitle => 'Görev seçenekleri';

  @override
  String get projTaskScheduleToday => 'Bugüne planla';

  @override
  String get projTaskDetails => 'Görev ayrıntıları';

  @override
  String get projTaskEdit => 'Görevi düzenle';

  @override
  String get projTaskDelete => 'Görevi sil';

  @override
  String get projTaskMoveGroup => 'Başka bölüme taşı';

  @override
  String get projTaskDone => 'Tamamlandı';

  @override
  String get projTaskDeletedSnack => 'Görev silindi';

  @override
  String get projTaskScheduledSnack => 'Görev bugüne planlandı';

  @override
  String get projTaskEmptyGroup => 'Boş';

  @override
  String get projTaskAddTooltip => 'Görev ekle';

  @override
  String get projTaskAddFirst => 'Bu bölüme ilk görevi ekle';

  @override
  String get projTaskAddNewTitle => 'Yeni görev ekle';

  @override
  String projGroupsCount(int count) {
    return '$count bölüm';
  }

  @override
  String get projOverviewTitle => 'Proje Özeti';

  @override
  String projCountPill(int count) {
    return '$count proje';
  }

  @override
  String projDonePill(int count) {
    return '$count tamam';
  }

  @override
  String projRemainingPill(int count) {
    return '$count kalan';
  }

  @override
  String get projAddFromTemplates => 'Şablonlardan ekle';

  @override
  String projHeaderStats(int groups, int done, int total) {
    return '$groups bölüm • $done/$total görev tamam';
  }

  @override
  String get locManualTitle => 'Konumu elle ayarla';

  @override
  String get locNoResults =>
      'Eşleşen sonuç yok. Şehir veya ülke adı yazmayı dene.';

  @override
  String get locPopularCities => 'Popüler şehirler:';

  @override
  String get locOrSearchHint => 'Veya bir şehir ya da ilçe ara:';

  @override
  String get locSearchExample => 'örn. İstanbul veya Paris';

  @override
  String prayerRemainingUntilAdhan(String remaining) {
    return 'Ezana $remaining kaldı';
  }

  @override
  String prayerTimeNowEndsAt(String endTime) {
    return 'Namaz vakti girdi — bitiş $endTime';
  }

  @override
  String get prayerTimePassed => 'Bu namaz vakti geçti';

  @override
  String get welcomeTitle => 'Er-Ribat\'a Hoş Geldin';

  @override
  String get welcomeLocBody =>
      'Şehrinin namaz vakitlerini doğru hesaplamak için konum belirleme yöntemini seç:';

  @override
  String get welcomeLocAuto => 'Otomatik algıla';

  @override
  String get welcomeLocManual => 'Şehri elle seç';

  @override
  String get welcomeGpsDisabled =>
      'Konum (GPS) kapalı. Aç veya şehri elle seç.';

  @override
  String get welcomeGpsUnavailable =>
      'Konum hizmeti burada kullanılamıyor. Şehri elle seç.';

  @override
  String get welcomeGpsPermission =>
      'Otomatik algılama için konum izni gerekli.';

  @override
  String welcomeLocSetSnack(String place) {
    return 'Konum ayarlandı: $place';
  }

  @override
  String get appLockReason => 'Er-Ribat\'ı açmak için doğrula';

  @override
  String get appLockWrongPin => 'Hatalı parola';

  @override
  String appLockTooMany(int seconds) {
    return 'Çok fazla deneme. $seconds sn bekle';
  }

  @override
  String get appLockAppName => 'Er-Ribat';

  @override
  String get appLockEnterPin => 'Devam etmek için parolayı gir';

  @override
  String get iconCatWorship => 'İbadet';

  @override
  String get iconCatWork => 'İlim ve İş';

  @override
  String get iconCatHealth => 'Sağlık ve Spor';

  @override
  String get iconCatLife => 'Yaşam ve Alışkanlık';

  @override
  String iconSearchCurrent(String name) {
    return 'Ara (mevcut: $name)…';
  }

  @override
  String get iconSearchHint => 'Ada göre simge ara…';

  @override
  String get iconNoMatch => 'Eşleşen simge yok';

  @override
  String get timeAmFull => 'ÖÖ';

  @override
  String get timePmFull => 'ÖS';

  @override
  String get timePickerTitle => 'Saat seç';

  @override
  String get timeAmBtn => 'ÖÖ';

  @override
  String get timePmBtn => 'ÖS';

  @override
  String get timeConfirmBtn => 'Saati onayla';

  @override
  String get dayTomorrow => 'Yarın';

  @override
  String get actionRetry => 'Tekrar dene';

  @override
  String get failGoogleSha1 =>
      'Google ile giriş yapılamadı (SHA-1 parmak izini ve Google Play/Firebase ayarlarını kontrol et).';

  @override
  String get failNoInternet =>
      'İnternet bağlantısı yok. Ağını kontrol edip tekrar dene.';

  @override
  String get failInvalidData =>
      'Geçersiz veri. Dosyayı kontrol edip tekrar dene.';

  @override
  String get failStorage => 'Veri kaydedilemedi. Lütfen tekrar dene.';

  @override
  String get failLocation =>
      'Konum belirlenemedi. Ayarlardan şehrini elle girebilirsin.';

  @override
  String get failPermission =>
      'İzin reddedildi. Uygulama ayarlarından açıp tekrar dene.';

  @override
  String get failNotification =>
      'Bildirimler ayarlanamadı. Bildirimlerin açık olduğundan emin ol.';

  @override
  String get failSync =>
      'Şu an eşitleme yapılamadı. Verilerin cihazda güvende, sonra tekrar dene.';

  @override
  String get failUnknown => 'Beklenmeyen bir hata oluştu. Lütfen tekrar dene.';

  @override
  String projTaskDoneSnack(String title) {
    return '\"$title\" tamamlandı ✓';
  }

  @override
  String projTaskUndoDoneSnack(String title) {
    return '\"$title\" geri alındı';
  }

  @override
  String projTaskDeletedTitleSnack(String title) {
    return '\"$title\" silindi.';
  }

  @override
  String projTaskSkippedTitleSnack(String title) {
    return '\"$title\" bugün atlandı.';
  }

  @override
  String projTaskEndedTitleSnack(String title) {
    return '\"$title\" ileriye dönük durduruldu.';
  }

  @override
  String projTaskAddedProgressSnack(String value, String unit, String title) {
    return '\"$title\" görevine $value $unit eklendi';
  }

  @override
  String get syncFirebaseNotConfigured =>
      'Bu cihazda Firebase yapılandırılmamış.';

  @override
  String get syncSignInRequired => 'Verileri eşitlemek için önce giriş yap.';

  @override
  String get syncNoCloudBackup => 'Bu hesap için bulut yedeği bulunamadı.';

  @override
  String get googleSignInCancelled => 'Google girişi iptal edildi.';

  @override
  String get googleAccountMismatch =>
      'Seçilen Google hesabı uygulamadaki hesapla eşleşmiyor. Aynı hesapla giriş yap.';

  @override
  String get googleScopeDenied => 'Gerekli Google izni verilmedi.';

  @override
  String driveAccessFailed(int code) {
    return 'Google Drive\'a erişilemedi ($code).';
  }

  @override
  String driveUpdateFailed(int code) {
    return 'Google Drive yedeği güncellenemedi ($code).';
  }

  @override
  String driveUploadFailed(int code) {
    return 'Google Drive\'a yedek yüklenemedi ($code).';
  }

  @override
  String driveDownloadFailed(int code) {
    return 'Google Drive\'dan yedek indirilemedi ($code).';
  }

  @override
  String get gcalTitle => 'Er-Ribat — Namaz Vakitleri';

  @override
  String get gcalDesc => 'Er-Ribat\'tan namaz vakitleri ve planlı etkinlikler';

  @override
  String gcalCreateFailed(int code) {
    return 'Google\'da Er-Ribat takvimi oluşturulamadı ($code).';
  }

  @override
  String get gcalMissingId => 'Google yeni takvim kimliğini döndürmedi.';

  @override
  String get gcalSyncFailed =>
      'Bugünün etkinlikleri Google Takvim ile eşitlenemedi. Bağlantı ve izinleri kontrol et.';

  @override
  String icsPrayerSummary(String prayer) {
    return '$prayer Namazı';
  }

  @override
  String icsPrayerDesc(String prayer) {
    return '$prayer namaz vakti — Er-Ribat';
  }

  @override
  String get icsActivityDesc => 'Planlı etkinlik — Er-Ribat';

  @override
  String get icsShareSubject => 'Er-Ribat Programı (.ics)';

  @override
  String get icsSaveTitle => 'Bugünün programını dışa aktar (.ics)';

  @override
  String get backupSaveDialog => 'Yedeği kaydet';

  @override
  String get backupPickDialog => 'Yedek dosyası seç';

  @override
  String get backupEmptyFile => 'Dosya boş veya okunamıyor.';

  @override
  String get backupInvalidSchema => 'Yedek dosyası yapısı geçersiz.';

  @override
  String get backupUnsupportedVersion => 'Desteklenmeyen yedek sürümü.';

  @override
  String get autoBackupSaveDialog => 'Otomatik yedeğin kopyasını kaydet';

  @override
  String get autoBackupMissing => 'Henüz otomatik yedek dosyası yok.';

  @override
  String get autoBackupEmpty => 'Otomatik yedek dosyası boş.';

  @override
  String get statsFeedbackGreat =>
      'Etkinlik ve odaklanma arasında dengeli bir hafta — böyle devam.';

  @override
  String get statsFeedbackGood =>
      'İyi bir tempo. Aralara kısa bir odaklanma oturumu eklemeyi dene.';

  @override
  String get statsFeedbackStart =>
      'Her namazdan sonra küçük bir adımla başla; istikrar fark yaratır.';

  @override
  String get statsGeneralNoGroup => 'Genel görevler (bölümsüz)';

  @override
  String get fgPause => 'Duraklat';

  @override
  String get fgResume => 'Devam et';

  @override
  String get fgChannelName => 'Odaklanma Oturumları — Er-Ribat';

  @override
  String get fgChannelDesc =>
      'Kalan süreyi ve duraklat, devam, iptal, kaydet düğmelerini gösterir.';

  @override
  String get fgDefaultTitle => 'Odaklanma oturumu';

  @override
  String get fgPausedText =>
      'Duraklatıldı · Devam için Devam et veya Kaydet (10 dk sonra)';

  @override
  String get fgActiveText =>
      'Etkin odaklanma · İstediğinde duraklat veya kaydet';

  @override
  String notifAiDlTitle(String model, int pct) {
    return '$model indiriliyor (%$pct)';
  }

  @override
  String notifAiDlBody(String rec, String tot, String speed) {
    return '$rec / $tot MB · $speed MB/sn';
  }

  @override
  String get notifAiDlChannel => 'RibatAI Model İndirmeleri';

  @override
  String get notifAiDlChannelDesc =>
      'Yerel yapay zeka modeli indirme ilerlemesini gösterir.';

  @override
  String notifAiDlPausedTitle(String model, int pct) {
    return '$model indirmesi duraklatıldı (%$pct)';
  }

  @override
  String notifAiDlPausedBody(String rec) {
    return '$rec MB kaydedildi · Devam etmek için uygulamayı aç';
  }

  @override
  String notifAiDlDoneTitle(String model) {
    return '$model indirildi';
  }

  @override
  String get notifAiDlDoneBody => 'Model çevrimdışı kullanıma hazır.';

  @override
  String get notifAiAlertsChannel => 'RibatAI Akıllı Uyarılar';

  @override
  String get notifActsChannel => 'Etkinlik ve Alışkanlık Hatırlatıcıları';

  @override
  String get notifActsChannelDesc =>
      'Görev, alışkanlık ve etkinlik zamanları için bildirimler.';

  @override
  String get notifPrePrayerChannel => 'Namaz Öncesi Hatırlatıcılar';

  @override
  String get notifPrePrayerChannelDesc =>
      'Namaz vaktinden önce sakin hazırlık hatırlatıcıları.';

  @override
  String get notifPostPrayerChannel => 'Namaz Vakitleri ve Gün Dilimleri';

  @override
  String get notifPostPrayerChannelDesc =>
      'Namaz sonrası bir sonraki dilimi planlamak için kısa mesajlar.';

  @override
  String notifPrePrayerTitle(String prayer) {
    return '$prayer vakti yaklaşıyor';
  }

  @override
  String get notifPrePrayerQuietBody =>
      'Sakin mod açık. İşini toparla ve namaza hazırlan.';

  @override
  String get notifPrePrayerReadyBody => 'Yaklaşan namaza sakince hazırlan';

  @override
  String notifPostPrayerTitle(String prayer) {
    return '$prayer vakti başladı';
  }

  @override
  String get notifPostPrayerBody =>
      'Şimdi hangi görev veya etkinliğe odaklanmak istersin?';

  @override
  String notifActivityDueTitle(String title) {
    return 'Etkinlik zamanı: $title';
  }

  @override
  String get notifFocusEndedTitle => 'Odaklanma oturumu bitti';

  @override
  String get notifFocusEndedChannel => 'Odaklanma Bitişi';

  @override
  String get hijriMonth1 => 'Muharrem';

  @override
  String get hijriMonth2 => 'Safer';

  @override
  String get hijriMonth3 => 'Rebiülevvel';

  @override
  String get hijriMonth4 => 'Rebiülahir';

  @override
  String get hijriMonth5 => 'Cemaziyelevvel';

  @override
  String get hijriMonth6 => 'Cemaziyelahir';

  @override
  String get hijriMonth7 => 'Recep';

  @override
  String get hijriMonth8 => 'Şaban';

  @override
  String get hijriMonth9 => 'Ramazan';

  @override
  String get hijriMonth10 => 'Şevval';

  @override
  String get hijriMonth11 => 'Zilkade';

  @override
  String get hijriMonth12 => 'Zilhicce';

  @override
  String get hijriYearSuffix => 'H';

  @override
  String get quoteActive01 =>
      'Bugünkü küçük bir adım yarının alışkanlığını kurar.';

  @override
  String get quoteActive02 =>
      'İstikrar hızdan değerlidir; sakinlikle devam et.';

  @override
  String get quoteActive03 => 'Halîs bir niyet her işi hafifletir.';

  @override
  String get quoteActive04 => 'Ruhunu besleyen şeyi bir dakika bile erteleme.';

  @override
  String get quoteActive05 => 'Emek veren bulur; eken biçer.';

  @override
  String get quoteActive06 => 'Allah vaktini bereketli kılsın; şimdi başla.';

  @override
  String get quoteActive07 =>
      'Güzel bir alışkanlık her gün kendine verdiğin bir iyiliktir.';

  @override
  String get quoteActive08 => 'Allah\'a güvenip gayret gösteren kaybetmez.';

  @override
  String get quoteActive09 =>
      'Az ama sürekli olan, çok ama kesintili olandan hayırlıdır.';

  @override
  String get quoteActive10 => 'Süreklilik mucizeler doğurur.';

  @override
  String get quoteActive11 => 'Fırsat elindeyken harekete geç.';

  @override
  String get quoteIdle01 => 'Bu an değerli; faydalı bir etkinlik ekle.';

  @override
  String get quoteIdle02 =>
      'Boş anlar yeni bir alışkanlık ekmek için fırsattır.';

  @override
  String get quoteIdle03 => 'Gününü boş geçirme, şimdi bir görev ekle!';

  @override
  String get quoteIdle04 =>
      'Gününü güzelleştirecek küçük bir alışkanlık eklemeye ne dersin?';

  @override
  String get quoteIdle05 =>
      'Bu sakin anı basit bir hedef belirlemek için kullan.';

  @override
  String get quoteIdle06 =>
      'Bugün beyaz bir sayfa; ne yazacağına sen karar ver.';

  @override
  String get quoteIdle07 => 'Mola vermek doğal; sonrasını verimli kıl.';

  @override
  String get aiQualityAcceptable => 'Yeterli';

  @override
  String get aiQualityGood => 'İyi';

  @override
  String get aiQualityExcellent => 'Mükemmel';

  @override
  String get aiModelBadgeLight => 'Hafif';

  @override
  String get aiModelDescLight =>
      'Orta sınıf telefonlarda tutarlı Arapça kalitesi ve iyi hız için en düşük seviye.';

  @override
  String get aiModelBadgeBalanced => 'Dengeli';

  @override
  String get aiModelDescBalanced =>
      'Fasih Arapça, lehçeler ve uzun düşünme olmadan talimat takibinde kararlı ve güçlü.';

  @override
  String get aiModelBadgeSmart => 'Zeki';

  @override
  String get aiModelDescSmart =>
      'Mükemmel Arapça kalitesi, derin anlama ve uygulama eylemleri için tek onaylı yerel model; 8 GB veya üzeri RAM\'li güçlü bir cihaz gerektirir.';

  @override
  String get aiLocalLowRamTip =>
      'Güvenilir yerel modeller güçlü bir cihaz gerektirir. Cihazınız düşük donanımlıysa şimdilik ücretsiz ve hızlı bulut sağlayıcısını (Groq) kullanın; hafif ve güçlü bir model üzerinde çalışıyoruz.';

  @override
  String get aiModelSpeedFast => 'Hızlı';

  @override
  String get aiModelSpeedMedium => 'Orta';

  @override
  String aiAlertBusyTitle(String label) {
    return 'Yoğun program $label';
  }

  @override
  String aiAlertBusyBody(int count, int minutes) {
    return 'Yaklaşık $minutes dakikada $count görevin var. Yeniden dağıtalım mı?';
  }

  @override
  String aiAlertBusyPrompt(
      int count, String label, int minutes, String titles) {
    return '$label ($minutes dk) içinde $count görevim var: $titles. Diğer vakitlere dengeli dağılım öner.';
  }

  @override
  String aiAlertFullDayTitle(int count) {
    return 'Yoğun bir gün ($count görev)';
  }

  @override
  String get aiAlertFullDayBody =>
      'Akşam yaklaşırken henüz görev tamamlanmadı. Öncelikleri sıralayalım mı?';

  @override
  String aiAlertFullDayPrompt(int count) {
    return 'Bugün kalan $count görevim var ve başlamadım. Yatmadan önce gerçekçi bir plan yap.';
  }

  @override
  String get aiErrMissingGroqKey => 'Lütfen önce Groq API anahtarını gir.';

  @override
  String get aiErrInvalidGroqKey =>
      'Groq anahtarı geçersiz veya süresi dolmuş. Ayarlardan kontrol et.';

  @override
  String get aiErrGroqRateLimit =>
      'Groq istek sınırına ulaşıldı. Biraz bekleyip tekrar dene.';

  @override
  String get aiErrGroqModelUnavailable =>
      'Seçili Groq modeli kullanılamıyor (404). Ayarlardan başka model dene.';

  @override
  String aiErrGroqStatus(int code) {
    return 'Groq\'a bağlanılamadı (kod $code).';
  }

  @override
  String get aiErrNoInternetRetry =>
      'İnternet bağlantısı yok. Ağını kontrol edip tekrar dene.';

  @override
  String get aiErrGroqTimeout => 'Groq bağlantı süresi doldu. Tekrar dene.';

  @override
  String get aiErrLocalModelMissing =>
      'Yerel model dosyası bulunamadı. Ayarlardan yeniden indir.';

  @override
  String get aiErrLocalModelRun =>
      'Yerel model bu cihazda çalıştırılamadı. Daha hafif model veya Bulut dene.';

  @override
  String get aiErrLocalModelUnexpected =>
      'Yerel model çalışırken bir hata oluştu.';

  @override
  String aiErrDlStatus(int code) {
    return 'Model indirilemedi (kod $code).';
  }

  @override
  String get aiErrDlInterrupted =>
      'İndirme tamamlanmadan durdu. Sonra devam edebilirsin.';

  @override
  String get aiErrDlCorrupt =>
      'İndirilen dosya bozuk veya eksik (geçersiz GGUF).';

  @override
  String get aiErrDlNoInternet =>
      'İndirmeyi tamamlamak için internet bağlantısı yok.';

  @override
  String get unitHourShort => 'sa';

  @override
  String get unitMinShort => 'dk';

  @override
  String get unitSecShort => 'sn';

  @override
  String get focusModeRibat => 'Ezana kadar';

  @override
  String get focusModePomodoro => 'Akıllı Pomodoro';

  @override
  String get focusModeCustom => 'Özel sayaç';

  @override
  String get focusBreakOverTitle => 'Mola bitti ☕';

  @override
  String get focusBreakOverBody => 'Yeni bir odaklanma turuna hazır mısın?';

  @override
  String get focusShortBreakTitle => 'Kısa mola ☕';

  @override
  String get focusShortBreakBody => 'Odak süresi doldu! 5 dakika nefes al.';

  @override
  String get projTplCatAll => 'Tümü';

  @override
  String get projTplCatFaith => 'İman ve İlim';

  @override
  String get projTplCatTech => 'Teknoloji ve İş';

  @override
  String get projTplCatLife => 'Yaşam ve Sağlık';

  @override
  String get projTplSheetTitle => 'İlham Veren Proje Şablonları';

  @override
  String get projTplSheetSubtitle =>
      'Bir şablon seç, adımları incele veya özelleştir';

  @override
  String get projTplSearchHint => 'Ara: Kur\'an, uygulama, dil, finans...';

  @override
  String get projTplEmpty => 'Eşleşen proje şablonu yok';

  @override
  String projTplGroupsBadge(int count) {
    return '$count bölüm';
  }

  @override
  String projTplTasksBadge(int count) {
    return '$count görev';
  }

  @override
  String get projTplNameLabel => 'Proje adı';

  @override
  String get projTplNameHint => 'Proje adını yaz...';

  @override
  String get projTplIncludeGroups => 'Hazır bölümleri ve görevleri ekle';

  @override
  String get projTplPickBelow => 'Aşağıdan sana uygun görevleri seç';

  @override
  String get projTplEmptyNotice =>
      'Proje yalnızca ad ve simge ile boş oluşturulur';

  @override
  String get projTplDeselectAll => 'Tümünü kaldır';

  @override
  String get projTplSelectAll => 'Tümünü seç';

  @override
  String projTplCreateSelected(int count) {
    return 'Seçilenlerle oluştur ($count)';
  }

  @override
  String get projTplCreateEmpty => 'Boş proje oluştur';

  @override
  String get pt1Title => 'Kur\'an Hatmi ve Tefekkürü';

  @override
  String get pt1Desc => 'Kur\'an ezberi, tekrarı ve tefekkürü için adımlar';

  @override
  String get pt1G1 => 'Ezber ve Tekrar';

  @override
  String get pt1G1T1 => 'İlk 5 cüzü sağlam ezberle';

  @override
  String get pt1G1T2 => 'Ezberlenenleri her gün tekrar et';

  @override
  String get pt1G1T3 => 'Her gün çeyrek hizip dinlet';

  @override
  String get pt1G2 => 'Tefsir ve Tefekkür';

  @override
  String get pt1G2T1 => 'Planlı surelerin tefsirini oku';

  @override
  String get pt1G2T2 => 'Haftalık dersler ve tefekkürler not et';

  @override
  String get pt1G3 => 'Günlük Vird';

  @override
  String get pt1G3T1 => 'Her gün tertil ile 1 cüz oku';

  @override
  String get pt1G3T2 => 'Tecvidi düzeltmek için usta bir karî dinle';

  @override
  String get pt2Title => 'Uygulama Geliştirme ve Yayın';

  @override
  String get pt2Desc =>
      'Planlamadan tasarıma ve yayına kadar uygulama adımları';

  @override
  String get pt2G1 => 'Planlama ve Mimari';

  @override
  String get pt2G1T1 => 'Gereksinimleri ve veri yapısını belirle';

  @override
  String get pt2G1T2 => 'Görevleri aşamalı sürümlere böl';

  @override
  String get pt2G2 => 'Tasarım ve UX';

  @override
  String get pt2G2T1 => 'Uygulama kimliğini ve simgesini tasarla';

  @override
  String get pt2G2T2 => 'Temel ekran akışlarını çiz';

  @override
  String get pt2G3 => 'Geliştirme ve Test';

  @override
  String get pt2G3T1 => 'Arayüz ekranlarını oluştur';

  @override
  String get pt2G3T2 => 'Mantığı ve veritabanını bağla';

  @override
  String get pt2G3T3 => 'Testleri yaz ve hataları gider';

  @override
  String get pt2G4 => 'Yayın ve Pazarlama';

  @override
  String get pt2G4T1 => 'Mağaza görsellerini ve açıklamasını hazırla';

  @override
  String get pt2G4T2 => 'İlk sürümü yayınla ve geri bildirim topla';

  @override
  String get pt3Title => 'Okuma ve Kültür Projesi';

  @override
  String get pt3Desc => 'Faydalı kitapları okuma, özetleme ve uygulama planı';

  @override
  String get pt3G1 => 'Kitap Listesi';

  @override
  String get pt3G1T1 => 'Siyer, düşünce ve yönetimden 3 kitap seç';

  @override
  String get pt3G1T2 => 'Günlük 15 sayfa okuma hedefi koy';

  @override
  String get pt3G2 => 'Okuma ve Özet';

  @override
  String get pt3G2T1 => 'Her kitaptan en önemli 10 fikri özetle';

  @override
  String get pt3G2T2 => 'Özel alıntıları Tefekkürlere kaydet';

  @override
  String get pt3G3 => 'Uygulama';

  @override
  String get pt3G3T1 => 'Her hafta öğrendiğin bir alışkanlığı uygula';

  @override
  String get pt4Title => 'Yeni Bir Dil Öğrenme';

  @override
  String get pt4Desc =>
      'Kelime, dinleme, dilbilgisi ve konuşma için dengeli yol';

  @override
  String get pt4G1 => 'Kelime ve Dinleme';

  @override
  String get pt4G1T1 => 'Bağlamında günlük 15 yeni kelime öğren';

  @override
  String get pt4G1T2 => '20 dk eğitici podcast dinle';

  @override
  String get pt4G2 => 'Dilbilgisi ve Pratik';

  @override
  String get pt4G2T1 => 'Bir dilbilgisi dersi tamamla ve uygula';

  @override
  String get pt4G2T2 => 'Her gün kısa bir paragraf yaz';

  @override
  String get pt4G3 => 'Konuşma ve Okuma';

  @override
  String get pt4G3T1 => 'Haftada bir kolay makale oku';

  @override
  String get pt4G3T2 => '10 dakika sesli konuşma pratiği yap';

  @override
  String get pt5Title => 'Mağaza veya İş Kurma';

  @override
  String get pt5Desc => 'Pazar araştırmasından ilk satışa iş kurma adımları';

  @override
  String get pt5G1 => 'Pazar ve Ürün Araştırması';

  @override
  String get pt5G1T1 => 'Hedef kitleyi ve sorunu tanımla';

  @override
  String get pt5G1T2 => 'Tedarikçi seç ve fiyatlandır';

  @override
  String get pt5G2 => 'Marka ve Hazırlık';

  @override
  String get pt5G2T1 => 'Logo tasarla ve mağazayı kur';

  @override
  String get pt5G2T2 => 'Ödeme ve kargo ayarlarını yap';

  @override
  String get pt5G3 => 'Pazarlama ve Satış';

  @override
  String get pt5G3T1 => 'İçerik ve ilk lansman planını hazırla';

  @override
  String get pt5G3T2 => 'İlk 10 müşteriyle ilgilenip geliştir';

  @override
  String get pt6Title => 'Ramazan ve İbadet Mevsimi Hazırlığı';

  @override
  String get pt6Desc => 'Kalp, Kur\'an, kıyam ve sadaka için kapsamlı plan';

  @override
  String get pt6G1 => 'Kalp Hazırlığı ve Vird';

  @override
  String get pt6G1T1 => 'Hedeflenen hatim sayısını belirle';

  @override
  String get pt6G1T2 => 'Sabah-akşam zikir ve sünnetleri düzenle';

  @override
  String get pt6G2 => 'Oruç ve Kıyam';

  @override
  String get pt6G2T1 => 'Hazırlık için Pazartesi-Perşembe orucu';

  @override
  String get pt6G2T2 => 'Gece namazı için sabit bir düzen kur';

  @override
  String get pt6G3 => 'Sadaka ve Aile';

  @override
  String get pt6G3T1 => 'Sadaka ve iftar bütçesi ayır';

  @override
  String get pt6G3T2 => 'Haftalık aile tefekkür oturumu';

  @override
  String get pt7Title => 'Fitness ve Sağlık Yolculuğu';

  @override
  String get pt7Desc => 'Egzersiz, beslenme ve uyku için bütünsel program';

  @override
  String get pt7G1 => 'Egzersiz Planı';

  @override
  String get pt7G1T1 => 'Haftada 4 antrenman yap';

  @override
  String get pt7G1T2 => 'Günde 8.000 adım at';

  @override
  String get pt7G2 => 'Beslenme ve Su';

  @override
  String get pt7G2T1 => 'Günde 8 bardak su iç';

  @override
  String get pt7G2T2 => 'Dengeli öğün hazırla, şekeri azalt';

  @override
  String get pt7G3 => 'Uyku ve Dinlenme';

  @override
  String get pt7G3T1 => 'Her gece erken yatıp 7 saat uyu';

  @override
  String get pt7G3T2 => 'Antrenman sonrası 10 dk esneme';

  @override
  String get pt8Title => 'Sınav Hazırlığı ve Başarı';

  @override
  String get pt8Desc => 'Kaynak, çalışma programı ve deneme sınavı düzeni';

  @override
  String get pt8G1 => 'Kaynak Toplama';

  @override
  String get pt8G1T1 => 'Müfredatı ve özetleri çıkar';

  @override
  String get pt8G1T2 => 'Güçlü ve zayıf konuları belirle';

  @override
  String get pt8G2 => 'Çalışma Takvimi';

  @override
  String get pt8G2T1 => 'Günlük 45 dk odak çalışma';

  @override
  String get pt8G2T2 => 'Her bölümü zihin haritasıyla özetle';

  @override
  String get pt8G3 => 'Tekrar ve Denemeler';

  @override
  String get pt8G3T1 => '3 çıkmış sınav sorusu çöz';

  @override
  String get pt8G3T2 => 'Sınav öncesi sık hataları gözden geçir';

  @override
  String get pt9Title => 'Finans ve Birikim Düzeni';

  @override
  String get pt9Desc => 'Bütçe, borç yönetimi ve acil durum fonu';

  @override
  String get pt9G1 => 'Gider Tespiti';

  @override
  String get pt9G1T1 => 'Gelir ve sabit giderleri kaydet';

  @override
  String get pt9G1T2 => 'Gereksiz abonelikleri iptal et';

  @override
  String get pt9G2 => 'Bütçe ve Birikim';

  @override
  String get pt9G2T1 => 'Aylık sabit birikim oranı belirle';

  @override
  String get pt9G2T2 => '3 aylık acil durum fonu oluştur';

  @override
  String get pt9G3 => 'Sadaka ve Gelir Artışı';

  @override
  String get pt9G3T1 => 'Düzenli aylık sadaka ayır';

  @override
  String get pt9G3T2 => 'Ek gelir veya yeni beceri geliştir';

  @override
  String get pt10Title => 'Ev Düzeni ve Yenileme';

  @override
  String get pt10Desc => 'Ayıklama, sadeleşme ve oda düzeni planı';

  @override
  String get pt10G1 => 'Ayıklama';

  @override
  String get pt10G1T1 => 'Kıyafetleri ayır, fazlaları bağışla';

  @override
  String get pt10G1T2 => 'Eski kağıt ve bozuk eşyaları çıkar';

  @override
  String get pt10G2 => 'Düzen ve Depolama';

  @override
  String get pt10G2T1 => 'Çalışma masasını düzenle';

  @override
  String get pt10G2T2 => 'Dolap ve mutfağı kutularla düzenle';

  @override
  String get pt10G3 => 'Bakım ve İyileştirme';

  @override
  String get pt10G3T1 => 'Evdeki küçük arızaları onar';

  @override
  String get pt10G3T2 => 'Rahat ışık ve sade dokunuşlar ekle';

  @override
  String get at001 => 'Sabah Zikirleri';

  @override
  String get at002 => 'Sabah namazından doğuşa kadar günlük zikirler';

  @override
  String get at003 => 'Akşam Zikirleri';

  @override
  String get at004 => 'İkindiden akşama kadar günlük zikirler';

  @override
  String get at005 => 'Uyku Zikirleri ve Mülk Suresi';

  @override
  String get at006 => 'Abdest, Mülk Suresi ve uyku zikirleri';

  @override
  String get at007 => 'Kuşluk Namazı';

  @override
  String get at008 => 'Güneş yükseldikten öğleye kadar nafile namaz';

  @override
  String get at009 => 'rekat';

  @override
  String get at010 => 'Sünnet-i Müekkede (12 rekat)';

  @override
  String get at011 => 'Farz öncesi ve sonrası sünnetlere devam';

  @override
  String get at012 => 'Vitir Namazı';

  @override
  String get at013 => 'Gece namazının kapanışı, tek rekat bile olsa';

  @override
  String get at015 => 'Kehf Suresi';

  @override
  String get at016 => 'İki cuma arasında nur';

  @override
  String get at017 => 'sure';

  @override
  String get at018 => 'Günlük Kur\'an Tilaveti';

  @override
  String get at019 => 'Her gün tefekkürle sabit sayfa oku';

  @override
  String get at020 => 'sayfa';

  @override
  String get at021 => 'Kur\'an\'dan yeni bir sayfa ezberle';

  @override
  String get at022 => 'Sabah namazı sonrası yeni sayfa ezberle';

  @override
  String get at023 => 'Kur\'an Ezber Tekrarı';

  @override
  String get at024 => 'Eski ezberleri sağlam tutmak için tekrar';

  @override
  String get at025 => 'Teheccüd / Gece Namazı';

  @override
  String get at026 => 'Gece yarısında huzurlu münacat';

  @override
  String get at027 => '100 kez İstiğfar';

  @override
  String get at028 => 'Sıkıntıları hafifletmek ve tövbeyi tazelemek';

  @override
  String get at029 => 'kez';

  @override
  String get at030 => 'Salavat-ı Şerife ﷺ';

  @override
  String get at031 => 'Peygamber Efendimiz\'e ﷺ çokça salavat';

  @override
  String get at032 => 'Pazartesi ve Perşembe Orucu';

  @override
  String get at033 => 'Haftalık oruç sünnetini ihya et';

  @override
  String get at034 => 'Eyyâm-ı Bîd Orucu (13–15)';

  @override
  String get at035 => 'Her hicri ayın 13, 14 ve 15\'inde oruç';

  @override
  String get at036 => 'gün';

  @override
  String get at037 => 'Derin Çalışma Oturumu';

  @override
  String get at038 => 'En önemli hedefte 45 dk dikkatsiz odak';

  @override
  String get at039 => 'dk';

  @override
  String get at040 => 'Yarının görevlerini akşamdan planla';

  @override
  String get at041 => 'Net başlamak için yatmadan önce 3 öncelik yaz';

  @override
  String get at042 => 'Faydalı bir kitap oku';

  @override
  String get at043 => '10 sayfa dikkatle oku, bir ders not et';

  @override
  String get at044 => 'Yeni bir dil öğren';

  @override
  String get at045 => 'Günlük 15 dk dinleme ve kelime pratiği';

  @override
  String get at046 => 'Günlük ve tefekkür yazısı';

  @override
  String get at047 => 'Düşünceleri boşalt, nimet ve dersleri yaz';

  @override
  String get at048 => 'Podcast veya ders dinle';

  @override
  String get at049 => 'Yolculuk veya yürüyüşü faydalı dinlemeye çevir';

  @override
  String get at050 => 'Mesleki veya teknik beceri geliştir';

  @override
  String get at051 => 'Alanında bir dersi uygulamalı çalış';

  @override
  String get at052 => 'ders';

  @override
  String get at053 => 'Haftalık değerlendirme';

  @override
  String get at054 => 'Bu haftayı değerlendir, gelecek haftayı ayarla';

  @override
  String get at056 => 'Hedefleri gözden geçir';

  @override
  String get at057 => 'Ertesi günü planla';

  @override
  String get at058 => 'Eğitici video izle';

  @override
  String get at059 => 'video';

  @override
  String get at060 => 'Zeka bulmacaları çöz';

  @override
  String get at061 => 'Yaratıcı düşünme oturumu';

  @override
  String get at062 => 'Günde 8.000 adım';

  @override
  String get at063 => 'Zihin açıklığı ve enerji için günlük yürüyüş';

  @override
  String get at064 => 'adım';

  @override
  String get at065 => 'Spor salonuna git';

  @override
  String get at066 => 'Güç ve kondisyon antrenmanı';

  @override
  String get at067 => '30 dk yürüyüş';

  @override
  String get at068 => 'Açık havada düzenli yürüyüş';

  @override
  String get at069 => 'Esneme hareketleri';

  @override
  String get at070 => 'Uzun oturma sonrası sırt ve boynu rahatlat';

  @override
  String get at071 => '15 dk koşu';

  @override
  String get at072 => 'Kalp ve nefes kondisyonunu artır';

  @override
  String get at073 => 'Evde vücut ağırlığı antrenmanı';

  @override
  String get at074 => 'Şınav, barfiks ve karın egzersizleri';

  @override
  String get at076 => 'Bisiklet sürme';

  @override
  String get at077 => 'Yüzme';

  @override
  String get at078 => 'Rahatlama egzersizleri';

  @override
  String get at079 => 'Nefes egzersizleri';

  @override
  String get at080 => 'Merdiven çık';

  @override
  String get at081 => 'kat';

  @override
  String get at082 => '8 bardak su iç';

  @override
  String get at083 => 'bardak';

  @override
  String get at084 => 'Bir porsiyon sebze ye';

  @override
  String get at085 => 'porsiyon';

  @override
  String get at086 => 'Bir porsiyon meyve ye';

  @override
  String get at087 => 'İlave şekerden kaçın';

  @override
  String get at088 => 'Hazır yemekten uzak dur';

  @override
  String get at090 => 'Sağlıklı kahvaltı yap';

  @override
  String get at091 => 'Aralıklı oruç (16 saat)';

  @override
  String get at092 => 'saat';

  @override
  String get at093 => 'Yeşil çay iç';

  @override
  String get at094 => 'Çiğ kuruyemiş ye';

  @override
  String get at095 => 'avuç';

  @override
  String get at096 => 'Evde yemek yap';

  @override
  String get at097 => 'Anne babanın hatırını sor';

  @override
  String get at098 => 'Bir arkadaşla iletişime geç';

  @override
  String get at099 => 'Sıla-i rahim yap';

  @override
  String get at100 => 'Aileyle kaliteli vakit';

  @override
  String get at101 => 'Birine yardım et';

  @override
  String get at103 => 'Çocuklarla oyna';

  @override
  String get at104 => 'Küçük bir hediye ver';

  @override
  String get at105 => 'Güzel bir söz söyle';

  @override
  String get at106 => 'Dikkatle dinle';

  @override
  String get at107 => 'Hasta ziyareti yap';

  @override
  String get at108 => '7 saat uyu';

  @override
  String get at109 => 'Diş fırçala';

  @override
  String get at110 => 'Cilt bakımı';

  @override
  String get at111 => 'Duş al';

  @override
  String get at112 => 'Gözleri ekrandan dinlendir';

  @override
  String get at114 => 'Dik oturuş kontrolü';

  @override
  String get at115 => 'Düzenli sağlık kontrolü';

  @override
  String get at116 => 'Diş ipi kullan';

  @override
  String get at117 => 'Elleri iyice yıka';

  @override
  String get at118 => 'Gün ışığından faydalan';

  @override
  String get at119 => 'Sigarasız gün';

  @override
  String get at120 => 'Kafeini azalt';

  @override
  String get at121 => 'Yatmadan önce telefonsuz kal';

  @override
  String get at122 => 'Gıybetten kaçın';

  @override
  String get at123 => 'Geç yatma';

  @override
  String get at125 => 'Sosyal medyayı sınırla';

  @override
  String get at126 => 'Öfkeden kaçın';

  @override
  String get at127 => 'Tırnak yeme';

  @override
  String get at128 => 'Plansız alışveriş yapma';

  @override
  String get at129 => 'Şikayet etmekten kaçın';

  @override
  String get at130 => 'Yatağı topla';

  @override
  String get at131 => 'Bulaşıkları yıka';

  @override
  String get at132 => 'Odayı 10 dk topla';

  @override
  String get at133 => 'Çöpü çıkar';

  @override
  String get at134 => 'Çiçekleri sula';

  @override
  String get at136 => 'Evi havalandır';

  @override
  String get at137 => 'Yarının kıyafetini hazırla';

  @override
  String get at138 => 'Masayı düzenle';

  @override
  String get at139 => 'Faturaları öde';

  @override
  String get at140 => 'Ev alışverişi yap';

  @override
  String get at141 => 'Erken uyan';

  @override
  String get at142 => '3 nimet için şükret';

  @override
  String get at143 => 'Tüketimi azalt';

  @override
  String get at144 => 'Hatadan ders çıkar';

  @override
  String get at145 => 'Hobiye vakit ayır';

  @override
  String get at147 => 'Olumsuz haberlerden uzak dur';

  @override
  String get at148 => 'Harcamaları takip et';

  @override
  String get at149 => 'Doğada yürüyüş yap';

  @override
  String get at150 => 'İhtiyacın olmayanı bağışla';

  @override
  String get at151 => 'Gülümse';

  @override
  String get at152 => 'Günlük küçük sadaka';

  @override
  String get at153 => 'Az da olsa sürekli sadaka veya iyilik';

  @override
  String get at154 => 'Günlük harcamaları yaz';

  @override
  String get at155 => 'Mali farkındalık için her gideri kaydet';

  @override
  String get at156 => 'Gereksiz harcamasız gün';

  @override
  String get at157 => 'Sadece zorunlu ihtiyaçlara odaklan';

  @override
  String get at158 => 'Haftalık düzenli birikim';

  @override
  String get at159 => 'Acil durum veya yatırım için sabit tutar ayır';

  @override
  String get at160 => 'Aylık bütçe kontrolü';

  @override
  String get at161 => 'Gelir, gider, borç ve sadakayı gözden geçir';

  @override
  String get at162 => 'Helal finans becerisi öğren';

  @override
  String get at163 => 'Helal finans üzerine bir yazı oku';

  @override
  String get at165 => 'Sabah telefonsuz başla';

  @override
  String get at166 => 'Uyanınca ilk 45 dk sosyal medya yok';

  @override
  String get at167 => 'Uykudan önce ekranı bırak';

  @override
  String get at168 => 'Derin uyku için 30 dk önce telefonu bırak';

  @override
  String get at169 => 'Kaylule (Öğle Uykusu)';

  @override
  String get at170 => 'Öğleden sonra 20 dk dinlenme';

  @override
  String get at171 => 'Düzenli erken uyku';

  @override
  String get at172 => 'Sabaha dinç kalkmak için 23:00 öncesi uyu';

  @override
  String get at173 => 'Bildirimleri ve uygulamaları temizle';

  @override
  String get at174 => 'Dikkat dağıtan bildirimleri kapat';

  @override
  String get at175 => 'Haftalık internetsiz mola';

  @override
  String get at176 => 'Doğa, aile veya kitap için 2 saat';

  @override
  String get durPrayerNow => 'Namaz vakti girdi';

  @override
  String get durLessThanMin => '1 dakikadan az kaldı';

  @override
  String durRemainingShort(String time) {
    return '$time kaldı';
  }

  @override
  String durBetweenPrayers(String current, String next, String duration) {
    return '$current ile $next arası: $duration';
  }

  @override
  String get aiChatNewTitle => 'Yeni sohbet';

  @override
  String get aiChatPreviousTitle => 'Önceki sohbet';

  @override
  String get aiNeedLocalModelFirst =>
      'Sohbete başlamak için önce Ayarlar\'dan yerel bir model indirip seç.';

  @override
  String get aiNeedGroqKeyFirst =>
      'Sohbete başlamak için önce Groq API anahtarını ekle.';

  @override
  String get aiGenerationStopped => 'Yanıt durduruldu.';

  @override
  String get aiEmptyReplyFallback =>
      'Yanıt alınamadı. İsteğini yeniden ifade etmeyi dene.';

  @override
  String get aiPreparedActionPrompt => 'Onayın için şu işlemi hazırladım:';

  @override
  String aiToolAmbiguousActivity(String title) {
    return '\"$title\" ile eşleşen birden fazla etkinlik var. Tam adını yaz.';
  }

  @override
  String aiToolActivityNotFound(String title) {
    return '\"$title\" adlı etkinlik bulunamadı.';
  }

  @override
  String get aiSecureStorageError =>
      'API anahtarını güvenle kaydetmek için şifreli depolamaya erişilemedi. Düz metin olarak kaydedilmedi.';

  @override
  String get timeAmShort => 'ÖÖ';

  @override
  String get timePmShort => 'ÖS';

  @override
  String get projShareMenuLabel => 'Projeyi Paylaş';

  @override
  String get projImportTooltip => 'Paylaşılan Projeyi İçe Aktar';

  @override
  String get projShareSheetTitle => 'Projeyi Paylaş';

  @override
  String projShareSheetSubtitle(String name) {
    return 'Başkalarının kendi cihazlarına kurabilmesi için \"$name\" planını paylaşın';
  }

  @override
  String projSharePrivacyNotice(int tasks, int groups) {
    return '$groups gruptaki $tasks görev paylaşılacak — tamamlama geçmişiniz veya kişisel hatırlatmalarınız dahil edilmez.';
  }

  @override
  String get projShareAuthorLabel => 'Gönderen Adı (İsteğe bağlı)';

  @override
  String get projShareAuthorHint => 'Anonim paylaşmak için boş bırakın';

  @override
  String get projShareNoteLabel => 'Not veya Motivasyon Mesajı (İsteğe bağlı)';

  @override
  String get projShareNoteHint =>
      'Örn: Amme Cüzü\'nü bir ayda ezberlemek için aşamalı plan';

  @override
  String get projShareGroupsSection => 'Dahil Edilen Gruplar';

  @override
  String get projShareGeneralTasks => 'Genel Görevler (Grupsuz)';

  @override
  String get projShareAsFile => 'Dosya Olarak Paylaş (.ribat)';

  @override
  String get projShareCopyCode => 'Paylaşım Kodunu Kopyala';

  @override
  String get projShareCodeCopied => 'Paylaşım kodu panoya kopyalandı';

  @override
  String get projShareQrTitle => 'Doğrudan Paylaşım için QR Kodu';

  @override
  String get projShareQrTooLarge =>
      'Proje QR kodu için çok büyük — (.ribat) dosyasını veya paylaşım kodunu kullanın.';

  @override
  String get projShareNothingSelected =>
      'Paylaşmak için en az bir grup veya görev seçin';

  @override
  String get projShareFileError =>
      'Paylaşım dosyası oluşturulamadı, lütfen tekrar deneyin';

  @override
  String get projImportSheetTitle => 'Projeyi İçe Aktar';

  @override
  String get projImportSheetSubtitle =>
      'Bir .ribat dosyası seçin veya paylaşım kodunu yapıştırın (RIBAT-1:...)';

  @override
  String get projImportPickFile => 'Dosya Seç (.ribat)';

  @override
  String get projImportPasteCodeLabel =>
      'Veya paylaşım kodunu buraya yapıştırın';

  @override
  String get projImportPasteHint => 'RIBAT-1:...';

  @override
  String get projImportPreviewBtn => 'Projeyi Önizle';

  @override
  String get projImportFromClipboard => 'Panodan Yapıştır';

  @override
  String projImportByAuthor(String author) {
    return 'Hazırlayan: $author';
  }

  @override
  String get projImportNameLabel => 'Kurulum Sonrası Proje Adı';

  @override
  String get projImportConflictTitle => 'Bu isimde bir proje zaten var';

  @override
  String get projImportConflictCopy => 'Yeni Kopya Oluştur';

  @override
  String get projImportConflictMerge => 'Sadece Yeni Görevleri Birleştir';

  @override
  String projImportSelectTasksTitle(int selected, int total) {
    return 'Kurulacak Görevler ($selected/$total)';
  }

  @override
  String get projImportOnceDateHint =>
      'Tek seferlik görevler otomatik olarak bugünün tarihine ayarlanacaktır.';

  @override
  String projImportInstallBtn(int count) {
    return 'Projeyi Kur ($count)';
  }

  @override
  String get projImportBackBtn => 'Geri';

  @override
  String projImportSuccess(String name, int count) {
    return '\"$name\" kuruldu ($count görev)';
  }

  @override
  String projImportMergeSuccess(int count, String name) {
    return '$count yeni görev \"$name\" projesine birleştirildi';
  }

  @override
  String get projImportUndone => 'Proje içe aktarma geri alındı';

  @override
  String get projImportErrEmpty =>
      'Girdi boş — bir dosya seçin veya paylaşım kodu yapıştırın.';

  @override
  String get projImportErrTooLarge =>
      'Dosya veya kod izin verilen boyut sınırını (512 KB) aşıyor.';

  @override
  String get projImportErrInvalid => 'Dosya veya kod geçersiz ya da bozuk.';

  @override
  String get projImportErrVersion =>
      'Bu paylaşım dosyası sürümü bu uygulama sürümünde desteklenmiyor.';

  @override
  String get projImportErrChecksum =>
      'Dosya bütünlük doğrulaması başarısız oldu — değiştirilmiş veya kesilmiş görünüyor.';

  @override
  String get projImportErrTooMany =>
      'Proje güvenli grup veya görev sınırını aşıyor.';

  @override
  String get projImportNoTasksSelected => 'Kurmak için en az bir görev seçin';

  @override
  String get projShareCopyMessage =>
      'Paylaşım Mesajını Kopyala (Telegram / WhatsApp)';

  @override
  String get projShareMessageCopied =>
      'Biçimlendirilmiş paylaşım mesajı kopyalandı';

  @override
  String get projShareCopyRawCode => 'Yalnızca ham kodu kopyala';

  @override
  String get projShareQrShareImage => 'QR Kartını Görsel Olarak Paylaş';

  @override
  String get projShareQrImageError =>
      'QR kartı görseli kaydedilemedi, lütfen tekrar deneyin';

  @override
  String get projShareQrCompactToggle => 'Kompakt QR (notsuz)';

  @override
  String get projShareMessagePreviewTitle => 'Mesaj Önizlemesi';

  @override
  String projShareMsgHeader(String name) {
    return 'Al-Ribat\'ta \"$name\" planı';
  }

  @override
  String projShareMsgStats(int tasks, int groups) {
    return '$tasks görev • $groups grup';
  }

  @override
  String get projShareMsgCta =>
      'Bu mesajı kopyalayıp Al-Ribat\'ta \"Projeyi İçe Aktar\" bölümüne yapıştırın:';

  @override
  String get projImportPasteMessageHint =>
      'Telegram/WhatsApp mesajını veya RIBAT-1:... kodunu yapıştırın';

  @override
  String get projCloudSectionTitle => 'Bulut Kısa Kodu (En Temiz QR)';

  @override
  String get projCloudCreateBtn => 'Kısa Kod Oluştur (RBT-...)';

  @override
  String get projCloudUpdateBtn => 'Plan Güncellemesini Yayınla';

  @override
  String projCloudPublishedSnack(String code) {
    return 'Bulut kodu yayınlandı: $code';
  }

  @override
  String projCloudUpdatedSnack(int version) {
    return 'Bulut planı güncellendi (sürüm $version)';
  }

  @override
  String projCloudInstallCount(int count) {
    return '$count kurulum';
  }

  @override
  String projCloudVersionBadge(int version) {
    return 's$version';
  }

  @override
  String get projCloudShortCodeHint =>
      'Yalnızca bu kodu paylaşın — QR kodunuz Telegram gibi çok temiz ve sade olur.';

  @override
  String get projCloudUnavailable =>
      'Bu cihazda bulut paylaşımı kullanılamıyor — çevrimdışı paylaşım (dosya, kod, QR) çalışmaya devam eder.';

  @override
  String get projCloudSignInRequired =>
      'Bulut kısa kodu oluşturmak için önce Ayarlar\'dan Google ile giriş yapın.';

  @override
  String get projCloudErrInvalidCode =>
      'Geçersiz kısa kod biçimi (örnek: RBT-7X2K9M).';

  @override
  String get projCloudErrNotFound =>
      'Bu kısa kod için paylaşılan proje bulunamadı.';

  @override
  String get projCloudErrPermission =>
      'Bu bulut projesini düzenleme izniniz yok.';

  @override
  String get projCloudErrNetwork =>
      'Şu anda buluta ulaşılamıyor. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get projCloudFetching => 'Proje buluttan alınıyor...';

  @override
  String get projCommunityBtn => 'Topluluk Kütüphanesi';

  @override
  String get projCommunityTitle => 'Topluluk Şablonları';

  @override
  String get projCommunitySubtitle =>
      'Al-Ribat kullanıcılarının paylaştığı planlar — tek dokunuşla önizle ve kur';

  @override
  String get projCommunitySearchHint => 'Topluluk şablonlarında ara...';

  @override
  String get projCommunityEmpty =>
      'Bu kategoride henüz yayınlanmış şablon yok.';

  @override
  String get projCommunityOfflineTitle =>
      'Topluluk Kütüphanesi bulut erişimi gerektirir';

  @override
  String get projCommunityOfflineDesc =>
      'Herhangi bir projeyi .ribat dosyası veya paylaşım koduyla çevrimdışı içe aktarabilirsiniz.';

  @override
  String get projCommunityImportOfflineBtn => 'Dosya veya Kod İçe Aktar';

  @override
  String get projCommunityLoadMore => 'Daha Fazla Yükle';

  @override
  String get projCommunityInstallBtn => 'Önizle ve Kur';

  @override
  String get projCommunityReportTooltip => 'Uygunsuz içeriği bildir';

  @override
  String get projCommunityReportSent =>
      'Bildiriminiz incelenmek üzere gönderildi, teşekkürler';

  @override
  String get projCommunityReportReasonSpam => 'Spam veya reklam';

  @override
  String get projCommunityReportReasonInappropriate => 'Uygunsuz içerik';

  @override
  String get projCommunityPublishToggle => 'Topluluk Kütüphanesi\'nde Yayınla';

  @override
  String get projCommunityPublishDesc =>
      'Başkalarının planınızı Topluluk Şablonları\'ndan keşfetmesini ve kurmasını sağlar';

  @override
  String get projCommunityPublishedSnack =>
      'Proje Topluluk Kütüphanesi\'nde yayınlandı';

  @override
  String get projCommunityUnpublishedSnack =>
      'Proje Topluluk Kütüphanesi\'nden kaldırıldı';

  @override
  String get settingsHomeProjectsTitle => 'Ana Sayfada Proje Görevleri';

  @override
  String get settingsHomeProjectsSubtitle =>
      'Proje görevlerinin ana sayfada görünüp görünmeyeceğini ayarlayın';

  @override
  String get settingsHomeProjectsStatusHidden => 'Gizli';

  @override
  String get settingsHomeProjectsStatusShown => 'Görünür';

  @override
  String settingsHomeProjectsStatusCustom(int shown, int total) {
    return '$total projeden $shown';
  }

  @override
  String get settingsHomeProjectsMasterTitle =>
      'Proje görevlerini ana sayfada göster';

  @override
  String get settingsHomeProjectsMasterDesc =>
      'Varsayılan olarak gizlidir; proje görevleri yalnızca Projeler sekmesinde kalır. Genel görevler, bildirimler ve istatistikler etkilenmez.';

  @override
  String get settingsHomeProjectsPerProjectHeader => 'Proje Bazında Özelleştir';

  @override
  String get settingsHomeProjectsEmpty =>
      'Henüz proje yok. Proje oluşturduğunuzda her birini özelleştirebilirsiniz.';

  @override
  String get settingsHomeProjectsResetBtn => 'İstisnaları Sıfırla';

  @override
  String get settingsHomeProjectsResetSnack =>
      'Proje görünürlük istisnaları sıfırlandı';

  @override
  String get projectShowOnHomeLabel => 'Ana Sayfada Göster';

  @override
  String get projectHideFromHomeLabel => 'Ana Sayfadan Gizle';

  @override
  String projectShownOnHomeSnack(String name) {
    return '\"$name\" artık ana sayfada görünecek';
  }

  @override
  String projectHiddenFromHomeSnack(String name) {
    return '\"$name\" artık ana sayfadan gizlendi';
  }

  @override
  String get brainDumpAiRequiredMsg =>
      'Akıllı Ayıklama yapay zeka gerektirir. Önce bir Bulut veya Yerel model kurun.';

  @override
  String get brainDumpAiSetupAction => 'AI Kur';

  @override
  String get brainDumpAiFailedMsg =>
      'AI üzerinden Akıllı Ayıklama başarısız oldu. Bağlantınızı veya AI ayarlarını kontrol edin.';

  @override
  String get brainDumpAiEmptyMsg =>
      'AI net bir öneri döndürmedi. Metninizi daha açık ifade etmeyi deneyin.';

  @override
  String get brainDumpTriagedByCloud => 'Bulut (Groq) ile ayıklandı';

  @override
  String get brainDumpTriagedByLocal => 'Yerel Model ile ayıklandı';

  @override
  String get aiStatusReady => 'Kullanıma hazır';

  @override
  String get aiStatusNeedsSetup => 'Kurulum gerekli';

  @override
  String get aiActiveEngineLabel => 'Etkin Motor';

  @override
  String get aiGlobalSettingsHeader => 'Genel Asistan Ayarları';

  @override
  String get aiSmartTriageStatusTitle => 'Akıllı Ayıklama (Zihin Dökümü)';

  @override
  String aiSmartTriageStatusReady(String engine) {
    return 'Bağlı motor: $engine';
  }

  @override
  String get aiSmartTriageStatusOff =>
      'Hazır değil — Akıllı Ayıklamayı etkinleştirmek için Bulut veya Yerel kurulumu tamamlayın.';

  @override
  String aiToolCompleteActivity(String title) {
    return '\"$title\" bugün tamamlandı olarak işaretle';
  }

  @override
  String aiToolStartFocus(String title) {
    return 'Odak oturumu başlat: $title';
  }

  @override
  String aiToolFocusDuration(int minutes) {
    return '$minutes dk';
  }

  @override
  String get aiToolAddReflection => 'Yeni tefekkür kaydet';

  @override
  String aiToolToggleProjectHome(String name) {
    return '\"$name\" ana sayfa görünürlüğünü güncelle';
  }

  @override
  String aiToolUpdateTheme(String mode) {
    return 'Temayı değiştir: $mode';
  }

  @override
  String get aiToolAdjustBtn => 'Düzenle';

  @override
  String aiToolExecuteAllBtn(int count) {
    return 'Tümünü Uygula ($count)';
  }

  @override
  String aiToolAdjustPrompt(String title) {
    return '\"$title\" önerisini şöyle düzenle: ';
  }

  @override
  String get aiQuickAddTaskChip => '+ Görev';

  @override
  String get aiQuickNewProjectChip => 'Proje Planı';

  @override
  String get aiQuickFocusChip => 'Odak Oturumu';

  @override
  String get aiQuickReflectChip => 'Yeni Tefekkür';

  @override
  String get aiQuickAddTaskPrompt =>
      'Bugünkü programıma uygun yeni bir görev ekle';

  @override
  String get aiQuickNewProjectPrompt =>
      'Net görevlerle eksiksiz bir proje planı öner';

  @override
  String get aiQuickFocusPrompt =>
      'Benim için 25 dakikalık bir odak oturumu başlat';

  @override
  String get aiQuickReflectPrompt =>
      'Günüm hakkında kısa bir tefekkür yazmama yardım et';

  @override
  String get aiToolBtnStartFocus => 'Oturumu Başlat';

  @override
  String get aiToolBtnDelete => 'Silmeyi Onayla';

  @override
  String get aiToolBtnComplete => 'Tamamla';

  @override
  String get aiToolBtnSaveReflection => 'Tefekkürü Kaydet';

  @override
  String get aiToolBtnCreateProject => 'Proje Oluştur';

  @override
  String get aiToolBtnApplyEdit => 'Düzenlemeyi Uygula';

  @override
  String get aiToolBtnApply => 'Uygula';

  @override
  String get aiToolOpenBtn => 'Aç';

  @override
  String get aiStyleSectionTitle => 'İletişim Tarzı ve Hafıza';

  @override
  String get aiToneLabel => 'Asistan Tonu';

  @override
  String get aiToneAuto => 'Otomatik';

  @override
  String get aiToneGentle => 'Nazik';

  @override
  String get aiToneBalanced => 'Dengeli';

  @override
  String get aiToneFirm => 'Kararlı';

  @override
  String get aiVerbosityLabel => 'Yanıt Uzunluğu';

  @override
  String get aiVerbosityConcise => 'Kısa';

  @override
  String get aiVerbosityNormal => 'Dengeli';

  @override
  String get aiVerbosityDetailed => 'Detaylı';

  @override
  String get aiMemoryTitle => 'Öğrenilen Tarz Notları';

  @override
  String get aiMemoryEmpty =>
      'Henüz kaydedilmiş tarz notu yok. Sohbet sırasında Ribat\'a söyleyebilirsiniz.';

  @override
  String get aiMemoryResetBtn => 'Tarz Hafızasını Temizle';

  @override
  String get aiMemoryResetSnack => 'Tarz hafızası temizlendi';

  @override
  String get aiToolUpdateUserStyle => 'İletişim tarzını güncelle';

  @override
  String get aiToolBtnSavePreference => 'Tercihi Kaydet';

  @override
  String syncDriveMeta(String date, String size) {
    return 'Son yedek: $date • $size';
  }

  @override
  String get syncDriveNoBackupYet => 'Drive üzerinde henüz yedek yok';

  @override
  String syncImportPreviewSubtitle(
      int activities, int projects, int reflections) {
    return '$activities etkinlik • $reflections tefekkür • $projects proje';
  }

  @override
  String get syncIcsRangeTitle => 'Dışa aktarma aralığı (.ics)';

  @override
  String get syncIcsRangeToday => 'Yalnızca bugün';

  @override
  String get syncIcsRangeWeek => '7 gün (tekrarlı)';

  @override
  String get syncIcsRangeMonth => '30 gün (tekrarlı)';

  @override
  String get syncGcalAutoSwitchTitle => 'Google Takvim ile otomatik eşitle';

  @override
  String syncGcalLastSync(String date) {
    return 'Son eşitleme: $date';
  }

  @override
  String get projectsImportSharedTitle => 'Paylaşılan projeyi içe aktar';

  @override
  String get projectsImportSharedSub =>
      '.ribat dosyası aç, kod yapıştır veya QR tara';

  @override
  String get projectsStarterSectionTitle => 'Şablonla başla';

  @override
  String get projectsSeeAllTemplates => 'Tümünü gör';

  @override
  String get projectsMenuTitle => 'Proje seçenekleri';

  @override
  String projectsBulkAssignCountSub(int count) {
    return 'Bir projeye bağlı olmayan $count genel görev';
  }

  @override
  String get homeHeaderAiLabel => 'Asistan';

  @override
  String get onboardingSkip => 'Geç';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingStart => 'Yolculuğa başla';

  @override
  String get onboardingReplayTitle => 'Uygulama tanıtımını tekrar izle';

  @override
  String get onboardingReplaySub =>
      'Hoş geldiniz turunu ve temel özellikleri görüntüle';

  @override
  String get onboardingS1Title => 'Al-Ribat’a hoş geldiniz';

  @override
  String get onboardingS1Body =>
      'Namazı gününüzün merkezine koyun; görevlerinizi ezanlar arasında huzur ve netlikle düzenleyin.';

  @override
  String get onboardingS1Hadith =>
      '“Bir namazdan sonra diğer namazı beklemek; işte Ribat budur.”';

  @override
  String get onboardingS2Title => 'Derin odak ve sakin tefekkür';

  @override
  String get onboardingS2Body =>
      'Namaz vakitleriyle uyumlu odak oturumları ve tefekkürlerinizi yazıp paylaşabileceğiniz sakin bir alan.';

  @override
  String get onboardingS3Title => 'Projeler ve kolay paylaşım';

  @override
  String get onboardingS3Body =>
      'Büyük hedefleri gruplara ve görevlere bölün, şablonlarla başlayın veya .ribat / QR ile paylaşın.';

  @override
  String get onboardingS3SharePill => '.ribat dosyası · QR';

  @override
  String get onboardingS4Title => 'Gizli ve size özel';

  @override
  String get onboardingS4Body =>
      'Reklam ve takip olmadan %100 çevrimdışı, 6 dil, açık ve koyu tema ile yerel kilit koruması.';

  @override
  String get onboardingPillOffline => '%100 Çevrimdışı';

  @override
  String get onboardingPillNoAds => 'Reklamsız';

  @override
  String get onboardingPillPrivate => 'Gizli ve Güvenli';

  @override
  String get onboardingPillLanguages => '6 Dil';

  @override
  String get onboardingPillTheme => 'Açık & Koyu';

  @override
  String get onboardingS5Title => 'Başlamaya hazırsınız';

  @override
  String get onboardingS5Body =>
      'Doğru vakitler için konumu otomatik veya manuel seçip bildirimleri şimdi açın ya da Ayarlar’dan düzenleyin.';

  @override
  String get onboardingEnableLocation => 'Konumu otomatik belirle';

  @override
  String get onboardingEnableLocationDone => 'Konum belirlendi';

  @override
  String get onboardingEnableLocationManual => 'Şehri manuel seç';

  @override
  String get onboardingEnableNotif => 'Namaz bildirimlerini aç';

  @override
  String get onboardingEnableNotifDone => 'Bildirimler etkinleştirildi';

  @override
  String get notifSummaryChannelName => 'Günlük Özetler';

  @override
  String notifPrayerEntryTitle1(String prayer) {
    return '$prayer vakti geldi';
  }

  @override
  String notifPrayerEntryTitle2(String prayer) {
    return '$prayer ile huzur bul';
  }

  @override
  String notifPrayerEntryTitle3(String prayer) {
    return 'En önemli anın şimdi: $prayer';
  }

  @override
  String get notifPrayerEntryBody =>
      'Gününü düzenleyen huzurlu dakikalar; kılınca onayla.';

  @override
  String notifPrayerCheckTitle1(String prayer) {
    return '$prayer namazını kıldın mı?';
  }

  @override
  String notifPrayerCheckTitle2(String prayer) {
    return '$prayer için nazik bir hatırlatma';
  }

  @override
  String get notifPrayerCheckBody =>
      'İki sakin dakika yeter — onaylayınca hemen kapanır.';

  @override
  String get notifActionPrayed => 'Kıldım ✓';

  @override
  String get notifActionSnooze15 => '15 dk sonra';

  @override
  String get notifActionDone => 'Tamam ✓';

  @override
  String get notifActionSnooze30 => '30 dk ertele';

  @override
  String get notifActionBreak5 => '5 dk mola';

  @override
  String get notifActionWriteNote => 'Not yaz';

  @override
  String get notifActionStartDay => 'Güne başla';

  @override
  String get notifActionWriteReflection => 'Tefekkür yaz';

  @override
  String get notifTaskBodyDefault => 'Tamamlamak veya ertelemek için dokun.';

  @override
  String notifFocusEndedTitleMin(int minutes) {
    return 'Oturum tamamlandı · $minutes dk';
  }

  @override
  String get notifMorningTitle => 'Huzurlu sabah — Günün başlangıcı';

  @override
  String notifMorningBody(int count, String nextPrayer) {
    return 'Bugün $count görev · Sonraki: $nextPrayer.';
  }

  @override
  String get notifEveningTitle => 'Gün sonu — Sakin bir özet';

  @override
  String notifEveningBody(int prayed, int tasks, int focusMin) {
    return 'Namaz $prayed/5 · Görev $tasks · Odak $focusMin dk.';
  }

  @override
  String get notifSoundCalm => 'Sükunet';

  @override
  String get notifSoundChime => 'Berraklık';

  @override
  String get notifSoundBreeze => 'Esinti';

  @override
  String get notifSoundResonant => 'Vakar';

  @override
  String get notifSoundSystem => 'Sistem sesi';

  @override
  String get notifSoundSilent => 'Sessiz';

  @override
  String get notifSoundCustom => 'Özel ses dosyası';

  @override
  String get notifSoundPickFile => 'Cihazdan ses dosyası seç';

  @override
  String get notifSoundImportFailed =>
      'Ses dosyası kaydedilemedi. Daha küçük bir MP3 / OGG / WAV deneyin.';

  @override
  String get notifSendTestTitle => 'Deneme bildirimi gönder';

  @override
  String get notifSendTestSub =>
      'Sesi dinle ve Kıldım ✓ / ertele düğmelerini dene';

  @override
  String get notifTestSentToast => 'Deneme bildirimi gönderildi';

  @override
  String get notifPrayerEntryToggleTitle => 'Namaz vakti giriş uyarısı';

  @override
  String get notifPrayerEntryToggleSub =>
      'Kıldım ✓ ve 15 dk ertele düğmeleriyle';

  @override
  String get notifPrayerSoundTitle => 'Namaz sesi';

  @override
  String get notifFocusSectionHeader => 'Derin Odak';

  @override
  String get notifFocusCompleteToggleTitle => 'Odak oturumu bitiş uyarısı';

  @override
  String get notifFocusCompleteToggleSub => 'Mola ve hızlı not düğmeleriyle';

  @override
  String get notifFocusSoundTitle => 'Odak sesi';

  @override
  String get notifTasksSectionHeader => 'Görevler ve Alışkanlıklar';

  @override
  String get notifTasksToggleTitle => 'Görev hatırlatıcıları';

  @override
  String get notifTasksToggleSub => 'Tamam ✓ ve 30 dk ertele ile kısa uyarılar';

  @override
  String get notifMuteInPrayerTitle => 'Namaz vaktine saygı göster';

  @override
  String get notifMuteInPrayerSub =>
      'Görev uyarılarını namaz bitene kadar otomatik kaydır';

  @override
  String get notifTaskSoundTitle => 'Görev sesi';

  @override
  String get notifSummarySectionHeader => 'Günlük Özetler';

  @override
  String get notifMorningSummaryTitle => 'Güne başlangıç özeti';

  @override
  String get notifEveningSummaryTitle => 'Gün sonu özeti';

  @override
  String get notifSummaryTimingTitle =>
      'Zamanlamayı değiştir (sabit / namaz bağlı)';

  @override
  String notifAfterFajrSub(int minutes) {
    return 'Sabah namazından $minutes dk sonra';
  }

  @override
  String notifAfterIshaSub(int minutes) {
    return 'Yatsı namazından $minutes dk sonra';
  }

  @override
  String get widgetDayMapTitle => 'Gün Haritası';

  @override
  String get widgetPrayersTitle => 'Bugünün Namazları';

  @override
  String get widgetPrayersSubtitle => 'Kıldığınızı onaylamak için dokunun';

  @override
  String get widgetTasksTitle => 'Bugünün Görevleri';

  @override
  String get widgetTasksEmpty => 'Bugün için görev yok';

  @override
  String get widgetNowBadge => 'Şimdi';

  @override
  String get widgetNoTasksLinked => 'Ribat için sakin vakit';

  @override
  String get widgetNextPrayerLabel => 'Sonraki Namaz';

  @override
  String get widgetRemainingPrefix => 'Kalan';

  @override
  String get widgetFocusTitle => 'Odak';

  @override
  String get widgetFocusStart25 => '25 dk Başlat';

  @override
  String get widgetFocusRunning => 'Devam ediyor';

  @override
  String get widgetFocusPaused => 'Duraklatıldı';

  @override
  String get widgetRingsTitle => 'Gün Dengesi';

  @override
  String get widgetRingsPrayers => 'Namaz';

  @override
  String get widgetRingsTasks => 'Görev';

  @override
  String get widgetRingsFocus => 'Odak';

  @override
  String get widgetRingsMinShort => 'dk';

  @override
  String get widgetHeroPriority => 'Şu an öncelik';

  @override
  String get widgetHeroStartFocus => 'Odağı Başlat';

  @override
  String get widgetHeroDone => 'Tamam ✓';

  @override
  String get widgetHeroAllClear => 'Sakin ve düzenli bir gün';

  @override
  String get widgetGridTitle => '28 günlük ritim';

  @override
  String get widgetGridSubtitle => 'Küçük istikrarlı adımlar';

  @override
  String get widgetReflectionTitle => 'Günlük Tefekkür';

  @override
  String get widgetReflectionMotto => '“İşte bu Ribat’tır”';

  @override
  String get widgetReflectionWrite => 'Not yaz';

  @override
  String get widgetReflectionFallback =>
      '“İki namaz arasına samimiyetle verdiğin vakit, gününün kalanına bereket getirir.”';

  @override
  String get widgetProjectEmptyTitle => 'İlk projeyi başlat';

  @override
  String get widgetProjectEmptySub => 'Hedefini net adımlara böl';

  @override
  String get widgetProjectContinue => 'Devam et';

  @override
  String get supportRibbonTitle => 'Al-Ribat\'ı Destekle';

  @override
  String get supportRibbonSub =>
      '%100 ücretsiz ve reklamsız · Gönüllü destek gelişimine katkı sağlar';

  @override
  String get supportScreenTitle => 'Al-Ribat\'ı Destekle';

  @override
  String get supportHeroTitle => 'Sizin için tamamen ücretsiz';

  @override
  String get supportHeroBadge => 'Reklam yok · Kilitli özellik yok';

  @override
  String get supportHeroBody =>
      'Al-Ribat, reklam ve ödeme duvarı olmadan herkese açık kalması için yapıldı. Size faydalı olduysa ve gelişimini desteklemek isterseniz teşekkürler. Duanız ve uygulamayı paylaşmanız da aynı derecede değerlidir.';

  @override
  String get supportOpenHubButton => 'Resmî Destek Sayfasından Katkı Sağla';

  @override
  String get supportHubMethodsNote =>
      'PayPal, Patreon, InstaPay ve Vodafone Cash içerir';

  @override
  String get supportFreeWaysHeader => 'Destek olmanın ücretsiz yolları';

  @override
  String get supportShareTitle => 'Al-Ribat\'ı sevdiklerinle paylaş';

  @override
  String get supportShareSub => 'Resmî site bağlantısını kopyalayıp gönder';

  @override
  String get supportLinkCopied => 'Al-Ribat bağlantısı kopyalandı ✓';

  @override
  String get supportFeedbackTitle => 'Görüş veya öneri gönder';

  @override
  String get supportFeedbackSub =>
      'Fikirleriniz gelecek güncellemeleri şekillendirir';

  @override
  String get supportSuggestMethodTitle => 'Başka bir destek yöntemi öner';

  @override
  String get supportSuggestMethodSub =>
      'Size en kolay ödeme yöntemini bize bildirin';

  @override
  String get supportClosingNote =>
      'Al-Ribat\'ı kullandığınız için teşekkürler — tüm destek tamamen isteğe bağlıdır ve hiçbir özelliği kilitlemez veya açmaz.';

  @override
  String get diagPromptTitle => 'Al-Ribat\'ı Geliştirmeye Yardımcı Olun';

  @override
  String get diagPromptBody =>
      'Teknik hata kayıtlarının cihazınızda yerel olarak saklanmasını ister misiniz? Bu tamamen isteğe bağlıdır; izleme veya otomatik yükleme yoktur.';

  @override
  String get diagPromptIncluded =>
      'Yalnızca kaydedilenler: hata türü, zamanı, uygulama sürümü ve işletim sistemi.';

  @override
  String get diagPromptExcluded =>
      'Asla kaydedilmez: etkinlikleriniz, tefekkürleriniz, konumunuz veya kişisel verileriniz.';

  @override
  String get diagPromptEnable => 'Etkinleştir (İsteğe Bağlı)';

  @override
  String get diagPromptSkip => 'Şimdi Değil';

  @override
  String get diagSettingsTitle => 'Tanılama Kayıtları';

  @override
  String get diagSettingsSub => 'İsteğe bağlı · Yalnızca yerel, izleme yok';

  @override
  String get diagToggleTitle => 'Hata Kayıtlarını Yerel Olarak Kaydet';

  @override
  String get diagToggleSub =>
      'Bir sorun bildirirken manuel olarak paylaşabilmeniz için yalnızca cihazınızda tutulur';

  @override
  String diagEntriesCount(int count) {
    return 'Kaydedilen günlük sayısı: $count';
  }

  @override
  String get diagShareBtn => 'Günlük Dosyasını Paylaş (.txt)';

  @override
  String get diagTelegramBtn => 'Al-Ribat Topluluğu ile Gönder (Telegram)';

  @override
  String get diagTelegramHint =>
      'Sorunu çözmemize yardımcı olmak için günlük dosyasını resmi kanalın mesajlarına veya yorumlarına ekleyebilirsiniz.';

  @override
  String get diagClearBtn => 'Kayıtları Temizle';

  @override
  String get diagClearedSnack => 'Tanılama kayıtları temizlendi';

  @override
  String get diagEmptyPreview => 'Şu anda kayıtlı hata günlüğü yok.';

  @override
  String get diagPreviewHeader => 'Son Kayıtların Önizlemesi';
}
