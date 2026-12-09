#!/usr/bin/env bash
# Run after `npx cap add ios`: camera text and minimum iOS version required by ML Kit (15.5).
set -euo pipefail
P=ios/App/App/Info.plist
MSG="L’application utilise la caméra pour scanner les codes barres des équipements."
/usr/libexec/PlistBuddy -c "Add :NSCameraUsageDescription string \"$MSG\"" "$P" 2>/dev/null || /usr/libexec/PlistBuddy -c "Set :NSCameraUsageDescription \"$MSG\"" "$P"
sed -i '' -E "s/platform :ios, '[0-9.]+'/platform :ios, '15.5'/" ios/App/Podfile
sed -i '' -E "s/IPHONEOS_DEPLOYMENT_TARGET = [0-9.]+;/IPHONEOS_DEPLOYMENT_TARGET = 15.5;/g" ios/App/App.xcodeproj/project.pbxproj
grep -n "platform :ios" ios/App/Podfile
/usr/libexec/PlistBuddy -c "Print :NSCameraUsageDescription" "$P"
