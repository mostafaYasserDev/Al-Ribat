# دليل تعدد اللغات والترجمة الإبداعية (Localization & Transcreation Guide)

هذا الدليل يثبّت **معمارية تعدد اللغات المستقبلية** لتطبيق **الرباط**، ويضمن أن أي لغة تُضاف (الإنجليزية، الفرنسية، التركية…) تشعر المستخدم أن التطبيق **صُنع بلغته منذ اليوم الأول** — بدون ترجمة حرفية ركيكة.

---

## 1. المعمارية الرسمية المقترحة (ARB + flutter_localizations)

عند بدء تنفيذ الترجمة:
1. إضافة `flutter_localizations` في `pubspec.yaml` وتفعيل `generate: true`.
2. إنشاء ملف `l10n.yaml` في جذر المشروع:
   ```yaml
   arb-dir: lib/l10n
   template-arb-file: app_ar.arb
   output-localization-file: app_localizations.dart
   ```
3. ملفات اللغات المقترحة:
   - `lib/l10n/app_ar.arb` (اللغة المصدر — RTL)
   - `lib/l10n/app_en.arb` (الإنجليزية — LTR)
   - `lib/l10n/app_fr.arb` (الفرنسية — LTR)
   - `lib/l10n/app_tr.arb` (التركية — LTR)
4. ربط `localizationsDelegates` و`supportedLocales` و`locale` داخل `lib/app/app.dart` (مُضاف تعليق مرجعي هناك بالفعل)، وتحويل `Directionality` لتكون تلقائية حسب الـ `locale` بدلاً من تثبيتها على `rtl`.

---

## 2. منهجية «الترجمة الإبداعية» (Transcreation)

القاعدة الذهبية: **لا تترجم الكلمات — ترجم الشعور والنية والسياق.**

### نبرة تطبيق «الرباط» (Voice & Tone)
- **هادئة وملهمة:** لا توبيخ، لا إلحاح مزعج.
- **مختصرة وواضحة:** زر قصير ومباشر (1–3 كلمات).
- **روحانية عصرية:** تحترم المصطلحات الإسلامية دون تعقيد أو حرفية.

### جدول عدم الترجمة الحرفية (مصطلحات مرجعية)

| النص العربي | ترجمة حرفية سيئة ❌ | صياغة طبيعية مقترحة (EN) ✅ | ملاحظة |
|---|---|---|---|
| الرباط | The Bond / Garrison | **Ribat** (tagline: *Stay Anchored*) | اسم العلامة التجارية يُحفظ صوتياً مع شعار وصفي |
| تفريغ الذهن | Empty the Mind | **Mind Clear** / **Quick Capture** | أقرب لإحساس الراحة والسرعة |
| صندوق الانتظار | Waiting Box | **Inbox** | المصطلح الطبيعي في تطبيقات الإنتاجية |
| الورد اليومي | Daily Rose | **Daily Portion (Wird)** | *Wird* مفهوم عالمياً مع توضيح بسيط |
| رباط ما بعد العشاء | Garrison after Isha | **After Isha** / **Evening Anchor** | سلس ومباشر |
| لا توجد مهام مرتبطة بهذه الصلاة | No tasks linked to this prayer | **Quiet for now** / **No tasks for Isha** | هادئ ويشجع على الإضافة |
| تراجع | Retreat | **Undo** | مصطلح قياسي |
| مشاريع وأهداف | Projects and Goals | **Projects** | اختصار مألوف في iOS/Android |

---

## 3. القواعد الهندسية للاستعداد للترجمة

1. **استخدم الخصائص الاتجاهية دائماً:**
   - `EdgeInsetsDirectional` بدلاً من `EdgeInsets.only(left/right)`.
   - `AlignmentDirectional` بدلاً من `Alignment.centerLeft/Right`.
   - `BorderRadiusDirectional` عند الزوايا غير المتماثلة.
2. **لا تركّب الجمل بالجمع النصي (`'$count مهام'`):**
   - استخدم صيغة **ICU Plurals** داخل ARB:
     {% raw %}
     ```json
     "tasksCount": "{count, plural, =0{لا مهام} =1{مهمة واحدة} =2{مهمتان} few{{count} مهام} other{{count} مهمة}}"
     ```
     {% endraw %}
3. **التنسيق المحلي للأرقام والتواريخ:**
   - استفد من `NumeralFormatter` (`lib/core/utils/numeral_formatter.dart`) الذي يحترم اختيار المستخدم (`123` أو `١٢٣`) بغض النظر عن لغة الواجهة.
   - استفد من `HijriDate` (`lib/core/utils/hijri_date.dart`) لعرض التاريخ الهجري بجانب الميلادي.
4. **مراجعة بشريّة/ثقافية قبل النشر:**
   - كل ملف لغة جديد يُراجع بسؤال واحد: *«هل سيستخدم متحدث أصلي هذه الجملة لو صمّم التطبيق بنفسه؟»*.

---

## 4. خارطة التفعيل المستقبلية (5 مراحل)
1. تفعيل `flutter_localizations` + `l10n.yaml` + `app_ar.arb`.
2. استخراج النصوص تدريجياً شاشةً بشاشة (البداية بالرئيسية ← الإعدادات ← المشاريع ← التركيز ← التأملات).
3. إضافة خيار «لغة التطبيق» (`تلقائي / العربية / English / …`) في `AppearanceTypographySheet`.
4. كتابة `app_en.arb` بأسلوب Transcreation ثم مراجعته مع شاشات LTR.
5. إضافة اختبار Golden/Widget لكل لغة للتأكد من عدم وجود Overflow في LTR وRTL.
