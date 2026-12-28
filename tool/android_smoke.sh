#!/usr/bin/env bash
set -euo pipefail
pkg=com.neurobadger.badgerbooks.internal
adb install build/app/outputs/flutter-apk/app-release.apk
adb shell am start -W -n "$pkg/com.neurobadger.badgerbooks.MainActivity"
for attempt in {1..20}; do
  adb shell uiautomator dump /sdcard/badger.xml >/dev/null || true
  if adb exec-out cat /sdcard/badger.xml | grep -q 'Библиотека'; then
    echo "Library screen found on API $(adb shell getprop ro.build.version.sdk)"
    exit 0
  fi
  sleep 1
done
adb logcat -d -s AndroidRuntime:E flutter:E
exit 1
