-- PromptVerse Database Schema
-- Run this in your Supabase SQL Editor

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Profiles (extends auth.users)
create table public.profiles (
  id uuid references auth.users on delete cascade primary key,
  full_name text,
  username text unique,
  avatar_url text,
  bio text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Prompts (library + user saved)
create table public.prompts (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete set null,
  title text not null,
  content text not null,
  category text,
  tags text[] default '{}',
  is_public boolean default false,
  is_official boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Prompt Reviews (history of reviews)
create table public.prompt_reviews (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  original_prompt text not null,
  score numeric(3,1),
  strengths text[],
  weaknesses text[],
  rewritten_prompt text,
  tips text[],
  created_at timestamptz default now()
);

-- Daily Challenges
create table public.challenges (
  id uuid default uuid_generate_v4() primary key,
  day_number integer not null,
  title text not null,
  description text not null,
  difficulty text check (difficulty in ('Beginner', 'Intermediate', 'Advanced')),
  xp integer default 50,
  example text,
  active_date date,
  created_at timestamptz default now()
);

-- User Challenge Completions
create table public.challenge_completions (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  challenge_id uuid references public.challenges(id) on delete cascade not null,
  user_prompt text,
  completed_at timestamptz default now(),
  unique(user_id, challenge_id)
);

-- Certificates
create table public.certificates (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  title text not null,
  description text,
  issued_at timestamptz default now(),
  certificate_url text
);

-- Blog posts (simple)
create table public.posts (
  id uuid default uuid_generate_v4() primary key,
  slug text unique not null,
  title text not null,
  excerpt text,
  content text not null,
  category text,
  published boolean default false,
  published_at timestamptz,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- RLS Policies
alter table public.profiles enable row level security;
alter table public.prompts enable row level security;
alter table public.prompt_reviews enable row level security;
alter table public.challenges enable row level security;
alter table public.challenge_completions enable row level security;
alter table public.certificates enable row level security;
alter table public.posts enable row level security;

-- Profiles policies
create policy "Public profiles are viewable by everyone"
  on public.profiles for select using (true);

create policy "Users can update own profile"
  on public.profiles for update using (auth.uid() = id);

-- Prompts policies
create policy "Public prompts are viewable by everyone"
  on public.prompts for select using (is_public = true or is_official = true or auth.uid() = user_id);

create policy "Users can insert own prompts"
  on public.prompts for insert with check (auth.uid() = user_id);

create policy "Users can update own prompts"
  on public.prompts for update using (auth.uid() = user_id);

-- Reviews policies
create policy "Users can view own reviews"
  on public.prompt_reviews for select using (auth.uid() = user_id);

create policy "Users can insert own reviews"
  on public.prompt_reviews for insert with check (auth.uid() = user_id);

-- Challenges are public
create policy "Challenges are viewable by everyone"
  on public.challenges for select using (true);

-- Completions
create policy "Users can view own completions"
  on public.challenge_completions for select using (auth.uid() = user_id);

create policy "Users can insert own completions"
  on public.challenge_completions for insert with check (auth.uid() = user_id);

-- Certificates
create policy "Users can view own certificates"
  on public.certificates for select using (auth.uid() = user_id);

-- Posts
create policy "Published posts are public"
  on public.posts for select using (published = true);

-- Function to create profile on signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, full_name, username)
  values (
    new.id,
    new.raw_user_meta_data->>'full_name',
    new.raw_user_meta_data->>'username'
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
