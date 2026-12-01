#!/usr/bin/env bash
# ============================================================================
#  التحقق من نسخ النشر: التوقيع، المعماريات، الإصدار، والحجم
#  الاستخدام: bash "google play/scripts/verify_releases.sh"
# ============================================================================
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT_DIR="$APP_DIR/google play/releases"
SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
BUILD_TOOLS="$(ls -d "$SDK"/build-tools/* 2>/dev/null | sort -V | tail -1)"
APKSIGNER="$BUILD_TOOLS/apksigner"
AAPT="$BUILD_TOOLS/aapt2"

cd "$OUT_DIR"

for apk in *.apk; do
  echo "=============================================================="
  echo "📦 $apk  ($(du -h "$apk" | cut -f1))"

  echo "-- التوقيع:"
  if [ -x "$APKSIGNER" ]; then
    "$APKSIGNER" verify --print-certs "$apk" 2>/dev/null \
      | grep -E "Signer #1 (certificate DN|SHA-1|SHA-256)" || echo "   ⚠ غير موقّع"
  fi

  echo "-- المعماريات:"
  unzip -l "$apk" 2>/dev/null | grep -oE 'lib/[^/]+/' | sort -u | sed 's/^/   /'

  echo "-- اسم الحزمة / الإصدار:"
  if [ -x "$AAPT" ]; then
    "$AAPT" dump badging "$apk" 2>/dev/null \
      | grep -E "^package:|^sdkVersion|^targetSdkVersion" | sed 's/^/   /'
  fi
  echo
done

echo "=============================================================="
for aab in *.aab; do
  [ -e "$aab" ] || continue
  echo "📦 $aab  ($(du -h "$aab" | cut -f1))"
  unzip -l "$aab" | grep -oE 'base/lib/[^/]+/' | sort -u | sed 's/^/   /'
done

echo
echo "SHA-256:"
sha256sum *.apk *.aab
