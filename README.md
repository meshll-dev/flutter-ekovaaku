# EkoVaaku - Flutter Standalone App

A fully standalone Flutter application for AI-powered communication assistance with WhatsApp and Email reply generation.

## Features

- ✅ Google Authentication
- ✅ Contact Management with Personality Profiles
- ✅ AI Reply Generation (3 variations: Safe Professional, Persuasive, Short & Direct)
- ✅ Reply Modification (5 types: polite, stronger, shorter, urgency, persuasion)
- ✅ WhatsApp & Email Platform Support
- ✅ Beautiful Electric Cyan & Deep Midnight Blue UI

## Prerequisites

1. **Flutter SDK** (3.0 or higher)
2. **Dart** (3.0 or higher)
3. **Android Studio** or **VS Code** with Flutter extensions
4. **Xcode** (for iOS development on macOS)

## Setup Instructions

### 1. Install Flutter

Visit [flutter.dev](https://flutter.dev/docs/get-started/install) and follow instructions for your OS.

### 2. Clone/Download Project

Extract all files maintaining the folder structure.

### 3. Install Dependencies

```bash
cd flutter_ekovaaku
flutter pub get
```

### 4. Configure API Keys

Open `lib/config/constants.dart` and add your keys:

```dart
// Backend API (if using your existing backend)
static const String backendUrl = 'https://your-backend-url.com';

// OpenAI API Key (for AI features)
static const String openaiApiKey = 'sk-your-openai-key-here';
```

### 5. Configure Google Sign-In

#### For Android:
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or use existing
3. Add Android app
4. Download `google-services.json` and place in `android/app/`
5. Follow Firebase setup instructions

#### For iOS:
1. Add iOS app in Firebase Console
2. Download `GoogleService-Info.plist` and place in `ios/Runner/`
3. Follow Firebase setup instructions

### 6. Run the App

```bash
# For Android
flutter run

# For iOS (macOS only)
flutter run -d ios

# For specific device
flutter devices  # List devices
flutter run -d <device-id>
```

## Project Structure

```
flutter_ekovaaku/
├── lib/
│   ├── config/
│   │   ├── colors.dart          # App color scheme
│   │   └── constants.dart       # API keys & constants
│   ├── models/
│   │   ├── user.dart           # User data model
│   │   ├── contact.dart        # Contact data model
│   │   └── reply_variation.dart # Reply data model
│   ├── services/
│   │   ├── auth_service.dart    # Google authentication
│   │   ├── api_service.dart     # Backend API calls
│   │   ├── storage_service.dart # Local data storage
│   │   └── openai_service.dart  # OpenAI integration
│   ├── providers/
│   │   ├── auth_provider.dart   # Auth state management
│   │   └── contact_provider.dart # Contact state management
│   ├── screens/
│   │   ├── login_screen.dart
│   │   ├── main_screen.dart
│   │   ├── whatsapp_screen.dart
│   │   ├── email_screen.dart
│   │   ├── contacts_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── add_contact_screen.dart
│   │   ├── message_input_screen.dart
│   │   └── reply_result_screen.dart
│   ├── widgets/
│   │   └── contact_card.dart
│   └── main.dart               # App entry point
├── android/                    # Android configuration
├── ios/                       # iOS configuration
├── assets/                    # Images & assets
├── pubspec.yaml              # Dependencies
└── README.md                 # This file
```

## Backend Options

### Option 1: Use Existing Backend
Keep your FastAPI backend and update `backendUrl` in `constants.dart`.

### Option 2: Direct OpenAI Integration
The app includes `OpenAIService` for direct API calls without backend.

### Option 3: Firebase Backend
You can implement Cloud Functions for backend logic.

## Building for Production

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS
```bash
flutter build ios --release
# Then open in Xcode: ios/Runner.xcworkspace
```

## Troubleshooting

### Issue: Google Sign-In not working
- Ensure Firebase is properly configured
- Check SHA-1 fingerprint is added in Firebase Console
- Verify `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) is in place

### Issue: OpenAI API errors
- Verify API key is correct in `constants.dart`
- Check your OpenAI account has credits
- Ensure internet connectivity

### Issue: Build errors
```bash
flutter clean
flutter pub get
flutter run
```

## Dependencies

- **google_sign_in**: ^6.1.5 - Google authentication
- **firebase_auth**: ^4.12.0 - Firebase authentication
- **provider**: ^6.1.0 - State management
- **http**: ^1.1.0 - HTTP requests
- **shared_preferences**: ^2.2.0 - Local storage
- **flutter_dotenv**: ^5.1.0 - Environment variables

## License

MIT License - Feel free to use and modify.

## Support

For issues or questions:
1. Check troubleshooting section
2. Review Flutter documentation
3. Check dependency documentation
