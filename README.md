# Alive App

Flutter live-streaming UI built from the supplied mockups with a splash screen,
login screen, home screen, clean feature-first architecture, and Firebase Auth
Google sign-in wiring.

## Structure

- `lib/core`: shared theme, routing, constants, and Firebase config guard.
- `lib/features/splash`: animated Alive logo splash flow.
- `lib/features/auth`: clean architecture auth data, domain, and presentation.
- `lib/features/home`: stream feed UI and reusable live card widgets.
- `assets/images/alive_logo.png`: supplied Alive logo asset.

## Firebase Setup

The app includes `firebase_core`, `firebase_auth`, and `google_sign_in`.
Project-specific Firebase values are intentionally placeholders until you link
your own Firebase project.

1. Install the FlutterFire CLI if needed:

   ```bash
   dart pub global activate flutterfire_cli
   ```

2. From this folder, configure Firebase:

   ```bash
   flutterfire configure
   ```

   Choose the Firebase project and platforms you want. This should replace
   `lib/firebase_options.dart` with real values.

3. In Firebase Console, enable:

   - Authentication
   - Sign-in method
   - Google

4. For Android Google sign-in, add the SHA-1 and SHA-256 fingerprints for your
   debug/release keystores in Firebase Console, then download
   `google-services.json` if you use Gradle-based Google registration.

5. Run:

   ```bash
   flutter pub get
   flutter run
   ```

Until real Firebase values are configured, the UI still runs and the Google
button shows a setup message instead of crashing.
