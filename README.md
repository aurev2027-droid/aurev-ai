# AUREV AI

Privacy-first personal AI assistant for Android, built with Flutter and a premium dark-green interface.

## Interactive MVP foundation
- Five-tab app shell: Home, Assistant, Apps, Automate and Settings.
- Local assistant preview with message composer (not connected to an AI model yet).
- Provider catalogue with honest not-connected states; no fake OAuth success.
- Local workflow draft creation; drafts do not execute.
- Approval-first rules for publishing, sending, deleting and calendar changes.
- Supabase schema foundation in `supabase/schema.sql`.
- GitHub Actions workflow checks Dart analysis, widget tests and builds a debug APK.

## Run locally
1. Install Flutter stable and Android Studio / Android SDK.
2. Clone this repository.
3. If the Android platform folder is missing, run `flutter create --platforms=android --org com.aurev --project-name aurev_ai .`.
4. Run `flutter pub get`.
5. Run `flutter analyze` and `flutter test`.
6. Run `flutter run` on an Android device or emulator.

## CI build
Every push or pull request to `main` runs analysis, widget tests and a debug APK build. The APK is uploaded as a GitHub Actions artifact for 14 days. This is a test build, not a signed Play Store release.

## Backend and integrations
Create a Supabase project and apply `supabase/schema.sql`. Configure authentication, Row Level Security, OAuth callbacks and provider tokens in trusted server-side functions. Every provider requires its own OAuth consent, supported API scopes and sometimes app review. Some services restrict automation; use official APIs and user-guided fallbacks only.

Never commit OAuth secrets, service-role keys, access tokens, passwords or model API keys. Keep secrets on a trusted backend, never in the Android client or this public repository.

## Release status
This repository contains an interactive Flutter UI prototype and backend schema foundation. The assistant response is local preview text, app cards are not connected, and automation drafts do not execute. Android CI has been configured, but its first run must pass before claiming a successful build. A signed release, production backend, provider integrations, privacy policy, Play Console setup and store review are still required. No Play Store publication is claimed.
