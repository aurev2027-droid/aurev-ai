# AUREV AI

AUREV AI is a privacy-first personal AI assistant for Android. This repository starts the Flutter MVP foundation: a premium dark-green dashboard, modular feature structure, integration boundaries, and a Supabase data model.

## MVP scope

- Flutter Android app shell with dashboard, assistant, connections, automations, and settings navigation.
- Supabase-ready backend architecture for profiles, approved integrations, automations, and audit events.
- Integration adapters are added only for providers with supported official APIs and completed OAuth authorization.
- Sensitive actions (send, publish, delete, and meeting changes) require explicit confirmation.

## Run locally

1. Install Flutter stable and Android Studio / Android SDK.
2. Run `flutter pub get`.
3. Run `flutter run` on an Android device or emulator.
4. Copy `.env.example` to `.env` only when wiring a local configuration loader. Never commit real secrets.

## Backend setup

1. Create a Supabase project.
2. Apply `supabase/schema.sql` in the Supabase SQL editor.
3. Enable Row Level Security and configure the policies before using real user data.
4. Keep provider client secrets and AI model keys on a trusted backend (Supabase Edge Functions or a separate server), never in the Android app.

## Integration reality

AUREV AI cannot connect literally every app with one permission. Each provider needs its own OAuth consent, API access, review/verification where required, and supported scopes. Snapchat, WhatsApp, Instagram, and other platforms have restrictions; unsupported actions must fall back to user-guided workflows, not scraping or security bypasses.

## Current status

This is the first MVP codebase foundation, not a completed production app. OAuth provider setup, backend secrets, model selection, push delivery, platform review, device testing, and production deployment remain implementation milestones.
