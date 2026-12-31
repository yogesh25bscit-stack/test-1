# BREACHLY

**BREACHLY** is an offline-first Android data breach awareness and credential safety application built with **Flutter** and **Dart** using Material 3.

> **Package / Application ID:** `com.breachly.app`  
> **Version:** `1.0.0+1`  
> **Platform:** Android (minSdk `21`, Java `17`)

---

## Features (Prompt 1 Foundation)

- **Dashboard (`Home`)**: Dynamic Security Readiness score, quick metrics, and an interactive sample breach feed with detail bottom sheets.
- **Security Check (`Check`)**:
  - **Email / Domain Lookup** against a clearly labeled local demo breach catalog (ready to swap for a remote breach API later).
  - **On-Device Password Strength Analyzer** computing entropy, character variety, common-pattern penalties, and crack-time estimates strictly in memory (never stored or transmitted).
- **History (`History`)**: Filterable (`All` / `Exposed` / `Clean`) and searchable lookup log with single-item delete and clear-all confirmation.
- **Defense Guide (`Guide`)**: Interactive security hygiene checklist that dynamically updates your readiness score, plus phishing awareness tips.
- **Settings**: Material 3 theme switcher (`System` / `Light` / `Dark`), local demo data reset, and app version metadata.
- **Custom Android Launcher Icon**: Generated shield icon across `mdpi`, `hdpi`, `xhdpi`, `xxhdpi`, and `xxxhdpi` densities plus `assets/icon.png`.

---

## Project Architecture

```text
.
├── android/
│   ├── app/
│   │   ├── build.gradle.kts        # Android config, com.breachly.app & signing hook
│   │   ├── proguard-rules.pro      # Flutter R8/ProGuard keep rules
│   │   └── src/
│   │       ├── debug/AndroidManifest.xml
│   │       ├── profile/AndroidManifest.xml
│   │       └── main/
│   │           ├── AndroidManifest.xml
│   │           ├── kotlin/com/breachly/app/MainActivity.kt
│   │           └── res/            # Launch theme, colors, and mipmap icons
│   ├── gradle/wrapper/gradle-wrapper.properties
│   ├── build.gradle.kts
│   ├── gradle.properties
│   ├── key.properties.example      # Release signing template (copy to key.properties)
│   └── settings.gradle.kts
├── assets/
│   └── icon.png                    # 512×512 BREACHLY shield app icon
├── lib/
│   ├── app.dart                    # MaterialApp, routing & bottom navigation shell
│   ├── main.dart                   # App entry point
│   ├── core/
│   │   ├── constants/app_constants.dart
│   │   ├── theme/                  # Material 3 light & dark palettes/themes
│   │   └── utils/                  # Date formatter & email/domain validators
│   ├── data/
│   │   ├── models/                 # BreachRecord, CheckHistoryItem, PasswordAnalysis, SecurityTip
│   │   ├── repositories/breach_repository.dart
│   │   └── services/               # LocalBreachService & PasswordAnalyzerService
│   ├── presentation/
│   │   ├── controllers/breachly_controller.dart
│   │   ├── screens/                # Dashboard, Check, History, Guide, Settings
│   │   └── widgets/                # BreachCard, RiskBadge, ScoreGaugeCard, SectionHeader
│   └── routes/app_routes.dart
├── test/
│   ├── services/                   # Unit tests for breach lookup & password analyzer
│   └── widget_test.dart            # Widget tests for navigation & demo check flow
├── analysis_options.yaml
└── pubspec.yaml
```

---

## Prerequisites

- **Flutter SDK** (3.27+ recommended — `CardThemeData` is used)
- **Android SDK** & Android Studio / command-line tools
- **JDK 17+**

> **Note:** Flutter and Android SDK are not installed on this workstation yet. Install them and verify with `flutter doctor` before running build commands.

---

## Getting Started & APK Generation

```powershell
# 1. Fetch dependencies
flutter pub get

# 2. Verify code quality & tests
flutter analyze
flutter test

# 3. Generate a debug APK
flutter build apk --debug

# 4. Generate a release APK (uses android/key.properties if present, else debug key)
flutter build apk --release
```

Output APK locations:
- Debug: `build/app/outputs/flutter-apk/app-debug.apk`
- Release: `build/app/outputs/flutter-apk/app-release.apk`

### Optional: Production Release Signing

1. Generate a keystore with `keytool`.
2. Copy `android/key.properties.example` to `android/key.properties` and fill in your values.
3. Run `flutter build apk --release` or `flutter build appbundle --release`.

`android/key.properties` and `*.jks`/`*.keystore` files are already ignored in `.gitignore`.

### Compatibility Note for Flutter 3.47+

This project targets AGP `8.7.3`, Kotlin `2.1.0`, and Gradle `8.10.2`. If your installed Flutter SDK expects a newer Android Gradle Plugin or Gradle wrapper (for example Flutter 3.47+), update `android/settings.gradle.kts` and `android/gradle/wrapper/gradle-wrapper.properties` (or run `flutter create --platforms=android .` carefully after checking diffs) so Gradle matches your Flutter SDK.

---

## Scope & Next Steps

- This initial milestone (`Prompt 1`) uses an **in-memory local demo dataset** (`LocalBreachService`).
- Future prompts can plug a real API client or local SQLite/`SharedPreferences` persistence into `BreachRepository` without changing the UI layer.
