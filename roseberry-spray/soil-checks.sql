-- Two new tables for the Soil tab. Nothing existing is changed.
create table if not exists public.soil_checks (
  id text primary key, "Date" date not null, "Block" text not null, "Crop" text,
  "Checked by" text, "Signs" jsonb not null default '[]', "Flags" jsonb not null default '[]',
  created_at timestamptz not null default now()
);
create table if not exists public.soil_spots (
  id text primary key, "Spots" jsonb, "Crop" text, "Start from" date, updated_at timestamptz not null default now()
);
alter table public.soil_checks enable row level security;
alter table public.soil_spots enable row level security;
create policy authenticated_all on public.soil_checks for all to authenticated using (true) with check (true);
create policy authenticated_all on public.soil_spots for all to authenticated using (true) with check (true);
grant select, insert, update, delete on public.soil_checks, public.soil_spots to authenticated;
