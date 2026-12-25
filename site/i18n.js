(function () {
  var SUPPORTED = ["ar", "en", "id", "tr", "fr", "ur"];
  var RTL = { ar: true, ur: true };
  var LABELS = { ar: "العربية", en: "English", id: "Bahasa", tr: "Türkçe", fr: "Français", ur: "اردو" };

  var I18N = {
    ar: {
      pageTitle: "الرباط — الصلاة محور يومك",
      brand: "الرباط",
      navFeatures: "التجربة", navShowcase: "المعاينة", navDownload: "التحميل", navSupport: "الدعم", navPrivacy: "الخصوصية",
      heroH1a: "يومك،", heroH1b: "على إيقاع الصلاة.",
      heroLead: "تطبيق هادئ مجاني بالكامل وبدون إعلانات. يجمع مهامك وجلسات تركيزك ومشاريعك بين الصلوات الخمس.",
      ctaDownload: "تنزيل APK", ctaPlay: "Google Play",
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
      dlTitle: "ابدأ رحلتك مع الرباط", dlSub: "الإصدار 2.3 لأندرويد — مجاني بالكامل وبدون إعلانات.",
      dlPrimary: "تنزيل APK (أحدث الهواتف) ↓", dlJoin: "حمّل من Google Play ↗",
      dlArm32: "الهواتف الأقدم (arm32)", dlUniversal: "النسخة الشاملة (universal)", dlNotes: "ملاحظات الإصدار",
      supTitle: "ادعم استمرار الرباط",
      supSub: "كل ميزة مجانية للجميع بلا قيود. إن نفعك وأردت المساهمة الطوعية فلك خالص الشكر، وإن لم تتمكن فدعاؤك ومشاركتك أكبر دعم.",
      supPatreonDesc: "دعم شهري طوعي ($2 / $5 / $12) لاستمرار التطوير.",
      supPaypalDesc: "مساهمة مباشرة لمرة واحدة من أي مكان في العالم.",
      supInstapayDesc: "تحويل فوري داخل مصر — المعرّف: mostafayasserdev",
      supVfDesc: "دعم سريع عبر المحافظ الإلكترونية داخل مصر.",
      supOpen: "فتح ↗", supCopy: "نسخ",
      supBadgeBest: "الأكثر استدامة", supTagGlobal: "عالمي", supTagEgypt: "مصر",
      supHeartNote: "إن لم تتمكن من الدعم المادي، فدعاؤك ومشاركة التطبيق مع من تحب أكبر دعم لنا.",
      footerCopy: "© 2026 تطبيق الرباط — الصلاة محور يومك.", footerFeedback: "الاقتراحات"
    },
    en: {
      pageTitle: "Al-Ribat — Prayer at the Center of Your Day",
      brand: "Al-Ribat",
      navFeatures: "Experience", navShowcase: "Preview", navDownload: "Download", navSupport: "Support", navPrivacy: "Privacy",
      heroH1a: "Your day,", heroH1b: "centered on prayer.",
      heroLead: "A calm, 100% free and ad-free companion organizing your tasks, focus sessions, and projects between the five daily prayers.",
      ctaDownload: "Download APK", ctaPlay: "Google Play",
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
      dlTitle: "Begin your journey with Al-Ribat", dlSub: "Version 2.3 for Android — completely free and ad-free.",
      dlPrimary: "Download APK (Modern phones) ↓", dlJoin: "Get it on Google Play ↗",
      dlArm32: "Older phones (arm32)", dlUniversal: "Universal APK", dlNotes: "Release notes",
      supTitle: "Support Al-Ribat",
      supSub: "Every feature is free for everyone with no paywalls. If Al-Ribat helps you and you wish to contribute voluntarily, thank you deeply.",
      supPatreonDesc: "Voluntary monthly support ($2 / $5 / $12) to sustain development.",
      supPaypalDesc: "Direct one-time contribution from anywhere in the world.",
      supInstapayDesc: "Instant bank transfer in Egypt — handle: mostafayasserdev",
      supVfDesc: "Quick mobile wallet support inside Egypt.",
      supOpen: "Open ↗", supCopy: "Copy",
      supBadgeBest: "Most sustainable", supTagGlobal: "Global", supTagEgypt: "Egypt",
      supHeartNote: "If you can't contribute financially, your prayers and sharing the app mean the most.",
      footerCopy: "© 2026 Al-Ribat — Prayer at the center of your day.", footerFeedback: "Feedback"
    },
    id: {
      pageTitle: "Al-Ribat — Salat sebagai Poros Harimu",
      brand: "Al-Ribat",
      navFeatures: "Pengalaman", navShowcase: "Pratinjau", navDownload: "Unduh", navSupport: "Dukungan", navPrivacy: "Privasi",
      heroH1a: "Harimu,", heroH1b: "mengikuti ritme salat.",
      heroLead: "Aplikasi tenang, 100% gratis dan tanpa iklan untuk mengatur tugas, sesi fokus, dan proyek di antara lima waktu salat.",
      ctaDownload: "Unduh APK", ctaPlay: "Google Play",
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
      dlTitle: "Mulai perjalanan bersama Al-Ribat", dlSub: "Versi 2.3 untuk Android — sepenuhnya gratis dan tanpa iklan.",
      dlPrimary: "Unduh APK (Ponsel modern) ↓", dlJoin: "Dapatkan di Google Play ↗",
      dlArm32: "Ponsel lama (arm32)", dlUniversal: "APK Universal", dlNotes: "Catatan rilis",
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
      pageTitle: "Al-Ribat — Namaz Gününün Merkezinde",
      brand: "Al-Ribat",
      navFeatures: "Deneyim", navShowcase: "Önizleme", navDownload: "İndir", navSupport: "Destek", navPrivacy: "Gizlilik",
      heroH1a: "Günün,", heroH1b: "namaz ritminde.",
      heroLead: "Görevlerini, odak oturumlarını ve projelerini beş vakit namaz arasına yerleştiren sakin, %100 ücretsiz ve reklamsız bir uygulama.",
      ctaDownload: "APK İndir", ctaPlay: "Google Play",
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
      dlTitle: "Al-Ribat ile yolculuğa başla", dlSub: "Android için Sürüm 2.3 — tamamen ücretsiz ve reklamsız.",
      dlPrimary: "APK İndir (Yeni telefonlar) ↓", dlJoin: "Google Play'den İndir ↗",
      dlArm32: "Eski telefonlar (arm32)", dlUniversal: "Evrensel APK", dlNotes: "Sürüm notları",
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
      pageTitle: "Al-Ribat — La prière au cœur de votre journée",
      brand: "Al-Ribat",
      navFeatures: "Expérience", navShowcase: "Aperçu", navDownload: "Télécharger", navSupport: "Soutenir", navPrivacy: "Confidentialité",
      heroH1a: "Votre journée,", heroH1b: "rythmée par la prière.",
      heroLead: "Une application calme, 100% gratuite et sans publicité pour organiser tâches, concentration et projets entre les cinq prières.",
      ctaDownload: "Télécharger l'APK", ctaPlay: "Google Play",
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
      dlTitle: "Commencez avec Al-Ribat", dlSub: "Version 2.3 pour Android — entièrement gratuite et sans pub.",
      dlPrimary: "Télécharger l'APK ↓", dlJoin: "Disponible sur Google Play ↗",
      dlArm32: "Anciens téléphones (arm32)", dlUniversal: "APK universel", dlNotes: "Notes de version",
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
      pageTitle: "الرباط — نماز آپ کے دن کا محور",
      brand: "الرباط",
      navFeatures: "تجربہ", navShowcase: "جھلک", navDownload: "ڈاؤن لوڈ", navSupport: "تعاون", navPrivacy: "پرائیویسی",
      heroH1a: "آپ کا دن،", heroH1b: "نماز کے تسلسل پر۔",
      heroLead: "ایک پرسکون، 100% مفت اور اشتہارات سے پاک ایپ جو آپ کے کام، توجہ اور منصوبے پانچوں نمازوں کے درمیان ترتیب دیتی ہے۔",
      ctaDownload: "APK ڈاؤن لوڈ", ctaPlay: "Google Play",
      p0: "فجر", p1: "ظہر", p2: "عصر", p3: "مغرب", p4: "عشاء",
      s1Tag: "منصوبے اور ٹیمپلیٹس", s1Title: "آپ کے منصوبے، سکون سے منظم۔",
      s1Desc: "ذیلی کاموں اور تیار ٹیمپلیٹس کے ساتھ منظم ورک سپیس، .ribat فائلوں اور QR کوڈ کے ذریعے آسان شیئرنگ۔",
      s2Tag: "گہری توجہ", s2Title: "اپنے وقت کی قدر محفوظ رکھیں۔",
      s2Desc: "اگلی اذان تک یا اپنی منتخب مدت کے فوکس سیشن، جو پس منظر میں بھی پرسکون انداز میں جاری رہتے ہیں۔",
      s3Tag: "تأمل اور پرائیویسی", s3Title: "آپ کی نجی جگہ، بغیر اشتہار۔",
      s3Desc: "روزانہ کے تأملات لکھیں، اعدادوشمار دیکھیں اور اپنا تمام ڈیٹا محفوظ طریقے سے اپنے آلے پر رکھیں۔",
      scTitle: "الرباط اندر سے", scSub: "اہم اسکرینیں بالکل ویسی دیکھیں جیسی آپ کے فون پر نظر آتی ہیں۔",
      t0: "آج", c0: "اگلی نماز اور ہر وقت کے کام ایک نظر میں۔",
      t1: "منصوبے", c1: ".ribat فائل اور QR کے ساتھ منظم منصوبے۔",
      t2: "توجہ", c2: "آپ کی توجہ محفوظ رکھنے والا پرسکون ٹائمر۔",
      t3: "تأملات", c3: "اپنے خیالات لکھیں اور خوبصورت کارڈ میں شیئر کریں۔",
      t4: "اعدادوشمار", c4: "آپ کے تسلسل اور بہترین اوقات کی واضح جھلک۔",
      t5: "ترتیبات", c5: "مضبوط پرائیویسی، بیک اپ اور مکمل کنٹرول۔",
      dlTitle: "الرباط کے ساتھ سفر شروع کریں", dlSub: "اینڈرائیڈ ورژن 2.3 — مکمل مفت اور بغیر اشتہارات۔",
      dlPrimary: "APK ڈاؤن لوڈ کریں ↓", dlJoin: "Google Play سے ڈاؤن لوڈ کریں ↗",
      dlArm32: "پرانے فون (arm32)", dlUniversal: "یونیورسل APK", dlNotes: "ریلیز نوٹس",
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

  var currentLang = "ar";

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
    try { localStorage.setItem("ribat_lang", lang); } catch (e) {}
  }

  window.__ribatTranslate = function () { applyLang(currentLang); };

  var saved = null;
  try { saved = localStorage.getItem("ribat_lang"); } catch (e) {}
  if (saved && SUPPORTED.indexOf(saved) !== -1) {
    applyLang(saved);
  } else {
    var nav = (navigator.language || "ar").slice(0, 2).toLowerCase();
    applyLang(SUPPORTED.indexOf(nav) !== -1 ? nav : "ar");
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
      opt.addEventListener("click", function () {
        applyLang(opt.dataset.lang);
        menu.classList.remove("open");
      });
    });
  }
})();
