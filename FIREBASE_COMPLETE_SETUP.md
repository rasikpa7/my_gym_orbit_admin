# 🔥 Complete Firebase Setup Guide for Gym Orbit Admin

## 📋 Prerequisites
- Flutter project with package name: `com.gymorbit.admin`
- Google account
- Android Studio (for SHA-1 fingerprint)

## 🚀 Step-by-Step Firebase Setup

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Create a project"**
3. Enter project name: `gym-orbit` (or your preferred name)
4. **Disable Google Analytics** for now (can enable later)
5. Click **"Create project"**

### 2. Add Android App to Firebase

1. In Firebase Console, click **"Add app"** → **Android**
2. **Package name**: `com.gymorbit.admin`
3. **App nickname**: `Gym Orbit Admin`
4. **Debug signing certificate SHA-1**: 
   ```bash
   # Run this command to get SHA-1 fingerprint
   keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
   ```
   Copy the SHA1 fingerprint and paste it in Firebase
5. Click **"Register app"**
6. Download `google-services.json`
7. Place `google-services.json` in `android/app/` directory

### 3. Add iOS App to Firebase (Optional)

1. In Firebase Console, click **"Add app"** → **iOS**
2. **Bundle ID**: `com.gymorbit.admin`
3. **App nickname**: `Gym Orbit Admin iOS`
4. Click **"Register app"**
5. Download `GoogleService-Info.plist`
6. Add `GoogleService-Info.plist` to `ios/Runner/` directory

### 4. Enable Authentication

1. In Firebase Console, go to **"Authentication"** → **"Sign-in method"**
2. Click on **"Google"** provider
3. **Enable** the provider
4. Add your **project support email**
5. Click **"Save"**

### 5. Enable Firestore Database

1. In Firebase Console, go to **"Firestore Database"**
2. Click **"Create database"**
3. Choose **"Start in test mode"** (for development)
4. Select a **location** close to your users
5. Click **"Done"**

### 6. Configure Firestore Security Rules

1. In Firestore Database, go to **"Rules"** tab
2. Replace the default rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Organizations - owners can manage their own
    match /organizations/{organizationId} {
      allow read, write: if request.auth != null && 
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.organizationId == organizationId;
    }
    
    // Members can read organization info they belong to
    match /organizations/{organizationId} {
      allow read: if request.auth != null && 
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.organizationId == organizationId;
    }
  }
}
```

3. Click **"Publish"**

## 🔧 Project Configuration

### Android Configuration

Your `android/app/build.gradle.kts` should look like this:

```kotlin
plugins {
    id("com.android.application")
    id("com.google.gms.google-services")  // ✅ Already added
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.gymorbit.admin"  // ✅ Already updated
    // ... rest of config
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}
```

### iOS Configuration

Your iOS project should have:
- Bundle ID: `com.gymorbit.admin` ✅ Already updated
- `GoogleService-Info.plist` in `ios/Runner/` ✅ Already added

## 🧪 Testing the Setup

### 1. Get SHA-1 Fingerprint

```bash
# For debug keystore
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# For release keystore (when you create one)
keytool -list -v -keystore path/to/your/release.keystore -alias your-key-alias
```

### 2. Test the App

1. Run the app: `flutter run`
2. Click **"Continue with Google"**
3. Complete Google Sign-In
4. Fill out onboarding form
5. Verify data appears in Firestore

## 🔍 Troubleshooting

### Common Issues:

1. **"Failed to load FirebaseOptions"**
   - Ensure `google-services.json` is in `android/app/`
   - Check package name matches exactly

2. **"Google Sign-In not working"**
   - Verify SHA-1 fingerprint is added to Firebase
   - Check Google Sign-In is enabled in Firebase Console

3. **"Permission denied" in Firestore**
   - Check security rules
   - Ensure user is authenticated

### Debug Commands:

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check Firebase configuration
flutterfire configure --project=your-project-id
```

## 📱 Expected Flow

1. **App Launch** → Login Screen
2. **Google Sign-In** → Authentication
3. **First Time User** → Onboarding (3 steps)
4. **Returning User** → Dashboard
5. **Data Storage** → Firestore collections

## 🎯 Next Steps After Setup

1. **Test Google Authentication**
2. **Test Onboarding Flow**
3. **Verify Data in Firestore**
4. **Set up Production Security Rules**
5. **Configure Release Signing**

---

## 🆘 Need Help?

If you encounter any issues:
1. Check Firebase Console for error logs
2. Verify all configuration files are in place
3. Ensure package names match exactly
4. Test with debug SHA-1 fingerprint first

**Your Google authentication system is ready to go! 🚀**
