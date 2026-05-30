# 📦 Drasken Dashboard - APK Build & Release Guide

## Table of Contents
1. [Quick Build](#quick-build)
2. [Debug vs Release](#debug-vs-release)
3. [Build Options](#build-options)
4. [Google Play Submission](#google-play-submission)
5. [Testing APK](#testing-apk)
6. [Troubleshooting](#troubleshooting)

---

## Quick Build

### Windows (Using Script)
Double-click `build.bat` and select option:
- **1** → Debug APK
- **2** → Release APK
- **3** → App Bundle (for Play Store)
- **4** → Split APKs (by architecture)
- **5** → Build both Debug + Release

### Windows (Command Line)
```bash
# Debug
flutter build apk --debug

# Release (Production)
flutter build apk --release
```

### macOS/Linux
```bash
# Debug
flutter build apk --debug

# Release
flutter build apk --release
```

---

## Debug vs Release

| Feature | Debug | Release |
|---------|-------|---------|
| **File Size** | 50-80MB | 15-25MB |
| **Build Time** | ~2 min | ~5 min |
| **Optimization** | None | Full |
| **Debug Symbols** | Yes | No |
| **Performance** | Slower | Fast |
| **Use Case** | Testing | Distribution |
| **Google Play** | ❌ No | ✅ Yes |

---

## Build Options

### 1. Debug APK
```bash
flutter build apk --debug
```
**Output:** `build/app/outputs/flutter-apk/app-debug.apk`

**Use for:**
- Local testing
- Emulator testing
- Development

**Advantages:**
- Faster build
- Debuggable
- Includes debugging symbols

---

### 2. Release APK (Single)
```bash
flutter build apk --release
```
**Output:** `build/app/outputs/flutter-apk/app-release.apk`

**Use for:**
- Direct distribution (direct download)
- Manual installation
- Non-Play Store releases

**Advantages:**
- Optimized
- Smaller size
- Fast execution

---

### 3. Multiple APKs (Split by ABI)
```bash
flutter build apk --release --split-per-abi
```
**Outputs:**
- `app-armeabi-v7a-release.apk` (32-bit)
- `app-arm64-v8a-release.apk` (64-bit)
- `app-x86_64-release.apk` (emulator)

**File Sizes:**
- armeabi-v7a: ~12MB
- arm64-v8a: ~15MB
- x86_64: ~16MB

**Use for:**
- Device-specific optimization
- Faster downloads
- Better user experience

**Advantages:**
- Smaller per-device download
- Better performance
- Reduced storage usage

---

### 4. App Bundle (Google Play)
```bash
flutter build appbundle --release
```
**Output:** `build/app/outputs/bundle/release/app-release.aab`

**Use for:**
- Google Play Store submission
- Automatic APK generation per device
- Official distribution

**Advantages:**
- Smallest download size
- Google optimizes per device
- Standard for Play Store
- Supports dynamic features

---

## Complete Build Process

### Clean Before Building
```bash
flutter clean
flutter pub get
```

### Full Release Build Workflow
```bash
# 1. Clean
flutter clean

# 2. Get dependencies
flutter pub get

# 3. Analyze for issues
flutter analyze

# 4. Build optimized APK
flutter build apk --release

# 5. Verify build
ls -la build/app/outputs/flutter-apk/
```

---

## Google Play Submission

### Step 1: Generate Keystore
```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10950 -alias upload
```

### Step 2: Configure Signing
Create/update `android/key.properties`:
```properties
storePassword=your_password
keyPassword=your_key_password
keyAlias=upload
storeFile=../key.jks
```

### Step 3: Build Signed App Bundle
```bash
flutter build appbundle --release
```

### Step 4: Upload to Play Store
- Go to [Google Play Console](https://play.google.com/console)
- Select your app
- Release → Production
- Upload `app-release.aab`

---

## Testing APK

### Install Debug APK
```bash
flutter install build/app/outputs/flutter-apk/app-debug.apk
```

### Install Release APK
```bash
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

### Run from File Manager
- Connect device
- Transfer APK to device
- Tap to install

### Launch App
```bash
adb shell am start -n com.rajput.drasken/.MainActivity
```

### View App Logs
```bash
flutter logs
```

### Uninstall
```bash
adb uninstall com.rajput.drasken
```

---

## Build Analysis

### Check App Size
```bash
flutter build apk --release --analyze-size
```

### Check Bundle Size
```bash
flutter build appbundle --release --analyze-size
```

### Expected Sizes
- Debug APK: 50-80MB
- Release APK: 15-25MB
- App Bundle: 12-18MB

---

## Build Configuration

### app/build.gradle Settings

Current configuration:
```gradle
android {
    compileSdkVersion 34
    minSdkVersion 21
    targetSdkVersion 34
    versionCode 1
    versionName "1.0.0"
}
```

### Update Version
In `pubspec.yaml`:
```yaml
version: 1.0.0+1
```
- `1.0.0` = Version name
- `+1` = Build number

---

## Performance Optimization

### Reduce APK Size
```bash
# Enable ProGuard obfuscation
flutter build apk --release --obfuscate

# With split APKs
flutter build apk --release --split-per-abi --obfuscate
```

### Improve Build Speed
```bash
# Use Gradle daemon
flutter build apk --release --android-gradle-daemon
```

---

## Troubleshooting

### Build Fails
```bash
# Clear everything
flutter clean
flutter pub get
flutter doctor

# Try building again
flutter build apk --release
```

### Out of Memory
```bash
# Increase RAM allocation
export GRADLE_OPTS="-Xmx2048m"
flutter build apk --release
```

### Java Error
```bash
# Check Java version
java -version

# Should be Java 11 or higher
```

### Gradle Error
```bash
# Update gradle
cd android
gradle wrapper
cd ..
flutter build apk --release
```

### Native Error
```bash
# Rebuild native code
flutter build apk --release --verbose
```

---

## Installation Methods

### Method 1: ADB (Android Debug Bridge)
```bash
adb devices
adb install app-release.apk
```

### Method 2: File Manager
1. Copy APK to device
2. Open file manager
3. Locate APK
4. Tap to install

### Method 3: Direct Download
1. Upload APK to server
2. Share link
3. User downloads and installs

### Method 4: Google Play
1. Submit to Play Store
2. Users install from Play Store

---

## Signing Configuration

### Generate Keystore (First Time)
```bash
keytool -genkey -v \
  -keystore ~/key.jks \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10950 \
  -alias upload
```

### Store Keystore Safe
- Save `key.jks` in secure location
- Back up password
- Never commit to git

### Sign APK Manually
```bash
jarsigner -verbose -sigalg SHA1withRSA \
  -digestalg SHA1 \
  -keystore ~/key.jks \
  app-release-unsigned.apk upload
```

---

## Distribution

### Direct APK Link
- Upload `app-release.apk` to server
- Share download link
- Users install manually

### Google Play Store
- Best distribution method
- Automatic updates
- User ratings and reviews
- Analytics built-in

### Beta Testing
```bash
flutter build appbundle --release
# Upload to Play Store internal testing
```

---

## Security Best Practices

✅ **Do:**
- Sign all release APKs
- Use strong keystore password
- Back up keystore file
- Use App Bundle for Play Store
- Enable ProGuard obfuscation
- Version your builds

❌ **Don't:**
- Commit keystore to git
- Share private key
- Use debug key for production
- Upload debug APK
- Reuse signing keys across apps

---

## File Locations

```
build/
├── app/
│   └── outputs/
│       ├── flutter-apk/
│       │   ├── app-debug.apk
│       │   ├── app-release.apk
│       │   ├── app-armeabi-v7a-release.apk
│       │   ├── app-arm64-v8a-release.apk
│       │   └── app-x86_64-release.apk
│       └── bundle/
│           └── release/
│               └── app-release.aab
```

---

## Command Reference

| Command | Purpose |
|---------|---------|
| `flutter build apk --debug` | Debug APK |
| `flutter build apk --release` | Release APK |
| `flutter build apk --release --split-per-abi` | Split APKs |
| `flutter build appbundle --release` | App Bundle |
| `flutter build apk --release --analyze-size` | Analyze size |
| `flutter install <apk>` | Install APK |
| `adb install -r <apk>` | Reinstall APK |
| `flutter logs` | View logs |

---

## Quick Build Scripts

### Windows - build.bat
```batch
flutter clean
flutter pub get
flutter build apk --release
```

### macOS/Linux - build.sh
```bash
#!/bin/bash
flutter clean
flutter pub get
flutter build apk --release
```

---

## Estimated Build Times

- **First build:** 5-10 minutes
- **Subsequent builds:** 2-3 minutes
- **Release build:** 3-5 minutes
- **Rebuild after changes:** 1-2 minutes

---

## Next Steps

1. Build debug APK
2. Test on device
3. Build release APK
4. Test release version
5. Generate app bundle
6. Submit to Play Store

---

**For more info, see:**
- [COMMANDS.md](COMMANDS.md)
- [README.md](README.md)
- [QUICK_START.md](QUICK_START.md)
