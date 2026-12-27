// Automated real-app screenshot generator for Google Play Store & website.
// Generates 36 crisp screenshots (6 locales x 6 screens) populated with
// culturally natural sample data — zero empty states!
//
// Run:
//   flutter test tool/store_screenshots_test.dart --no-pub
//
// Or run the full end-to-end pipeline (capture + compose + website sync):
//   bash tool/generate_store_assets.sh
import 'dart:io';
import 'dart:ui' as ui;

import 'package:al_ribat/app/app.dart';
import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/features/activities/data/activity_item_model.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/focus/data/work_session_item_model.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/reflections/data/reflection_entry_model.dart';
import 'package:al_ribat/features/reflections/domain/reflection_entry.dart';
import 'package:al_ribat/features/settings/data/app_settings_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

class _SampleLocaleData {
  const _SampleLocaleData({
    required this.lang,
    required this.code,
    required this.locationLabel,
    required this.homeTasks,
    required this.projects,
    required this.reflections,
    required this.sessions,
  });

  final AppLanguage lang;
  final String code;
  final String locationLabel;
  final List<_SampleTask> homeTasks;
  final List<_SampleProject> projects;
  final List<_SampleReflection> reflections;
  final List<String> sessions;
}

class _SampleTask {
  const _SampleTask({
    required this.title,
    required this.phase,
    required this.type,
    this.doneToday = false,
    this.isMeasurable = false,
    this.goal,
    this.unit,
    this.progress = 0,
    this.colorHex,
  });

  final String title;
  final PrayerPhase phase;
  final ActivityType type;
  final bool doneToday;
  final bool isMeasurable;
  final double? goal;
  final String? unit;
  final double progress;
  final String? colorHex;
}

class _SampleProject {
  const _SampleProject({
    required this.name,
    required this.group,
    required this.tasks,
    required this.doneCount,
    required this.colorHex,
  });

  final String name;
  final String group;
  final List<String> tasks;
  final int doneCount;
  final String colorHex;
}

class _SampleReflection {
  const _SampleReflection({
    required this.title,
    required this.text,
    required this.moods,
    required this.phase,
  });

  final String title;
  final String text;
  final List<String> moods;
  final String phase;
}

