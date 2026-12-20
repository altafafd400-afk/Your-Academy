# YOUR ACADEMY — Flutter starter

This is the first Flutter UI starter for the academy app.

## Included in this starter
- Aqua / pastel glass-inspired interface
- Home dashboard
- Five subject categories: Physics, Chemistry, Mathematics, Computer Science, Biology
- Nested playlists → chapters → video items
- MCQ practice sample
- Test centre placeholder
- Results page placeholder
- Notifications centre UI
- Admin panel UI outline

## Run locally
1. Install Flutter SDK and Android Studio.
2. Create a Flutter project or use this folder as the project root.
3. Run `flutter pub get`.
4. Run `flutter run`.

## Important: not production-ready yet
The current project is a frontend prototype with sample data. It does NOT yet include:
- Real phone/email/Google authentication
- Backend, database, admin role enforcement or student access expiry
- Real video upload/streaming or protected playback
- Push notification delivery
- Actual test engine and server-side result storage

These require a backend and secure configuration. Do not put private video files or admin credentials into the app bundle.

## Screen capture protection
For Android, add `WindowManager.LayoutParams.FLAG_SECURE` to the Android MainActivity before release. This blocks normal screenshots and screen recording on supported Android devices, but cannot prevent filming the display with another camera. iOS needs its own capture-detection/response implementation and has different platform limitations.
