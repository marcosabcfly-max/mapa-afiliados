-- M.A.P.A. Afiliados — Supabase schema inicial
-- Execute no SQL Editor do seu projeto Supabase.
-- Para uso multiusuário, implemente autenticação e políticas por user_id antes de inserir dados reais.

create extension if not exists pgcrypto;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  platform text not null default 'Ambas',
  category text not null,
  url text,
  price numeric(12,2) default 0,
  "commissionRate" numeric(8,3) default 0,
  sales bigint default 0,
  orders bigint default 0,
  views bigint default 0,
  clicks bigint default 0,
  earned numeric(12,2) default 0,
  videos integer default 0,
  demand integer default 3 check (demand between 0 and 5),
  competition integer default 3 check (competition between 0 and 5),
  profit integer default 3 check (profit between 0 and 5),
  reviews integer default 3 check (reviews between 0 and 5),
  stock integer default 3 check (stock between 0 and 5),
  visual integer default 3 check (visual between 0 and 5),
  hooks integer default 3 check (hooks between 0 and 5),
  offer integer default 3 check (offer between 0 and 5),
  fit integer default 3 check (fit between 0 and 5),
  notes text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists public.competitor_observations (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references public.products(id) on delete cascade,
  platform text not null,
  url text,
  views bigint default 0,
  hook text,
  format text,
  comments text,
  created_at timestamptz default now()
);

create table if not exists public.video_performance (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references public.products(id) on delete cascade,
  platform text not null,
  published_at timestamptz,
  video_url text,
  views bigint default 0,
  clicks bigint default 0,
  orders bigint default 0,
  commission numeric(12,2) default 0,
  hook_type text,
  notes text,
  created_at timestamptz default now()
);

-- MVP single-user / private project setup:
-- Não habilite acesso público irrestrito. Antes de conectar pela chave anon,
-- configure Supabase Auth e políticas RLS por usuário.
alter table public.products enable row level security;
alter table public.competitor_observations enable row level security;
alter table public.video_performance enable row level security;

-- Exemplo de políticas para usuários autenticados: adicione user_id nas tabelas
-- e use auth.uid() nas policies antes de habilitar o acesso multiusuário.