final _locales = <_SampleLocaleData>[
  const _SampleLocaleData(
    lang: AppLanguage.ar,
    code: 'ar',
    locationLabel: 'القاهرة، مصر',
    homeTasks: [
      _SampleTask(
        title: 'أذكار الصباح',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        doneToday: true,
        colorHex: '#0F9D76',
      ),
      _SampleTask(
        title: 'ورد القرآن اليومي',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        isMeasurable: true,
        goal: 10,
        unit: 'صفحات',
        progress: 6,
        colorHex: '#15803D',
      ),
      _SampleTask(
        title: 'مراجعة مهام اليوم بهدوء',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        colorHex: '#2563EB',
      ),
      _SampleTask(
        title: 'جلسة عمل عميق (45 د)',
        phase: PrayerPhase.dhuhr,
        type: ActivityType.afterPrayer,
        colorHex: '#D98A1A',
      ),
      _SampleTask(
        title: 'أذكار المساء والمشي',
        phase: PrayerPhase.asr,
        type: ActivityType.afterPrayer,
        colorHex: '#C9643B',
      ),
      _SampleTask(
        title: 'سورة الملك قبل النوم',
        phase: PrayerPhase.isha,
        type: ActivityType.afterPrayer,
        colorHex: '#4F67D8',
      ),
    ],
    projects: [
      _SampleProject(
        name: 'حفظ جزء عمّ',
        group: 'القرآن',
        tasks: ['مراجعة النبأ', 'حفظ النازعات', 'تثبيت عبس', 'مراجعة التكوير'],
        doneCount: 2,
        colorHex: '#0F9D76',
      ),
      _SampleProject(
        name: 'خطة القراءة الشهرية',
        group: 'تطوير الذات',
        tasks: ['اختيار الكتاب', 'قراءة الفصل الأول', 'تلخيص الأفكار', 'مراجعة الملاحظات'],
        doneCount: 3,
        colorHex: '#D98A1A',
      ),
      _SampleProject(
        name: 'مشروع العمل الرئيسي',
        group: 'العمل',
        tasks: ['تحديد الأولويات', 'تنفيذ المهام الأساسية', 'مراجعة الجودة'],
        doneCount: 1,
        colorHex: '#4F67D8',
      ),
    ],
    reflections: [
      _SampleReflection(
        title: 'بركة البداية مع الفجر',
        text: 'حين بدأت يومي بهدوء بعد صلاة الفجر، أنجزت أهم مهامي قبل الظهر بلا توتر ولا تشتّت.',
        moods: ['مطمئن', 'ممتن'],
        phase: 'fajr',
      ),
      _SampleReflection(
        title: 'التركيز بين الصلوات',
        text: 'تقسيم اليوم إلى فواصل واضحة بين الأذان والآخر جعلني أحفظ وقتي وأشعر بطمأنينة أكبر.',
        moods: ['هادئ'],
        phase: 'dhuhr',
      ),
      _SampleReflection(
        title: 'لحظة امتنان مسائية',
        text: 'الحمد لله على التوفيق اليوم. خطوات صغيرة ثابتة خير من انقطاع طويل.',
        moods: ['ممتن'],
        phase: 'maghrib',
      ),
    ],
    sessions: ['جلسة ورد الصباح', 'عمل عميق على المشروع', 'قراءة ومراجعة هادئة', 'تلخيص ملاحظات الأسبوع'],
  ),
  const _SampleLocaleData(
    lang: AppLanguage.en,
    code: 'en',
    locationLabel: 'London, UK',
    homeTasks: [
      _SampleTask(
        title: 'Morning Adhkar',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        doneToday: true,
        colorHex: '#0F9D76',
      ),
      _SampleTask(
        title: 'Daily Quran Reading',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        isMeasurable: true,
        goal: 10,
        unit: 'pages',
        progress: 6,
        colorHex: '#15803D',
      ),
      _SampleTask(
        title: 'Plan today calmly',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        colorHex: '#2563EB',
      ),
      _SampleTask(
        title: 'Deep work block (45m)',
        phase: PrayerPhase.dhuhr,
        type: ActivityType.afterPrayer,
        colorHex: '#D98A1A',
      ),
      _SampleTask(
        title: 'Evening Adhkar & walk',
        phase: PrayerPhase.asr,
        type: ActivityType.afterPrayer,
        colorHex: '#C9643B',
      ),
      _SampleTask(
        title: 'Surah Al-Mulk before sleep',
        phase: PrayerPhase.isha,
        type: ActivityType.afterPrayer,
        colorHex: '#4F67D8',
      ),
    ],
    projects: [
      _SampleProject(
        name: 'Juz Amma Memorization',
        group: 'Quran',
        tasks: ['Review An-Naba', 'Memorize An-Naziat', 'Consolidate Abasa', 'Review At-Takwir'],
        doneCount: 2,
        colorHex: '#0F9D76',
      ),
      _SampleProject(
        name: 'Monthly Reading Plan',
        group: 'Growth',
        tasks: ['Choose book', 'Read chapter one', 'Summarize takeaways', 'Review notes'],
        doneCount: 3,
        colorHex: '#D98A1A',
      ),
      _SampleProject(
        name: 'Key Work Milestone',
        group: 'Work',
        tasks: ['Define priorities', 'Complete core tasks', 'Quality review'],
        doneCount: 1,
        colorHex: '#4F67D8',
      ),
    ],
    reflections: [
      _SampleReflection(
        title: 'Blessing of an early Fajr start',
        text: 'Starting calmly right after Fajr helped me finish my top priorities before Dhuhr with peace of mind.',
        moods: ['مطمئن', 'ممتن'],
        phase: 'fajr',
      ),
      _SampleReflection(
        title: 'Focus between prayers',
        text: 'Natural windows from one Adhan to the next keep distractions away and protect my attention.',
        moods: ['هادئ'],
        phase: 'dhuhr',
      ),
      _SampleReflection(
        title: 'Evening gratitude',
        text: 'Small consistent steps every day bring lasting barakah and calm progress.',
        moods: ['ممتن'],
        phase: 'maghrib',
      ),
    ],
    sessions: ['Morning Quran session', 'Deep project work', 'Calm reading block', 'Weekly review notes'],
  ),
  const _SampleLocaleData(
    lang: AppLanguage.id,
    code: 'id',
    locationLabel: 'Jakarta, Indonesia',
    homeTasks: [
      _SampleTask(
        title: 'Dzikir Pagi',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        doneToday: true,
        colorHex: '#0F9D76',
      ),
      _SampleTask(
        title: 'Tilawah Al-Quran Harian',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        isMeasurable: true,
        goal: 10,
        unit: 'halaman',
        progress: 6,
        colorHex: '#15803D',
      ),
      _SampleTask(
        title: 'Susun prioritas hari ini',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        colorHex: '#2563EB',
      ),
      _SampleTask(
        title: 'Sesi fokus kerja (45m)',
        phase: PrayerPhase.dhuhr,
        type: ActivityType.afterPrayer,
        colorHex: '#D98A1A',
      ),
      _SampleTask(
        title: 'Dzikir petang & jalan sore',
        phase: PrayerPhase.asr,
        type: ActivityType.afterPrayer,
        colorHex: '#C9643B',
      ),
      _SampleTask(
        title: 'Surah Al-Mulk sebelum tidur',
        phase: PrayerPhase.isha,
        type: ActivityType.afterPrayer,
        colorHex: '#4F67D8',
      ),
    ],
    projects: [
      _SampleProject(
        name: 'Hafalan Juz Amma',
        group: 'Quran',
        tasks: ['Murojaah An-Naba', 'Hafal An-Naziat', 'Ulangi Abasa', 'Murojaah At-Takwir'],
        doneCount: 2,
        colorHex: '#0F9D76',
      ),
      _SampleProject(
        name: 'Target Baca Bulanan',
        group: 'Pribadi',
        tasks: ['Pilih buku', 'Baca bab pertama', 'Catat inti sari', 'Ulas catatan'],
        doneCount: 3,
        colorHex: '#D98A1A',
      ),
      _SampleProject(
        name: 'Proyek Kerja Utama',
        group: 'Kerja',
        tasks: ['Tentukan prioritas', 'Kerjakan inti tugas', 'Evaluasi kualitas'],
        doneCount: 1,
        colorHex: '#4F67D8',
      ),
    ],
    reflections: [
      _SampleReflection(
        title: 'Keberkahan memulai dari Subuh',
        text: 'Memulai hari dengan tenang setelah Subuh membuat tugas terpenting selesai sebelum Dzuhur.',
        moods: ['مطمئن', 'ممتن'],
        phase: 'fajr',
      ),
      _SampleReflection(
        title: 'Fokus di antara waktu sholat',
        text: 'Membagi hari mengikuti jeda adzan menjaga pikiran tetap tenang dan terarah.',
        moods: ['هادئ'],
        phase: 'dhuhr',
      ),
      _SampleReflection(
        title: 'Syukur di waktu senja',
        text: 'Langkah kecil yang istiqomah jauh lebih baik daripada terburu-buru lalu berhenti.',
        moods: ['ممتن'],
        phase: 'maghrib',
      ),
    ],
    sessions: ['Sesi tilawah pagi', 'Fokus kerja proyek', 'Membaca dengan tenang', 'Ringkasan mingguan'],
  ),
  const _SampleLocaleData(
    lang: AppLanguage.tr,
    code: 'tr',
    locationLabel: 'İstanbul, Türkiye',
    homeTasks: [
      _SampleTask(
        title: 'Sabah Zikirleri',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        doneToday: true,
        colorHex: '#0F9D76',
      ),
      _SampleTask(
        title: 'Günlük Kuran Tilaveti',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        isMeasurable: true,
        goal: 10,
        unit: 'sayfa',
        progress: 6,
        colorHex: '#15803D',
      ),
      _SampleTask(
        title: 'Günü sakince planla',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        colorHex: '#2563EB',
      ),
      _SampleTask(
        title: 'Derin çalışma (45 dk)',
        phase: PrayerPhase.dhuhr,
        type: ActivityType.afterPrayer,
        colorHex: '#D98A1A',
      ),
      _SampleTask(
        title: 'Akşam zikirleri ve yürüyüş',
        phase: PrayerPhase.asr,
        type: ActivityType.afterPrayer,
        colorHex: '#C9643B',
      ),
      _SampleTask(
        title: 'Uyumadan önce Mülk Suresi',
        phase: PrayerPhase.isha,
        type: ActivityType.afterPrayer,
        colorHex: '#4F67D8',
      ),
    ],
    projects: [
      _SampleProject(
        name: 'Amme Cüzü Ezberi',
        group: 'Kuran',
        tasks: ['Nebe tekrar', 'Naziat ezber', 'Abese pekiştirme', 'Tekvir tekrar'],
        doneCount: 2,
        colorHex: '#0F9D76',
      ),
      _SampleProject(
        name: 'Aylık Okuma Planı',
        group: 'Gelişim',
        tasks: ['Kitap seçimi', 'İlk bölümü oku', 'Notları özetle', 'Tekrar et'],
        doneCount: 3,
        colorHex: '#D98A1A',
      ),
      _SampleProject(
        name: 'Ana İş Projesi',
        group: 'İş',
        tasks: ['Öncelikleri belirle', 'Temel görevleri bitir', 'Kalite kontrolü'],
        doneCount: 1,
        colorHex: '#4F67D8',
      ),
    ],
    reflections: [
      _SampleReflection(
        title: 'Sabah namazı bereketi',
        text: 'Güne sabah namazından sonra huzurla başlayınca en önemli işlerimi öğleden önce bitirdim.',
        moods: ['مطمئن', 'ممتن'],
        phase: 'fajr',
      ),
      _SampleReflection(
        title: 'Namaz vakitleri arasında odak',
        text: 'Günü ezanlar arasındaki doğal aralıklara bölmek dikkat dağınıklığını azalttı.',
        moods: ['هادئ'],
        phase: 'dhuhr',
      ),
      _SampleReflection(
        title: 'Akşam şükrü',
        text: 'Her gün atılan küçük ama istikrarlı adımlar gerçek bereketi getiriyor.',
        moods: ['ممتن'],
        phase: 'maghrib',
      ),
    ],
    sessions: ['Sabah tilavet oturumu', 'Derin proje çalışması', 'Sakin okuma saati', 'Haftalık değerlendirme'],
  ),
  const _SampleLocaleData(
    lang: AppLanguage.fr,
    code: 'fr',
    locationLabel: 'Paris, France',
    homeTasks: [
      _SampleTask(
        title: 'Invocations du matin',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        doneToday: true,
        colorHex: '#0F9D76',
      ),
      _SampleTask(
        title: 'Lecture quotidienne du Coran',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        isMeasurable: true,
        goal: 10,
        unit: 'pages',
        progress: 6,
        colorHex: '#15803D',
      ),
      _SampleTask(
        title: 'Planifier la journée',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        colorHex: '#2563EB',
      ),
      _SampleTask(
        title: 'Session focus (45 min)',
        phase: PrayerPhase.dhuhr,
        type: ActivityType.afterPrayer,
        colorHex: '#D98A1A',
      ),
      _SampleTask(
        title: 'Invocations du soir & marche',
        phase: PrayerPhase.asr,
        type: ActivityType.afterPrayer,
        colorHex: '#C9643B',
      ),
      _SampleTask(
        title: 'Sourate Al-Mulk avant dormir',
        phase: PrayerPhase.isha,
        type: ActivityType.afterPrayer,
        colorHex: '#4F67D8',
      ),
    ],
    projects: [
      _SampleProject(
        name: 'Mémorisation Juz Amma',
        group: 'Coran',
        tasks: ['Réviser An-Naba', 'Mémoriser An-Naziat', 'Consolider Abasa', 'Réviser At-Takwir'],
        doneCount: 2,
        colorHex: '#0F9D76',
      ),
      _SampleProject(
        name: 'Programme de lecture',
        group: 'Personnel',
        tasks: ['Choisir un livre', 'Lire le 1er chapitre', 'Résumer les idées', 'Relire les notes'],
        doneCount: 3,
        colorHex: '#D98A1A',
      ),
      _SampleProject(
        name: 'Projet principal',
        group: 'Travail',
        tasks: ['Définir les priorités', 'Avancer sur l’essentiel', 'Relecture finale'],
        doneCount: 1,
        colorHex: '#4F67D8',
      ),
    ],
    reflections: [
      _SampleReflection(
        title: 'La sérénité dès le Fajr',
        text: 'Commencer calmement après le Fajr m’a permis de terminer l’essentiel avant le Dhuhr.',
        moods: ['مطمئن', 'ممتن'],
        phase: 'fajr',
      ),
      _SampleReflection(
        title: 'Concentration entre prières',
        text: 'Découper la journée d’un Adhan à l’autre protège mon attention avec douceur.',
        moods: ['هادئ'],
        phase: 'dhuhr',
      ),
      _SampleReflection(
        title: 'Gratitude du soir',
        text: 'De petits pas réguliers valent bien plus qu’un effort intense mais éphémère.',
        moods: ['ممتن'],
        phase: 'maghrib',
      ),
    ],
    sessions: ['Lecture du matin', 'Travail approfondi', 'Lecture au calme', 'Bilan hebdomadaire'],
  ),
  const _SampleLocaleData(
    lang: AppLanguage.ur,
    code: 'ur',
    locationLabel: 'لاہور، پاکستان',
    homeTasks: [
      _SampleTask(
        title: 'صبح کے اذکار',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        doneToday: true,
        colorHex: '#0F9D76',
      ),
      _SampleTask(
        title: 'روزانہ تلاوتِ قرآن',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        isMeasurable: true,
        goal: 10,
        unit: 'صفحات',
        progress: 6,
        colorHex: '#15803D',
      ),
      _SampleTask(
        title: 'آج کے کاموں کی ترتیب',
        phase: PrayerPhase.fajr,
        type: ActivityType.afterPrayer,
        colorHex: '#2563EB',
      ),
      _SampleTask(
        title: 'توجہ کے ساتھ کام (45 منٹ)',
        phase: PrayerPhase.dhuhr,
        type: ActivityType.afterPrayer,
        colorHex: '#D98A1A',
      ),
      _SampleTask(
        title: 'شام کے اذکار اور چہل قدمی',
        phase: PrayerPhase.asr,
        type: ActivityType.afterPrayer,
        colorHex: '#C9643B',
      ),
      _SampleTask(
        title: 'سونے سے پہلے سورہ ملک',
        phase: PrayerPhase.isha,
        type: ActivityType.afterPrayer,
        colorHex: '#4F67D8',
      ),
    ],
    projects: [
      _SampleProject(
        name: 'حفظِ عمّ پارہ',
        group: 'قرآن',
        tasks: ['سورہ نبا کا دور', 'سورہ نازعات حفظ', 'سورہ عبس پختگی', 'سورہ تکویر دہرائی'],
        doneCount: 2,
        colorHex: '#0F9D76',
      ),
      _SampleProject(
        name: 'ماہانہ مطالعہ منصوبہ',
        group: 'ترقی',
        tasks: ['کتاب کا انتخاب', 'پہلا باب مطالعہ', 'نکات کا خلاصہ', 'دہرائی'],
        doneCount: 3,
        colorHex: '#D98A1A',
      ),
      _SampleProject(
        name: 'اہم دفتری منصوبہ',
        group: 'کام',
        tasks: ['ترجیحات کا تعین', 'بنیادی کام مکمل کریں', 'معیار کا جائزہ'],
        doneCount: 1,
        colorHex: '#4F67D8',
      ),
    ],
    reflections: [
      _SampleReflection(
        title: 'فجر سے دن کی برکت',
        text: 'فجر کے بعد پرسکون آغاز کی بدولت ظہر سے پہلے ہی اہم ترین کام مکمل ہو گئے۔',
        moods: ['مطمئن', 'ممتن'],
        phase: 'fajr',
      ),
      _SampleReflection(
        title: 'نمازوں کے درمیان یکسوئی',
        text: 'دن کو اذان سے اذان تک تقسیم کرنے سے ذہنی سکون اور توجہ میں اضافہ ہوا۔',
        moods: ['هادئ'],
        phase: 'dhuhr',
      ),
      _SampleReflection(
        title: 'شام کا شکر',
        text: 'مسلسل چھوٹے قدم بڑی کامیابی اور برکت کا سبب بنتے ہیں۔',
        moods: ['ممتن'],
        phase: 'maghrib',
      ),
    ],
    sessions: ['صبح کی تلاوت', 'گہرا دفتری کام', 'پرسکون مطالعہ', 'ہفتہ وار جائزہ'],
  ),
];

