# Gmail Clone — Flutter

A pixel-perfect Gmail Android clone built with Flutter/Dart.

## 📱 Screens
- **Inbox** — Email list with sender avatar, unread dot, star, subject, preview, and attachment chips
- **Navigation Drawer** — Full sidebar with all Gmail labels and navigation items
- **Account Modal** — Account switcher bottom sheet
- **Email Detail** — Full email view with reply/forward actions

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.x installed — [Install Flutter](https://docs.flutter.dev/get-started/install)
- Android Studio or VS Code with Flutter + Dart extensions
- Android emulator or physical device

### Setup & Run
```bash
# 1. Get dependencies
flutter pub get

# 2. Run on Android
flutter run
```

## 📁 Project Structure
```
lib/
├── main.dart                  # App entry point
├── models/
│   └── email_model.dart       # Email data model
├── data/
│   └── mock_emails.dart       # Mock email data
├── screens/
│   ├── inbox_screen.dart      # Main inbox (screen 3 in screenshots)
│   └── email_detail_screen.dart
└── widgets/
    ├── gmail_drawer.dart      # Nav drawer (screen 1)
    ├── account_modal.dart     # Account switcher (screen 2)
    └── email_tile.dart        # Email list item
```

## ✨ Features
- Dark theme matching Gmail exactly
- Animated slide-in drawer with overlay
- Account switcher modal bottom sheet
- Unread badge, star toggle animations
- PDF attachment chips
- Compose FAB with gradient
- Bottom navigation with unread badge
- Smooth fade+slide page transitions
- Ripple effects on all interactive elements
