-- NORI PHONE database schema
create extension if not exists pgcrypto;

create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 brand text,
 category text not null check (category in ('smartphones','accessories')),
 model text,
 condition text not null default 'new' check (condition in ('new','used')),
 price numeric(12,2) null check (price is null or price >= 0),
 price_status text not null default 'normal' check (price_status in ('normal','updating')),
 availability text not null default 'available' check (availability in ('available','unavailable','on_request')),
 description text,
 image_url text,
 specs jsonb not null default '{}'::jsonb,
 featured boolean not null default false,
 published boolean not null default false,
 ram text,
 storage text,
 colors text[] not null default '{}',
 battery_health integer check (battery_health is null or battery_health between 0 and 100),
 store_notes text,
 gallery_urls text[] not null default '{}',
 priority integer not null default 100,
 sold boolean not null default false,
 promotion_price numeric(12,2),
 promotion_starts_at timestamptz,
 promotion_ends_at timestamptz,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index if not exists products_category_idx on public.products(category);
create index if not exists products_published_idx on public.products(published);
create index if not exists products_created_idx on public.products(created_at desc);

create table if not exists public.banners (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 description text,
 image_url text,
 link_url text,
 active boolean not null default false,
 sort_order integer not null default 0,
 starts_at timestamptz,
 ends_at timestamptz,
 created_at timestamptz not null default now()
);

create table if not exists public.categories (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 slug text unique not null,
 active boolean not null default true,
 sort_order integer not null default 0
);

create table if not exists public.store_gallery (
 id uuid primary key default gen_random_uuid(),
 title text,
 image_url text not null,
 category text,
 sort_order integer not null default 0,
 created_at timestamptz not null default now()
);

create table if not exists public.trade_in_inquiries (
 id uuid primary key default gen_random_uuid(),
 customer_name text,
 phone text not null,
 device_brand text,
 device_model text,
 condition_notes text,
 status text not null default 'new',
 created_at timestamptz not null default now()
);

create table if not exists public.repair_inquiries (
 id uuid primary key default gen_random_uuid(),
 customer_name text,
 phone text not null,
 device_model text,
 problem_description text,
 status text not null default 'new',
 created_at timestamptz not null default now()
);

create table if not exists public.contact_inquiries (
 id uuid primary key default gen_random_uuid(),
 customer_name text,
 phone text,
 message text not null,
 created_at timestamptz not null default now()
);

create table if not exists public.store_settings (
 id integer primary key default 1 check (id=1),
 store_name text not null default 'Nori Phone',
 phone text not null default '0540970220',
 whatsapp text not null default '213540970220',
 maps_url text not null default 'https://maps.app.goo.gl/9oGwRFZcAn8C3BK39?g_st=ac',
 address text,
 opening_hours jsonb,
 logo_url text,
 updated_at timestamptz not null default now()
);
insert into public.store_settings(id) values(1) on conflict(id) do nothing;

create table if not exists public.price_history (
 id uuid primary key default gen_random_uuid(),
 product_id uuid references public.products(id) on delete cascade,
 old_price numeric(12,2),
 new_price numeric(12,2),
 changed_at timestamptz not null default now(),
 changed_by uuid
);

create table if not exists public.activity_logs (
 id uuid primary key default gen_random_uuid(),
 actor uuid,
 action text not null,
 entity_type text,
 entity_id text,
 details jsonb,
 created_at timestamptz not null default now()
);

-- Public visitors may read only published products and active banners.
alter table public.products enable row level security;
alter table public.banners enable row level security;
alter table public.categories enable row level security;
alter table public.store_gallery enable row level security;
alter table public.store_settings enable row level security;
alter table public.trade_in_inquiries enable row level security;
alter table public.repair_inquiries enable row level security;
alter table public.contact_inquiries enable row level security;
alter table public.price_history enable row level security;
alter table public.activity_logs enable row level security;

