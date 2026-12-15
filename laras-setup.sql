-- ============================================================
-- Dompet Laras: setup database Supabase (boleh di project yang sama dengan Bima Finance)
-- Jalankan SEKALI di Supabase -> SQL Editor -> New query -> Run
-- ============================================================

-- 1) Tabel data utama: 1 baris per akun, berisi seluruh data aplikasi
create table if not exists public.laras_state (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb       not null,
  version    bigint      not null default 1,
  updated_at timestamptz not null default now(),
  device     text
);

-- 2) Riwayat versi (cadangan otomatis di server, maksimal 1 per jam, simpan 100 terakhir)
create table if not exists public.laras_history (
  id       bigserial primary key,
  user_id  uuid        not null references auth.users(id) on delete cascade,
  data     jsonb       not null,
  version  bigint,
  device   text,
  saved_at timestamptz not null default now()
);
create index if not exists laras_history_user_idx on public.laras_history (user_id, id desc);

-- 3) Keamanan: setiap akun HANYA bisa membaca/mengubah datanya sendiri
alter table public.laras_state   enable row level security;
alter table public.laras_history enable row level security;

drop policy if exists "laras_state_select" on public.laras_state;
drop policy if exists "laras_state_insert" on public.laras_state;
drop policy if exists "laras_state_update" on public.laras_state;
drop policy if exists "laras_history_select" on public.laras_history;

create policy "laras_state_select" on public.laras_state
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "laras_state_insert" on public.laras_state
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "laras_state_update" on public.laras_state
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "laras_history_select" on public.laras_history
  for select to authenticated using ((select auth.uid()) = user_id);

-- 3b) Izin akses API: hanya untuk pengguna yang sudah login (bukan pengunjung anonim)
grant usage on schema public to authenticated;
grant select, insert, update on public.laras_state to authenticated;
grant select on public.laras_history to authenticated;
revoke all on public.laras_state from anon;
revoke all on public.laras_history from anon;

-- 4) Simpan versi lama otomatis setiap kali data diperbarui
create or replace function public.laras_keep_history()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not exists (
    select 1 from public.laras_history
    where user_id = old.user_id and saved_at > now() - interval '1 hour'
  ) then
    insert into public.laras_history (user_id, data, version, device)
    values (old.user_id, old.data, old.version, old.device);
    delete from public.laras_history
    where user_id = old.user_id
      and id not in (
        select id from public.laras_history
        where user_id = old.user_id
        order by id desc
        limit 100
      );
  end if;
  return new;
end;
$$;

drop trigger if exists laras_state_history on public.laras_state;
create trigger laras_state_history
  before update on public.laras_state
  for each row execute function public.laras_keep_history();
