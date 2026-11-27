# AGENTS.md

## Commands

- `flutter analyze` - Static analysis (linter)
- `flutter test` - Run unit and widget tests
- `flutter run` - Run app (requires emulator/device)
- `dart format .` - Format code (`dart format --output=none --set-exit-if-changed .` in CI)
- `flutter pub get` - Install dependencies
- `firebase deploy --only firestore:rules` - Deploy Firestore security rules (`firestore.rules`)

## Firebase

- Project: `dndquestboard`
- Configured via FlutterFire CLI (`firebase.json`, `lib/firebase_options.dart`)
- Platforms: Android, iOS (web/macos/windows/linux unsupported)
- Re-run `flutterfire configure` if adding platforms
- Services: Firebase Auth (Email/Password), Cloud Firestore (`firestore.rules`: `users`, `publicProfiles`, `campaigns`, `campaignInvites`, `quests`, `heroes`)

## Architecture

- **Pattern**: Feature-first (`bloc`/`cubit`, `data/model/`, `data/repo/`, `view/`); see `ARCHITECTURE.md`
- **State**: `flutter_bloc`
  - Global (`lib/main.dart`): `AuthBloc`, `ThemeCubit`
  - Feature-local: `CampaignListCubit`, `CreateCampaignCubit`, `JoinCampaignCubit`, `CampaignDetailCubit`
- **DI**: `GetIt` (registered in `lib/main.dart`: `AbstractAuthRepo`, `AbstractCampaignRepo`, `AbstractQuestRepo`, `AbstractHeroRepo`, `SharedPreferences`, `AbstractSettingsRepo`, `Talker`)
- **Routing**: `go_router` (routes and auth redirect guard in `lib/router.dart`: `/`, `/login`, `/registration`, `/settings`, `/campaign/:id/calendar`, `/campaign/:id/heroes`)
- **Logging**: `talker_flutter`

## Structure

- `lib/auth/` - Authentication (`AuthBloc`, login, registration, `AppUser`, `AuthRepo`)
- `lib/campaign_list/` - Campaign CRUD (owner/player lists, create/edit with custom calendar months & weekdays, join via code/QR, invite sheet)
- `lib/campaign_detail/` - Campaign detail (custom calendar with single/multi-day quests, heroes roster, quest & hero CRUD)
- `lib/settings/` - Settings (theme switching via `SharedPreferences`, account deletion)
- `lib/theme/` - Material 3 `lightTheme` and `darkTheme`
- `test/` - Unit and widget tests (`calendar/`, `models/`, `settings/`)
- `assets/logo/` - App icon assets
- `.github/workflows/test.yml` - CI pipeline (pub get, format check, analyze, test)