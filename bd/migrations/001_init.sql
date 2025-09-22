create extension if not exists "uuid-ossp";

create table if not exists users (
  id uuid primary key default uuid_generate_v4(),
  email text unique not null,
  name text,
  role text default 'user',
  created_at timestamptz default now()
);

create table if not exists watchlists (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references users(id),
  name text not null,
  keywords text[] not null,
  sources text[] default '{}',
  is_active boolean default true,
  created_at timestamptz default now()
);

create table if not exists notices (
  id uuid primary key default uuid_generate_v4(),
  source text not null,
  pncp_cnpj_orgao text,
  pncp_ano_compra int,
  pncp_sequencial_compra int,
  title text,
  object text,
  url text,
  uf char(2),
  municipio text,
  modalidade text,
  instrumento_convocatorio text,
  published_at date,
  status text default 'new',
  created_at timestamptz default now()
);

create unique index if not exists uniq_pncp_key
  on notices(source, pncp_cnpj_orgao, pncp_ano_compra, pncp_sequencial_compra);
