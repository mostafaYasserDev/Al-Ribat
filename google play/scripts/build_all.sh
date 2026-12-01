#!/usr/bin/env bash
# ============================================================================
#  Al-Ribat — بناء كل نسخ النشر (Android) ونسخها إلى مجلد google play
#  الاستخدام:
#      bash "google play/scripts/build_all.sh"
#  المتطلبات: Flutter + Android SDK + ملف التوقيع android/key.properties
# ============================================================================
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT_DIR="$APP_DIR/google play/releases"
SYM_DIR="$APP_DIR/google play/symbols"
cd "$APP_DIR"

VERSION="$(awk '/^version:/ {print $2}' pubspec.yaml)"
VERSION_NAME="${VERSION%%+*}"
VERSION_CODE="${VERSION##*+}"
BASE="Al-Ribat-v${VERSION_NAME}"

mkdir -p "$OUT_DIR" "$SYM_DIR"

log() { printf '\n\033[1;32m==> %s\033[0m\n' "$*"; }

# ---------------------------------------------------------------------------
# 0) تجهيز الحزم
# ---------------------------------------------------------------------------
log "pub get"
flutter pub get --offline 2>/dev/null || flutter pub get

# ---------------------------------------------------------------------------
# 1) نسخة APK موحّدة (ARM64 + ARM32) — لأغلب الأجهزة، خفيفة بدون محاكي x86
# ---------------------------------------------------------------------------
log "Release APK — universal (arm64-v8a + armeabi-v7a)"
AL_RIBAT_TARGET_ABI="" flutter build apk --release \
  --target-platform android-arm64,android-arm \
  --split-debug-info="$SYM_DIR/universal" \
  --no-pub
cp build/app/outputs/flutter-apk/app-release.apk \
   "$OUT_DIR/${BASE}-release-universal.apk"

# ---------------------------------------------------------------------------
# 2) نسخة APK مستقلة لكل معمارية (أصغر حجم ممكن)
# ---------------------------------------------------------------------------
log "Release APK — ARM64 فقط"
AL_RIBAT_TARGET_ABI="arm64-v8a" flutter build apk --release \
  --target-platform android-arm64 \
  --split-debug-info="$SYM_DIR/arm64" \
  --no-pub
cp build/app/outputs/flutter-apk/app-release.apk \
   "$OUT_DIR/${BASE}-release-arm64-v8a.apk"

log "Release APK — ARM32 فقط (أقل حجم)"
AL_RIBAT_TARGET_ABI="armeabi-v7a" flutter build apk --release \
  --target-platform android-arm \
  --split-debug-info="$SYM_DIR/arm32" \
  --no-pub
cp build/app/outputs/flutter-apk/app-release.apk \
   "$OUT_DIR/${BASE}-release-armeabi-v7a.apk"
# نسخة الأجهزة الضعيفة جدًا = نفس بناء ARM32 (معمارية 32-بت وأقل حجم)
cp "$OUT_DIR/${BASE}-release-armeabi-v7a.apk" \
   "$OUT_DIR/${BASE}-low-end-arm32.apk"

# ---------------------------------------------------------------------------
# 3) حزمة Google Play (AAB)
# ---------------------------------------------------------------------------
log "Release AAB — Google Play"
AL_RIBAT_TARGET_ABI="" flutter build appbundle --release \
  --target-platform android-arm64,android-arm \
  --split-debug-info="$SYM_DIR/aab" \
  --no-pub
cp build/app/outputs/bundle/release/app-release.aab \
   "$OUT_DIR/${BASE}-google-play.aab"

# ---------------------------------------------------------------------------
# 4) نسخة الديباج (للاختبار فقط — غير موقّعة للنشر)
# ---------------------------------------------------------------------------
log "Debug APK"
flutter build apk --debug --no-pub
cp build/app/outputs/flutter-apk/app-debug.apk \
   "$OUT_DIR/${BASE}-debug.apk"

# ---------------------------------------------------------------------------
# 5) ملفات التشخيص المطلوبة لجوجل بلاي + ProGuard
# ---------------------------------------------------------------------------
log "Native debug symbols / ProGuard mapping"
if [ -f build/app/outputs/native-debug-symbols/release/native-debug-symbols.zip ]; then
  cp build/app/outputs/native-debug-symbols/release/native-debug-symbols.zip \
     "$OUT_DIR/${BASE}-native-debug-symbols.zip"
fi
if [ -f build/app/outputs/mapping/release/mapping.txt ]; then
  cp build/app/outputs/mapping/release/mapping.txt \
     "$OUT_DIR/${BASE}-proguard-mapping.txt"
fi

# ---------------------------------------------------------------------------
# 6) البصمات
# ---------------------------------------------------------------------------
log "SHA-256 checksums"
( cd "$OUT_DIR" && rm -f SHA256SUMS.txt && sha256sum *.apk *.aab > SHA256SUMS.txt )

log "تم بنجاح ✔"
ls -lh "$OUT_DIR"
echo
echo "الإصدار: $VERSION_NAME ($VERSION_CODE)"
