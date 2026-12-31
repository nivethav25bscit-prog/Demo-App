# 🛡️ Scamora — Scam Awareness & Cyber Safety Mobile Application

**Scamora** is a Flutter-based legal awareness and cyber safety mobile application designed to help users recognize digital scams, understand their legal rights and responsibilities, test their knowledge with interactive quizzes, inspect suspicious messages, and access emergency cybercrime assistance.

---

## 1. Project Title & Introduction

- **Application Name:** Scamora  
- **Domain:** Legal Awareness & Cyber Safety  
- **Tagline:** *"Stay Alert. Stay Safe. Stop Scams."*  

### Problem Statement
Many people do not know where to begin when they need to learn about digital scam awareness, legal protections, or the right steps to take when targeted by online fraud.

### Solution
Scamora provides a structured, beginner-friendly legal awareness and cyber safety resource inside a unified mobile application. Users can:
- Browse **9 core scam categories** with risk levels, explanations, warning signs, prevention methods, and practical examples.
- Learn their **digital safety rights, privacy responsibilities, and safe online practices**.
- Practice with a **20-question interactive quiz** featuring instant explanations, progress tracking, and score analytics.
- Scan suspicious SMS messages, emails, or links using a **rule-based message checker** (with a clear accuracy disclaimer).
- Access **emergency cybercrime assistance** (including India's **1930** helpline and **cybercrime.gov.in**).
- Bookmark key categories, safety tips, and official resources, and switch between **English**, **Tamil**, and **Hindi**.

---

## 2. Features & Modules

| Module / Screen | File | Functionality |
|---|---|---|
| **Welcome Screen** | `lib/screens/welcome_screen.dart` | Displays SCAMORA branding, tagline, custom-painted cybersecurity shield illustration, and Login / Register navigation. |
| **Session Loading** | `lib/screens/loading_screen.dart` | Checks saved session state on startup and automatically routes to `AuthStack` or `AppStack`. |
| **Login Screen** | `lib/screens/login_screen.dart` | Keyboard-friendly email & password login with show/hide password toggle, Remember Me, Forgot Password, and Register link. |
| **Register Screen** | `lib/screens/register_screen.dart` | Account registration with Name, Email, Password, Confirm Password, Terms & Conditions validation, and Login link. |
| **Dashboard (Home)** | `lib/screens/home_screen.dart` | Personalized welcome banner, unified search across categories & resources, language switcher (EN/TA/HI), awareness stats, learning progress card, category cards, daily safety tip, and Emergency Help button. |
| **Scam Categories & Details** | `lib/screens/scam_details_screen.dart` | Displays 9 scam types (Online Shopping, UPI, Phishing, Job, Investment, Lottery, Social Media, Banking, Identity Theft) with Meaning, How It Works, Warning Signs, Prevention Methods, Practical Example, bookmark toggle, and topic completion tracking. |
| **Rights & Responsibilities** | `lib/screens/rights_screen.dart` | Explains Basic Digital Safety Rights, Privacy Responsibilities, Safe Online Practices, and Steps When Encountering Scams. |
| **Interactive Quiz** | `lib/screens/quiz_screen.dart` | 20 multiple-choice questions across UPI Fraud, Phishing, Fake Jobs, OTP Theft, and Online Shopping Scams with progress bar, explanations, score summary, and retry. |
| **Real-Life Scam Examples** | `lib/screens/scam_examples_screen.dart` | Educational examples of fraudulent messages, fake job offers, suspicious links, and payment requests with highlighted warning signs and safe actions. |
| **Suspicious Message Checker** | `lib/screens/message_checker_screen.dart` | Rule-based scanner (`MessageAnalyzer`) for pasted SMS, email, or URL text showing risk indicators (`LOW`, `MODERATE`, `HIGH`) and an explicit detection disclaimer. |
| **Emergency Assistance** | `lib/screens/emergency_screen.dart` | Actionable guidance for financial fraud, account compromise, and identity theft, featuring India's cybercrime helpline **1930** and **cybercrime.gov.in**. |
| **Safety Resources** | `lib/screens/resources_screen.dart` | Searchable hub of Cybersecurity Awareness portals, Reporting Information, Safety Guidelines, and Official Links with bookmarking. |
| **Bookmarks** | `lib/screens/bookmarks_screen.dart` | View, filter (`All`, `Scam Category`, `Safety Tip`, `Educational Article`), and remove saved bookmarks. |
| **User Profile & Reminders** | `lib/screens/profile_screen.dart` | Displays user name, email, learning stats, quiz scores, bookmarked items, profile editing dialog, optional daily reminder toggle (with permission prompt), and logout. |

---

## 3. UI Design & Theme

Scamora uses a futuristic dark cybersecurity Material 3 theme defined in `lib/theme/theme.dart` (and mirrored in `src/theme/theme.js`), combining high-contrast typography, glowing accents, and clear semantic risk colors.

| Color Name | Hex Code | Usage |
|---|---|---|
| **Midnight Black** | `#05090D` | Primary app background (`scaffoldBackgroundColor`) |
| **Deep Navy** | `#061B2B` | Cards, AppBar, dialogs, and surface containers |
| **Emerald Green** | `#00C98B` | Primary actions, completion badges, and safe indicators |
| **Electric Blue** | `#087BC2` | Secondary accents, borders, and resource highlights |
| **Neon Cyan** | `#19D9F2` | Focus borders, progress bars, and interactive highlights |
| **Sky Blue** | `#69CFFF` | Subtitles, secondary labels, and input labels |
| **Pure White** | `#FFFFFF` | Primary headings and body text |
| **Warning Yellow** | `#FFD54F` | Caution banners, daily tips, and high-risk warnings |
| **Danger Red** | `#FF647C` | Critical alerts, validation errors, and Emergency Help |

---

## 4. Technology Stack

- **Framework:** Flutter (Material 3 via `material_ui: ^1.1.0`)
- **Language:** Dart (`sdk: ^3.14.4`)
- **Companion Data / Web-JS Modules (`src/`):** JavaScript ES modules for theme tokens, validation, scam categories, quiz data, translations, `AuthContext.js`, and `bookmarksStorage.js` (`AsyncStorage` schema)
- **Icons:** `cupertino_icons: ^1.0.8` & Material Icons
- **Linting & Testing:** `flutter_lints: ^6.0.0`, `flutter_test`
- **Target Platforms:** Android (`com.scamora.scamora`, Java 17, Gradle Kotlin DSL) and Web

---

## 5. Authentication & Security

Only local prototype authentication and input-safety mechanisms are implemented:
- **Local Auth Service (`lib/services/auth_service.dart`):** Manages in-memory registration, login, profile updates, and logout for prototype usage. Handles duplicate email registration, missing accounts, and incorrect password errors.
- **Session Routing (`lib/main.dart`, `lib/screens/loading_screen.dart`):** Checks authentication state on startup while showing `LoadingScreen`, then routes to `AuthStack` (`WelcomeScreen` / `LoginScreen` / `RegisterScreen`) or `AppStack` (`HomeScreen`).
- **Form Validation (`lib/utils/validation.dart`, `src/utils/validation.js`):** Enforces non-empty full names (min 2 chars), valid email format, passwords of at least 6 characters containing both letters and numbers, matching confirm password, and Terms & Conditions acceptance.
- **Rule-Based Message Analyzer (`lib/utils/message_analyzer.dart`):** Runs local regex checks for OTP/PIN/KYC requests, urgency threats, suspicious domains/shorteners, prize/fee lures, and remote-access app mentions, paired with a disclaimer that rule-based checks cannot guarantee scam detection.
- **JS Prototype Storage (`src/context/AuthContext.js`, `src/utils/bookmarksStorage.js`):** Provides `AsyncStorage`-backed local user/session and bookmark helpers.

---

## 6. Installation & Quick Start

### Prerequisites
- Flutter SDK installed and added to `PATH` (`flutter --version`)
- Dart SDK `^3.14.4`
- Android Studio / Android SDK (for Android emulator or APK builds) or Chrome (for Web)

### Step-by-Step Setup
1. **Clone the repository:**
   ```bash
   git clone https://github.com/nivethav25bscit-prog/Demo-App.git
   cd Demo-App
   ```
2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run static analysis:**
   ```bash
   flutter analyze lib test
   ```
4. **Run the application locally:**
   ```bash
   flutter run
   ```
   To run in Chrome:
   ```bash
   flutter run -d chrome
   ```

---

## 7. Android App Build

The Android configuration is located in `android/` with:
- **Application ID / Namespace:** `com.scamora.scamora`
- **App Label:** `Scamora` (`android/app/src/main/AndroidManifest.xml`)
- **Java / Kotlin Target:** Java 17 (`android/app/build.gradle.kts`)

### Run on an Android Emulator
1. Start an Android emulator from Android Studio or list available devices:
   ```bash
   flutter devices
   ```
2. Launch the app on the connected emulator/device:
   ```bash
   flutter run
   ```

### Generate an Android APK
Build a release APK:
```bash
flutter build apk --release
```
The generated APK will be located at:
```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## 8. Project Folder Structure

```text
Demo/
├── android/                        # Android Gradle & Manifest configuration (com.scamora.scamora)
├── lib/
│   ├── data/
│   │   ├── quiz_questions.dart     # 20 scam-awareness quiz questions (5 topics)
│   │   └── scam_categories.dart    # 9 scam categories with warning levels & examples
│   ├── i18n/
│   │   └── app_localizations.dart  # English, Tamil, and Hindi localization strings
│   ├── navigation/
│   │   ├── app_router.dart         # Central AuthStack & AppStack route generator
│   │   └── app_routes.dart         # Named route constants
│   ├── screens/                    # All 14 UI screens (Welcome, Auth, Dashboard, Quiz, etc.)
│   ├── services/                   # Local auth, bookmarks, learning progress, and reminders
│   ├── theme/
│   │   └── theme.dart              # Official Scamora Material 3 dark theme & tokens
│   ├── utils/
│   │   ├── message_analyzer.dart   # Rule-based suspicious message/link analyzer
│   │   └── validation.dart         # Form input validation helpers
│   ├── widgets/                    # Shared buttons, text fields, progress card, state views
│   └── main.dart                   # App entry point & session-based Auth/App stack switcher
├── src/                            # Companion JS modules (theme, validation, data, i18n, AsyncStorage)
├── test/
│   └── widget_test.dart            # Unit and widget tests for Scamora screens & services
├── web/                            # Web launcher icons, manifest, and index.html
├── pubspec.yaml                    # Flutter package configuration & dependencies
└── README.md                       # Project documentation
```

---

## 9. GitHub Integration

- **Repository URL:** `https://github.com/nivethav25bscit-prog/Demo-App.git`
- **Default Branch:** `main`

### Common Git Commands
```bash
# Clone repository
git clone https://github.com/nivethav25bscit-prog/Demo-App.git

# Check status and current branch
git status

# Stage, commit, and push changes to main
git add .
git commit -m "Describe your change"
git push origin main
```

---

## 10. Screenshots

> Add real application screenshots in `assets/screenshots/` and link them below:

| Welcome & Auth | Dashboard & Categories | Scam Details & Quiz | Checker & Emergency |
|---|---|---|---|
| ![Welcome Screen](assets/screenshots/01-welcome.png) | ![Dashboard](assets/screenshots/02-dashboard.png) | ![Quiz Screen](assets/screenshots/03-quiz.png) | ![Emergency Screen](assets/screenshots/04-emergency.png) |

---

## 11. Future Enhancements

- Persist Flutter user sessions, quiz history, and bookmarks to on-device storage (e.g., `shared_preferences` or `sqflite`).
- Integrate real-time push notifications / scheduled local notifications (`flutter_local_notifications`) for daily safety reminders.
- Add full screen-by-screen translations for all scam category descriptions and quiz questions in Tamil and Hindi.
- Connect a verified backend API for dynamic scam alerts and live phishing URL reputation checks.
- Add direct one-tap dialer (`1930`) and external browser launch (`cybercrime.gov.in`) via `url_launcher`.

---

## 12. Contributing & License

### Contributing
Contributions are welcome! To contribute:
1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/your-feature`).
3. Commit your changes with clear messages (`git commit -m "Add your feature"`).
4. Push to your branch and open a Pull Request against `main`.

### License
This project is created for educational and legal-awareness purposes. You may adapt and extend it under the MIT License (or your institution's project guidelines).
