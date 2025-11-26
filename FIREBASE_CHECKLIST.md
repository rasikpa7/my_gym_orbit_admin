# ✅ Firebase Setup Checklist

## 🔥 Firebase Console Setup

### 1. Create Project
- [ ] Go to [Firebase Console](https://console.firebase.google.com/)
- [ ] Click "Create a project"
- [ ] Name: `gym-orbit` (or your choice)
- [ ] Disable Google Analytics (for now)
- [ ] Create project

### 2. Add Android App
- [ ] Click "Add app" → Android
- [ ] Package name: `com.gymorbit.admin`
- [ ] App nickname: `Gym Orbit Admin`
- [ ] SHA-1: `0D:F3:64:E3:DE:D3:97:22:3B:36:0C:4A:15:FB:58:CF:FB:94:1A:E8`
- [ ] Download `google-services.json`
- [ ] Place in `android/app/` directory

### 3. Add iOS App (Optional)
- [ ] Click "Add app" → iOS
- [ ] Bundle ID: `com.gymorbit.admin`
- [ ] Download `GoogleService-Info.plist`
- [ ] Place in `ios/Runner/` directory

### 4. Enable Authentication
- [ ] Go to "Authentication" → "Sign-in method"
- [ ] Enable "Google" provider
- [ ] Add support email
- [ ] Save

### 5. Enable Firestore
- [ ] Go to "Firestore Database"
- [ ] Create database
- [ ] Start in test mode
- [ ] Choose location
- [ ] Create

### 6. Set Security Rules
- [ ] Go to Firestore → Rules
- [ ] Replace with provided rules
- [ ] Publish

## 🔧 Project Files

### Android
- [ ] `android/app/build.gradle.kts` - Google Services plugin added
- [ ] `android/app/google-services.json` - Downloaded from Firebase
- [ ] Package name: `com.gymorbit.admin`

### iOS
- [ ] `ios/Runner/GoogleService-Info.plist` - Downloaded from Firebase
- [ ] Bundle ID: `com.gymorbit.admin`

### Flutter
- [ ] `firebase_options.dart` - Generated (update with real values)
- [ ] `lib/main.dart` - Firebase initialization added

## 🧪 Testing

### Before Testing
- [ ] Run `flutter clean`
- [ ] Run `flutter pub get`
- [ ] Ensure all files are in place

### Test Flow
- [ ] Run `flutter run`
- [ ] App launches without Firebase errors
- [ ] Click "Continue with Google"
- [ ] Google Sign-In works
- [ ] Onboarding flow works
- [ ] Data appears in Firestore

## 🚨 Troubleshooting

### Common Issues
- [ ] Firebase configuration error → Check `google-services.json` location
- [ ] Google Sign-In fails → Verify SHA-1 fingerprint
- [ ] Permission denied → Check Firestore security rules
- [ ] Build errors → Run `flutter clean && flutter pub get`

### Debug Commands
```bash
# Clean and rebuild
flutter clean && flutter pub get && flutter run

# Check Firebase config
flutterfire configure --project=your-project-id
```

## 📱 Expected Results

After successful setup:
1. ✅ App launches without Firebase errors
2. ✅ Google Sign-In button works
3. ✅ Authentication completes successfully
4. ✅ First-time users see onboarding
5. ✅ Returning users go to dashboard
6. ✅ User data appears in Firestore
7. ✅ Organization data is created

---

## 🎯 Next Steps

Once Firebase is working:
1. Test complete user flow
2. Set up production security rules
3. Configure release signing
4. Add your client app to same Firebase project
5. Implement member management features

**Your Firebase setup is complete! 🚀**
