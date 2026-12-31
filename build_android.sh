#!/usr/bin/env bash
# Needs: JDK 17, Android SDK (ANDROID_HOME), Gradle 8.7+. Output: android/app/build/outputs/apk/debug/app-debug.apk
set -e
gradle -p android assembleDebug
echo "APK: android/app/build/outputs/apk/debug/app-debug.apk"
