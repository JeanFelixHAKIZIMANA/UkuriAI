-- Run once in Supabase > SQL Editor. Visitors can add a sign-up; only you can read the list.
create table public.interest (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 120),
  email text not null unique check (char_length(email) <= 254 and email = lower(email) and email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  role text not null check (role in ('ai_company','organisation','evaluator','researcher','investor','other')),
  message text check (char_length(message) <= 1000)
);
alter table public.interest enable row level security;
revoke all on public.interest from anon, authenticated;
grant insert (name, email, role, message) on public.interest to anon;
create policy "anyone can register interest" on public.interest for insert to anon with check (true);
