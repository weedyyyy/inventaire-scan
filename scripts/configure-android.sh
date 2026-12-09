#!/usr/bin/env bash
# Run after `npx cap add android`: camera permission and version number.
set -euo pipefail
M=android/app/src/main/AndroidManifest.xml
if ! grep -q 'android.permission.CAMERA' "$M"; then
  sed -i 's#<application#<uses-permission android:name="android.permission.CAMERA" />\n    <uses-feature android:name="android.hardware.camera" android:required="false" />\n\n    <application#' "$M"
fi
N="${BUILD_NUMBER:-1}"
sed -i -E "s/versionCode [0-9]+/versionCode $N/; s/versionName \"[^\"]*\"/versionName \"2.2.$N\"/" android/app/build.gradle
grep -n -E 'CAMERA|versionCode|versionName' "$M" android/app/build.gradle
