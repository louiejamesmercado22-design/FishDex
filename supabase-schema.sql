-- FISHDEX public community schema (Supabase PostgreSQL)
-- Run in Supabase SQL Editor. Review RLS policies before production launch.
create extension if not exists pgcrypto;
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 username text unique not null,
 display_name text not null default 'Angler',
 bio text default '',
 avatar_url text,
 created_at timestamptz not null default now()
);
create table if not exists public.catches (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 species text not null,
 scientific_name text,
 photo_url text,
 weight_kg numeric(8,2),
 length_cm numeric(8,1),
 method text,
 lure text,
 caption text,
 location_label text,
 latitude double precision,
 longitude double precision,
 share_exact_location boolean not null default false,
 created_at timestamptz not null default now(),
 constraint exact_location_pair check ((latitude is null and longitude is null) or (latitude is not null and longitude is not null))
);
create table if not exists public.likes (
 catch_id uuid references public.catches(id) on delete cascade,
 user_id uuid references auth.users(id) on delete cascade,
 created_at timestamptz not null default now(),
 primary key(catch_id,user_id)
);
create table if not exists public.comments (
 id uuid primary key default gen_random_uuid(),
 catch_id uuid not null references public.catches(id) on delete cascade,
 user_id uuid not null references auth.users(id) on delete cascade,
 body text not null check(length(body) between 1 and 1000),
 created_at timestamptz not null default now()
);
create table if not exists public.follows (
 follower_id uuid references auth.users(id) on delete cascade,
 following_id uuid references auth.users(id) on delete cascade,
 created_at timestamptz not null default now(),
 primary key(follower_id,following_id),
 check(follower_id <> following_id)
);
alter table public.profiles enable row level security;
alter table public.catches enable row level security;
alter table public.likes enable row level security;
alter table public.comments enable row level security;
alter table public.follows enable row level security;
create policy "profiles public read" on public.profiles for select using(true);
create policy "users insert own profile" on public.profiles for insert with check(auth.uid()=id);
create policy "users update own profile" on public.profiles for update using(auth.uid()=id) with check(auth.uid()=id);
create policy "public read catches" on public.catches for select using(true);
create policy "users create own catches" on public.catches for insert with check(auth.uid()=user_id);
create policy "users update own catches" on public.catches for update using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "users delete own catches" on public.catches for delete using(auth.uid()=user_id);
create policy "public read likes" on public.likes for select using(true);
create policy "users manage own likes" on public.likes for all using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "public read comments" on public.comments for select using(true);
create policy "users create own comments" on public.comments for insert with check(auth.uid()=user_id);
create policy "users delete own comments" on public.comments for delete using(auth.uid()=user_id);
create policy "public read follows" on public.follows for select using(true);
create policy "users manage own follows" on public.follows for all using(auth.uid()=follower_id) with check(auth.uid()=follower_id);
-- Storage: create a public bucket named 'catch-photos' in Supabase Storage.
-- For production, add storage policies limiting uploads to authenticated users
-- and validate image size/type. Never put a service-role key in a mobile app.
