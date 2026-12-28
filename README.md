# Waysim

Travel eSIM app for iOS and Android. Customers pick a destination, buy a data plan, install the eSIM on their phone and top it up later, all from one app.

## Install

- [App Store](https://apps.apple.com/us/app/waysim/id6826612017)
- [Google Play](https://play.google.com/store/apps/details?id=com.waysim.app)
- [GitHub Release v1.0.2](https://github.com/Dadebay/Waysim/releases/tag/v1.0.2) is a source snapshot of build 7. It contains no installable APK or IPA. Store build numbers may differ from the repository version.

## What the app does

- **Browse and search** destinations and data plans, with prices in the customer's currency.
- **Buy a plan** from the in-app balance, which is topped up through the App Store or Google Play (RevenueCat).
- **Install the eSIM**: one tap on iPhones that support it, otherwise by scanning a QR code. The app checks whether the device supports eSIM before checkout.
- **My eSIMs**: usage, validity and top-up of an existing eSIM.
- **Account**: sign in with an e-mail code, or keep using the app as a guest. Order history, referral link, notification settings, account deletion.
- **Support chat** and legal pages.
- **Push notifications** for eSIM and order updates.
- **Languages**: 19, listed in `lib/core/localization/app_language.dart`. The app opens in the phone's language, or in English if it is not supported.

## How it works

The app talks only to the Waysim backend. The backend handles orders, payments and the eSIM supplier, so the app never contacts a supplier directly and holds no supplier keys.

Sign-in gives the app an access token and a refresh token, kept in the system keychain (Keychain on iOS, Keystore on Android). An expired access token is renewed automatically and the failed request is repeated. If renewing fails, the session is cleared and the sign-in screen is shown.

## Project structure

```
lib/
  app/        app shell, routing, startup gates (connection, forced update)
  core/       network, storage, theme, localization, shared widgets, services
  features/   one folder per feature: auth, catalog, purchase, esim, wallet,
              profile, referral, support, notification, legal, config, home
  l10n/       translation files (arb) and generated localizations
  mock/       in-memory backend for development and tests
test/         unit and widget tests
integration_test/
```

Each feature is split into `data` (API and storage), `domain` (entities and repository interfaces) and `presentation` (cubits and screens).

Main tools: Flutter, BLoC/Cubit for state, `go_router` for navigation, `dio` for networking, `get_it` for dependency injection, Firebase (push, crash reports, App Check).

## Running

Requirements: Flutter 3.47 or newer (Dart 3.12).

```bash
flutter pub get
flutter run
```

Build settings are passed with `--dart-define`:

| Name | Meaning |
| --- | --- |
| `FLAVOR` | `dev` (default), `staging` or `prod` |
| `API_BASE_URL` | Backend root. Release builds accept `https://` only |
| `USE_MOCK_API` | `true` runs against the in-memory backend. Ignored in release builds |
| `FIREBASE` | `false` starts the app without Firebase |

Run the app without a backend:

```bash
flutter run --dart-define=USE_MOCK_API=true
```

## Tests

```bash
flutter analyze
flutter test
```

## Release

Build the signed Android App Bundle from the project root with Flutter:

```bash
flutter build appbundle --release --dart-define=FLAVOR=prod --dart-define=API_BASE_URL=https://api.waysim.co
```

The AAB is written to `build/app/outputs/bundle/release/app-release.aab`. Release signing reads the external `waysimSigningProperties` path from `~/.gradle/gradle.properties` (or `android/key.properties` as a fallback); both the properties file and keystore stay outside Git. Use the Flutter command instead of Android Studio's direct **Generate Signed Bundle** Gradle action: Flutter regenerates `GeneratedPluginRegistrant.java` for release, excluding development-only plugins such as `integration_test` and `flutter_native_splash`. A direct Gradle build after a debug run can compile a stale registrant and fail with missing plugin classes.

iOS builds go through Xcode or `flutter build ipa` with `FLAVOR=prod`.
