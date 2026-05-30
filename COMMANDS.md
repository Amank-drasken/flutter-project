# 🚀 Drasken Dashboard - Complete Commands Guide

## Table of Contents
1. [Setup & Dependencies](#setup--dependencies)
2. [Run Commands](#run-commands)
3. [Build Commands](#build-commands)
4. [Testing Commands](#testing-commands)
5. [Development Commands](#development-commands)
6. [Troubleshooting](#troubleshooting)

---

## Setup & Dependencies

### Get Dependencies
```bash
flutter pub get
```
Downloads and installs all required packages from `pubspec.yaml`

### Update Dependencies
```bash
flutter pub upgrade
```
Upgrades all dependencies to their latest versions

### Get Specific Package
```bash
flutter pub add package_name
```
Adds a new package to the project

### Remove Package
```bash
flutter pub remove package_name
```
Removes a package from the project

---

## Run Commands

### Run on Connected Device
```bash
flutter run
```
Builds and runs the app on connected device (debug mode)

### Run on Specific Device
```bash
flutter devices                          # List all devices
flutter run -d <device-id>               # Run on specific device
```

### Run with Release Mode
```bash
flutter run --release
```
Builds and runs app in release mode (optimized)

### Run on Android Emulator
```bash
flutter emulators --launch Pixel_4_API_30
flutter run
```

### Run on iOS Simulator
```bash
open -a Simulator
flutter run
```

### Run with Specific Main File
```bash
flutter run -t lib/main.dart
```

### Hot Reload (During Development)
- Press `r` in terminal to hot reload
- Press `R` for hot restart
- Press `q` to quit

### Clean and Run
```bash
flutter clean
flutter pub get
flutter run
```

---

## Build Commands

### Build APK (Debug)
```bash
flutter build apk --debug
```
**Output:** `build/app/outputs/flutter-apk/app-debug.apk`
- Larger file size
- Contains debug symbols
- Can be debugged

### Build APK (Release)
```bash
flutter build apk --release
```
**Output:** `build/app/outputs/flutter-apk/app-release.apk`
- Optimized and minified
- Smaller file size (~15-20MB)
- For production/Google Play

### Build Multiple APKs (Split by ABI)
```bash
flutter build apk --release --split-per-abi
```
**Outputs:**
- `app-armeabi-v7a-release.apk` (32-bit ARM)
- `app-arm64-v8a-release.apk` (64-bit ARM)
- `app-x86_64-release.apk` (64-bit x86)

**Benefits:**
- Smaller download size per device
- Better performance on specific architecture

### Build App Bundle (for Google Play)
```bash
flutter build appbundle --release
```
**Output:** `build/app/outputs/bundle/release/app-release.aab`
- Required for Google Play Store
- Google Play generates optimized APKs per device

### Build iOS (macOS only)
```bash
flutter build ios --release
```

### Build Web
```bash
flutter build web --release
```

---

## Testing Commands

### Run All Tests
```bash
flutter test
```
Runs all test files in `test/` directory

### Run Specific Test File
```bash
flutter test test/widget_test.dart
```

### Run Tests with Coverage
```bash
flutter test --coverage
```

---

## Development Commands

### Format Code
```bash
dart format lib/
dart format lib/ --set-exit-if-changed
```
Formats all Dart files according to style guide

### Analyze Code
```bash
flutter analyze
```
Checks for errors, warnings, and style issues

### Generate Build Runner
```bash
flutter pub run build_runner build
flutter pub run build_runner watch
```

### Check Dependencies
```bash
flutter pub deps
flutter pub outdated
```

### Get App Info
```bash
flutter pub global activate devtools
devtools
```

---

## APK Installation

### Install Debug APK
```bash
flutter install build/app/outputs/flutter-apk/app-debug.apk
```

### Install Release APK
```bash
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

### Uninstall App
```bash
adb uninstall com.rajput.drasken
```

---

## Debugging

### Enable Verbose Output
```bash
flutter run -v
```
Shows detailed logs and information

### Connect Physical Device
```bash
adb devices
adb install build/app/outputs/flutter-apk/app-debug.apk
```

### View Device Logs
```bash
flutter logs
```

---

## Performance Testing

### Profile Release Build
```bash
flutter run --profile
```

### Check Performance
```bash
flutter run --profile -v
```

---

## Environment Setup

### Check Flutter Installation
```bash
flutter doctor
```
Diagnoses Flutter installation and displays missing dependencies

### Upgrade Flutter
```bash
flutter upgrade
```

### Clear All Cache
```bash
flutter clean
flutter pub get
```

---

## Quick Workflow

### Complete Development Cycle
```bash
# 1. Setup
flutter clean
flutter pub get

# 2. Run in debug
flutter run

# 3. Make changes, hot reload (press r in terminal)

# 4. Test before release
flutter analyze
flutter test

# 5. Build release APK
flutter build apk --release
```

---

## Batch Scripts

### Windows Batch - Run App
```batch
@echo off
echo Getting dependencies...
flutter pub get
echo Running app...
flutter run
pause
```
Save as `run.bat`

### Windows Batch - Build APK
```batch
@echo off
echo Cleaning project...
flutter clean
echo Getting dependencies...
flutter pub get
echo Building APK...
flutter build apk --release
echo.
echo Build completed!
echo Output: build/app/outputs/flutter-apk/app-release.apk
pause
```
Save as `build.bat`

---

## Troubleshooting Commands

### Fix Common Issues
```bash
# Flutter version info
flutter --version

# Check connected devices
flutter devices

# Clean everything
flutter clean
flutter pub get

# Rebuild native code
flutter clean
flutter pub get
flutter run
```

### Update Android Gradle
```bash
cd android
gradle wrapper
cd ..
flutter run
```

### Fix iOS issues
```bash
cd ios
pod install
cd ..
flutter run
```

---

## Build Size Optimization

### Check APK Size
```bash
flutter build apk --release --analyze-size
```

### Check Bundle Size
```bash
flutter build appbundle --release --analyze-size
```

---

## Continuous Integration Commands

### Build and Test (CI)
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

---

## More Resources

- [Flutter Official Docs](https://docs.flutter.dev)
- [Flutter CLI Commands](https://docs.flutter.dev/reference/flutter-cli)
- [Android Studio Setup](https://docs.flutter.dev/development/tools/android-studio)
- [VS Code Setup](https://docs.flutter.dev/development/tools/vs-code)

---

**Last Updated:** May 29, 2026
**For:** Drasken Dashboard Internship Project