String _dateKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

Future<void> _loadFontFile(String family, List<String> paths) async {
  final loader = FontLoader(family);
  int loaded = 0;
  for (final p in paths) {
    final f = File(p);
    if (f.existsSync()) {
      final bytes = await f.readAsBytes();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
      loaded++;
    } else {
      // ignore: avoid_print
      print('WARN: missing font file $p');
    }
  }
  if (loaded > 0) {
    await loader.load();
    // ignore: avoid_print
    print('Loaded font family "$family" ($loaded files)');
  }
}

Future<void> _loadFonts() async {
  final home = Platform.environment['HOME'] ?? '';
  final thmanyahFiles = [
    'assets/fonts/thmanyahsans-Light.otf',
    'assets/fonts/thmanyahsans-Regular.otf',
    'assets/fonts/thmanyahsans-Medium.otf',
    'assets/fonts/thmanyahsans-Bold.otf',
    'assets/fonts/thmanyahsans-Black.otf',
  ];
  final arFallback = [
    '$home/.local/share/fonts/IBMPlexSansArabic/IBMPlexSansArabic-Regular.ttf',
    '$home/.local/share/fonts/IBMPlexSansArabic/IBMPlexSansArabic-SemiBold.ttf',
    '$home/.local/share/fonts/IBMPlexSansArabic/IBMPlexSansArabic-Bold.ttf',
    '/usr/share/fonts/truetype/noto/NotoSansArabic-Regular.ttf',
    '/usr/share/fonts/truetype/noto/NotoSansArabic-Bold.ttf',
  ];
  // Load authentic ThmanyahSans first, with TTF Arabic/Urdu fallback on Tajawal.
  await _loadFontFile('ThmanyahSans', thmanyahFiles);
  await _loadFontFile('IBMPlexSansArabic', [
    'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    'assets/fonts/IBMPlexSansArabic-SemiBold.ttf',
    'assets/fonts/IBMPlexSansArabic-Bold.ttf',
  ]);
  await _loadFontFile('Tajawal', arFallback);

  final materialFonts =
      '$home/snap/flutter/common/flutter/bin/cache/artifacts/material_fonts';
  await _loadFontFile('MaterialIcons', ['$materialFonts/MaterialIcons-Regular.otf']);
  await _loadFontFile('Roboto', [
    '$materialFonts/Roboto-Regular.ttf',
    '$materialFonts/Roboto-Medium.ttf',
    '$materialFonts/Roboto-Bold.ttf',
  ]);

  final pubCache = '$home/.pub-cache/hosted/pub.dev';
  if (Directory(pubCache).existsSync()) {
    for (final entry in Directory(pubCache).listSync()) {
      if (entry is Directory && entry.path.contains('cupertino_icons-')) {
        final f = File('${entry.path}/assets/CupertinoIcons.ttf');
        if (f.existsSync()) {
          await _loadFontFile('packages/cupertino_icons/CupertinoIcons', [f.path]);
          break;
        }
      }
    }
  }
}

