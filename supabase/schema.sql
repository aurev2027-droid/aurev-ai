-- AUREV AI MVP schema. Review and run in Supabase SQL editor.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  timezone text not null default 'Asia/Kolkata',
  preferences jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.integration_connections (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  provider text not null,
  status text not null default 'disconnected' check (status in ('pending','connected','expired','revoked','disconnected')),
  granted_scopes text[] not null default '{}',
  provider_account_label text,
  connected_at timestamptz,
  revoked_at timestamptz,
  created_at timestamptz not null default now(),
  unique(user_id, provider)
);
-- OAuth access/refresh tokens MUST be stored in a server-only encrypted secret store,
-- never in this client-readable table.

create table if not exists public.automations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  trigger_config jsonb not null,
  action_config jsonb not null,
  status text not null default 'paused' check (status in ('active','paused','failed')),
  requires_approval boolean not null default true,
  last_run_at timestamptz,
  next_run_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.agent_activity (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  action_type text not null,
  provider text,
  summary text not null,
  status text not null check (status in ('proposed','awaiting_approval','approved','completed','rejected','failed')),
  requires_approval boolean not null default false,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.integration_connections enable row level security;
alter table public.automations enable row level security;
alter table public.agent_activity enable row level security;

create policy "profiles_select_own" on public.profiles for select using (auth.uid() = id);
create policy "profiles_insert_own" on public.profiles for insert with check (auth.uid() = id);
create policy "profiles_update_own" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
create policy "connections_select_own" on public.integration_connections for select using (auth.uid() = user_id);
create policy "automations_manage_own" on public.automations for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "activity_select_own" on public.agent_activity for select using (auth.uid() = user_id);
create policy "activity_insert_own" on public.agent_activity for insert with check (auth.uid() = user_id);
