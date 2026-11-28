-- R4 Live · RAN Sport: archivio condiviso di prove (coordinate) e sessioni registrate.
-- La tabella non è accessibile direttamente: si passa solo dalle funzioni r4_*, che richiedono il codice squadra.
create table if not exists public.r4_items(
  team text not null,
  kind text not null,          -- 'stage' (prova con coordinate) | 'session' (sessione registrata)
  id text not null,
  data jsonb,                  -- dati della prova o metadati della sessione
  blob text,                   -- CSV della sessione compresso (gzip, base64)
  updated_at timestamptz not null default clock_timestamp(),
  deleted boolean not null default false,
  primary key(team, kind, id)
);
create index if not exists r4_items_team_upd on public.r4_items(team, updated_at);
alter table public.r4_items enable row level security;
revoke all on public.r4_items from anon, authenticated;

create or replace function public.r4_list(p_team text, p_since timestamptz default '1970-01-01')
returns table(kind text, id text, data jsonb, updated_at timestamptz, deleted boolean)
language sql security definer set search_path = public as $$
  select kind, id, data, updated_at, deleted from public.r4_items
  where team = p_team and length(p_team) >= 8 and updated_at > p_since
  order by updated_at;
$$;

create or replace function public.r4_put(p_team text, p_kind text, p_id text, p_data jsonb, p_blob text default null, p_deleted boolean default false)
returns timestamptz language plpgsql security definer set search_path = public as $$
declare ts timestamptz := clock_timestamp();
begin
  if length(p_team) < 8 then raise exception 'codice squadra troppo corto'; end if;
  if p_kind not in ('stage','session') then raise exception 'tipo non valido'; end if;
  insert into public.r4_items(team, kind, id, data, blob, updated_at, deleted)
  values (p_team, p_kind, p_id, case when p_deleted then null else p_data end, case when p_deleted then null else p_blob end, ts, p_deleted)
  on conflict (team, kind, id) do update
    set data = excluded.data,
        blob = case when p_deleted then null else coalesce(excluded.blob, r4_items.blob) end,
        updated_at = ts, deleted = excluded.deleted;
  return ts;
end $$;

create or replace function public.r4_blob(p_team text, p_kind text, p_id text)
returns text language sql security definer set search_path = public as $$
  select blob from public.r4_items where team = p_team and kind = p_kind and id = p_id and length(p_team) >= 8;
$$;

-- usata dal controllo automatico su GitHub per non far andare in pausa il progetto gratuito
create or replace function public.r4_ping() returns integer language sql security definer set search_path = public as $$
  select count(*)::int from public.r4_items where false;
$$;

grant execute on function public.r4_list(text, timestamptz), public.r4_put(text, text, text, jsonb, text, boolean),
  public.r4_blob(text, text, text), public.r4_ping() to anon;
