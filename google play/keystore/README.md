# 🔐 مفاتيح التوقيع — اقرأ هذا قبل أي شيء

هذا المجلد يحتوي **مفتاح التوقيع الرسمي** لتطبيق الرباط.

| الملف | الوصف |
|---|---|
| `al-ribat-release.jks` | ملف مفتاح التوقيع (Keystore) — **لا يُرفع على Git ولا يُشارك** |
| `key.properties` | كلمة المرور والاسم المستعار للمفتاح |

## بيانات المفتاح

```
Alias        : al-ribat
Store type   : JKS
Algorithm    : RSA 2048
Validity     : 30 سنة (حتى 2056)
SHA-1        : 70:DB:C9:55:D2:F7:15:20:CE:0C:9E:13:0E:1C:F3:43:C0:3E:9A:63
SHA-256      : 8B:B8:A7:FE:7F:38:54:1B:13:8C:74:B2:43:C7:F9:3D:08:A3:70:46:38:29:58:96:A5:C9:06:DA:DD:45:4F:BC
```

كلمة المرور موجودة داخل `key.properties` في نفس المجلد، ومُستخدمة أيضًا في:
`android/key.properties` + `android/keystore/al-ribat-release.jks`.

> المسار `storeFile` داخل `key.properties` **نسبي لمجلد `android/app`** لأن Gradle يحلّه منه،
> لذلك قيمته `../keystore/al-ribat-release.jks`. لا تغيّرها دون تعديل `android/app/build.gradle.kts`.

> ⚠️ **تحذير حاسم:** لو ضاع هذا الملف أو كلمة مروره، لن تستطيع إصدار تحديثات لنفس التطبيق على Google Play
> (إلا إذا كنت مفعّلًا «Play App Signing» وطلبت من جوجل إعادة تعيين مفتاح الرفع — وهي عملية ليست مضمونة دائمًا).
>
> **اعمل نسخة احتياطية الآن** في مكانين منفصلين (سحابة خاصة/فلاشة)، ولا تضعها أبدًا في مستودع Git عام.

## نسخة احتياطية سريعة

```bash
mkdir -p ~/Backups/al-ribat-keystore
cp "google play/keystore/al-ribat-release.jks" \
   "google play/keystore/key.properties" \
   ~/Backups/al-ribat-keystore/
```

## التحقق من المفتاح

```bash
keytool -list -v \
  -keystore "google play/keystore/al-ribat-release.jks" \
  -alias al-ribat
```

## ملاحظة عن Play App Signing

جوجل توصي بتفعيل **Play App Signing** عند أول رفع:
- المفتاح الموجود هنا يصبح «Upload key» (مفتاح الرفع).
- جوجل تحتفظ بمفتاح التوقيع النهائي وتدير التقسيم والتحسينات.
- بعد التفعيل، بصمة SHA-1 التي تحتاجها لتسجيل الدخول بجوجل (Firebase) هي البصمة الموجودة في
  **Play Console → Setup → App integrity → App signing key certificate**، وليست بصمة مفتاح الرفع.
