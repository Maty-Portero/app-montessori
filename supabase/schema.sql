-- Esquema para Supabase (Postgres). Pegar en: SQL Editor > New query > Run.
-- Modelo: secciones (subáreas) -> actividades; alumnos -> registros (uno por alumno y actividad).

create table public.sections (
  id uuid primary key default gen_random_uuid(),
  program text not null check (program in ('ci','cn')),  -- ci = Comunidad Infantil, cn = Casa de Niños
  area text not null default '',                          -- ej. 'CASA DE NIÑOS · SENSORIAL'
  name text not null,
  note text,
  position int not null default 0,
  archived boolean not null default false
);

create table public.items (
  id text primary key,                                    -- ids de la app: 'ci001', 'cn0001', 'gc1', 'i...'
  section_id uuid not null references public.sections(id) on delete cascade,
  name text not null,
  detail text not null default '',
  age text not null default '',                           -- texto libre: '2,5', '1-1,2 a', 'Al entrar'
  position int not null default 0,
  archived boolean not null default false
);

create table public.students (
  id text primary key,                                    -- ids de la app: 's...'
  name text not null,
  birth date,
  created_at timestamptz not null default now()
);

create table public.records (
  student_id text not null references public.students(id) on delete cascade,
  item_id text not null references public.items(id) on delete cascade,
  presented date,                                         -- P
  repeats date[] not null default '{}',                   -- R (varias fechas)
  achieved date,                                          -- L
  comment text not null default '',
  updated_at timestamptz not null default now(),
  primary key (student_id, item_id)
);

-- Seguridad: solo usuarios con sesión iniciada (docentes) pueden leer y escribir.
alter table public.sections enable row level security;
alter table public.items    enable row level security;
alter table public.students enable row level security;
alter table public.records  enable row level security;

create policy "docentes" on public.sections for all to authenticated using (true) with check (true);
create policy "docentes" on public.items    for all to authenticated using (true) with check (true);
create policy "docentes" on public.students for all to authenticated using (true) with check (true);
create policy "docentes" on public.records  for all to authenticated using (true) with check (true);
-- Más adelante se pueden afinar (por sala, por rol de docente o directivo).
