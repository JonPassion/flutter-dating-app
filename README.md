# Flutter Dating App

A complete Flutter dating application with Django backend integration, featuring user authentication, swipe-style browsing, matches, and real-time chat.

## 🚀 Features
- **User Authentication** - Login/Registration with JWT tokens
- **Profile Management** - Edit profile, upload photos, set preferences
- **Swipe-style Browsing** - Like/dislike user profiles with animations
- **Matches System** - View mutual matches and start conversations
- **Real-time Chat** - Send/receive messages with matches
- **Material Design** - Modern, responsive UI

## 📱 Quick Start

### Web Version (Fastest)
```bash
cd flutter-dating-app
flutter run -d web-server --web-port 8080 --release
```

### APK Build (GitHub Actions)
1. Push to GitHub repository
2. Automatic build via GitHub Actions
3. Download APK from Actions tab

## 🔧 Project Structure
```
flutter-dating-app/
├── lib/
│   ├── main.dart              # App entry point
│   ├── screens/               # All app screens
│   ├── services/             # Django API integration
│   ├── models/               # Data models
│   └── widgets/              # Reusable components
├── .github/workflows/         # Automated builds
├── pubspec.yaml              # Dependencies
└── README.md                 # This file
```

## � API Integration
- **Backend**: Django REST API
- **Authentication**: JWT tokens
- **Secure Storage**: Flutter secure storage
- **Network**: HTTP client with interceptors

## 📂 Screens
- **AuthScreen** - Login and registration
- **HomeScreen** - Dashboard with stats
- **BrowseScreen** - Swipe-style user discovery
- **MatchesScreen** - View mutual matches
- **ChatScreen** - Real-time messaging
- **ProfileScreen** - View/edit user profile

## 🎯 Status
- ✅ Complete Flutter app
- ✅ Django API integration
- ✅ All screens implemented
- ✅ Material Design UI
- ✅ GitHub Actions for APK builds
