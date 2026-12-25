#!/usr/bin/env bash
# ============================================================================
#  التقاط لقطات شاشة جاهزة لمتجر Google Play من جهاز/محاكي متصل بـ ADB
#  المتطلبات: جهاز متصل + التطبيق مثبت + إذن ADB
#  الاستخدام: bash "google play/scripts/capture-screenshots.sh"
#  الناتج: google play/store-listing/screenshots/phone-XX.png (1080×1920)
# ============================================================================
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT_DIR="$APP_DIR/google play/store-listing/screenshots"
PKG="com.mostafayasser.alribat.app"

mkdir -p "$OUT_DIR"

if ! adb get-state >/dev/null 2>&1; then
  echo "❌ لا يوجد جهاز متصل بـ ADB. وصّل الهاتف وفعّل USB Debugging ثم أعد المحاولة."
  exit 1
fi

echo "📱 الجهاز: $(adb shell getprop ro.product.model | tr -d '\r')"

# يفتح التطبيق ويأخذ لقطة عند كل شاشة يدوية
echo "افتح الشاشة المطلوبة على الهاتف ثم اضغط Enter لالتقاط لقطة (q للخروج)."
echo "اللقطات المطلوبة للستور: الرئيسية، الصلاة، العادات، التركيز، الإحصاءات، التأملات."

i=1
while true; do
  read -r -p "لقطة رقم $i — اضغط Enter (أو q للخروج): " ans
  [ "$ans" = "q" ] && break

  adb shell am start -n "$PKG/.MainActivity" >/dev/null 2>&1 || true
  sleep 0.4
  adb exec-out screencap -p > "$OUT_DIR/phone-$(printf '%02d' "$i").png"

  # ضبط المقاس إلى 1080×1920 مع الحفاظ على النسبة (بدون تشويه)
  if command -v magick >/dev/null 2>&1; then
    magick "$OUT_DIR/phone-$(printf '%02d' "$i").png" \
      -resize 1080x1920 -background '#0F3D2E' -gravity center -extent 1080x1920 \
      "$OUT_DIR/phone-$(printf '%02d' "$i").png"
  fi

  echo "   ✔ $(basename "$OUT_DIR/phone-$(printf '%02d' "$i").png")"
  i=$((i + 1))
done

echo "تم. اللقطات في: $OUT_DIR"
