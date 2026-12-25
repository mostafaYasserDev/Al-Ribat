# 📦 حزمة النشر — Al-Ribat / Google Play

كل ما تحتاجه لنشر تطبيق **الرباط** على Google Play وتوزيعه على الأجهزة، في مكان واحد.

| البند | القيمة |
|---|---|
| اسم الحزمة | `com.mostafayasser.alribat.app` |
| الإصدار | `2.3.0` (versionCode **5**) |
| نوع البناء | Flutter 3.47.9 · Dart 3.13.7 |
| أقل إصدار أندرويد | **7.0** (API 24) |
| targetSdk / compileSdk | **36 / 36** |
| التوقيع | مفتاح إصدار رسمي (RSA 2048، صالح 30 سنة) |
| حجم الحزمة المضغوطة | انظر [جدول النسخ](#-النسخ-الجاهزة) |

---

## 📁 محتويات المجلد

```
google play/
├── README.md                     ← هذا الملف (التوثيق الكامل)
├── releases/                     ← كل ملفات البناء الجاهزة
│   ├── Al-Ribat-v2.3.0-release-universal.apk      (ARM64 + ARM32)
│   ├── Al-Ribat-v2.3.0-release-arm64-v8a.apk      (أحدث الهواتف)
│   ├── Al-Ribat-v2.3.0-release-armeabi-v7a.apk    (هواتف 32-بت)
│   ├── Al-Ribat-v2.3.0-low-end-arm32.apk          (الأجهزة الضعيفة جدًا)
│   ├── Al-Ribat-v2.3.0-google-play.aab            (ملف الرفع لجوجل)
│   ├── Al-Ribat-v2.3.0-debug.apk                  (للاختبار فقط)
│   ├── Al-Ribat-v2.3.0-native-debug-symbols.zip    (لتحليل الانهيارات في Play)
│   ├── Al-Ribat-v2.3.0-proguard-mapping.txt        (deobfuscation)
│   └── SHA256SUMS.txt                              (بصمات كل الملفات)
├── keystore/                     ← مفتاح التوقيع + كلمة المرور (سري!)
├── scripts/
│   ├── build_all.sh              ← بناء كل النسخ بأمر واحد
│   ├── verify_releases.sh        ← التحقق من التوقيع والمعماريات والإصدار
│   └── capture-screenshots.sh    ← التقاط لقطات المتجر من جهاز متصل بـ ADB
├── store-listing/
│   ├── play-store-ar.md          ← نصوص صفحة المتجر بالعربية
│   ├── play-store-en.md          ← النصوص بالإنجليزية
│   ├── data-safety.md            ← إجابات نموذج أمان البيانات
│   ├── content-rating.md         ← إجابات تصنيف المحتوى (IARC)
│   ├── release-notes.md          ← ملاحظات الإصدار
│   ├── graphics/
│   │   ├── icon-512.png                (أيقونة المتجر 512×512)
│   │   └── feature-graphic-1024x500.png (الغلاف العلوي)
│   └── screenshots/              ← تُنشأ عبر capture-screenshots.sh
└── symbols/                      ← رموز تصحيح الأخطاء (split-debug-info)
```

---

## 📲 النسخ الجاهزة

| الملف | المعمارية | يُنصح به لـ | الحجم |
|---|---|---|---|
| `release-universal.apk` | ARM64 + ARM32 | مشاركة مباشرة تناسب الجميع | 62 MB |
| `release-arm64-v8a.apk` | 64-بت فقط | معظم الهواتف الحديثة (2017+) | 40 MB |
| `release-armeabi-v7a.apk` | 32-بت فقط | هواتف أندرويد القديمة | 26 MB |
| `low-end-arm32.apk` | 32-بت فقط | **الأجهزة الضعيفة جدًا** — أقل حجم ممكن | 26 MB |
| `google-play.aab` | ARM64 + ARM32 | **الرفع على Google Play** | 60 MB |
| `debug.apk` | الكل (للمحاكيات أيضًا) | تجربة/اختبار داخلي فقط | 208 MB |
| `native-debug-symbols.zip` | — | تقارير الانهيارات في Play Console | 12 MB |

> الأحجام تقديرية وتتغير بضعة ميجابايت حسب إصدار Flutter. استخدم `SHA256SUMS.txt` للتأكد من سلامة الملفات.
> كل ملفات APK هنا تحمل نفس `versionCode = 5` (لا تعارض عند التبديل بينها أو التحديث من المتجر).
> نسخة ARM64 هي الأسرع والأخف تشغيلًا؛ نسخة ARM32 مخصصة للأجهزة القديمة التي لا تدعم 64-بت.

### ✅ ما تم التحقق منه فعليًا في هذه الحزمة

| الفحص | النتيجة |
|---|---|
| توقيع نسخ الإصدار | ✅ موقّعة بمفتاح `al-ribat` (SHA-1: `70:DB:...:9A:63`) |
| نسخة الديباج | ✅ موقّعة بمفتاح Android Debug (لا تصلح للنشر) |
| `versionCode` / `versionName` | ✅ `5` / `2.3.0` في كل الملفات |
| معماريات ARM64 APK | ✅ `lib/arm64-v8a` فقط (لا 32-بت ولا x86) |
| معماريات ARM32 APK | ✅ `lib/armeabi-v7a` فقط |
| حزمة AAB | ✅ `base/lib/arm64-v8a` + `base/lib/armeabi-v7a` فقط |
| المعماريات الموحّدة | ✅ ARM64 + ARM32 فقط (بدون x86/x86_64) |
| اختبارات المشروع | ✅ 217 اختبارًا ناجحًا + `flutter analyze` بدون ملاحظات + `l10n_audit --strict` OK |
| Firebase & Google Sign-In | ✅ مسجّل `com.mostafayasser.alribat.app` بكل بصمات SHA الـ 6 (Play + Release + Debug) |

### أي نسخة أختار؟

- **هاتف حديث (2018 أو أحدث)** → `release-arm64-v8a.apk`
- **لا أعرف نوع الجهاز / أرسلها لصديق** → `release-universal.apk`
- **هاتف قديم أو ضعيف جدًا (رام 1–2 جيجا)** → `low-end-arm32.apk`
- **الرفع على Google Play** → `google-play.aab` (جوجل تصنع نسخة مناسبة لكل جهاز تلقائيًا)
- **تطوير وتصحيح أخطاء** → `debug.apk`

> ⚠️ نسخة الديباج ملفها كبير (~350 ميجابايت) لأنها تحتوي على محرك Flutter غير مضغوط لكل المعماريات
> ومعلومات التصحيح الكاملة. **لا ترفعها إلى Google Play أبدًا.**

---

## ⚙️ التثبيت على الجهاز

### 1) عبر ADB
```bash
adb install -r "google play/releases/Al-Ribat-v2.3.0-release-arm64-v8a.apk"
```

### 2) عبر نقل الملف
انقل ملف APK إلى الهاتف، افتحه من مدير الملفات، واسمح بـ«تثبيت من مصادر غير معروفة» لهذا التطبيق فقط.

### ملاحظات مهمة
- **نفس التطبيق بتوقيع مختلف لا يُثبَّت فوق القديم.** إذا كان لديك نسخة قديمة موقّعة بمفتاح آخر:
  ```bash
  adb uninstall com.mostafayasser.alribat.app
  ```
  (سيؤدي ذلك لحذف بيانات التطبيق المحلية — اعمل نسخة احتياطية من داخله أولًا).
- إذا ظهر «التطبيق غير مثبت» على هاتف قديم، جرّب نسخة `armeabi-v7a` بدل `arm64`.

---

## 🚀 الرفع على Google Play — خطوة بخطوة

1. **أنشئ التطبيق** في [Play Console](https://play.google.com/console):
   - الاسم: `الرباط — الصلاة محور يومك`
   - اللغة الافتراضية: العربية
   - نوع التطبيق: App · مجاني · لا إعلانات
2. **فعّل Play App Signing** (موصى به بشدة) — المفتاح المحلي يصبح «Upload key».
3. **ارفع الحزمة**: Testing → Internal testing → Create new release → ارفع
   `Al-Ribat-v2.3.0-google-play.aab`.
4. **ارفع رموز التصحيح الأصلية**: نفس شاشة الإصدار → *Native debug symbols* → ارفع
   `Al-Ribat-v2.3.0-native-debug-symbols.zip` (اختياري لكنه يجعل تقارير الانهيار مقروءة).
5. **أكمل ملفات المتجر** من مجلد `store-listing/`:
   - الأيقونة `graphics/icon-512.png` (512×512 PNG).
   - الغلاف `graphics/feature-graphic-1024x500.png` (1024×500 PNG).
   - لقطات شاشة: 2–8 لقطات للهاتف (الحد الأدنى 320 بكسل، يُفضّل 1080×1920) — تُلتقط من التطبيق نفسه.
   - النصوص: `play-store-ar.md` (و`play-store-en.md` إن أضفت الإنجليزية).
6. **املأ النماذج الإلزامية**:
   - أمان البيانات (Data safety) → استخدم `store-listing/data-safety.md`.
   - تصنيف المحتوى (Content rating) → إنتاجية، مناسب للجميع 3+.
   - الجمهور المستهدف، الإعلانات (لا)، سياسة الخصوصية:
     `https://al-ribat.pages.dev/privacy`.
7. **ملاحظات الإصدار** → انسخ من `store-listing/release-notes.md`.
8. **اختبار داخلي** ثم **إنتاج** (Staged rollout 20% → 100% للحماية من المفاجآت).

### 🔑 خطوة يغفل عنها كثيرون: بصمة SHA-1 في Firebase
تسجيل الدخول بجوجل (Google Sign-In) ومزامنة Firebase يحتاجان تسجيل بصمة مفتاح **الإصدار** في Firebase:
```bash
keytool -list -v -keystore "google play/keystore/al-ribat-release.jks" -alias al-ribat | grep SHA1
# SHA1: 70:DB:C9:55:D2:F7:15:20:CE:0C:9E:13:0E:1C:F3:43:C0:3E:9A:63
```
ثم: Firebase Console → Project settings → Your apps → Add fingerprint.
وبعد تفعيل Play App Signing **أضف أيضًا** بصمة مفتاح التوقيع من
Play Console → Setup → App integrity → *App signing key certificate*، وإلا سيفشل تسجيل الدخول في نسخة المتجر.

---

## 🔐 التوقيع (أهم جزء في الحزمة)

| البند | القيمة |
|---|---|
| الملف | `keystore/al-ribat-release.jks` (ونسخة في `android/keystore/`) |
| Alias | `al-ribat` |
| كلمة المرور | داخل `keystore/key.properties` |
| SHA-1 | `70:DB:C9:55:D2:F7:15:20:CE:0C:9E:13:0E:1C:F3:43:C0:3E:9A:63` |
| SHA-256 | `8B:B8:A7:FE:7F:38:54:1B:13:8C:74:B2:43:C7:F9:3D:08:A3:70:46:38:29:58:96:A5:C9:06:DA:DD:45:4F:BC` |
| الصلاحية | حتى نوفمبر 2056 |

- ملفات التوقيع **مستثناة من Git** عبر `.gitignore` (في الجذر وفي هذا المجلد).
- **خُذ نسخة احتياطية الآن** إلى مكانين منفصلين. راجع `keystore/README.md` للتفاصيل والتحذيرات.

---

## 🛠️ إعادة البناء من الصفر

### المتطلبات
- Flutter 3.47.9+ (مع Android SDK 36 و Java 17+).
- ملف `android/key.properties` و`android/keystore/al-ribat-release.jks` موجودان (موجودان بالفعل).
- ملف `android/app/google-services.json` (خاص بـ Firebase — موجود بالفعل ومستثنى من Git).

### أمر واحد يبني كل شيء
```bash
bash "google play/scripts/build_all.sh"
```

### أو يدويًا
```bash
# نسخة موحّدة (ARM64 + ARM32) بدون محاكيات x86
flutter build apk --release --target-platform android-arm64,android-arm \
  --split-debug-info="google play/symbols/universal"

# نسخة ARM64 فقط
AL_RIBAT_TARGET_ABI=arm64-v8a flutter build apk --release \
  --target-platform android-arm64 --split-debug-info="google play/symbols/arm64"

# نسخة ARM32 فقط (الأجهزة الضعيفة)
AL_RIBAT_TARGET_ABI=armeabi-v7a flutter build apk --release \
  --target-platform android-arm --split-debug-info="google play/symbols/arm32"

# حزمة Google Play
flutter build appbundle --release --target-platform android-arm64,android-arm \
  --split-debug-info="google play/symbols/aab"

# ديباج
flutter build apk --debug
```

### التحقق من النواتج
```bash
bash "google play/scripts/verify_releases.sh"
```
يعرض: التوقيع (SHA-1/256)، المعماريات داخل كل APK، اسم الحزمة والإصدار، والبصمات.

---

## 🔄 إصدار تحديث جديد

1. حدّث الإصدار في `pubspec.yaml` (مثال: `2.1.1+3` — **رقم البناء `+3` يجب أن يزيد دائمًا**).
2. `bash "google play/scripts/build_all.sh"`
3. ارفع `Al-Ribat-v2.1.1-google-play.aab` في Play Console → Production → Create new release.
4. لا تغيّر `applicationId` أبدًا، ولا توقّع بمفتاح مختلف.

---

## 🪶 كيف صُنعت النسخ الخفيفة؟ (تحسينات الحجم)

| الإجراء | الأثر |
|---|---|
| `isMinifyEnabled` + `isShrinkResources` (R8) | حذف الكود والموارد غير المستخدمة |
| تجهيز مكتبات الذكاء الاصطناعي (CPU فقط + نسخة compact) | **138 ميجابايت ← 59 ميجابايت** (إزالة LiteRT-LM وVulkan ونسخ CPU الزائدة) |
| `--target-platform` + `abiFilters` + استثناء x86 من الحزمة | استبعاد مكتبات المحاكيات من كل بناء |
| بناء APK منفصل لكل معمارية | كل ملف يحمل معمارية واحدة فقط |
| Tree-shaking للأيقونات | خط MaterialIcons: 1.6 ميجابايت → 51 كيلوبايت (96.9%) |
| `--split-debug-info` | فصل رموز التصحيح؛ ملف أصغر + إمكانية تتبّع الانهيارات لاحقًا |
| ضغط أيقونة التطبيق الداخلية 1254px → 512px | 1.5 ميجابايت → 152 كيلوبايت |
| ProGuard keep rules مضبوطة | منع انهيار Firebase/الإشعارات/AI بعد التصغير |

### المساعد الذكي المحلي وحجم المكتبات

حزمة `llamadart` تُضمّن افتراضيًا:
- محرك **LiteRT-LM** (نموذج مختلف لا يستخدمه التطبيق) ≈ 42 ميجابايت،
- خلفية **Vulkan GPU** ≈ 26 ميجابايت،
- عدة نسخ من مكتبات CPU متوافقة مع معالجات مختلفة.

التطبيق يستخدم **نماذج GGUF عبر llama.cpp** فقط، لذلك أضفنا في `pubspec.yaml`:

```yaml
hooks:
  user_defines:
    llamadart:
      llamadart_native_runtimes: [llama_cpp]
      llamadart_native_backends:
        platforms:
          android-arm64:
            backends: [cpu]
            cpu_profile: compact
          android-x64:
            backends: [cpu]
            cpu_profile: compact
```

النتيجة: المساعد المحلي يعمل بكامل وظائفه على 64-بت، بحجم مكتبات ≈ 13 ميجابايت بدل ≈ 81 ميجابايت.

- **لتسريع الاستدلال على الهواتف القوية** أضف `vulkan` إلى قائمة `backends` (+26 ميجابايت).
- **لأصغر حجم ممكن تمامًا** (بدون مساعد محلي) استخدم `llamadart_native_runtimes: [none]`
  وستصغر نسخة ARM64 نحو 13 ميجابايت إضافية — مع بقاء باقي التطبيق كما هو.

**عن الأجهزة الضعيفة:** نسخة `low-end-arm32.apk` هي نسخة ARM32 كاملة الميزات وموقّعة رسميًا.
ميزة **المساعد الذكي المحلي** تحتاج معمارية 64-بت (مكتبات llama.cpp لا تُبنى لـ ARM32)، لذلك لن تعمل على أجهزة 32-بت —
والتطبيق يعرض رسالة واضحة بدل أن ينهار، وباقي الميزات تعمل طبيعيًا.

---

## 🧪 التحقق اليدوي (اختياري)

```bash
# بصمة التوقيع
apksigner verify --print-certs "google play/releases/Al-Ribat-v2.3.0-release-arm64-v8a.apk"

# محتوى الحزمة
bundletool build-apks --bundle="google play/releases/Al-Ribat-v2.3.0-google-play.aab" \
  --output=/tmp/al-ribat.apks --mode=universal

# فحص بصمات الملفات
cd "google play/releases" && sha256sum -c SHA256SUMS.txt
```

---

## 🧯 استكشاف الأخطاء

| المشكلة | الحل |
|---|---|
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | نسخة مثبتة بتوقيع مختلف → `adb uninstall com.mostafayasser.alribat.app` |
| «التطبيق غير مثبت» | جرّب نسخة `armeabi-v7a`؛ أو تأكد من أن الهاتف يسمح بالتثبيت من مصادر غير معروفة |
| فشل الرفع: «version code already used» | زِد رقم البناء في `pubspec.yaml` (`2.1.0+3` مثلًا) وأعد البناء |
| فشل R8: `Missing class com.google.android.play.core...` | مُصلَح مسبقًا في `android/app/proguard-rules.pro` عبر `-dontwarn` |
| Gradle ينفد من الذاكرة | زِد `org.gradle.jvmargs` في `android/gradle.properties` إلى `-Xmx4g` |
| تسجيل الدخول بجوجل يفشل في نسخة المتجر | أضف بصمة **App signing key** من Play Console إلى Firebase |
| الإشعارات لا تعمل على أندرويد 12+ | اسمح بإشعارات التطبيق، واستثنه من تحسين البطارية (الإعدادات → دعم) |

---

## ✅ قائمة ما قبل النشر

- [x] رقم البناء (`+5`) أكبر من آخر نسخة منشورة.
- [ ] `Al-Ribat-v2.3.0-google-play.aab` مرفوع وموقّع.
- [x] بصمة SHA-1 (رفع + Play App Signing + Debug) مسجّلة في Firebase تحت `com.mostafayasser.alribat.app`.
- [ ] الأيقونة 512 والغلاف 1024×500 ولقطات الشاشة مرفوعة.
- [ ] Data safety + Content rating + الجمهور المستهدف مكتملة.
- [ ] رابط سياسة الخصوصية يعمل.
- [ ] اختبار تثبيت النسخة على جهاز حقيقي (تسجيل دخول، إشعارات، موقع، تركيز، مزامنة).
- [ ] نسخة احتياطية من المفتاح في مكانين.
- [ ] `SHA256SUMS.txt` محدّث.

---

## 📌 روابط سريعة

- الموقع: https://al-ribat.pages.dev/
- سياسة الخصوصية: https://al-ribat.pages.dev/privacy
- Play Console: https://play.google.com/console
- Firebase Console: https://console.firebase.google.com/

<div align="center"><sub>صُنع بكل حب بواسطة مصطفى ياسر (جذع)</sub></div>