Future<void> _seedHive(_SampleLocaleData data) async {
  final meta = Hive.box<String>('meta_box');
  final acts = Hive.box<String>('activities_box');
  final refs = Hive.box<String>('reflections_box');
  final sess = Hive.box<String>('work_sessions_box');

  await meta.clear();
  await acts.clear();
  await refs.clear();
  await sess.clear();

  await meta.put('location_pref_v1', '1');
  await meta.put('has_seen_onboarding_v1', 'true');
  final settings = AppSettings.defaults.copyWith(
    language: data.lang,
    themeMode: AppThemeMode.light,
    manualLocationLabel: data.locationLabel,
    prayerLocationMode: PrayerLocationMode.manual,
    showHijriDate: true,
    showProjectTasksOnHome: false,
  );
  await meta.put('settings', AppSettingsModel.fromEntity(settings).toJson());

  final now = DateTime.now();
  final todayKey = _dateKey(now);

  // Seed home tasks with rich 7-day history for streaks & stats charts
  int order = 0;
  for (final t in data.homeTasks) {
    final id = 'demo_${data.code}_$order';
    final historyDates = <String>{};
    final history = <ActivityRecord>[];
    for (int d = 1; d <= 9; d++) {
      final day = DateTime(now.year, now.month, now.day - d);
      final k = _dateKey(day);
      if (d % 5 != 0 || order == 0) {
        historyDates.add(k);
        history.add(ActivityRecord(
          date: k,
          progress: t.isMeasurable ? (t.goal ?? 1.0) : 1.0,
        ));
      }
    }
    if (t.doneToday) {
      historyDates.add(todayKey);
      history.add(ActivityRecord(date: todayKey, progress: 1.0));
    } else if (t.isMeasurable && t.progress > 0) {
      history.add(ActivityRecord(date: todayKey, progress: t.progress));
    }

    final item = ActivityItem(
      id: id,
      title: t.title,
      repetition: ActivityRepetition.daily,
      type: t.type,
      linkedPrayer: t.phase,
      isMeasurable: t.isMeasurable,
      targetGoal: t.goal,
      goalUnit: t.unit,
      createdAt: DateTime(now.year, now.month, now.day - 12),
      history: history,
      historyDates: historyDates,
      orderIndex: order,
      colorHex: t.colorHex,
    );
    await acts.put(id, ActivityItemModel.fromEntity(item).toJson());
    order++;
  }

  // Seed projects
  for (final p in data.projects) {
    for (int i = 0; i < p.tasks.length; i++) {
      final id = 'proj_${data.code}_$order';
      final done = i < p.doneCount;
      final item = ActivityItem(
        id: id,
        title: p.tasks[i],
        repetition: ActivityRepetition.once,
        projectName: p.name,
        groupName: p.group,
        createdAt: DateTime(now.year, now.month, now.day - 8 + i),
        history: done ? [ActivityRecord(date: todayKey, progress: 1.0)] : const [],
        historyDates: done ? {todayKey} : const {},
        orderIndex: order,
        colorHex: p.colorHex,
      );
      await acts.put(id, ActivityItemModel.fromEntity(item).toJson());
      order++;
    }
  }

  // Seed reflections with localized prayer names & canonical Arabic mood keys
  final l10n = await AppLocalizations.delegate.load(Locale(data.code));
  String localizePhase(String? phase) => switch (phase) {
        'fajr' => l10n.prayerFajr,
        'dhuhr' => l10n.prayerDhuhr,
        'asr' => l10n.prayerAsr,
        'maghrib' => l10n.prayerMaghrib,
        'isha' => l10n.prayerIsha,
        _ => phase ?? '',
      };
  for (int i = 0; i < data.reflections.length; i++) {
    final r = data.reflections[i];
    final id = 'ref_${data.code}_$i';
    final localizedPhase = r.phase == null ? null : localizePhase(r.phase);
    final entry = ReflectionEntry(
      id: id,
      title: r.title,
      text: r.text,
      createdAt: now.subtract(Duration(days: i, hours: i * 3 + 1)),
      isPinned: i == 0,
      moods: r.moods,
      prayerPhaseName: localizedPhase,
    );
    await refs.put(id, ReflectionEntryModel.fromEntity(entry).toJson());
  }

  // Seed completed focus sessions
  for (int i = 0; i < data.sessions.length; i++) {
    final id = 'sess_${data.code}_$i';
    final end = now.subtract(Duration(days: i, hours: 2 + i));
    final mins = [45, 30, 50, 25][i % 4];
    final s = WorkSessionItem(
      id: id,
      name: data.sessions[i],
      plannedMinutes: mins,
      startedAt: end.subtract(Duration(minutes: mins)),
      endedAt: end,
      completed: true,
    );
    await sess.put(id, WorkSessionItemModel.fromEntity(s).toJson());
  }
}

