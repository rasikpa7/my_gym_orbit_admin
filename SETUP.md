# Gym Orbit Admin - Setup Guide

This guide will help you set up the Gym Orbit Admin application for development.

## Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (3.9.2 or higher)
- **Dart SDK** (included with Flutter)
- **Android Studio** or **VS Code** with Flutter extensions
- **Git** for version control
- **Firebase CLI** (optional, for Firebase setup)

## Quick Start

### 1. Clone and Setup

```bash
# Clone the repository
git clone <repository-url>
cd gym_orbit_admin

# Install dependencies
flutter pub get

# Generate code
flutter packages pub run build_runner build
```

### 2. Firebase Configuration

#### Option A: Using Firebase CLI (Recommended)

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in your project
firebase init

# Select the following services:
# - Authentication
# - Firestore Database
# - Storage
# - Hosting (optional)

# Configure FlutterFire
dart pub global activate flutterfire_cli
flutterfire configure
```

#### Option B: Manual Setup

1. **Create Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Create a new project
   - Enable Authentication, Firestore, and Storage

2. **Download Configuration Files**
   - For Android: Download `google-services.json` and place in `android/app/`
   - For iOS: Download `GoogleService-Info.plist` and place in `ios/Runner/`

3. **Update Firebase Options**
   - Replace the placeholder values in `firebase_options.dart` with your actual Firebase configuration

### 3. Run the Application

```bash
# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d android
flutter run -d ios
```

## Project Structure

```
gym_orbit_admin/
├── lib/
│   ├── core/                    # Core functionality
│   │   ├── constants/          # App constants
│   │   ├── di/                 # Dependency injection
│   │   ├── errors/             # Error handling
│   │   ├── theme/              # App theming
│   │   └── utils/              # Utilities
│   ├── features/               # Feature modules
│   │   ├── auth/               # Authentication
│   │   ├── dashboard/          # Dashboard
│   │   ├── members/            # Member management
│   │   ├── attendance/         # Attendance tracking
│   │   ├── financial/          # Financial management
│   │   ├── trainers/           # Trainer management
│   │   ├── equipment/          # Equipment management
│   │   └── reports/            # Reports
│   ├── shared/                 # Shared components
│   │   ├── models/             # Data models
│   │   ├── services/           # Shared services
│   │   └── widgets/            # Reusable widgets
│   └── main.dart               # App entry point
├── assets/                     # App assets
│   ├── images/                 # Images
│   ├── icons/                  # Icons
│   └── fonts/                  # Custom fonts
├── android/                    # Android configuration
├── ios/                        # iOS configuration
├── pubspec.yaml                # Dependencies
└── README.md                   # Project documentation
```

## Development Workflow

### 1. Adding New Features

1. **Create Feature Structure**
   ```bash
   mkdir -p lib/features/new_feature/{data,domain,presentation}
   mkdir -p lib/features/new_feature/data/{datasources,models,repositories}
   mkdir -p lib/features/new_feature/domain/{entities,repositories,usecases}
   mkdir -p lib/features/new_feature/presentation/{bloc,pages,widgets}
   ```

2. **Follow Clean Architecture**
   - Domain layer: Business logic and entities
   - Data layer: Data sources and repository implementations
   - Presentation layer: UI and state management

3. **Register Dependencies**
   - Add new services to dependency injection
   - Run `flutter packages pub run build_runner build`

### 2. State Management

Use BLoC pattern for state management:

```dart
// Event
abstract class FeatureEvent extends Equatable {}

// State
abstract class FeatureState extends Equatable {}

// BLoC
class FeatureBloc extends Bloc<FeatureEvent, FeatureState> {
  // Implementation
}
```

### 3. Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
# Firebase Configuration
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_API_KEY=your-api-key

# API Configuration
API_BASE_URL=https://api.gymorbit.com
API_TIMEOUT=30000

# App Configuration
APP_NAME=Gym Orbit Admin
APP_VERSION=1.0.0
```

### Build Configuration

#### Android

Update `android/app/build.gradle`:

```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        applicationId "com.gymorbit.admin"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }
}
```

#### iOS

Update `ios/Runner/Info.plist`:

```xml
<key>CFBundleDisplayName</key>
<string>Gym Orbit Admin</string>
<key>CFBundleIdentifier</key>
<string>com.gymorbit.admin</string>
```

## Troubleshooting

### Common Issues

1. **Firebase Configuration Error**
   - Ensure `google-services.json` and `GoogleService-Info.plist` are in correct locations
   - Verify Firebase project settings match your configuration

2. **Build Runner Issues**
   ```bash
   # Clean and rebuild
   flutter clean
   flutter pub get
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

3. **Dependency Conflicts**
   ```bash
   # Update dependencies
   flutter pub upgrade
   
   # Check for outdated packages
   flutter pub outdated
   ```

4. **Platform-specific Issues**
   - Android: Check `android/app/build.gradle` configuration
   - iOS: Verify `ios/Runner/Info.plist` settings

### Getting Help

- Check the [Flutter Documentation](https://docs.flutter.dev/)
- Review [Firebase Documentation](https://firebase.google.com/docs)
- Create an issue in the repository
- Contact the development team

## Next Steps

After setup, you can:

1. **Explore the Codebase**: Familiarize yourself with the architecture
2. **Run the App**: Test the basic functionality
3. **Configure Firebase**: Set up your Firebase project
4. **Start Development**: Begin implementing new features
5. **Write Tests**: Add tests for your code
6. **Deploy**: Prepare for production deployment

## Support

For additional help:
- 📧 Email: support@gymorbit.com
- 💬 Discord: [Join our community](https://discord.gg/gymorbit)
- 📖 Documentation: [Read the docs](https://docs.gymorbit.com)
- 🐛 Issues: [Report bugs](https://github.com/gymorbit/admin/issues)

---

**Happy coding! 🚀**
