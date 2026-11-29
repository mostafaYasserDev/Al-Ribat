# Al-Ribat Desktop: AI Agent Guidelines & Architecture Rules (دستور الذكاء الاصطناعي)

هذا الملف هو المرجع الوحيد والمُلزم لوكلاء الذكاء الاصطناعي والمطورين عند تعديل مستودع **Al-Ribat Desktop** (`Rust / Tauri v2 + React / TypeScript / Tailwind`).

---

## 1. المبادئ الأساسية (Core Principles)

1. **العزل السياقي (Context Isolation)**:
   - اعمل حصرياً داخل حدود الميزة المطلوبة. لا تقرأ أو تعدل ميزات غير مرتبطة إلا إذا تطلب عقد مشترك في `shared/` أو `sync_protocol_v1.md` ذلك.
   - حافظ على نطاق التعديلات محدوداً لتقليل استهلاك التوكنز ومنع الاعتماديات الوهمية.

2. **التماسك الحقيقي وجودة الكود (High Cohesion & Clean Code)**:
   - لا تفتّت ملفاً أو كلاساً واحداً إلى ملفات وهمية لمجرد تقليل عدد الأسطر.
   - في **Rust**: دوال قصيرة، معالجة أخطاء صريحة بـ `thiserror` / `Result` (يُمنع `.unwrap()` في كود الإنتاج)، وفصل واضح بين أوامر Tauri (`commands/`) والمنطق الأساسي (`core/`).
   - في **TypeScript/React**: مكونات نظيفة محددة المسؤولية، أنواع صارمة (`strict: true`، يُمنع `any`)، ومنطق الحالة معزول في hooks/stores واضحة.

3. **قاعدة الاعتمادية (Dependency Rule)**:
   - الواجهة (`src/features/*`) تتحدث مع نواة Rust فقط عبر طبقة `src/bridge/` (استدعاءات Tauri `invoke` / Events).
   - نواة Rust (`src-tauri/src/core/*`) مستقلة عن تفاصيل الواجهة، وتنفذ التشفير (`E2EE`)، قاعدة البيانات (`SQLite`)، والمزامنة حسب `sync_protocol_v1.md`.
   - لا تُعرض رسائل الخطأ التقنية الخام للمستخدم؛ تُحوَّل إلى رسائل عربية واضحة.

---

## 2. هيكلية المشروع (Feature-First Architecture)

```text
Al-Ribat-Desktop/
├── AGENTS.md                   # هذا الملف
├── sync_protocol_v1.md         # العقد الموحد للتشفير والمزامنة مع الهاتف والإضافة
├── design_tokens.json          # ألوان وخطوط وهوية «الرباط»
├── src/                        # واجهة المستخدم (React + TypeScript + Tailwind RTL)
│   ├── app/                    # الغلاف الرئيسي، Command Palette، الثيم
│   ├── bridge/                 # واجهة التواصل الصارمة مع Rust (Tauri invoke/events)
│   ├── shared/                 # مكونات UI مشتركة (بطاقات، قوائم منبثقة، أزرار)
│   └── features/               # ميزات مستقلة: prayer, focus, projects, team, ai_coordinator, sync, settings
└── src-tauri/src/              # نواة Rust
    ├── commands/               # نقاط اتصال Tauri مع الواجهة
    ├── crypto/                 # E2EE (AES-256-GCM + zstd + PBKDF2/Argon2id)
    ├── db/                     # SQLite + Migrations
    ├── sync/                   # Google Drive Delta / WebDAV / LAN P2P / Team Room
    ├── prayer/                 # حساب أوقات الصلاة والمراحل وإشعارات النظام
    ├── desktop/                # System Tray, Global Hotkeys, PiP Window, Workspace Launcher
    └── ai/                     # Ollama / llama.cpp المحلي + API اختياري
```

---

## 3. بوابة التحقق الإلزامية (Verification Gate — تُنفذ بعد أي تعديل)

يجب تشغيل هذه الأوامر بعد أي تعديل في الكود والتأكد من نجاحها بصفر أخطاء أو تحذيرات:
```bash
# فحص Rust
cd src-tauri && cargo fmt --check && cargo clippy -- -D warnings && cargo test

# فحص الواجهة (TypeScript / React)
cd .. && npm run typecheck && npm run lint && npm test
```

---

## 4. لغة التصميم وتجربة المستخدم (Telegram + Apple + هوية الرباط)

التزم بالمعايير البصرية التالية في كل الواجهات (RTL عربي + خط `Tajawal` + ألوان `design_tokens.json`):

1. **البطاقات المجمّعة والأسطح الناعمة**:
   - استخدم البطاقات ذات الزوايا الدائرية (`16px`) والفواصل الشعرية الدقيقة والحدود الخفيفة، مع ألوان الوضع الداكن (`#0D1321` / `#111B2E` / `#76C893`) والفاتح (`#F2F4F3` / `#FFFFFF` / `#1F6F4A`).
   - الإجراءات التدميرية (الحذف/الإلغاء) بلون أحمر هادئ مع خلفية شفافة خفيفة (`alpha: 0.10–0.14`)، وليس كتلاً حمراء صارخة.

2. **القوائم المنبثقة المرتكزة والحركة الناعمة**:
   - **يُمنع** استخدام نوافذ حوار فجائية تقليدية للاختيارات السياقية؛ استخدم قوائم عائمة مرتكزة عند زر الضغط مع تأثير `backdrop-blur` وتكبير/تلاشي ناعم (Apple/Telegram feel).
   - استجب لاختصارات الكيبورد الاحترافية (`Ctrl+K` للوحة الأوامر، `Ctrl+Shift+Space` للالتقاط السريع).

---

## 5. التسليم بعد كل مهمة (Post-Task Delivery)

بعد اجتياز بوابة التحقق على أي مهمة تعديل كود:
1. **الرفع على GitHub**: قم بعمل `git add` و `commit` برسالة واضحة ثم `git push origin main`.
2. **تشغيل / تحديث نسخة المعاينة على Linux**: أعد تشغيل نسخة المعاينة (`pkill -f al-ribat-desktop || true` ثم تشغيل `npm run tauri dev` في الخلفية) حتى يتمكن المستخدم من المعاينة فوراً.
