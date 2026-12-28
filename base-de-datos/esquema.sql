-- Esquema de Supabase. Córrelo una vez en SQL Editor, en un proyecto nuevo.
-- ANTES: en la línea «insert into public.members» pon tu correo (en minúsculas) y tu nombre.

-- ===== archivo_privado_inicial =====

create table public.members(
  email text primary key check (email = lower(email)),
  person_id text not null,
  name text,
  role text not null default 'viewer' check (role in ('admin','viewer')),
  created_at timestamptz not null default now()
);
create table public.archive(
  id int primary key default 1 check (id = 1),
  data jsonb not null,
  stamp text,
  updated_at timestamptz not null default now(),
  updated_by text
);
create table public.archive_history(
  id bigserial primary key,
  data jsonb not null,
  stamp text,
  saved_at timestamptz not null default now(),
  saved_by text
);
create table public.suggestions(
  id bigserial primary key,
  author_email text not null default lower(coalesce(auth.jwt()->>'email','')),
  person_id text,
  kind text not null default 'dato',
  message text not null check (length(message) between 1 and 4000),
  payload jsonb,
  status text not null default 'pendiente' check (status in ('pendiente','aprobada','rechazada')),
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);

create or replace function public.my_email() returns text language sql stable as
$$ select lower(coalesce(auth.jwt()->>'email','')) $$;
create or replace function public.is_member() returns boolean language sql stable security definer set search_path = public as
$$ select exists(select 1 from public.members where email = public.my_email()) $$;
create or replace function public.is_admin() returns boolean language sql stable security definer set search_path = public as
$$ select exists(select 1 from public.members where email = public.my_email() and role = 'admin') $$;

-- historial automático: nunca se pierde una versión
create or replace function public.archive_keep_history() returns trigger language plpgsql security definer set search_path = public as
$$ begin
  insert into public.archive_history(data, stamp, saved_by) values (old.data, old.stamp, old.updated_by);
  new.updated_at := now(); new.updated_by := public.my_email();
  return new;
end $$;
create trigger archive_history_trg before update on public.archive for each row execute function public.archive_keep_history();

-- solo correos invitados pueden crear cuenta
create or replace function public.only_invited() returns trigger language plpgsql security definer set search_path = public as
$$ begin
  if not exists(select 1 from public.members where email = lower(new.email)) then
    raise exception 'Este correo no está invitado al archivo familiar';
  end if;
  return new;
end $$;
create trigger only_invited_trg before insert on auth.users for each row execute function public.only_invited();

alter table public.members enable row level security;
alter table public.archive enable row level security;
alter table public.archive_history enable row level security;
alter table public.suggestions enable row level security;

create policy members_read on public.members for select to authenticated using (email = public.my_email() or public.is_admin());
create policy members_admin on public.members for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy archive_read on public.archive for select to authenticated using (public.is_member());
create policy archive_write on public.archive for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy archive_insert on public.archive for insert to authenticated with check (public.is_admin());
create policy history_read on public.archive_history for select to authenticated using (public.is_admin());
create policy sugg_insert on public.suggestions for insert to authenticated with check (public.is_member() and author_email = public.my_email());
create policy sugg_read on public.suggestions for select to authenticated using (author_email = public.my_email() or public.is_admin());
create policy sugg_review on public.suggestions for update to authenticated using (public.is_admin()) with check (public.is_admin());

revoke all on all tables in schema public from anon;
revoke execute on function public.only_invited() from public, anon, authenticated;
revoke execute on function public.archive_keep_history() from public, anon, authenticated;

insert into public.members(email, person_id, name, role) values ('CORREO_DEL_ADMINISTRADOR','P001','NOMBRE_DEL_ADMINISTRADOR','admin');

-- ===== mover_funciones_a_esquema_privado =====

create schema if not exists private;
grant usage on schema private to authenticated;
alter function public.is_member() set schema private;
alter function public.is_admin() set schema private;
alter function public.my_email() set schema private;
alter function private.my_email() set search_path = '';
create or replace function private.is_member() returns boolean language sql stable security definer set search_path = '' as
$$ select exists(select 1 from public.members where email = private.my_email()) $$;
create or replace function private.is_admin() returns boolean language sql stable security definer set search_path = '' as
$$ select exists(select 1 from public.members where email = private.my_email() and role = 'admin') $$;
create or replace function public.archive_keep_history() returns trigger language plpgsql security definer set search_path = '' as
$$ begin
  insert into public.archive_history(data, stamp, saved_by) values (old.data, old.stamp, old.updated_by);
  new.updated_at := now(); new.updated_by := private.my_email();
  return new;
end $$;
alter table public.suggestions alter column author_email set default lower(coalesce(auth.jwt()->>'email',''));
revoke all on all functions in schema private from public, anon;
grant execute on all functions in schema private to authenticated;
revoke execute on function public.archive_keep_history() from public, anon, authenticated;
revoke execute on function public.only_invited() from public, anon, authenticated;

-- ===== revision_fotos_nacionalidad_y_modo_completo =====