drop policy if exists "public read published products" on public.products;
create policy "public read published products" on public.products for select using (published = true);
drop policy if exists "public read active banners" on public.banners;
create policy "public read active banners" on public.banners for select using (active = true and (starts_at is null or starts_at <= now()) and (ends_at is null or ends_at >= now()));
drop policy if exists "public read active categories" on public.categories;
create policy "public read active categories" on public.categories for select using (active = true);
drop policy if exists "public read gallery" on public.store_gallery;
create policy "public read gallery" on public.store_gallery for select using (true);
drop policy if exists "public read store settings" on public.store_settings;
create policy "public read store settings" on public.store_settings for select using (true);

-- Authenticated users can manage catalogue records.
-- In production, restrict this further with an admin-role table/custom JWT claims.
drop policy if exists "authenticated manage products" on public.products;
create policy "authenticated manage products" on public.products for all to authenticated using (true) with check (true);
drop policy if exists "authenticated manage banners" on public.banners;
create policy "authenticated manage banners" on public.banners for all to authenticated using (true) with check (true);
drop policy if exists "authenticated manage categories" on public.categories;
create policy "authenticated manage categories" on public.categories for all to authenticated using (true) with check (true);
drop policy if exists "authenticated manage gallery" on public.store_gallery;
create policy "authenticated manage gallery" on public.store_gallery for all to authenticated using (true) with check (true);
drop policy if exists "authenticated manage settings" on public.store_settings;
create policy "authenticated manage settings" on public.store_settings for all to authenticated using (true) with check (true);

-- Inquiries are private by default; enable admin reads only after role policy setup.
drop policy if exists "authenticated read trade in" on public.trade_in_inquiries;
create policy "authenticated read trade in" on public.trade_in_inquiries for select to authenticated using (true);
drop policy if exists "authenticated read repairs" on public.repair_inquiries;
create policy "authenticated read repairs" on public.repair_inquiries for select to authenticated using (true);
drop policy if exists "authenticated read contacts" on public.contact_inquiries;
create policy "authenticated read contacts" on public.contact_inquiries for select to authenticated using (true);
drop policy if exists "authenticated read price history" on public.price_history;
create policy "authenticated read price history" on public.price_history for select to authenticated using (true);
drop policy if exists "authenticated read logs" on public.activity_logs;
create policy "authenticated read logs" on public.activity_logs for select to authenticated using (true);

-- Public inquiry submission only. No public SELECT or UPDATE/DELETE.
drop policy if exists "public submit trade in" on public.trade_in_inquiries;
create policy "public submit trade in" on public.trade_in_inquiries for insert with check (true);
drop policy if exists "public submit repair" on public.repair_inquiries;
create policy "public submit repair" on public.repair_inquiries for insert with check (true);
drop policy if exists "public submit contact" on public.contact_inquiries;
create policy "public submit contact" on public.contact_inquiries for insert with check (true);

-- Create a private storage bucket for product and store images.
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values ('nori-media','nori-media',true,5242880,array['image/jpeg','image/png','image/webp','image/avif'])
on conflict (id) do nothing;
drop policy if exists "public read nori media" on storage.objects;
create policy "public read nori media" on storage.objects for select using (bucket_id='nori-media');
drop policy if exists "authenticated upload nori media" on storage.objects;
create policy "authenticated upload nori media" on storage.objects for insert to authenticated with check (bucket_id='nori-media');
drop policy if exists "authenticated update nori media" on storage.objects;
create policy "authenticated update nori media" on storage.objects for update to authenticated using (bucket_id='nori-media') with check (bucket_id='nori-media');
drop policy if exists "authenticated delete nori media" on storage.objects;
create policy "authenticated delete nori media" on storage.objects for delete to authenticated using (bucket_id='nori-media');


-- Product detail and merchandising fields (safe to re-run)
alter table public.products add column if not exists ram text;
alter table public.products add column if not exists storage text;
alter table public.products add column if not exists colors text[] not null default '{}';
alter table public.products add column if not exists battery_health integer;
alter table public.products add column if not exists store_notes text;
alter table public.products add column if not exists gallery_urls text[] not null default '{}';
alter table public.products add column if not exists priority integer not null default 100;
alter table public.products add column if not exists sold boolean not null default false;
alter table public.products add column if not exists promotion_price numeric(12,2);
alter table public.products add column if not exists promotion_starts_at timestamptz;
alter table public.products add column if not exists promotion_ends_at timestamptz;
create index if not exists products_priority_idx on public.products(priority, created_at desc);
