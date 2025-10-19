# Firebase Setup Guide

## 🔥 Firebase Configuration Required

The app is now configured to use Firebase, but you need to set up your own Firebase project and update the configuration.

### 📋 Steps to Configure Firebase:

#### 1. Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter project name: `blood-collector-app` (or your preferred name)
4. Follow the setup wizard

#### 2. Enable Required Services
1. **Authentication**: Go to Authentication > Sign-in method
   - Enable Email/Password
   - Enable Google (optional)
   
2. **Realtime Database**: Go to Realtime Database
   - Create database in test mode
   - Copy the database URL

#### 3. Add Android App
1. In Firebase Console, click "Add app" > Android
2. Enter package name: `com.example.myapp`
3. Download `google-services.json`
4. Place it in `android/app/` directory

#### 4. Add iOS App (if needed)
1. In Firebase Console, click "Add app" > iOS
2. Enter bundle ID: `com.example.myapp`
3. Download `GoogleService-Info.plist`
4. Place it in `ios/Runner/` directory

#### 5. Update Firebase Options
Replace the placeholder values in `lib/firebase_options.dart` with your actual Firebase project configuration:

```dart
// Get these values from Firebase Console > Project Settings > General
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_ACTUAL_API_KEY',
  appId: 'YOUR_ACTUAL_APP_ID',
  messagingSenderId: 'YOUR_ACTUAL_SENDER_ID',
  projectId: 'YOUR_ACTUAL_PROJECT_ID',
  storageBucket: 'YOUR_ACTUAL_STORAGE_BUCKET',
);
```

#### 6. Set Up Database Rules
In Firebase Console > Realtime Database > Rules, use these rules:

```json
{
  "rules": {
    "locations": {
      "$userId": {
        ".read": "$userId === auth.uid",
        ".write": "$userId === auth.uid"
      }
    },
    "requests": {
      ".read": "auth != null",
      ".write": "auth != null",
      "$requestId": {
        ".write": "newData.child('userId').val() === auth.uid"
      }
    }
  }
}
```

### 🚀 Alternative: Use FlutterFire CLI

For easier setup, you can use the FlutterFire CLI:

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for your project
flutterfire configure
```

This will automatically generate the correct `firebase_options.dart` file.

### ⚠️ Important Notes:

1. **Never commit real Firebase credentials to version control**
2. **Use environment variables for production**
3. **Test the connection before deploying**
4. **Set up proper security rules for production**

### 🔧 Current Configuration:

The app is set up with placeholder Firebase options that will work for development but need to be replaced with your actual Firebase project configuration.

### 📱 Features That Require Firebase:

- **Authentication**: User login/signup
- **Realtime Database**: Location tracking and blood requests
- **Map Integration**: Real-time location updates
- **Request System**: Blood test requests

Once you've configured Firebase with your project, the app will be fully functional! 🎉