-- Solo agrega: no modifica ni borra el árbol guardado.
alter table public.members add column if not exists full_access boolean not null default false;
create or replace function private.is_full() returns boolean language sql stable security definer set search_path = '' as
$$ select exists(select 1 from public.members where email = private.my_email() and (role = 'admin' or full_access)) $$;
revoke all on function private.is_full() from public, anon;
grant execute on function private.is_full() to authenticated;

create table public.access_requests(
  email text primary key default lower(coalesce(auth.jwt()->>'email','')),
  message text check (length(message) <= 500),
  created_at timestamptz not null default now()
);

create table public.findings(
  id bigserial primary key,
  person_id text not null check (length(person_id) between 1 and 40),
  field text not null default 'otro' check (length(field) <= 60),
  current_value text check (length(current_value) <= 4000),
  proposed_value text not null check (length(proposed_value) between 1 and 4000),
  source text check (length(source) <= 1000),
  ref text check (length(ref) <= 2000),
  doc_type text check (length(doc_type) <= 200),
  how_seen text check (length(how_seen) <= 200),
  evidence text check (evidence in ('A','B','C','D','H','X')),
  contradictions text check (length(contradictions) <= 4000),
  related text check (length(related) <= 1000),
  branch text check (length(branch) <= 300),
  comment text check (length(comment) <= 4000),
  origin text not null default 'familia' check (origin in ('familia','claude','chatgpt','otro')),
  status text not null default 'pendiente' check (status in ('pendiente','confirmado','en duda','rechazado')),
  applied boolean not null default false,
  review_note text,
  author_email text not null default lower(coalesce(auth.jwt()->>'email','')),
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);
create index findings_status_idx on public.findings(status, created_at desc);

create table public.photos(
  id bigserial primary key,
  person_id text not null check (length(person_id) between 1 and 40),
  path text check (length(path) <= 400),
  url text check (length(url) <= 2000),
  source text check (length(source) <= 1000),
  taken text check (length(taken) <= 200),
  context text check (length(context) <= 2000),
  reason text check (length(reason) <= 2000),
  rights text check (length(rights) <= 1000),
  confidence text check (confidence in ('alta','media','baja')),
  consent boolean not null default false,
  status text not null default 'pendiente' check (status in ('pendiente','confirmado','en duda','rechazado')),
  author_email text not null default lower(coalesce(auth.jwt()->>'email','')),
  created_at timestamptz not null default now(),
  reviewed_at timestamptz,
  check (path is not null or url is not null)
);

create table public.nationality(
  id bigserial primary key,
  person_id text,
  country text not null,
  branch text,
  status text not null default 'sin evaluar' check (status in ('documentada','probable','posible vía','requiere revisión','sin evaluar','descartada')),
  summary text, chain text, documents text, obstacles text, law text, sources text,
  checked_on date,
  updated_at timestamptz not null default now()
);

-- copia sin notas de investigación para quienes solo tienen el modo simple
create table public.archive_simple(
  id int primary key default 1 check (id = 1),
  data jsonb not null, stamp text, updated_at timestamptz not null default now()
);
create or replace function private.simplify(d jsonb) returns jsonb language sql immutable set search_path = '' as $$
  select d || jsonb_build_object(
    'SOURCES','{}'::jsonb,'ARCHIVES','[]'::jsonb,'FOUND_DOCS','[]'::jsonb,'DOCS','{}'::jsonb,'CORRECTIONS','[]'::jsonb,'DEFAULT_TODOS','[]'::jsonb,
    'db', (d->'db') || jsonb_build_object('people',
      (select coalesce(jsonb_agg(((p - 'notes' - 'warn' - 'claims') || '{"src":[]}'::jsonb) order by o),'[]'::jsonb)
         from jsonb_array_elements(d->'db'->'people') with ordinality as t(p,o))))
$$;
revoke all on function private.simplify(jsonb) from public, anon, authenticated;
create or replace function public.archive_sync_simple() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.archive_simple(id,data,stamp,updated_at) values (1, private.simplify(new.data), new.stamp, now())
  on conflict (id) do update set data = excluded.data, stamp = excluded.stamp, updated_at = now();
  return new;
end $$;
revoke execute on function public.archive_sync_simple() from public, anon, authenticated;
create trigger archive_simple_trg after insert or update on public.archive for each row execute function public.archive_sync_simple();
insert into public.archive_simple(id,data,stamp) select 1, private.simplify(data), stamp from public.archive where id = 1;

alter table public.access_requests enable row level security;
alter table public.findings enable row level security;
alter table public.photos enable row level security;
alter table public.nationality enable row level security;
alter table public.archive_simple enable row level security;
revoke all on public.access_requests, public.findings, public.photos, public.nationality, public.archive_simple from anon;

drop policy archive_read on public.archive;
create policy archive_read on public.archive for select to authenticated using (private.is_full());
create policy simple_read on public.archive_simple for select to authenticated using (private.is_member());

create policy req_insert on public.access_requests for insert to authenticated with check (private.is_member() and email = private.my_email());
create policy req_read on public.access_requests for select to authenticated using (email = private.my_email() or private.is_admin());
create policy req_delete on public.access_requests for delete to authenticated using (private.is_admin());

