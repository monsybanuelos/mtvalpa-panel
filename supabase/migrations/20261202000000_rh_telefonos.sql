-- Registro telefonico de Recursos Humanos (Admin > Recursos Humanos > Registro telefonico)
-- Ejecutar en Supabase: SQL Editor > New query > pegar y Run. Es seguro volver a ejecutarlo.

create table if not exists public.rh_telefonos (
  id             text primary key,
  orden          integer not null default 0,
  no             text not null default '',
  nombre         text not null default '',
  puesto         text not null default '',
  t_personal     text not null default '',
  t_empresa      text not null default '',
  compania       text not null default '',
  ultima_recarga text not null default '',
  expiracion     text not null default '',
  updated_at     timestamptz not null default now()
);

create index if not exists rh_telefonos_orden_idx on public.rh_telefonos (orden);

alter table public.rh_telefonos enable row level security;

-- El panel usa la llave publica (anon), igual que la tabla "clientes".
drop policy if exists "rh_telefonos_anon_all" on public.rh_telefonos;
create policy "rh_telefonos_anon_all" on public.rh_telefonos
  for all to anon, authenticated
  using (true) with check (true);

grant select, insert, update, delete on public.rh_telefonos to anon, authenticated;
