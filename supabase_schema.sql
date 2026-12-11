-- Run this SQL script once in your Supabase Dashboard -> SQL Editor

-- 1. Real-Time State Sync Store (Synchronizes Settings, Banners, Tasks, Spins, Notifications & Chats across all devices)
create table if not exists public.app_kv_store (
  store_key text primary key,
  store_value text not null,
  updated_at timestamptz not null default now()
);

-- 2. Structured Users Table
create table if not exists public.platform_users (
  phone text primary key,
  invite_code text,
  invited_by text,
  balance numeric(12, 2) default 0.00,
  earnings numeric(12, 2) default 0.00,
  blocked boolean default false,
  created_at_label text,
  updated_at timestamptz not null default now()
);

-- 3. Structured Recharge Requests Table
create table if not exists public.recharge_requests (
  id text primary key,
  phone text not null,
  amount numeric(12, 2) not null,
  method text,
  sender_info text,
  tx_ref text,
  status text default 'pending',
  created_time text,
  updated_at timestamptz not null default now()
);

-- 4. Structured Withdrawal Requests Table
create table if not exists public.withdrawal_requests (
  id text primary key,
  phone text not null,
  amount numeric(12, 2) not null,
  payment_method text,
  account_number text,
  status text default 'pending',
  created_time text,
  updated_at timestamptz not null default now()
);

-- Enable Row Level Security with public anon policies for static GitHub Pages client access
alter table public.app_kv_store enable row level security;
alter table public.platform_users enable row level security;
alter table public.recharge_requests enable row level security;
alter table public.withdrawal_requests enable row level security;

drop policy if exists "Public full access app_kv_store" on public.app_kv_store;
create policy "Public full access app_kv_store" on public.app_kv_store for all using (true) with check (true);

drop policy if exists "Public full access platform_users" on public.platform_users;
create policy "Public full access platform_users" on public.platform_users for all using (true) with check (true);

drop policy if exists "Public full access recharge_requests" on public.recharge_requests;
create policy "Public full access recharge_requests" on public.recharge_requests for all using (true) with check (true);

drop policy if exists "Public full access withdrawal_requests" on public.withdrawal_requests;
create policy "Public full access withdrawal_requests" on public.withdrawal_requests for all using (true) with check (true);
