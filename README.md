# Dating App — Home Screen Assignment

A Flutter clone of the provided Home Screen recording: swipeable profile
cards, expandable profile detail, a compliment bottom sheet + full
"Compliment Ideas" page, notifications, chat list, and chat detail —
plus a bottom nav (Home / Date Now / Admirers / Chat / Events).

Home screen data comes live from `https://randomuser.me/api/?results=20`.
All other screens are UI-only with working navigation, as required.

## Architecture

Clean Architecture + MVVM-style separation, with Bloc as the state
management / "ViewModel" layer:

```
lib/
  core/            # colors, text styles, theme, network client, DI, reusable widgets
  data/            # UserModel (JSON <-> entity), remote data source, repository impl
  domain/          # UserEntity, UserRepository (abstract), GetUsersUseCase
  presentation/
    bloc/home/     # HomeBloc, HomeEvent, HomeState (loading / loaded / error)
    screens/       # home, chat, notifications, date_now, admirers, events, menu, root
    widgets/       # shared top app bar etc.
```

Data flow: `UI -> Bloc -> UseCase -> Repository (interface) -> RemoteDataSource -> Dio -> randomuser.me`.
Screens only ever depend on the `HomeBloc` and domain `UserEntity` —
never on Dio or JSON directly — so the data source could be swapped
without touching any UI code.

**Loading / Error / Pull-to-refresh:** `HomeBloc` emits `HomeLoading`,
`HomeLoaded`, `HomeError`. The Home screen shows a shimmer placeholder
while loading, a retry view on failure (`AppErrorView`), and wraps the
card stack in a `RefreshIndicator` that dispatches `HomeRefreshRequested`.

## IMPORTANT — one-time setup before you can build

This project ships **only the `lib/` Dart source, `pubspec.yaml`, and
tests** — it does not include the generated `android/`, `ios/`, `web/`,
etc. platform folders, since those are large, machine-generated, and
regenerated automatically by the Flutter CLI. You must generate them
once, on your machine, like this:

```bash
# 1. Create a fresh scaffold (this generates android/, ios/, web/, etc.)
flutter create --org com.yourname --project-name dating_app dating_app_scaffold

# 2. Copy this project's source into the scaffold, replacing its defaults
cp -r dating_app/lib/.        dating_app_scaffold/lib/
cp    dating_app/pubspec.yaml dating_app_scaffold/pubspec.yaml
cp -r dating_app/test/.       dating_app_scaffold/test/
cp -r dating_app/assets       dating_app_scaffold/assets 2>/dev/null || true
cp    dating_app/analysis_options.yaml dating_app_scaffold/analysis_options.yaml

cd dating_app_scaffold

# 3. Fetch packages
flutter pub get
```

(Doing it this way — instead of `flutter create .` directly inside this
folder — avoids the CLI asking to overwrite files and guarantees a
clean platform scaffold.)

## Run

```bash
flutter run
```

## Build the APK (deliverable #2)

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## Run tests

```bash
flutter test
```

## Push to GitHub (deliverable #3)

```bash
git init
git add .
git commit -m "Home screen clone: Clean Architecture + Bloc + randomuser.me"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```

Make sure your `.gitignore` (included) keeps `build/`, `.dart_tool/`,
and platform build artifacts out of the repo.

## Screen recording demo (deliverable #4)

Once `flutter run` is working on a device/emulator, record your screen
doing: app launch → swipe a couple of cards (left/right) → tap a card
to open the profile detail scroll → tap the rose to open the compliment
sheet → tap "Try" to open Compliment Ideas → pick one → send → land in
chat → back out → open Notifications → open the Chat tab → open a chat
thread → try the other bottom nav tabs.

## Notes on API data usage

`UserModel.fromJson` (in `lib/data/models/user_model.dart`) maps every
field randomuser.me actually provides (name, age, gender, location,
photos, email, phone, dates) directly, and **deterministically derives**
the dating-app-specific display fields the raw API doesn't have (match %,
trust %, reply time, height, profession, relationship goal, distance) from
each user's stable id — so a given profile always looks the same across
rebuilds/refreshes instead of re-randomizing every frame.
