# ملاحظات الإصدار — Release notes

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
