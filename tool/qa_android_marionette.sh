#!/usr/bin/env bash
set -euo pipefail

# Launches Al-Ribat with Marionette UI automation binding enabled for real
# end-to-end QA via the Marionette MCP server.
#
# Usage:
#   bash tool/qa_android_marionette.sh              # auto-picks Android device, else linux
#   bash tool/qa_android_marionette.sh <device_id>  # explicit flutter device id

DEVICE="${1:-}"
if [[ -z "$DEVICE" ]]; then
  ANDROID_ID="$(flutter devices --machine 2>/dev/null | python3 -c '
import json, sys
try:
    devs = json.load(sys.stdin)
    for d in devs:
        if "android" in (d.get("targetPlatform") or "").lower():
            print(d["id"])
            break
except Exception:
    pass
')"
  if [[ -n "$ANDROID_ID" ]]; then
    DEVICE="$ANDROID_ID"
  else
    DEVICE="linux"
    echo "[qa] No Android device/emulator detected; falling back to linux."
    echo "[qa] Note: Android-only code paths (NotificationService channels, HomeWidget, ForegroundService)"
    echo "[qa]       require a real Android phone (USB/adb) or lightweight Android emulator."
  fi
fi

echo "[qa] Starting Al-Ribat (Marionette binding) on device: $DEVICE"
echo "[qa] Copy the printed ws://127.0.0.1:.../ws URI and pass it to Marionette MCP connect()."
exec flutter run -d "$DEVICE" -t lib/main_marionette.dart --no-pub
