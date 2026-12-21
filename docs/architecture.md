# AUREV AI — MVP architecture

## Runtime

- Android client: Flutter UI, local notification presentation, voice/text capture, and confirmation UX.
- Backend: Supabase Auth, Postgres with Row Level Security, Edge Functions, and scheduled jobs.
- Agent orchestrator: server-side intent parsing, policy checks, tool selection, and structured action proposals.
- Provider adapters: one adapter per approved official API. OAuth tokens stay server-side and encrypted.

## Safety model

1. Parse the user's request into a typed intent.
2. Resolve the exact provider, account, resource, and requested operation.
3. Check scopes, user ownership, and provider capability.
4. Read operations can proceed within granted scopes.
5. Send, publish, delete, share, and calendar mutations create an approval request.
6. Execute only after explicit approval; record the outcome in `agent_activity`.
7. Support disconnect/revoke and automation pause at any time.

## MVP delivery order

1. Flutter shell and navigation.
2. Supabase Auth, profile, RLS, and secure server configuration.
3. Gmail read + draft, Calendar read + event proposal, Drive search.
4. Approval queue and immutable activity history.
5. Scheduled automation runner and push notifications.
6. Social publishing through approved provider APIs and per-platform capability checks.
7. Voice, analytics, and additional connectors.

## Provider constraints

There is no universal API that grants access to every consumer app. Provider scopes, app review, business-account requirements, rate limits, and available operations vary. Use official APIs and OAuth only. When an API does not support an operation, show a clear limitation and offer a user-guided handoff.
