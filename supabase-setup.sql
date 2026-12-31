-- Jalankan skrip ini di SQL Editor dashboard Supabase Anda

create table if not exists public.items (
  sku text primary key,
  barcode text not null default '',
  nama text not null,
  awal integer not null default 0,
  masuk integer not null default 0,
  keluar integer not null default 0,
  min integer not null default 10,
  updated_at timestamptz not null default now()
);

create table if not exists public.transactions (
  id bigint generated always as identity primary key,
  waktu text not null,
  sku text not null references public.items(sku) on delete cascade,
  nama text not null,
  jenis text not null check (jenis in ('masuk', 'keluar')),
  qty integer not null check (qty > 0),
  note text not null default '',
  created_at timestamptz not null default now()
);

alter table public.items enable row level security;
alter table public.transactions enable row level security;

drop policy if exists "anon_all_items" on public.items;
drop policy if exists "anon_all_transactions" on public.transactions;
drop policy if exists "auth_all_items" on public.items;
drop policy if exists "auth_all_transactions" on public.transactions;

create policy "auth_all_items" on public.items
  for all to authenticated using (true) with check (true);

create policy "auth_all_transactions" on public.transactions
  for all to authenticated using (true) with check (true);

-- Aktifkan Realtime untuk kedua tabel melalui menu Database > Replication di dashboard Supabase.
