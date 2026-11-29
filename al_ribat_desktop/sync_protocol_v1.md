# بروتوكول التشفير والمزامنة الموحد للرباط (Al-Ribat Sync Protocol v1)

هذا الملف هو **العقد المشترك (Single Source of Truth)** بين جميع منتجات منظومة «الرباط»:
- تطبيق الهاتف (`Al-Ribat` — Flutter / Dart)
- تطبيق سطح المكتب (`Al-Ribat-Desktop` — Rust / Tauri v2 + TypeScript)
- سيرفر الفرق (`Al-Ribat-Sync-Server` — Rust Axum)
- إضافة المتصفح (`Al-Ribat-Extension` — TypeScript MV3)

---

## 1. التشفير طرف-لطرف (Zero-Knowledge E2EE)

- **اشتقاق المفتاح (Key Derivation)**:
  - الخوارزمية: `PBKDF2-HMAC-SHA256` (بحد أدنى `100,000` تكرار) أو `Argon2id` للمفتاح الرئيسي، مع `salt` عشوائي بطول `16 bytes`.
  - ينتج مفتاح تشفير متماثل بطول `32 bytes` (`256-bit`).
- **التشفير والضغط**:
  1. يُسلسل الكائن (JSON UTF-8).
  2. يُضغط باستخدام `zstd` (المستوى `3`) لتقليل حجم التخزين على Google Drive / WebDAV.
  3. يُشفّر باستخدام **`AES-256-GCM`** مع `nonce` عشوائي فريد بطول `12 bytes` لكل عملية كتابة، و `AAD` يحتوي على `entityId | updatedAtUtcMs`.
- **صيغة الحزمة المشفرة (`EncryptedEnvelope`)**:
```json
{
  "v": 1,
  "alg": "aes-256-gcm+zstd",
  "nonceB64": "...",
  "ciphertextB64": "..."
}
```

---

## 2. نموذج التغييرات التفاضلية (`EntityDelta`)

لا يتم استبدال قاعدة البيانات كاملة أبداً؛ كل تعديل يولّد سجل تغيير:

```json
{
  "id": "uuid-v4",
  "kind": "activity | project | work_session | reflection | active_focus | setting | team_task",
  "updatedAtUtcMs": 1796000000000,
  "deviceId": "device-uuid",
  "isDeleted": false,
  "payload": { }
}
```

### خوارزمية الدمج (Conflict Resolution)
- **Last-Write-Wins (LWW)** على مستوى السجل (`id`):
  - يُقبل السجل الوارد إذا كان `incoming.updatedAtUtcMs > local.updatedAtUtcMs`.
  - عند التساوي النادر، يُرجّح `incoming.deviceId.compareTo(local.deviceId) > 0` لضمان الحتمية عبر كل الأجهزة.
- **الحذف الآمن (Tombstones)**:
  - عند حذف أي عنصر، يُضبط `isDeleted: true` ويُحدَّث `updatedAtUtcMs` دون مسح السجل فوراً، حتى يصل الحذف لباقي الأجهزة.

---

## 3. حالة التركيز اللحظية (`active_focus`)

```json
{
  "sessionId": "uuid-v4",
  "title": "مراجعة خطة المشروع",
  "projectId": "optional-project-uuid",
  "plannedMinutes": 25,
  "startedAtUtcMs": 1796000000000,
  "endAtUtcMs": 1796001500000,
  "isPaused": false,
  "pausedRemainSec": null,
  "sourceDevice": "desktop-linux"
}
```

---

## 4. قنوات النقل (Pluggable Transports)

1. **الشخصي السحابي (1M+ مستخدم بتكلفة $0)**:
   - تخزين ملفات `delta_<deviceId>_<seq>.enc` داخل `Google Drive appDataFolder` (مع دعم الدمج الدوري Compaction) أو **WebDAV** عند امتلاء المساحة.
2. **المحلي المباشر (LAN P2P)**:
   - اكتشاف تلقائي عبر `mDNS` (`_alribat-sync._tcp.local`) + اتصال `WebSocket` مشفر بمفتاح الجلسة.
3. **الفرق المشتركة (`sync_server`)**:
   - غرف فرق مشفرة بمفتاح الفريق (`Team Key`) عبر `WebSocket`؛ يعمل مدمجاً بضغطة زر داخل تطبيق الكمبيوتر أو عبر `Docker`.
