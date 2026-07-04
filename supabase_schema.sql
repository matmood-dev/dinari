-- Enable UUID generation
create extension if not exists "uuid-ossp";

-- Profiles table (auto-created on signup via trigger)
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  email text not null default '',
  avatar_url text,
  currency text not null default 'BHD',
  theme_mode text not null default 'dark',
  language text not null default 'en',
  created_at timestamptz not null default now()
);

-- Transactions table
create table public.transactions (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  amount double precision not null,
  type text not null check (type in ('income', 'expense')),
  category text not null,
  date timestamptz not null default now(),
  note text,
  created_at timestamptz not null default now()
);

-- Index for fast per-user queries
create index idx_transactions_user_id on public.transactions(user_id);

-- Auto-create profile on signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, full_name, email)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    coalesce(new.email, '')
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Row Level Security
alter table public.profiles enable row level security;
alter table public.transactions enable row level security;

-- Backups table
create table public.backups (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references auth.users(id) on delete cascade,
  data jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(user_id)
);

alter table public.backups enable row level security;

create policy "Users can view own backups"
  on public.backups for select
  using (auth.uid() = user_id);

create policy "Users can insert own backups"
  on public.backups for insert
  with check (auth.uid() = user_id);

create policy "Users can update own backups"
  on public.backups for update
  using (auth.uid() = user_id);

-- Profiles: users can only read/update their own
create policy "Users can view own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Users can update own profile"
  on public.profiles for update
  using (auth.uid() = id);

-- Transactions: users can only CRUD their own
create policy "Users can view own transactions"
  on public.transactions for select
  using (auth.uid() = user_id);

create policy "Users can insert own transactions"
  on public.transactions for insert
  with check (auth.uid() = user_id);

create policy "Users can update own transactions"
  on public.transactions for update
  using (auth.uid() = user_id);

create policy "Users can delete own transactions"
  on public.transactions for delete
  using (auth.uid() = user_id);