Future<void> _capture(
  WidgetTester tester,
  GlobalKey boundaryKey,
  String outPath, {
  int settleMs = 300,
}) async {
  // ignore: avoid_print
  print('  capturing $outPath ...');
  await tester.pump();
  await tester.pump(Duration(milliseconds: settleMs));
  await tester.pump(const Duration(milliseconds: 300));

  final boundary =
      boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final img = boundary.toImageSync(pixelRatio: 2.0);
  await tester.runAsync(() async {
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final file = File(outPath);
    file.parent.createSync(recursive: true);
    await file.writeAsBytes(data!.buffer.asUint8List());
  });
  img.dispose();
  // ignore: avoid_print
  print('  saved $outPath');
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    AppTypography.forceRealFontsInTest = true;
    await _loadFonts();
    final dir = await Directory.systemTemp.createTemp('al_ribat_shots_');
    Hive.init(dir.path);
    await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
    await Hive.openBox<String>('reflections_box');
    await Hive.openBox<String>('work_sessions_box');
    for (final l in _locales) {
      await initializeDateFormatting(l.code);
    }
  });

  const tabletVariant = String.fromEnvironment('TABLET_VARIANT', defaultValue: 'phone');
  const onlyLocale = String.fromEnvironment('ONLY_LOCALE', defaultValue: '');

  final targetLocales = onlyLocale.isEmpty
      ? _locales
      : _locales.where((l) => l.code == onlyLocale).toList();

  for (final data in targetLocales) {
    testWidgets('capture 6 $tabletVariant screenshots for ${data.code}', (tester) async {
      final Size logicalSize;
      final double dpr;
      final String outDir;
      final String prefix;
      switch (tabletVariant) {
        case 'tablet7':
          logicalSize = const Size(600, 960);
          dpr = 2.0;
          outDir = 'google play/store-listing/raw/tablet7-${data.code}';
          prefix = 'tablet7';
          break;
        case 'tablet10':
          logicalSize = const Size(1280, 800);
          dpr = 1.5;
          outDir = 'google play/store-listing/raw/tablet10-${data.code}';
          prefix = 'tablet10';
          break;
        default:
          logicalSize = const Size(390, 844);
          dpr = 3.0;
          outDir = 'google play/store-listing/raw/${data.code}';
          prefix = 'phone';
          break;
      }

      tester.view.physicalSize =
          Size(logicalSize.width * dpr, logicalSize.height * dpr);
      tester.view.devicePixelRatio = dpr;
      addTearDown(tester.view.reset);

      await tester.runAsync(() => _seedHive(data));
      final l10n = await AppLocalizations.delegate.load(Locale(data.code));
      final boundaryKey = GlobalKey();

      await tester.pumpWidget(
        RepaintBoundary(
          key: boundaryKey,
          child: ProviderScope(
            overrides: [
              prayerScheduleProvider.overrideWith((ref) async {
                final t = DateTime.now();
                final fajr = t.subtract(const Duration(hours: 1, minutes: 12));
                return PrayerSchedule(
                  today: [
                    PrayerTime(phase: PrayerPhase.fajr, time: fajr),
                    PrayerTime(
                        phase: PrayerPhase.dhuhr,
                        time: fajr.add(const Duration(hours: 6, minutes: 52))),
                    PrayerTime(
                        phase: PrayerPhase.asr,
                        time: fajr.add(const Duration(hours: 10, minutes: 6))),
                    PrayerTime(
                        phase: PrayerPhase.maghrib,
                        time: fajr.add(const Duration(hours: 12, minutes: 30))),
                    PrayerTime(
                        phase: PrayerPhase.isha,
                        time: fajr.add(const Duration(hours: 13, minutes: 56))),
                  ],
                  tomorrowFajr: PrayerTime(
                    phase: PrayerPhase.fajr,
                    time: fajr.add(const Duration(hours: 24, minutes: 1)),
                  ),
                  todaySunrise: fajr.add(const Duration(hours: 1, minutes: 29)),
                );
              }),
            ],
            child: const AlRibatApp(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // 01: Home (Today & Prayers)
      await _capture(tester, boundaryKey, '$outDir/$prefix-01.png');

      // 02: Projects
      await tester.tap(find.text(l10n.navProjects).last);
      await _capture(tester, boundaryKey, '$outDir/$prefix-02.png');

      // 03: Focus
      await tester.tap(find.text(l10n.navFocus).last);
      await _capture(tester, boundaryKey, '$outDir/$prefix-03.png');

      // 04: Reflections
      await tester.tap(find.text(l10n.navReflections).last);
      await _capture(tester, boundaryKey, '$outDir/$prefix-04.png');

      // 06: Settings
      await tester.tap(find.text(l10n.navSettings).last);
      await _capture(tester, boundaryKey, '$outDir/$prefix-06.png');

      // 05: Stats (opened from Home app bar)
      await tester.tap(find.text(l10n.navToday).last);
      await tester.pump(const Duration(milliseconds: 350));
      await tester.tap(find.byIcon(Icons.insights_rounded));
      await _capture(tester, boundaryKey, '$outDir/$prefix-05.png', settleMs: 750);

      expect(tester.takeException(), isNull);
    });
  }
}
