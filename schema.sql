-- ARC V9 Online schema
-- Run this entire file in Supabase SQL Editor.
create table if not exists public.arc_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'ARC Member',
  created_at timestamptz not null default now()
);
create table if not exists public.arc_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create table if not exists public.arc_leaderboard_entries (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'ARC Member',
  xp integer not null default 0 check (xp >= 0),
  updated_at timestamptz not null default now()
);
alter table public.arc_profiles enable row level security;
alter table public.arc_user_data enable row level security;
alter table public.arc_leaderboard_entries enable row level security;
drop policy if exists "profiles readable by authenticated users" on public.arc_profiles;
create policy "profiles readable by authenticated users" on public.arc_profiles for select to authenticated using (true);
drop policy if exists "profile owner can insert own profile" on public.arc_profiles;
create policy "profile owner can insert own profile" on public.arc_profiles for insert to authenticated with check (auth.uid() = id);
drop policy if exists "profile owner can update own profile" on public.arc_profiles;
create policy "profile owner can update own profile" on public.arc_profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
drop policy if exists "owner can read own ARC data" on public.arc_user_data;
create policy "owner can read own ARC data" on public.arc_user_data for select to authenticated using (auth.uid() = user_id);
drop policy if exists "owner can insert own ARC data" on public.arc_user_data;
create policy "owner can insert own ARC data" on public.arc_user_data for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "owner can update own ARC data" on public.arc_user_data;
create policy "owner can update own ARC data" on public.arc_user_data for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "leaderboard readable by authenticated users" on public.arc_leaderboard_entries;
create policy "leaderboard readable by authenticated users" on public.arc_leaderboard_entries for select to authenticated using (true);
drop policy if exists "users can insert own leaderboard row" on public.arc_leaderboard_entries;
create policy "users can insert own leaderboard row" on public.arc_leaderboard_entries for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "users can update own leaderboard row" on public.arc_leaderboard_entries;
create policy "users can update own leaderboard row" on public.arc_leaderboard_entries for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
