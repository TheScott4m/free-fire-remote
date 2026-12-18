-- Execute no SQL Editor do Supabase (projeto gewshonteowxtdrsehcp)
create table if not exists public.remote_sessions (
  hwid text primary key,
  config jsonb not null default '{}'::jsonb,
  telemetry jsonb not null default '{}'::jsonb,
  pending_action text null,
  updated_at timestamptz not null default now()
);

alter table public.remote_sessions enable row level security;

drop policy if exists "remote_sessions_anon_all" on public.remote_sessions;
create policy "remote_sessions_anon_all"
  on public.remote_sessions
  for all
  to anon
  using (true)
  with check (true);
