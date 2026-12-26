#!/usr/bin/env bash
# ============================================================================
#  One-command generator for ALL localized Google Play Store & Website assets
#  Generates:
#    - 36 raw real-app screenshots (6 locales x 6 screens, populated sample data)
#    - 36 framed 1080x1920 Google Play screenshots (screenshots-<lang>/)
#    - 6 localized 1024x500 Feature Graphics (graphics-<lang>/)
#    - 36 optimized 390x844 website screenshots (site/assets/screenshots/<lang>/)
#    - Backwards-compatible legacy AR copies (screenshots/, graphics/, site/assets/)
#
#  Usage:
#    bash tool/generate_store_assets.sh
# ============================================================================
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "1/2 Capturing 36 real populated app screenshots across 6 locales..."
flutter test tool/store_screenshots_test.dart --no-pub

echo "2/2 Composing Google Play graphics & syncing website assets..."
python3 tool/compose_store_graphics.py

echo "✔ All store & website assets updated successfully!"
