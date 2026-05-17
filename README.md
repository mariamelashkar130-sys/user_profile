# Flutter User Profile UI

A professional, clean Flutter User Profile screen inspired by modern Dribbble designs.

## ✨ Features

- **Dark theme** with purple/blue accent gradient
- **Clean widget separation** — every UI section is its own widget
- **Responsive layout** using `CustomScrollView` + `SliverAppBar`
- **Interactive elements**: Switch toggles (Notifications, Dark Mode), buttons with haptic feedback
- **Glassmorphism-inspired** cards with gradient borders and glow effects

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── theme/
│   └── app_theme.dart           # Colors, gradients, ThemeData
├── models/
│   └── user_model.dart          # UserModel data class
├── screens/
│   └── profile_screen.dart      # Main screen with SliverAppBar
└── widgets/
    ├── profile_avatar.dart      # Avatar with glow ring + online badge
    ├── profile_header.dart      # Banner + avatar + bio + action buttons
    ├── stats_card.dart          # Followers / Following / Projects / Likes
    └── menu_item.dart           # Reusable menu item + section header + card
```

## 🚀 Running the App

### Prerequisites
- Flutter SDK >= 3.10.0
- Dart SDK >= 3.0.0
- Android Studio / VS Code with Flutter plugin
- Android emulator or iOS simulator

### Steps

```bash
# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/flutter_user_profile.git
cd flutter_user_profile

# 2. Install dependencies
flutter pub get

# 3. Run on emulator
flutter run

# 4. Run on specific device
flutter run -d emulator-5554    # Android
flutter run -d iPhone           # iOS
```

## 📱 Screenshots

| Profile | Stats | Settings |
|---------|-------|----------|
| *(see emulator screenshots)* | | |

## 🎨 Design System

| Token | Value |
|-------|-------|
| Background | `#0F0F1A` |
| Surface | `#1A1A2E` |
| Accent | `#6C63FF` |
| Success | `#4ECDC4` |
| Warning | `#FFD93D` |
| Error | `#FF6B6B` |

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
```

Zero third-party UI packages — pure Flutter Material widgets only.

## ✅ Task Requirements Met

- [x] Clean Code — consistent naming, separated concerns
- [x] Widget separation — 5 dedicated widget files
- [x] Responsiveness — `LayoutBuilder`, `Expanded`, `SliverList`, `BouncingScrollPhysics`
- [x] Flutter only — no React Native, no web frameworks
