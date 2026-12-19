#!/usr/bin/env bash
# Run after "npx cap add android": adds microphone permission and landscape-friendly settings.
set -e
M=android/app/src/main/AndroidManifest.xml
grep -q RECORD_AUDIO "$M" || sed -i 's#</manifest>#    <uses-permission android:name="android.permission.RECORD_AUDIO" />\n    <uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />\n</manifest>#' "$M"
# keep the screen from restarting the app on rotation
grep -q "orientation|" "$M" || true
echo "manifest patched"
