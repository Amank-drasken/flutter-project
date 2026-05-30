# Drasken Dashboard

A professional Flutter application inspired by modern SaaS, Cloud Infrastructure, DevOps and Monitoring Dashboards.

## 📋 Project Overview

**Drasken Dashboard** is an internship assignment project demonstrating professional Flutter development with:
- Clean architecture and folder structure
- Material 3 dark theme
- Provider-based state management
- API integration with real data
- Responsive UI design
- Professional SaaS dashboard look

## ✨ Features

### 1. **Splash Screen**
- Animated gradient logo
- Auto-navigation to login after 2 seconds
- Professional dark theme

### 2. **Login Screen**
- Email and password validation
- Hardcoded demo credentials:
  - Email: `admin@drasken.com`
  - Password: `123456`
- Error/success feedback with snackbars
- Loading state with spinner

### 3. **Dashboard Screen**
- 4 key metrics cards (Page Speed, Uptime, Leads/mo, Active Projects)
- Recent projects section with progress bars
- Responsive grid layout
- Gradient animated cards

### 4. **Services Screen**
- 6 professional service cards
- Cloud Solutions, DevOps, Monitoring, AI Automation, SaaS Platforms, Analytics
- Icon-based design
- Responsive layout

### 5. **Projects Screen**
- API integration with JSONPlaceholder
- Fetch 20 projects from public API
- Pull-to-refresh functionality
- Loading, error, and empty states
- Completion status badges

### 6. **Profile Screen**
- User information display
- Account details with icons
- Logout with confirmation dialog
- Professional card-based layout

### 7. **Bottom Navigation**
- 4 navigation tabs with icons
- Smooth tab transitions
- Professional styling

## 🏗️ Project Structure

```
lib/
├── models/
│   └── project_model.dart          # Data model with JSON serialization
│
├── providers/
│   └── project_provider.dart       # State management with ChangeNotifier
│
├── services/
│   └── api_service.dart            # API integration (JSONPlaceholder)
│
├── screens/
│   ├── splash_screen.dart          # Initial splash animation
│   ├── login_screen.dart           # Authentication with validation
│   ├── home_screen.dart            # Main navigation container
│   ├── dashboard_screen.dart       # Main dashboard with metrics
│   ├── services_screen.dart        # Services listing
│   ├── projects_screen.dart        # API-integrated projects list
│   └── profile_screen.dart         # User profile & logout
│
├── widgets/
│   ├── stat_card.dart              # Statistics card with gradient
│   ├── service_card.dart           # Service card component
│   ├── project_card.dart           # Project card with progress bar
│   └── project_tile.dart           # Individual project item
│
├── utils/
│   ├── app_colors.dart             # Color palette
│   └── app_theme.dart              # Material 3 theme configuration
│
└── main.dart                        # App entry point
```

## 📦 Dependencies

```yaml
provider: ^6.1.0        # State management
http: ^1.1.0            # API calls
google_fonts: ^6.1.0    # Professional typography
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK >= 3.12.0
- Android SDK / iOS SDK
- Git

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd rajput
```

2. **Get dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 💻 Development Commands

### Run the app on connected device
```bash
flutter run
```

### Run with release mode
```bash
flutter run --release
```

### Run on Android emulator
```bash
flutter emulators --launch Pixel_4_API_30
flutter run
```

### Run on iOS simulator
```bash
open -a Simulator
flutter run
```

### Clean and rebuild
```bash
flutter clean
flutter pub get
flutter run
```

### Format code
```bash
dart format lib/
```

### Analyze code for issues
```bash
flutter analyze
```

### Run tests
```bash
flutter test
```

## 📱 Building APK

### Build APK (Debug)
```bash
flutter build apk --debug
```

**Output:** `build/app/outputs/flutter-apk/app-debug.apk`

### Build APK (Release)
```bash
flutter build apk --release
```

**Output:** `build/app/outputs/flutter-apk/app-release.apk`

### Build App Bundle (Google Play)
```bash
flutter build appbundle --release
```

**Output:** `build/app/outputs/bundle/release/app-release.aab`

### Build multiple APKs (Split by ABI)
```bash
flutter build apk --release --split-per-abi
```

**Output:**
- `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk`
- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`
- `build/app/outputs/flutter-apk/app-x86_64-release.apk`

## 🔐 Demo Credentials

| Field | Value |
|-------|-------|
| Email | `admin@drasken.com` |
| Password | `123456` |

## 🎨 Design Features

- **Dark Theme**: Professional dark background (#0F172A)
- **Color Palette**: Indigo blue primary (#6366F1)
- **Typography**: Google Fonts (Poppins)
- **Components**: Gradient cards, rounded corners, smooth animations
- **Responsive**: Adapts to small and large screens

## 📊 API Integration

### Data Source
- **Provider:** JSONPlaceholder
- **Endpoint:** `https://jsonplaceholder.typicode.com/todos`
- **Records:** First 20 items
- **Method:** GET
- **Timeout:** 10 seconds

### Error Handling
- Network timeout handling
- HTTP status code checking
- User-friendly error messages
- Retry mechanism with button

## 🛠️ State Management

### Provider Setup
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ProjectProvider()),
  ],
  child: MaterialApp(...),
)
```

### Usage in Widgets
```dart
Consumer<ProjectProvider>(
  builder: (context, provider, _) {
    return provider.isLoading
        ? CircularProgressIndicator()
        : ListView.builder(...);
  },
)
```

## ✅ Testing the App

### Test Login Flow
1. Launch app → Splash screen auto-navigates
2. Enter: `admin@drasken.com` / `123456`
3. Click "Login" → Navigate to Dashboard
4. Try invalid credentials → See error snackbar

### Test Projects API
1. Navigate to "Projects" tab
2. Wait for API call to complete
3. Pull down to refresh
4. Check loading/error states

### Test Navigation
- Swipe or tap bottom navigation items
- Check smooth transitions between screens

### Test Responsive UI
- Rotate device (portrait/landscape)
- Check scaling on different screen sizes

## 📝 Code Style

- **Language:** Dart
- **Framework:** Flutter
- **Architecture:** Simple Provider pattern (Beginner-friendly)
- **Naming:** camelCase for variables, PascalCase for classes
- **Comments:** Inline comments for complex logic

## 🐛 Known Limitations

- Local login only (no backend)
- Projects list is read-only from API
- No local data persistence
- No push notifications
- No offline support

## 🔄 Future Enhancements

- [ ] Firebase authentication
- [ ] Local database (SQLite/Hive)
- [ ] Real-time notifications
- [ ] Offline sync
- [ ] Advanced filters and search
- [ ] Dark/Light theme toggle
- [ ] Multiple languages
- [ ] Unit and widget tests

## 📄 License

This is an internship assignment project. All rights reserved.

## 👥 Author

Created for Drasken Labs Internship Program

## 📞 Support

For issues or questions, please contact the development team.

---

**Made with ❤️ using Flutter**