create policy find_insert on public.findings for insert to authenticated with check (private.is_member() and author_email = private.my_email() and status = 'pendiente' and not applied and (origin = 'familia' or private.is_full()));
create policy find_read on public.findings for select to authenticated using (author_email = private.my_email() or private.is_full());
create policy find_update on public.findings for update to authenticated using (private.is_admin()) with check (private.is_admin());

create policy photo_insert on public.photos for insert to authenticated with check (private.is_member() and author_email = private.my_email() and status = 'pendiente');
create policy photo_read on public.photos for select to authenticated using (private.is_member() and (status = 'confirmado' or author_email = private.my_email() or private.is_admin()));
create policy photo_update on public.photos for update to authenticated using (private.is_admin()) with check (private.is_admin());
create policy photo_delete on public.photos for delete to authenticated using (private.is_admin());

create policy nat_read on public.nationality for select to authenticated using (private.is_full());
create policy nat_write on public.nationality for all to authenticated using (private.is_admin()) with check (private.is_admin());

insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('fotos','fotos',false,3145728,array['image/jpeg','image/png','image/webp']) on conflict (id) do nothing;
create policy fotos_insert on storage.objects for insert to authenticated with check (bucket_id = 'fotos' and private.is_member() and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy fotos_read on storage.objects for select to authenticated using (bucket_id = 'fotos' and (private.is_admin() or (private.is_member() and ((storage.foldername(name))[1] = (select auth.uid())::text or exists(select 1 from public.photos p where p.path = storage.objects.name and p.status = 'confirmado')))));
create policy fotos_delete on storage.objects for delete to authenticated using (bucket_id = 'fotos' and private.is_admin());

-- Uso y estadísticas (22-12-2026)
create table public.usage(
  email text primary key references public.members(email) on update cascade on delete cascade,
  first_seen timestamptz not null default now(),
  last_seen timestamptz not null default now(),
  visits int not null default 1,
  theme text check (theme is null or length(theme) <= 30),
  shields boolean not null default false,
  simple boolean not null default false
);
alter table public.usage enable row level security;
revoke all on public.usage from anon, authenticated;
grant select, insert, update on public.usage to authenticated;
create policy usage_read on public.usage for select to authenticated using (email = private.my_email() or private.is_admin());
create policy usage_insert on public.usage for insert to authenticated with check (private.is_member() and email = private.my_email());
create policy usage_update on public.usage for update to authenticated using (email = private.my_email()) with check (email = private.my_email());
create or replace function public.log_use(p_theme text, p_shields boolean, p_simple boolean) returns void
language sql security invoker set search_path = '' as $$
  insert into public.usage as u (email, theme, shields, simple)
  values (private.my_email(), left(p_theme,30), coalesce(p_shields,false), coalesce(p_simple,false))
  on conflict (email) do update set
    visits = u.visits + case when u.last_seen < now() - interval '30 minutes' then 1 else 0 end,
    last_seen = now(), theme = excluded.theme, shields = excluded.shields, simple = excluded.simple;
$$;
revoke execute on function public.log_use(text, boolean, boolean) from public, anon;
grant execute on function public.log_use(text, boolean, boolean) to authenticated;


-- Solicitudes de ingreso.
create table public.join_requests(
 email text primary key check (email = lower(email) and length(email) between 5 and 200 and email ~ '^\S+@\S+\.\S+$'),
 name text not null check (length(name) between 5 and 120),
 parents text not null check (length(parents) between 3 and 200),
 created_at timestamptz not null default now());
alter table public.join_requests enable row level security;
revoke all on public.join_requests from anon, authenticated;
grant insert (email,name,parents) on public.join_requests to anon, authenticated;
grant select, delete on public.join_requests to authenticated;
create policy join_insert on public.join_requests for insert to anon, authenticated with check (true);
create policy join_read on public.join_requests for select to authenticated using (private.is_admin());
create policy join_delete on public.join_requests for delete to authenticated using (private.is_admin());
-- tope contra abuso: máximo 60 solicitudes en espera
create function private.join_cap() returns trigger language plpgsql security definer set search_path to '' as $$
begin if (select count(*) from public.join_requests) >= 60 then raise exception 'Hay demasiadas solicitudes en espera'; end if; return new; end $$;
create trigger join_cap_trg before insert on public.join_requests for each row execute function private.join_cap();


-- Orden de las fotos: cada uno ordena las suyas
alter table public.photos add column if not exists pos int;
create or replace function public.set_photo_order(p_person text, p_ids bigint[]) returns void language plpgsql security definer set search_path = '' as $$
begin
  if not (private.is_admin() or exists(select 1 from public.members m where m.email = private.my_email() and m.person_id = p_person)) then
    raise exception 'Solo puedes ordenar tus propias fotos' using errcode='42501';
  end if;
  update public.photos ph set pos = o.n from unnest(p_ids) with ordinality as o(id,n)
    where ph.id = o.id and ph.person_id = p_person and ph.status = 'confirmado';
end $$;
revoke execute on function public.set_photo_order(text, bigint[]) from public, anon;
grant execute on function public.set_photo_order(text, bigint[]) to authenticated;
