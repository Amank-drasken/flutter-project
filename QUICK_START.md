# ⚡ Drasken Dashboard - Quick Start Guide

## 🚀 Get Started in 3 Steps

### Step 1: Get Dependencies
```bash
flutter pub get
```

### Step 2: Run the App
```bash
flutter run
```

### Step 3: Test with Demo Credentials
- **Email:** `admin@drasken.com`
- **Password:** `123456`

That's it! 🎉

---

## 💻 Windows Users

### Quick Start with Scripts

#### Run App
Double-click `run.bat` to automatically:
- Get dependencies
- Clean project
- Run the app

#### Build APK
Double-click `build.bat` to:
- Get dependencies
- Clean project
- Build APK (choose from menu)

---

## 📱 Test the App

### Login Flow
1. App shows splash screen (auto-navigate in 2 seconds)
2. See login screen
3. Enter email: `admin@drasken.com`
4. Enter password: `123456`
5. Click "Login"
6. Navigate to Dashboard

### Try Different Sections
- **Home Tab:** Dashboard with statistics and recent projects
- **Services Tab:** Professional service cards
- **Projects Tab:** Live API data from JSONPlaceholder
- **Profile Tab:** User information and logout

### Test Pull-to-Refresh
1. Go to Projects tab
2. Swipe down to refresh API data
3. Try when offline to see error handling

---

## 🔧 Troubleshooting

### App won't run?
```bash
flutter clean
flutter pub get
flutter run
```

### No connected devices?
```bash
flutter devices
```

### Android emulator?
```bash
flutter emulators --launch Pixel_4_API_30
flutter run
```

### iOS simulator?
```bash
open -a Simulator
flutter run
```

---

## 📦 Build APK for Testing

### Debug APK (Quick)
```bash
flutter build apk --debug
```
Output: `build/app/outputs/flutter-apk/app-debug.apk`

### Release APK (Production)
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

---

## 📊 Project Stats

- **Screens:** 7 (Splash, Login, Home, Dashboard, Services, Projects, Profile)
- **Widgets:** 5 (StatCard, ServiceCard, ProjectCard, ProjectTile, Home Navigation)
- **Models:** 1 (ProjectModel)
- **Providers:** 1 (ProjectProvider)
- **Services:** 1 (ApiService)
- **Lines of Code:** ~2000+
- **Build Time:** ~2-3 minutes (first build)

---

## ✨ Features Included

✅ Splash Screen with Animation
✅ Login with Email/Password Validation
✅ Bottom Navigation (4 tabs)
✅ Dashboard with Statistics
✅ Services Listing
✅ API Integration (JSONPlaceholder)
✅ Pull-to-Refresh
✅ Error Handling
✅ Loading States
✅ Responsive Design
✅ Material 3 Theme
✅ Professional Dark UI
✅ Provider State Management

---

## 📝 Important Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/utils/app_theme.dart` | Material 3 theme |
| `lib/utils/app_colors.dart` | Color palette |
| `lib/providers/project_provider.dart` | State management |
| `lib/services/api_service.dart` | API calls |
| `lib/models/project_model.dart` | Data model |
| `pubspec.yaml` | Dependencies |

---

## 🎓 Learn More

### Inside the Code
- Provider pattern for state management
- API integration with error handling
- Form validation best practices
- Responsive UI design
- Reusable widget components

### Study Areas
1. **State Management:** See `ProjectProvider`
2. **API Integration:** See `ApiService`
3. **UI Components:** See `widgets/` folder
4. **Theme:** See `utils/app_theme.dart`

---

## 💡 Pro Tips

### Hot Reload During Development
```bash
# Terminal
flutter run

# Then press 'r' for hot reload
```

### Check for Issues
```bash
flutter analyze
```

### Format Code
```bash
dart format lib/
```

### Check Dependencies
```bash
flutter pub outdated
```

---

## 🎯 Next Steps

1. ✅ Run the app
2. ✅ Test all features
3. ✅ Try building APK
4. ✅ Modify the code
5. ✅ Add your own features

---

## 📞 Commands Reference

| Command | Purpose |
|---------|---------|
| `flutter pub get` | Get dependencies |
| `flutter run` | Run debug app |
| `flutter run --release` | Run release app |
| `flutter build apk --release` | Build production APK |
| `flutter clean` | Clean build files |
| `flutter analyze` | Check code issues |
| `dart format lib/` | Format code |
| `flutter doctor` | Check setup |

---

## 🎉 Ready to Go!

Your **Drasken Dashboard** is ready to run. Enjoy coding! 🚀

**For detailed commands, see:** [COMMANDS.md](COMMANDS.md)
**For project info, see:** [README.md](README.md)
