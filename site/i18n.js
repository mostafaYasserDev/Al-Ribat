(function () {
  var SUPPORTED = ["ar", "en", "id", "tr", "fr", "ur"];
  var RTL = { ar: true, ur: true };
  var LABELS = { ar: "العربية", en: "English", id: "Bahasa", tr: "Türkçe", fr: "Français", ur: "اردو" };

  var I18N = {
    ar: {
      pageTitle: "الرباط — تنظيم اليوم ومواقيت الصلاة والعادات (مجاني بلا إعلانات)",
      seoDesc: "تطبيق إسلامي هادئ ومجاني 100% بدون إعلانات ينظّم مهامك وعاداتك ومشاريعك وجلسات التركيز حول الصلوات الخمس، مع 10 ويدجتس ومساعد ذكي محلي يعمل بدون إنترنت.",
      seoKeywords: "تطبيق صلاة, مواقيت الصلاة, تنظيم الوقت, عادات يومية, مهام, مؤقت تركيز, إنتاجية إسلامية, بدون إعلانات, الرباط, ويدجت الصلاة",
      brand: "الرباط",
      navFeatures: "التجربة", navShowcase: "المعاينة", navFaq: "الأسئلة", navDownload: "التحميل", navSupport: "الدعم", navPrivacy: "الخصوصية",
      heroH1a: "يومك،", heroH1b: "على إيقاع الصلاة.",
      heroLead: "تطبيق هادئ مجاني بالكامل وبدون إعلانات. يجمع مهامك وجلسات تركيزك ومشاريعك بين الصلوات الخمس.",
      ctaPlay: "Google Play",
      p0: "الفجر", p1: "الظهر", p2: "العصر", p3: "المغرب", p4: "العشاء",
      s1Tag: "المشاريع والقوالب", s1Title: "مشاريعك، مرتّبة بهدوء.",
      s1Desc: "مساحات عمل منظّمة بمهام فرعية وقوالب جاهزة، مع مشاركة سهلة عبر ملفات .ribat ورموز QR.",
      s2Tag: "التركيز العميق", s2Title: "احفظ لوقتك هيبته.",
      s2Desc: "جلسات تركيز حتى الأذان القادم أو لمدة تختارها، تستمر في الخلفية حتى لو أغلقت الشاشة — بدون تشتيت.",
      s3Tag: "التأمل والخصوصية", s3Title: "مساحتك الخاصة، بلا إعلانات.",
      s3Desc: "دوّن تأملاتك، تابع إحصاءاتك بهدوء، واحفظ كل بياناتك محلياً على جهازك محميةً برقم سري أو بصمة.",
      scTitle: "الرباط من الداخل", scSub: "استعرض الشاشات الرئيسية كما ستراها على هاتفك.",
      t0: "اليوم", c0: "صلاتك القادمة ومهام كل فترة في لمحة واحدة.",
      t1: "المشاريع", c1: "مساحات عمل منظمة مع مشاركة ملفات .ribat وQR.",
      t2: "التركيز", c2: "مؤقت هادئ يحمي وقتك من التشتت.",
      t3: "التأملات", c3: "دوّن خاطرتك ومزاجك وشاركها كبطاقة أنيقة.",
      t4: "الإحصاءات", c4: "قراءة صادقة لسلاسل ثباتك وأفضل ساعاتك.",
      t5: "الإعدادات", c5: "خصوصية محكمة ونسخ احتياطي وتحكم كامل.",
      alt01: "واجهة اليوم ومواقيت الصلاة ومهام الفترة الحالية في تطبيق الرباط",
      alt02: "شاشة المشاريع والقوالب الجاهزة في تطبيق الرباط",
      alt03: "مؤقت التركيز العميق حتى الأذان القادم في تطبيق الرباط",
      alt04: "شاشة التأملات اليومية وتدوين المزاج في تطبيق الرباط",
      alt05: "إحصاءات الالتزام بالعادات وأفضل أوقات الإنتاجية في تطبيق الرباط",
      alt06: "إعدادات الخصوصية والنسخ الاحتياطي واللغات في تطبيق الرباط",
      faqTitle: "أسئلة شائعة حول الرباط",
      faqSub: "إجابات سريعة وواضحة حول الخصوصية، العمل بدون إنترنت، والمزايا.",
      faqQ1: "ما هو تطبيق الرباط وكيف يختلف عن تطبيقات المهام العادية؟",
      faqA1: "الرباط تطبيق إنتاجية إسلامي يقسّم يومك إلى فترات طبيعية بين الصلوات الخمس بدلاً من الجداول القاسية. تربط كل مهمة أو عادة أو جلسة تركيز بالفترة المناسبة من الفجر حتى العشاء.",
      faqQ2: "هل تطبيق الرباط مجاني بالكامل وهل يحتوي على إعلانات؟",
      faqA2: "نعم، الرباط مجاني 100% للجميع بدون اشتراكات مقفلة وبدون أي إعلانات أو أدوات تتبّع أو معرّف إعلاني (AD_ID). يوجد خيار دعم طوعي تماماً لمن أراد المساهمة.",
      faqQ3: "هل يعمل تطبيق الرباط بدون إنترنت؟",
      faqA3: "نعم، تعمل معظم الميزات محلياً بدون إنترنت بما في ذلك مواقيت الصلاة، المهام، العادات، المشاريع، مؤقت التركيز، التأملات، وحتى المساعد الذكي المحلي (RibatAI) بنماذج Qwen GGUF.",
      faqQ4: "كيف يحمي التطبيق خصوصيتي وبياناتي؟",
      faqA4: "يُحفظ كل شيء محلياً على جهازك أولاً عبر قاعدة بيانات Hive دون إلزامك بحساب، مع قفل برمز PIN (PBKDF2) أو بصمة، ونسخ احتياطي محلي JSON وICS، ومزامنة Google Drive اختيارية.",
      faqQ5: "ما هي أبرز الميزات الموجودة داخل التطبيق؟",
      faqA5: "يشمل 10 ويدجتس أصلية على الشاشة الرئيسية، 4 نغمات أذان/تنبيه هادئة، أزرار تأكيد الصلاة من الإشعار، استوديو مشاركة بطاقات التأملات، مشاركة المشاريع بملفات .ribat ورموز QR، وتقارير إحصائية.",
      faqQ6: "ما اللغات وأجهزة أندرويد المدعومة؟",
      faqA6: "يدعم التطبيق 6 لغات كاملة: العربية (بخط ثمانية مع السواش الأصلي)، الإنجليزية، الإندونيسية، التركية، الفرنسية، والأردية (بخط IBM Plex Sans Arabic الواضح). ويعمل على أجهزة Android 7.0 فأحدث.",
      dlTitle: "ابدأ رحلتك مع الرباط", dlSub: "الإصدار 2.3 لأندرويد — مجاني بالكامل وبدون إعلانات.",
      dlJoin: "حمّل من Google Play ↗",
      supTitle: "ادعم استمرار الرباط",
      supSub: "كل ميزة مجانية للجميع بلا قيود. إن نفعك وأردت المساهمة الطوعية فلك خالص الشكر، وإن لم تتمكن فدعاؤك ومشاركتك أكبر دعم.",
      supPatreonDesc: "دعم شهري طوعي ($2 / $5 / $12) لاستمرار التطوير.",
      supPaypalDesc: "مساهمة مباشرة لمرة واحدة من أي مكان في العالم.",
      supInstapayDesc: "تحويل فوري داخل مصر — المعرّف: mostafayasserdev",
      supVfDesc: "دعم سريع عبر المحافظ الإلكترونية داخل مصر.",
      supOpen: "فتح ↗", supCopy: "نسخ المعرّف",
      supBadgeBest: "الأكثر استدامة", supTagGlobal: "عالمي", supTagEgypt: "مصر",
      supHeartNote: "إن لم تتمكن من الدعم المادي، فدعاؤك ومشاركة التطبيق مع من تحب أكبر دعم لنا.",
      footerCopy: "© 2026 تطبيق الرباط — الصلاة محور يومك.", footerFeedback: "الاقتراحات"
    },
    en: {
      pageTitle: "Al-Ribat — Muslim Productivity, Prayer Times & Habits (Free, Ad-Free)",
      seoDesc: "A calm, 100% free and ad-free Muslim productivity app that organizes tasks, habits, focus sessions, and projects around the five daily prayers. 10 Android widgets, offline-first, on-device AI.",
      seoKeywords: "Muslim productivity app, prayer times, Adhan, Islamic habit tracker, daily planner, focus timer, offline, ad-free, Al-Ribat, Android widgets",
      brand: "Al-Ribat",
      navFeatures: "Experience", navShowcase: "Preview", navFaq: "FAQ", navDownload: "Download", navSupport: "Support", navPrivacy: "Privacy",
      heroH1a: "Your day,", heroH1b: "centered on prayer.",
      heroLead: "A calm, 100% free and ad-free companion organizing your tasks, focus sessions, and projects between the five daily prayers.",
      ctaPlay: "Google Play",
      p0: "Fajr", p1: "Dhuhr", p2: "Asr", p3: "Maghrib", p4: "Isha",
      s1Tag: "Projects & Templates", s1Title: "Your projects, calmly organized.",
      s1Desc: "Structured workspaces with subtasks and ready templates, easily shared via .ribat files and QR codes.",
      s2Tag: "Deep Focus", s2Title: "Protect the sanctity of your time.",
      s2Desc: "Run focus sessions until the next adhan or a custom duration. They keep running quietly in the background.",
      s3Tag: "Reflections & Privacy", s3Title: "Your private space, ad-free.",
      s3Desc: "Journal daily reflections, view calm progress stats, and keep all your data stored locally protected by PIN or biometrics.",
      scTitle: "Inside Al-Ribat", scSub: "Explore the core screens exactly as they look on your phone.",
      t0: "Today", c0: "Your next prayer and each window's tasks at a glance.",
      t1: "Projects", c1: "Organized workspaces with .ribat file and QR sharing.",
      t2: "Focus", c2: "A serene timer built to protect your attention.",
      t3: "Reflections", c3: "Capture thoughts and moods and share as calm cards.",
      t4: "Stats", c4: "Honest insight into your rhythm and best hours.",
      t5: "Settings", c5: "Strict privacy, local/cloud backups, and full control.",
      alt01: "Al-Ribat Today screen showing prayer times and current window tasks",
      alt02: "Al-Ribat Projects and templates workspace screen",
      alt03: "Al-Ribat Deep Focus timer counting down to the next Adhan",
      alt04: "Al-Ribat daily reflections and mood journal screen",
      alt05: "Al-Ribat habit consistency and productivity statistics screen",
      alt06: "Al-Ribat privacy, backup, and language settings screen",
      faqTitle: "Frequently Asked Questions",
      faqSub: "Clear answers about privacy, offline use, languages, and features.",
      faqQ1: "What is Al-Ribat and how is it different from normal to-do apps?",
      faqA1: "Al-Ribat is a prayer-centered Muslim productivity app that divides your day into natural windows between the five daily prayers instead of rigid hourly grids, so tasks, habits, and deep work flow from Fajr to Isha.",
      faqQ2: "Is Al-Ribat completely free and ad-free?",
      faqA2: "Yes. Every feature is 100% free with no paywalls, no ads, no tracking analytics, and no advertising ID (AD_ID). Voluntary support is available only if you wish to contribute.",
      faqQ3: "Does Al-Ribat work offline?",
      faqA3: "Yes. Prayer times, tasks, habits, projects, focus timer, reflections, and even the optional on-device AI assistant (RibatAI with Qwen GGUF models) work locally without an internet connection.",
      faqQ4: "How does Al-Ribat protect my privacy?",
      faqA4: "Your data is stored locally on your device by default using Hive — no account required. It includes PIN (PBKDF2) or biometric lock, local JSON/ICS backups, and optional Google Drive sync.",
      faqQ5: "What key features are included?",
      faqA5: "Al-Ribat includes 10 native Android home-screen widgets, 4 calm notification chimes, direct prayer check-in actions, a Reflection Share Studio for PNG cards, .ribat & QR project sharing, and progress reports.",
      faqQ6: "Which languages and Android versions are supported?",
      faqA6: "Al-Ribat supports 6 full languages: Arabic, English, Indonesian, Turkish, French, and Urdu, and runs on Android 7.0 or newer.",
      dlTitle: "Begin your journey with Al-Ribat", dlSub: "Version 2.3 for Android — completely free and ad-free.",
      dlJoin: "Get it on Google Play ↗",
      supTitle: "Support Al-Ribat",
      supSub: "Every feature is free for everyone with no paywalls. If Al-Ribat helps you and you wish to contribute voluntarily, thank you deeply.",
      supPatreonDesc: "Voluntary monthly support ($2 / $5 / $12) to sustain development.",
      supPaypalDesc: "Direct one-time contribution from anywhere in the world.",
      supInstapayDesc: "Instant bank transfer in Egypt — handle: mostafayasserdev",
      supVfDesc: "Quick mobile wallet support inside Egypt.",
      supOpen: "Open ↗", supCopy: "Copy handle",
      supBadgeBest: "Most sustainable", supTagGlobal: "Global", supTagEgypt: "Egypt",
      supHeartNote: "If you can't contribute financially, your prayers and sharing the app mean the most.",
      footerCopy: "© 2026 Al-Ribat — Prayer at the center of your day.", footerFeedback: "Feedback"
    },
    id: {
      pageTitle: "Al-Ribat — Jadwal Sholat, Tugas & Kebiasaan Muslim (Gratis, Tanpa Iklan)",
      seoDesc: "Aplikasi produktivitas Muslim yang tenang, 100% gratis dan tanpa iklan untuk menata tugas, kebiasaan, fokus, dan proyek selaras 5 waktu sholat. 10 widget Android & AI lokal offline.",
      seoKeywords: "jadwal sholat, adzan, produktivitas muslim, kebiasaan harian, tugas, fokus, tanpa iklan, Al-Ribat, widget sholat Android",
      brand: "Al-Ribat",
      navFeatures: "Pengalaman", navShowcase: "Pratinjau", navFaq: "FAQ", navDownload: "Unduh", navSupport: "Dukungan", navPrivacy: "Privasi",
      heroH1a: "Harimu,", heroH1b: "mengikuti ritme salat.",
      heroLead: "Aplikasi tenang, 100% gratis dan tanpa iklan untuk mengatur tugas, sesi fokus, dan proyek di antara lima waktu salat.",
      ctaPlay: "Google Play",
      p0: "Subuh", p1: "Zuhur", p2: "Asar", p3: "Magrib", p4: "Isya",
      s1Tag: "Proyek & Templat", s1Title: "Proyekmu, tertata dengan tenang.",
      s1Desc: "Ruang kerja rapi dengan subtugas dan templat siap pakai, mudah dibagikan melalui file .ribat dan QR.",
      s2Tag: "Fokus Mendalam", s2Title: "Jaga keberkahan waktumu.",
      s2Desc: "Sesi fokus hingga azan berikutnya atau durasi pilihanmu, tetap berjalan tenang di latar belakang.",
      s3Tag: "Refleksi & Privasi", s3Title: "Ruang pribadimu, bebas iklan.",
      s3Desc: "Catat refleksi harian, pantau statistik dengan tenang, dan simpan semua datamu secara lokal dengan PIN atau biometrik.",
      scTitle: "Di Dalam Al-Ribat", scSub: "Jelajahi layar utama persis seperti di ponselmu.",
      t0: "Hari Ini", c0: "Salat berikutnya dan tugas setiap waktu sekilas.",
      t1: "Proyek", c1: "Ruang kerja rapi dengan berbagi file .ribat dan QR.",
      t2: "Fokus", c2: "Pengatur waktu tenang untuk menjaga perhatianmu.",
      t3: "Refleksi", c3: "Catat pikiran dan bagikan sebagai kartu elegan.",
      t4: "Statistik", c4: "Gambaran jujur tentang ritme dan jam terbaikmu.",
      t5: "Pengaturan", c5: "Privasi ketat, cadangan data, dan kontrol penuh.",
      alt01: "Layar Hari Ini Al-Ribat dengan jadwal sholat dan tugas",
      alt02: "Layar Proyek dan templat di aplikasi Al-Ribat",
      alt03: "Timer Fokus Mendalam Al-Ribat menuju waktu adzan berikutnya",
      alt04: "Layar Refleksi harian dan catatan suasana hati Al-Ribat",
      alt05: "Statistik konsistensi kebiasaan di Al-Ribat",
      alt06: "Pengaturan privasi, cadangan, dan bahasa Al-Ribat",
      faqTitle: "Pertanyaan yang Sering Diajukan",
      faqSub: "Jawaban singkat tentang privasi, penggunaan offline, bahasa, dan fitur.",
      faqQ1: "Apa itu Al-Ribat dan apa bedanya dengan aplikasi to-do biasa?",
      faqA1: "Al-Ribat adalah aplikasi produktivitas Muslim yang membagi hari menjadi jeda alami di antara lima waktu sholat, sehingga ibadah, tugas, dan proyek berjalan selaras dari Subuh hingga Isya.",
      faqQ2: "Apakah Al-Ribat benar-benar gratis dan tanpa iklan?",
      faqA2: "Ya. Semua fitur 100% gratis tanpa langganan, tanpa iklan, tanpa pelacakan analitik, dan tanpa ID iklan (AD_ID). Dukungan sukarela hanya bersifat opsional.",
      faqQ3: "Apakah Al-Ribat bisa digunakan secara offline?",
      faqA3: "Ya. Jadwal sholat, tugas, kebiasaan, proyek, timer fokus, refleksi, dan asisten AI lokal (RibatAI dengan model Qwen GGUF) dapat berjalan lokal tanpa internet.",
      faqQ4: "Bagaimana Al-Ribat menjaga privasi data saya?",
      faqA4: "Data tersimpan lokal di perangkatmu secara bawaan (Hive) tanpa wajib membuat akun, dilengkapi kunci PIN (PBKDF2) atau biometrik, cadangan JSON/ICS lokal, dan sinkronisasi Google Drive opsional.",
      faqQ5: "Apa saja fitur unggulan di dalamnya?",
      faqA5: "Tersedia 10 widget layar utama Android, 4 nada lembut, tombol konfirmasi sholat langsung dari notifikasi, Studio Berbagi kartu refleksi PNG, berbagi proyek .ribat dan QR, serta laporan statistik.",
      faqQ6: "Bahasa dan perangkat Android apa saja yang didukung?",
      faqA6: "Al-Ribat mendukung 6 bahasa lengkap (Arab, Inggris, Indonesia, Turki, Prancis, dan Urdu) dan berjalan di Android 7.0 ke atas.",
      dlTitle: "Mulai perjalanan bersama Al-Ribat", dlSub: "Versi 2.3 untuk Android — sepenuhnya gratis dan tanpa iklan.",
      dlJoin: "Dapatkan di Google Play ↗",
      supTitle: "Dukung Al-Ribat",
      supSub: "Semua fitur gratis untuk semua orang tanpa batas berbayar. Dukungan sukarela Anda sangat berarti bagi pengembangan.",
      supPatreonDesc: "Dukungan bulanan sukarela ($2 / $5 / $12).",
      supPaypalDesc: "Kontribusi langsung dari mana saja di dunia.",
      supInstapayDesc: "Transfer instan di Mesir — mostafayasserdev",
      supVfDesc: "Dukungan dompet digital cepat di Mesir.",
      supOpen: "Buka ↗", supCopy: "Salin",
      supBadgeBest: "Paling berkelanjutan", supTagGlobal: "Global", supTagEgypt: "Mesir",
      supHeartNote: "Jika belum dapat berdonasi, doa dan membagikan aplikasi ini adalah dukungan terbesar.",
      footerCopy: "© 2026 Al-Ribat — Salat sebagai poros harimu.", footerFeedback: "Masukan"
    },
    tr: {
      pageTitle: "El-Ribat — Namaz Vakitleri, Görev & Alışkanlık Takibi (Ücretsiz, Reklamsız)",
      seoDesc: "Görevlerini, alışkanlıklarını, odak oturumlarını ve projelerini 5 vakit namaza göre düzenleyen %100 ücretsiz ve reklamsız üretkenlik uygulaması. 10 Android widget ve çevrimdışı yerel AI.",
      seoKeywords: "namaz vakitleri, ezan, alışkanlık takibi, görev yöneticisi, odaklanma sayacı, reklamsız, El-Ribat, Müslüman üretkenlik",
      brand: "Al-Ribat",
      navFeatures: "Deneyim", navShowcase: "Önizleme", navFaq: "SSS", navDownload: "İndir", navSupport: "Destek", navPrivacy: "Gizlilik",
      heroH1a: "Günün,", heroH1b: "namaz ritminde.",
      heroLead: "Görevlerini, odak oturumlarını ve projelerini beş vakit namaz arasına yerleştiren sakin, %100 ücretsiz ve reklamsız bir uygulama.",
      ctaPlay: "Google Play",
      p0: "İmsak", p1: "Öğle", p2: "İkindi", p3: "Akşam", p4: "Yatsı",
      s1Tag: "Projeler & Şablonlar", s1Title: "Projelerin, sakin ve düzenli.",
      s1Desc: "Alt görevler ve hazır şablonlarla düzenli çalışma alanları; .ribat dosyaları ve QR kodlarla kolay paylaşım.",
      s2Tag: "Derin Odak", s2Title: "Vaktinin kıymetini koru.",
      s2Desc: "Bir sonraki ezana kadar veya seçtiğin sürede çalışan, arka planda sessizce devam eden odak oturumları.",
      s3Tag: "Tefekkür & Gizlilik", s3Title: "Sana özel, reklamsız alan.",
      s3Desc: "Günlük tefekkürlerini yaz, istatistiklerini sakinçe takip et ve verilerini cihazında güvenle sakla.",
      scTitle: "Al-Ribat İçinden", scSub: "Ana ekranları telefonunda göründüğü gibi keşfet.",
      t0: "Bugün", c0: "Sonraki namaz ve her vaktin görevleri bir bakışta.",
      t1: "Projeler", c1: ".ribat dosyası ve QR ile paylaşılan düzenli çalışma alanları.",
      t2: "Odak", c2: "Dikkatini korumak için tasarlanmış sakin zamanlayıcı.",
      t3: "Tefekkür", c3: "Düşüncelerini kaydet ve zarif kart olarak paylaş.",
      t4: "İstatistik", c4: "Ritmin ve en verimli saatlerin için net görünüm.",
      t5: "Ayarlar", c5: "Güçlü gizlilik, yedekleme ve tam kontrol.",
      alt01: "El-Ribat Bugün ekranı: namaz vakitleri ve görevler",
      alt02: "El-Ribat Projeler ve şablonlar ekranı",
      alt03: "El-Ribat bir sonraki ezana kadar Derin Odak sayacı",
      alt04: "El-Ribat günlük tefekkür ve duygu takibi ekranı",
      alt05: "El-Ribat alışkanlık istikrarı ve üretkenlik istatistikleri",
      alt06: "El-Ribat gizlilik, yedekleme ve dil ayarları ekranı",
      faqTitle: "Sıkça Sorulan Sorular",
      faqSub: "Gizlilik, çevrimdışı kullanım, diller ve özellikler hakkında net yanıtlar.",
      faqQ1: "El-Ribat nedir ve sıradan görev uygulamalarından farkı nedir?",
      faqA1: "El-Ribat, gününü katı saat tabloları yerine beş vakit namaz arasındaki doğal pencerelere bölen bir üretkenlik uygulamasıdır; görev ve alışkanlıkların sabahtan yatsıya düzenli akar.",
      faqQ2: "El-Ribat gerçekten tamamen ücretsiz ve reklamsız mı?",
      faqA2: "Evet. Tüm özellikler %100 ücretsizdir; abonelik kilidi, reklam, izleme analitiği veya reklam kimliği (AD_ID) yoktur. Destek tamamen gönüllüdür.",
      faqQ3: "İnternet olmadan çalışır mı?",
      faqA3: "Evet. Namaz vakitleri, görevler, alışkanlıklar, projeler, odak sayacı, tefekkürler ve yerel AI asistanı (RibatAI — Qwen GGUF) cihazında çevrimdışı çalışır.",
      faqQ4: "Gizliliğim ve verilerim nasıl korunuyor?",
      faqA4: "Veriler varsayılan olarak hesap gerektirmeden cihazında (Hive) saklanır. PIN (PBKDF2) veya biyometrik kilit, yerel JSON/ICS yedekleme ve isteğe bağlı Google Drive senkronizasyonu sunar.",
      faqQ5: "Öne çıkan özellikler nelerdir?",
      faqA5: "10 yerel Android ana ekran widget'ı, 4 yumuşak özgün melodi, bildirimden namaz onaylama düğmeleri, tefekkür kartı paylaşım stüdyosu, .ribat/QR proje paylaşımı ve istatistik raporları içerir.",
      faqQ6: "Hangi dilleri ve Android sürümlerini destekliyor?",
      faqA6: "Arapça, İngilizce, Endonezce, Türkçe, Fransızca ve Urduca olmak üzere 6 tam dili destekler ve Android 7.0+ cihazlarda çalışır.",
      dlTitle: "Al-Ribat ile yolculuğa başla", dlSub: "Android için Sürüm 2.3 — tamamen ücretsiz ve reklamsız.",
      dlJoin: "Google Play'den İndir ↗",
      supTitle: "Al-Ribat'ı Destekle",
      supSub: "Tüm özellikler herkes için ücretsizdir. Faydalı olduysa gönüllü desteğiniz gelişime güç katar.",
      supPatreonDesc: "Gönüllü aylık destek ($2 / $5 / $12).",
      supPaypalDesc: "Dünyanın her yerinden tek seferlik katkı.",
      supInstapayDesc: "Mısır içi anında transfer — mostafayasserdev",
      supVfDesc: "Mısır içi hızlı mobil cüzdan desteği.",
      supOpen: "Aç ↗", supCopy: "Kopyala",
      supBadgeBest: "En sürdürülebilir", supTagGlobal: "Küresel", supTagEgypt: "Mısır",
      supHeartNote: "Maddi destek olamıyorsanız duanız ve uygulamayı paylaşmanız bizim için en büyük destektir.",
      footerCopy: "© 2026 Al-Ribat — Namaz gününün merkezinde.", footerFeedback: "Geri bildirim"
    },
    fr: {
      pageTitle: "Al-Ribat — Horaires de prière, habitudes & productivité (Gratuit, sans pub)",
      seoDesc: "Une application musulmane calme, 100% gratuite et sans publicité pour organiser tâches, habitudes, focus et projets autour des 5 prières. 10 widgets Android & IA locale hors ligne.",
      seoKeywords: "horaires de prière, adhan, productivité musulman, suivi habitudes, tâches quotidiennes, minuteur focus, sans publicité, Al-Ribat",
      brand: "Al-Ribat",
      navFeatures: "Expérience", navShowcase: "Aperçu", navFaq: "FAQ", navDownload: "Télécharger", navSupport: "Soutenir", navPrivacy: "Confidentialité",
      heroH1a: "Votre journée,", heroH1b: "rythmée par la prière.",
      heroLead: "Une application calme, 100% gratuite et sans publicité pour organiser tâches, concentration et projets entre les cinq prières.",
      ctaPlay: "Google Play",
      p0: "Fajr", p1: "Dhuhr", p2: "Asr", p3: "Maghrib", p4: "Isha",
      s1Tag: "Projets & Modèles", s1Title: "Vos projets, organisés sereinement.",
      s1Desc: "Des espaces structurés avec sous-tâches et modèles prêts à l'emploi, partageables via fichiers .ribat et QR.",
      s2Tag: "Concentration", s2Title: "Préservez la valeur de votre temps.",
      s2Desc: "Des sessions de focus jusqu'au prochain adhan ou selon votre durée, actives en arrière-plan sans distraction.",
      s3Tag: "Réflexions & Vie privée", s3Title: "Votre espace privé, sans pub.",
      s3Desc: "Notez vos réflexions, suivez vos progrès et gardez vos données localement protégées par code ou biométrie.",
      scTitle: "Al-Ribat de l'intérieur", scSub: "Découvrez les écrans principaux tels qu'ils apparaissent sur votre téléphone.",
      t0: "Aujourd'hui", c0: "Prochaine prière et tâches de chaque période en un regard.",
      t1: "Projets", c1: "Espaces organisés partageables par fichier .ribat et QR.",
      t2: "Focus", c2: "Un minuteur serein pour protéger votre attention.",
      t3: "Réflexions", c3: "Capturez vos pensées et partagez-les en belles cartes.",
      t4: "Statistiques", c4: "Une lecture claire de votre rythme et vos meilleures heures.",
      t5: "Réglages", c5: "Confidentialité stricte, sauvegardes et contrôle total.",
      alt01: "Écran Aujourd'hui Al-Ribat avec horaires de prière et tâches",
      alt02: "Écran Projets et modèles dans Al-Ribat",
      alt03: "Minuteur de concentration profonde Al-Ribat jusqu'au prochain Adhan",
      alt04: "Écran Réflexions quotidiennes et humeur Al-Ribat",
      alt05: "Statistiques de constance et productivité Al-Ribat",
      alt06: "Réglages de confidentialité, sauvegarde et langues Al-Ribat",
      faqTitle: "Questions fréquentes",
      faqSub: "Réponses claires sur la vie privée, le mode hors ligne, les langues et les fonctions.",
      faqQ1: "Qu'est-ce qu'Al-Ribat et qu'est-ce qui le différencie des autres apps de tâches ?",
      faqA1: "Al-Ribat découpe votre journée en fenêtres naturelles entre les cinq prières quotidiennes au lieu d'un agenda rigide, pour aligner vos tâches, habitudes et projets du Fajr à l'Isha.",
      faqQ2: "Al-Ribat est-il vraiment gratuit et sans publicité ?",
      faqA2: "Oui. Toutes les fonctions sont 100% gratuites sans abonnement, sans publicité, sans traceur et sans identifiant publicitaire (AD_ID). Le soutien est entièrement volontaire.",
      faqQ3: "Fonctionne-t-il hors ligne ?",
      faqA3: "Oui. Horaires de prière, tâches, habitudes, projets, minuteur de focus, réflexions et même l'assistant IA local (RibatAI — modèles Qwen GGUF) fonctionnent sans connexion.",
      faqQ4: "Comment mes données sont-elles protégées ?",
      faqA4: "Les données restent stockées localement par défaut (Hive) sans compte obligatoire, avec verrouillage PIN (PBKDF2) ou biométrie, sauvegardes JSON/ICS et synchro Google Drive optionnelle.",
      faqQ5: "Quelles sont les principales fonctionnalités ?",
      faqA5: "10 widgets Android natifs, 4 sons doux, boutons de confirmation de prière depuis la notification, studio de cartes de réflexion PNG, partage de projets .ribat/QR et bilans statistiques.",
      faqQ6: "Quelles langues et versions d'Android sont prises en charge ?",
      faqA6: "Al-Ribat prend en charge 6 langues complètes (arabe, anglais, indonésien, turc, français et ourdou) sur Android 7.0 et plus récent.",
      dlTitle: "Commencez avec Al-Ribat", dlSub: "Version 2.3 pour Android — entièrement gratuite et sans pub.",
      dlJoin: "Disponible sur Google Play ↗",
      supTitle: "Soutenir Al-Ribat",
      supSub: "Toutes les fonctions sont gratuites pour tous. Votre soutien volontaire aide le projet à rester ouvert et sans pub.",
      supPatreonDesc: "Soutien mensuel volontaire ($2 / $5 / $12).",
      supPaypalDesc: "Contribution directe partout dans le monde.",
      supInstapayDesc: "Virement instantané en Égypte — mostafayasserdev",
      supVfDesc: "Portefeuille mobile rapide en Égypte.",
      supOpen: "Ouvrir ↗", supCopy: "Copier",
      supBadgeBest: "Plus durable", supTagGlobal: "Mondial", supTagEgypt: "Égypte",
      supHeartNote: "Si vous ne pouvez pas contribuer, vos prières et le partage de l'app sont notre plus grand soutien.",
      footerCopy: "© 2026 Al-Ribat — La prière au cœur de votre journée.", footerFeedback: "Avis"
    },
    ur: {
      pageTitle: "الرباط — اوقاتِ نماز، عادات اور دن کی ترتیب (مفت، بغیر اشتہارات)",
      seoDesc: "پانچ نمازوں کے درمیان اپنے کام، عادات، توجہ اور منصوبے ترتیب دینے والی 100% مفت اور اشتہارات سے پاک ایپ۔ 10 اینڈرائیڈ وجٹس اور آف لائن مقامی اے آئی۔",
      seoKeywords: "اوقات نماز, اذان, اسلامی عادات, دن کی ترتیب, فوکس ٹائمر, بغیر اشتہارات, الرباط, اینڈرائیڈ وجٹس",
      brand: "الرباط",
      navFeatures: "تجربہ", navShowcase: "جھلک", navFaq: "سوالات", navDownload: "ڈاؤن لوڈ", navSupport: "تعاون", navPrivacy: "پرائیویسی",
      heroH1a: "آپ کا دن،", heroH1b: "نماز کے تسلسل پر۔",
      heroLead: "ایک پرسکون، 100% مفت اور اشتہارات سے پاک ایپ جو آپ کے کام، توجہ اور منصوبے پانچوں نمازوں کے درمیان ترتیب دیتی ہے۔",
      ctaPlay: "Google Play",
      p0: "فجر", p1: "ظہر", p2: "عصر", p3: "مغرب", p4: "عشاء",
      s1Tag: "منصوبے اور ٹیمپلیٹس", s1Title: "آپ کے منصوبے، سکون سے منظم۔",
      s1Desc: "ذیلی کاموں اور تیار ٹیمپلیٹس کے ساتھ منظم ورک سپیس، \u2066.ribat\u2069 فائلوں اور \u2066QR\u2069 کوڈ کے ذریعے آسان شیئرنگ۔",
      s2Tag: "گہری توجہ", s2Title: "اپنے وقت کی قدر محفوظ رکھیں۔",
      s2Desc: "اگلی اذان تک یا اپنی منتخب مدت کے فوکس سیشن، جو پس منظر میں بھی پرسکون انداز میں جاری رہتے ہیں۔",
      s3Tag: "تأمل اور پرائیویسی", s3Title: "آپ کی نجی جگہ، بغیر اشتہار۔",
      s3Desc: "روزانہ کے تأملات لکھیں، اعدادوشمار دیکھیں اور اپنا تمام ڈیٹا محفوظ طریقے سے اپنے آلے پر رکھیں۔",
      scTitle: "الرباط اندر سے", scSub: "اہم اسکرینیں بالکل ویسی دیکھیں جیسی آپ کے فون پر نظر آتی ہیں۔",
      t0: "آج", c0: "اگلی نماز اور ہر وقت کے کام ایک نظر میں۔",
      t1: "منصوبے", c1: "\u2066.ribat\u2069 فائل اور \u2066QR\u2069 کے ساتھ منظم منصوبے۔",
      t2: "توجہ", c2: "آپ کی توجہ محفوظ رکھنے والا پرسکون ٹائمر۔",
      t3: "تأملات", c3: "اپنے خیالات لکھیں اور خوبصورت کارڈ میں شیئر کریں۔",
      t4: "اعدادوشمار", c4: "آپ کے تسلسل اور بہترین اوقات کی واضح جھلک۔",
      t5: "ترتیبات", c5: "مضبوط پرائیویسی، بیک اپ اور مکمل کنٹرول۔",
      alt01: "الرباط کی آج کی اسکرین: اوقاتِ نماز اور کام",
      alt02: "الرباط میں منصوبے اور ٹیمپلیٹس کی اسکرین",
      alt03: "اگلی اذان تک گہری توجہ کا ٹائمر",
      alt04: "الرباط میں روزانہ کے تأملات اور مزاج کی اسکرین",
      alt05: "عادات کی استقامت اور کارکردگی کے اعدادوشمار",
      alt06: "الرباط کی پرائیویسی، بیک اپ اور زبان کی ترتیبات",
      faqTitle: "اکثر پوچھے گئے سوالات",
      faqSub: "پرائیویسی، آف لائن استعمال، زبانوں اور خصوصیات کے بارے میں واضح جوابات۔",
      faqQ1: "الرباط کیا ہے اور یہ عام ٹو-ڈو ایپس سے کیسے مختلف ہے؟",
      faqA1: "الرباط ایک ایسی ایپ ہے جو آپ کے دن کو پانچوں نمازوں کے درمیان قدرتی حصوں میں تقسیم کرتی ہے، تاکہ عبادت، کام اور منصوبے فجر سے عشاء تک منظم انداز میں چلتے رہیں۔",
      faqQ2: "کیا الرباط واقعی مکمل مفت اور اشتہارات سے پاک ہے؟",
      faqA2: "جی ہاں، تمام فیچرز 100% مفت ہیں، کوئی سبسکرپشن، اشتہارات، ٹریکنگ یا ایڈورٹائزنگ آئی ڈی (\u2066AD_ID\u2069) نہیں ہے۔ مالی تعاون مکمل طور پر رضاکارانہ ہے۔",
      faqQ3: "کیا الرباط انٹرنیٹ کے بغیر کام کرتا ہے؟",
      faqA3: "جی ہاں، اوقاتِ نماز، کام، عادات، منصوبے، فوکس ٹائمر، تأملات اور مقامی اے آئی معاون (\u2066RibatAI — Qwen GGUF\u2069) سب انٹرنیٹ کے بغیر چلتے ہیں۔",
      faqQ4: "میرا ڈیٹا اور پرائیویسی کیسے محفوظ رہتی ہے؟",
      faqA4: "آپ کا ڈیٹا اکاؤنٹ کے بغیر آپ کے فون پر مقامی طور پر (\u2066Hive\u2069) محفوظ ہوتا ہے، ساتھ میں \u2066PIN/PBKDF2\u2069، بائیو میٹرک لاک اور مقامی \u2066JSON/ICS\u2069 بیک اپ موجود ہے۔",
      faqQ5: "اہم خصوصیات کیا ہیں؟",
      faqA5: "اینڈرائیڈ کے 10 مقامی وجٹس، 4 پرسکون آوازیں، نوٹیفکیشن سے نماز کی تصدیق، \u2066PNG\u2069 تأمل کارڈ اسٹوڈیو، \u2066.ribat\u2069 اور \u2066QR\u2069 کے ذریعے منصوبوں کا اشتراک، اور تفصیلی رپورٹس۔",
      faqQ6: "کون سی زبانیں اور اینڈرائیڈ ورژن سپورٹ ہیں؟",
      faqA6: "الرباط 6 مکمل زبانیں سپورٹ کرتا ہے: عربی، انگریزی، انڈونیشیائی، ترکی، فرانسیسی اور اردو۔ یہ \u2066Android 7.0+\u2069 پر چلتا ہے۔",
      dlTitle: "الرباط کے ساتھ سفر شروع کریں", dlSub: "اینڈرائیڈ ورژن 2.3 — مکمل مفت اور بغیر اشتہارات۔",
      dlJoin: "Google Play سے ڈاؤن لوڈ کریں ↗",
      supTitle: "الرباط کی حمایت کریں",
      supSub: "ہر فیچر سب کے لیے مکمل مفت ہے۔ اگر ایپ مفید رہے تو رضاکارانہ تعاون پر تہِ دل سے شکریہ، ورنہ آپ کی دعائیں ہی سب سے بڑا سہارا ہیں۔",
      supPatreonDesc: "رضاکارانہ ماہانہ تعاون ($2 / $5 / $12)۔",
      supPaypalDesc: "دنیا بھر سے براہِ راست تعاون۔",
      supInstapayDesc: "مصر میں فوری بینک ٹرانسفر — mostafayasserdev",
      supVfDesc: "مصر میں موبائل والٹ سے تیز تعاون۔",
      supOpen: "کھولیں ↗", supCopy: "کاپی",
      supBadgeBest: "سب سے پائیدار", supTagGlobal: "عالمی", supTagEgypt: "مصر",
      supHeartNote: "اگر مالی تعاون ممکن نہ ہو تو آپ کی دعائیں اور ایپ شیئر کرنا ہی سب سے بڑا سہارا ہے۔",
      footerCopy: "© 2026 الرباط — نماز آپ کے دن کا محور۔", footerFeedback: "رائے"
    }
  };

  window.__RIBAT_I18N = I18N;
  var staticLang = document.documentElement.getAttribute("data-static-lang");
  var currentLang = staticLang && SUPPORTED.indexOf(staticLang) !== -1 ? staticLang : (document.documentElement.lang || "ar");

  function applyLang(lang) {
    if (SUPPORTED.indexOf(lang) === -1) lang = "ar";
    currentLang = lang;
    var dict = I18N[lang];
    document.documentElement.lang = lang;
    document.documentElement.dir = RTL[lang] ? "rtl" : "ltr";
    document.title = dict.pageTitle;
    var lbl = document.getElementById("lang-current-label");
    if (lbl) lbl.textContent = LABELS[lang];

    document.querySelectorAll("[data-i18n]").forEach(function (el) {
      var k = el.getAttribute("data-i18n");
      if (dict[k]) el.textContent = dict[k];
    });
    document.querySelectorAll(".lang-opt").forEach(function (b) {
      b.classList.toggle("active", b.dataset.lang === lang);
    });
    document.querySelectorAll("img[data-screen]").forEach(function (im) {
      var num = im.getAttribute("data-screen");
      if (num) {
        im.src = "/assets/screenshots/" + lang + "/phone-" + num + ".png";
        var altKey = "alt" + num;
        if (dict[altKey]) im.alt = dict[altKey];
      }
    });
    try { localStorage.setItem("ribat_lang", lang); } catch (e) {}
  }

  window.__ribatTranslate = function () { applyLang(currentLang); };

  // Never override a pre-rendered static locale URL (SEO/crawler safety)
  if (!staticLang) {
    var saved = null;
    try { saved = localStorage.getItem("ribat_lang"); } catch (e) {}
    if (saved && SUPPORTED.indexOf(saved) !== -1) {
      applyLang(saved);
    } else {
      var nav = (navigator.language || "ar").slice(0, 2).toLowerCase();
      applyLang(SUPPORTED.indexOf(nav) !== -1 ? nav : "ar");
    }
  } else {
    currentLang = staticLang;
    var lbl0 = document.getElementById("lang-current-label");
    if (lbl0) lbl0.textContent = LABELS[staticLang];
  }

  var btn = document.getElementById("lang-btn");
  var menu = document.getElementById("lang-dropdown");
  if (btn && menu) {
    btn.addEventListener("click", function (e) {
      e.stopPropagation();
      var open = menu.classList.toggle("open");
      btn.setAttribute("aria-expanded", open ? "true" : "false");
    });
    document.addEventListener("click", function () {
      menu.classList.remove("open");
      btn.setAttribute("aria-expanded", "false");
    });
    menu.querySelectorAll(".lang-opt").forEach(function (opt) {
      opt.addEventListener("click", function (e) {
        // Allow real <a href="/en/"> navigation when present
        if (opt.tagName === "A" && opt.getAttribute("href")) {
          menu.classList.remove("open");
          return;
        }
        e.preventDefault();
        applyLang(opt.dataset.lang);
        menu.classList.remove("open");
      });
    });
  }
})();
