-- Portal Resmi KKN Kelompok 36 Desa Cihaur
create extension if not exists pgcrypto;

create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text,
 role text not null default 'editor' check (role in ('admin','editor')),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.members (
 id uuid primary key default gen_random_uuid(), name text not null, position text,
 study_program text, bio text, photo_url text, email text, phone text,
 is_published boolean not null default false, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.programs (
 id uuid primary key default gen_random_uuid(), title text not null, slug text unique,
 category text, description text, details text, image_url text, status text default 'Perencanaan',
 start_date date, end_date date, is_published boolean not null default false,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.activities (
 id uuid primary key default gen_random_uuid(), title text not null, category text,
 description text, image_url text, activity_date date, location text,
 is_published boolean not null default false, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.articles (
 id uuid primary key default gen_random_uuid(), title text not null, slug text unique,
 category text, excerpt text, content text, image_url text, author text,
 is_published boolean not null default false, published_at timestamptz,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.galleries (
 id uuid primary key default gen_random_uuid(), title text, category text,
 image_url text, media_type text default 'image' check(media_type in ('image','video')),
 media_url text, caption text, is_published boolean not null default false,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.village_profiles (
 id uuid primary key default gen_random_uuid(), title text not null default 'Profil Desa Cihaur',
 history text, geography text, local_potential text, social_conditions text,
 economy text, education text, religious_facilities text, map_embed_url text,
 official_source text, is_published boolean not null default false,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.statistics (
 id uuid primary key default gen_random_uuid(), label text not null, value integer not null default 0,
 description text, updated_at timestamptz not null default now()
);
create table if not exists public.site_settings (
 id uuid primary key default gen_random_uuid(), setting_key text not null unique,
 setting_value jsonb not null default '{}'::jsonb, updated_at timestamptz not null default now()
);

create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path=public
as $$ select exists(select 1 from public.profiles where id=auth.uid() and role='admin'); $$;

alter table public.profiles enable row level security;
alter table public.members enable row level security;
alter table public.programs enable row level security;
alter table public.activities enable row level security;
alter table public.articles enable row level security;
alter table public.galleries enable row level security;
alter table public.village_profiles enable row level security;
alter table public.statistics enable row level security;
alter table public.site_settings enable row level security;

-- Public can read published content. Only admins can write.
create policy "profiles own read" on public.profiles for select to authenticated using (id=auth.uid() or public.is_admin());
create policy "profiles admin update" on public.profiles for update to authenticated using (public.is_admin()) with check (public.is_admin());

do $$ declare t text; begin
 foreach t in array array['members','programs','activities','articles','galleries','village_profiles'] loop
  execute format('create policy "%s public read" on public.%I for select to anon, authenticated using (is_published = true or public.is_admin())',t,t);
  execute format('create policy "%s admin insert" on public.%I for insert to authenticated with check (public.is_admin())',t,t);
  execute format('create policy "%s admin update" on public.%I for update to authenticated using (public.is_admin()) with check (public.is_admin())',t,t);
  execute format('create policy "%s admin delete" on public.%I for delete to authenticated using (public.is_admin())',t,t);
 end loop;
end $$;
create policy "statistics public read" on public.statistics for select to anon,authenticated using (true);
create policy "statistics admin write" on public.statistics for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "site settings public read" on public.site_settings for select to anon,authenticated using (true);
create policy "site settings admin write" on public.site_settings for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- Storage bucket: create "kkn-media" as public in Supabase Storage.
-- Public read is allowed; uploads/deletes are restricted to admins.
insert into storage.buckets(id,name,public) values('kkn-media','kkn-media',true) on conflict(id) do nothing;
create policy "public view kkn media" on storage.objects for select using (bucket_id='kkn-media');
create policy "admin upload kkn media" on storage.objects for insert to authenticated with check (bucket_id='kkn-media' and public.is_admin());
create policy "admin update kkn media" on storage.objects for update to authenticated using (bucket_id='kkn-media' and public.is_admin()) with check (bucket_id='kkn-media' and public.is_admin());
create policy "admin delete kkn media" on storage.objects for delete to authenticated using (bucket_id='kkn-media' and public.is_admin());

-- After creating the first user in Supabase Authentication, grant admin access:
-- update public.profiles set role='admin' where id='<AUTH_USER_UUID>';
-- Create matching profile row first if needed:
-- insert into public.profiles(id,full_name,role) values('<AUTH_USER_UUID>','Administrator Portal','admin');
