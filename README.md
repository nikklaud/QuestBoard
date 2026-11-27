<div align="center">

<img src="assets/logo/logo.png" alt="Quest Board Logo" width="120" />

# ⚔️ Quest Board

**A collaborative tabletop RPG campaign, custom calendar, and quest management companion app built with Flutter and Firebase.**

[![Flutter](https://img.shields.io/badge/Flutter-3.47+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.13+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com)
[![Localization](https://img.shields.io/badge/Languages-EN%20%7C%20RU-6750A4?style=for-the-badge)](lib/l10n)
[![CI](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](.github/workflows/test.yml)

</div>

---

## 📖 Overview

**Quest Board** is designed for Game Masters and tabletop RPG players running custom worlds or classic campaigns. It brings together campaign organization, player invitations, custom in-world calendars, quest timelines, and party rosters—all synchronized in real time via Cloud Firestore.

---

## ✨ Key Features

- 🏰 **Campaign Management**
  - Create and manage campaigns as a **Game Master** (owner) or join as a **Player**.
  - Instant party invitations via **QR code** (`qr_flutter` / `mobile_scanner`) or shareable invite codes, with manual entry fallback.
  - Role-based access enforced by [Firestore Security Rules](firestore.rules): owners manage campaigns, quests, and heroes; players get read-only campaign access.

- 🗓️ **Custom World Calendars**
  - Define unique in-game calendars with custom month names, arbitrary month lengths, and custom days of the week.
  - Interactive calendar grid displaying single-day and multi-day quests across repeating calendar cycles.

- 📜 **Quest Tracking**
  - Log quests with titles, descriptions, start/end dates, and assigned party heroes.
  - Inspect daily quest lists and monthly event previews right from the calendar.

- 🛡️ **Hero & Party Roster**
  - Track party characters and link them to players within each campaign.

- 🌐 **Localization & Themes**
  - Full **English** and **Russian** UI localization (`flutter_localizations` + `gen-l10n`) with persistent language selection and system locale detection.
  - Material 3 **Light** and **Dark** themes saved locally via `SharedPreferences`.

- 🔒 **Authentication & Account Security**
  - Email/Password authentication with Firebase Auth and startup session routing (`/splash` → `/` or `/login`).
  - Granular Firestore rules separating private user profiles (`users`) from public nicknames (`publicProfiles`).
  - In-app **Account Deletion** with password re-authentication and automated batched cleanup of owned campaigns, quests, heroes, and invite codes.

---

## 🏗️ Architecture & Tech Stack

The project follows a **Feature-First** architecture (`bloc`/`cubit`, `data/model/`, `data/repo/`, `view/`); see [ARCHITECTURE.md](ARCHITECTURE.md) for conventions.

```mermaid
flowchart TD
    UI["Flutter UI (Pages / Sheets / Widgets)"] --> State["State Management (AuthBloc, ThemeCubit, LocaleCubit, Feature Cubits)"]
    State --> Repos["Repositories (Auth, Campaign, Quest, Hero, Settings)"]
    Repos --> DI["Service Locator (GetIt)"]
    Repos --> Backend["Firebase (Auth & Cloud Firestore)"]
    State --> Router["Navigation (GoRouter + Auth Redirects)"]
    State --> Log["Logging (Talker)"]
```

| Layer | Package / Tool | Purpose |
|---|---|---|
| **Framework** | `flutter` | Cross-platform mobile UI (Android & iOS) |
| **State Management** | `flutter_bloc`, `equatable` | Predictable BLoC & Cubit state management |
| **Dependency Injection** | `get_it` | Service locator for repositories & logger |
| **Routing** | `go_router` | Declarative routing and auth redirect guards |
| **Backend** | `firebase_auth`, `cloud_firestore` | Authentication & real-time cloud database |
| **Localization** | `flutter_localizations`, `intl` | EN / RU ARB translations (`l10n.yaml`) |
| **QR & Links** | `qr_flutter`, `mobile_scanner`, `url_launcher` | Invite QR generation/scanning & external links |
| **Preferences & Logs** | `shared_preferences`, `talker_flutter` | Local theme/locale persistence & diagnostics |

---

## 📂 Project Structure

```text
lib/
├── auth/                    # Authentication (AuthBloc, AppUser, AuthRepo, Login/Registration pages)
├── campaign_detail/         # Campaign workspace (Calendar, Quests, Heroes roster, CampaignDetailCubit)
├── campaign_list/           # Dashboard (Owned & Joined campaigns, Create/Edit/Invite/QR sheets)
├── l10n/                    # Localization ARB files (EN/RU) and generated delegates
├── settings/                # App settings (ThemeCubit, LocaleCubit, SettingsPage, Account deletion)
├── theme/                   # Material 3 lightTheme and darkTheme
├── firebase_options.dart    # FlutterFire configuration
├── legal_links.dart         # Privacy Policy launcher helper
├── main.dart                # App entrypoint and GetIt DI setup
└── router.dart              # GoRouter configuration and auth redirect guard

test/
├── calendar/                # Month offset and quest cell placement tests
├── models/                  # Model serialization & date parsing tests
├── router/                  # Auth redirect guard unit tests
└── settings/                # SettingsPage, language switch, and account deletion widget tests
```

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: `^3.47.4` (Dart `^3.13.3`)
- **Firebase Project**: Configured with Email/Password Auth and Cloud Firestore (`dndquestboard` by default)

### Setup & Run

```bash
# 1. Clone the repository
git clone https://github.com/nikklaud/QuestBoard.git
cd QuestBoard

# 2. Install dependencies and generate localizations
flutter pub get
flutter gen-l10n

# 3. Run the app on an Android/iOS device or emulator
flutter run
```

### Firebase & Release Setup

- Re-configure Firebase if needed: `flutterfire configure`
- Deploy Firestore security rules: `firebase deploy --only firestore:rules`
- Build Android release App Bundle (requires `android/key.properties`):
  ```bash
  flutter build appbundle --release
  ```

---

## 🧪 Testing & CI

Every push and pull request runs automated checks via **GitHub Actions** ([`.github/workflows/test.yml`](.github/workflows/test.yml)):

```bash
# Verify formatting
dart format --output=none --set-exit-if-changed .

# Run static analysis
flutter analyze

# Run all unit and widget tests
flutter test
```

---

## 📄 Privacy

- [Privacy Policy & Account Deletion](https://plucky-girdle-85e.notion.site/Quest-Board-Privacy-Policy-Account-Deletion-425628cfc3a380d99a67d8558b674215)
