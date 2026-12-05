#!/usr/bin/env bash
# Wisdom Share Cloud TV Aging Mode Solver: ADB recovery (Method B, Step 1 / 2b)
# Usage: ./recover.sh <TV_IP> [--clear]
#   --clear   also clear saved data of the factory apps (optional step)
# Requires: adb (Android platform-tools) and ADB enabled on the TV.

set -u
IP="${1:-}"
if [ -z "$IP" ]; then
  echo "usage: $0 <tv-ip> [--clear]"
  exit 1
fi
TARGET="$IP:5555"

echo "Connecting to $TARGET ..."
adb connect "$TARGET"

MODEL="$(adb -s "$TARGET" shell getprop ro.product.model 2>/dev/null | tr -d '\r')"
echo "Device model: ${MODEL:-<none>}"
if [ -z "$MODEL" ]; then
  echo "Could not talk to the TV. Check the IP, Wi-Fi and that ADB is enabled."
  exit 1
fi

run() { echo "+ $*"; adb -s "$TARGET" shell "$@"; }

run am stopservice -n com.cvte.tv.api.impl/com.cvte.tv.api.cvte_at.aging.AgingService
run am force-stop com.mediatek.bootvideo
run am force-stop com.cvte.factory.at
run am start -n com.cvte.tv.launcher.space/.MainActivity

echo
echo "Aging service status (empty line means not running):"
adb -s "$TARGET" shell "dumpsys activity services | grep -i aging"

if [ "${2:-}" = "--clear" ]; then
  echo
  echo "Clearing saved data of factory apps ..."
  run pm clear com.cvte.factory.service
  run pm clear com.cvte.factory.at
  run pm clear com.cvte.tv.api.impl
fi

echo
echo "Done. Next: press the remote's mouse button, open Settings, and use Reset / Factory reset."
echo "Do not unplug the TV during the reset (first boot can take 5-10 minutes)."
