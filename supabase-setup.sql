-- TRADING JOURNAL v12: Supabase setup.
-- Run this ONCE: Supabase dashboard > SQL Editor > New query > paste all > Run.
-- Safe to run again later (it will not delete data).

-- 1) Tables -----------------------------------------------------------------
create table if not exists public.profiles (
  id          uuid primary key references auth.users(id) on delete cascade,
  email       text,
  name        text,
  role        text not null default 'user' check (role in ('user','admin')),
  disabled    boolean not null default false,
  pic         text,
  created     timestamptz not null default now(),
  last_login  timestamptz
);
create table if not exists public.journals (
  user_id     uuid primary key references auth.users(id) on delete cascade,
  data        jsonb not null default '{}'::jsonb,
  updated_at  timestamptz not null default now()
);
create table if not exists public.site (
  id    int primary key check (id = 1),
  data  jsonb not null default '{}'::jsonb
);
insert into public.site (id, data) values (1, '{}'::jsonb) on conflict (id) do nothing;

alter table public.profiles enable row level security;
alter table public.journals enable row level security;
alter table public.site     enable row level security;

-- 2) Helper checks ----------------------------------------------------------
create or replace function public.is_admin() returns boolean
language sql security definer stable set search_path = public as
$$ select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin' and not disabled) $$;

create or replace function public.is_active() returns boolean
language sql security definer stable set search_path = public as
$$ select exists (select 1 from public.profiles where id = auth.uid() and not disabled) $$;

-- 3) Access rules -----------------------------------------------------------
drop policy if exists "profiles: read own or admin" on public.profiles;
create policy "profiles: read own or admin" on public.profiles
  for select to authenticated using (id = auth.uid() or public.is_admin());

drop policy if exists "profiles: update own" on public.profiles;
create policy "profiles: update own" on public.profiles
  for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
-- people may only change these columns of their own profile (never role / disabled)
revoke update on public.profiles from authenticated, anon;
grant  update (name, pic, last_login) on public.profiles to authenticated;

drop policy if exists "journals: read own or admin" on public.journals;
create policy "journals: read own or admin" on public.journals
  for select to authenticated using (user_id = auth.uid() or public.is_admin());

drop policy if exists "journals: insert own" on public.journals;
create policy "journals: insert own" on public.journals
  for insert to authenticated with check (user_id = auth.uid() and public.is_active());

drop policy if exists "journals: update own" on public.journals;
create policy "journals: update own" on public.journals
  for update to authenticated using (user_id = auth.uid() and public.is_active())
  with check (user_id = auth.uid() and public.is_active());

drop policy if exists "site: anyone can read" on public.site;
create policy "site: anyone can read" on public.site
  for select to anon, authenticated using (true);

drop policy if exists "site: admin insert" on public.site;
create policy "site: admin insert" on public.site
  for insert to authenticated with check (public.is_admin());

drop policy if exists "site: admin update" on public.site;
create policy "site: admin update" on public.site
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- 4) Admin actions (only admins can run these) ------------------------------
create or replace function public.admin_update_user(uid uuid, new_role text, is_disabled boolean)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Not allowed'; end if;
  if uid = auth.uid() then raise exception 'You cannot change your own role or status'; end if;
  if new_role not in ('user','admin') then raise exception 'Bad role'; end if;
  update public.profiles set role = new_role, disabled = is_disabled where id = uid;
end $$;

create or replace function public.admin_delete_user(uid uuid)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Not allowed'; end if;
  if uid = auth.uid() then raise exception 'You cannot delete yourself'; end if;
  delete from auth.users where id = uid;
end $$;

revoke all on function public.admin_update_user(uuid, text, boolean) from public, anon;
revoke all on function public.admin_delete_user(uuid) from public, anon;
grant execute on function public.admin_update_user(uuid, text, boolean) to authenticated;
grant execute on function public.admin_delete_user(uuid) to authenticated;

-- 5) New sign-ups: make a profile; the FIRST account becomes the admin -------
create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
declare first_user boolean; closed boolean;
begin
  select not exists (select 1 from public.profiles) into first_user;
  select coalesce((select (data->>'signup') = 'false' from public.site where id = 1), false) into closed;
  if closed and not first_user then raise exception 'Sign-ups are closed'; end if;
  insert into public.profiles (id, email, name, role)
  values (new.id, new.email,
          coalesce(nullif(new.raw_user_meta_data->>'name',''), split_part(new.email,'@',1)),
          case when first_user then 'admin' else 'user' end);
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- If you already created an account in the app BEFORE running this file, run this
-- once (replace the email) to create your profile and make yourself admin:
--   insert into public.profiles (id, email, name, role)
--     select id, email, split_part(email,'@',1), 'admin' from auth.users where email = 'you@example.com'
--     on conflict (id) do update set role = 'admin';
