# ملاحظات الإصدار — Release notes

## v2.3.1 (versionCode 6) — Android

### العربية (أقل من 500 حرف)
- إصلاح تعليق إضافة الأنشطة وتحديث الإشعارات على أندرويد (حل مشكلة Deadlock وتسريع الحفظ والإنجاز فورياً).
- تضمين سجل تأكيد الصلوات اليومي في النسخ الاحتياطي والاستعادة دون فقدان أي بيانات.
- إصلاح دقة الإحصائيات والملخصات اليومية وودجت الشاشة الرئيسية والحفاظ على ويدجت التركيز الحي.
- واجهة متجاوبة جديدة ومريحة للتابلت (7" و 10") بتخطيط عمودين مستقلين وشريط سفلي عائم.
- إصلاح تداخل العناصر على الشاشات الصغيرة والتمرير في الإعدادات وبقية التبويبات.

### English (under 500 chars)
- Fixed activity creation hanging on Android (NotificationService deadlock & decoupled UI saves).
- Included daily prayer check-in history in backup & restore.
- Improved weekly stats, daily summaries, and home-screen widgets (keeps live Focus Orb active).
- New responsive tablet layout (7" & 10") with split-pane Home and floating dock.
- Fixed compact-screen date pill overflow and bottom scrolling clearance across Settings and tabs.

## v2.3.0 (versionCode 5) — Android

### العربية (أقل من 500 حرف)
- 10 ويدجتس أصلية للشاشة الرئيسية أبرزها خريطة اليوم والصلاة القادمة وشريط الصلوات.
- إشعارات جديدة بالكامل: 4 نغمات هادئة وأزرار تأكيد الصلاة من الإشعار وملخصات يومية.
- إصلاح تسجيل الدخول بحساب Google عبر توحيد إعدادات Firebase وإضافة كل بصمات SHA.
- إعادة تصميم الإعدادات والتأملات واستوديو مشاركة الخواطر ومؤقت التركيز.
- خط ثمانية مع السواش الأصلي، وتحسين المشاريع والقوالب (.ribat وQR) والمساعد المحلي، ودعم طوعي آمن للمتجر.

### English (under 500 chars)
- 10 native Android home-screen widgets including Day Map, Next Prayer, and Prayer Strip.
- Overhauled notifications: 4 calm original chimes, direct prayer check-in buttons, and daily summaries.
- Fixed Google Sign-In by registering the exact package name and all SHA fingerprints in Firebase.
- Redesigned Settings, Reflections, Share Reflection Studio, and Focus timer.
- ThmanyahSans with native swashes, improved .ribat/QR sharing, local AI upgrades, and Play-safe voluntary support.

## v2.1.1 (versionCode 3) — Android

### العربية
- تعزيز الأمان: نقل مفتاح تشفير الأسرار إلى مخزن النظام الآمن، وترقية تشفير رمز PIN إلى PBKDF2-HMAC-SHA256.
- تحسين المعمارية والأداء: عزل طبقة البيانات عن الواجهة، وتقليل عمليات القراءة وإعادة الجدولة المتكررة.
- تحسين تخزين محادثات المساعد الذكي وتضمينها (دون المفاتيح السرية) في النسخ الاحتياطي والاستعادة.
- تحسين واجهة اختيار الموقع اليدوي بأسلوب متناسق مع بقية التطبيق.

### English
- Security hardening: moved encryption keys to platform secure storage and upgraded PIN hashing to PBKDF2-HMAC-SHA256.
- Architecture & performance: isolated data access from UI and reduced redundant notification/widget reloads.
- Improved AI chat session storage and included AI settings/sessions (excluding secret API keys) in backup & restore.
- Unified manual location picker UI with the app's Apple/Telegram design language.

## v2.1.0 (versionCode 2) — Android

### العربية
- تصميم جديد لبطاقة الصلاة ومزامنة كاملة مع نسخة سطح المكتب.
- تحسين بدء التشغيل السريع وتقليل زمن الإقلاع.
- إصلاح مزامنة إيقاف جلسات التركيز، وتأخر تحديث الثيمات.
- تحسين استئناف تنزيل نموذج الذكاء الاصطناعي المحلي.
- إصلاح فتح التفاصيل من التقويم، وتنظيم دورة حياة البحث في المساعد.
- تحسين الأمان والنسخ الاحتياطي والاستعادة.
- دعم أندرويد 7.0 (API 24) فأحدث، وتحسين الأداء على الأجهزة القديمة.

### English
- New prayer card design, fully aligned with the desktop edition.
- Faster cold start and reduced startup time.
- Fixed focus-session pause sync and theme update lag.
- Improved resumable download of the on-device AI model.
- Fixed calendar detail navigation and assistant search lifecycle.
- Hardened security, backups, and restore.
- Supports Android 7.0 (API 24)+ with better performance on older devices.
