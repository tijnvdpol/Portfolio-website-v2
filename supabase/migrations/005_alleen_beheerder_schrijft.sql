-- Fase 3: alleen de beheerder (Tijn) mag schrijven.
--
-- Probleem: in 002_rls.sql en 003_storage.sql mag *elke ingelogde gebruiker* projecten,
-- bijlagen en bestanden toevoegen, wijzigen en verwijderen. Supabase staat standaard open voor
-- nieuwe registraties (ook via de API, zonder registratieknop op de site). Iedereen met de
-- publieke anon key kan dus een account maken en daarmee de site aanpassen.
--
-- Oplossing: een lijst met beheerders (private.admins) en een functie private.is_admin().
-- Alle schrijf-policies en het lezen van concepten vragen voortaan om is_admin().
--
-- ZO GEBRUIK JE DIT BESTAND (eenmalig, in de Supabase SQL Editor):
--   1. Draai eerst alleen STAP 0 en kijk welke accounts er bestaan. Zie je een account dat
--      niet van jou is? Dan heeft iemand al geregistreerd: verwijder dat account onder
--      Authentication → Users en controleer je projecten op wijzigingen.
--   2. Vul bij STAP 2 je eigen e-mailadres in (op de plek van JOUW-EMAIL@VOORBEELD.NL).
--   3. Draai daarna STAP 1 t/m 5 in één keer.
--   4. Zet in het dashboard registratie uit: Authentication → Sign In / Providers →
--      "Allow new users to sign up" uit. (Dubbele zekerheid: ook als dit ooit weer aangaat,
--      kan een nieuw account niets wijzigen.)

-- STAP 0 — controle: welke accounts bestaan er? (los draaien)
-- select id, email, created_at, last_sign_in_at from auth.users order by created_at;


begin;

-- STAP 1 — beheerderslijst in een niet-publiek schema (niet bereikbaar via de API)
create schema if not exists private;

create table if not exists private.admins (
  user_id uuid primary key references auth.users (id) on delete cascade,
  added_at timestamptz not null default now()
);

revoke all on schema private from anon, authenticated;
revoke all on private.admins from anon, authenticated;

-- security definer: de functie mag de beheerderslijst lezen, de aanroeper zelf niet.
create or replace function private.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from private.admins a where a.user_id = (select auth.uid()));
$$;

revoke all on function private.is_admin() from public;
grant usage on schema private to authenticated;
grant execute on function private.is_admin() to authenticated;

-- STAP 2 — jezelf als beheerder toevoegen (vul je eigen e-mailadres in)
insert into private.admins (user_id)
select id from auth.users where email = 'JOUW-EMAIL@VOORBEELD.NL'
on conflict do nothing;

-- Vangnet: stop als er geen beheerder is gevonden (bijv. typfout in het e-mailadres),
-- anders sluit je jezelf buiten.
do $$
begin
  if not exists (select 1 from private.admins) then
    raise exception 'Geen beheerder gevonden: controleer het e-mailadres in STAP 2.';
  end if;
end;
$$;

-- STAP 3 — projects
drop policy if exists "Authenticated can read all projects" on public.projects;
drop policy if exists "Authenticated can insert projects" on public.projects;
drop policy if exists "Authenticated can update projects" on public.projects;
drop policy if exists "Authenticated can delete projects" on public.projects;

create policy "Admin can read all projects"
on public.projects for select to authenticated
using ((select private.is_admin()));

create policy "Admin can insert projects"
on public.projects for insert to authenticated
with check ((select private.is_admin()));

create policy "Admin can update projects"
on public.projects for update to authenticated
using ((select private.is_admin()))
with check ((select private.is_admin()));

create policy "Admin can delete projects"
on public.projects for delete to authenticated
using ((select private.is_admin()));

-- STAP 4 — project_attachments
drop policy if exists "Authenticated can read all attachments" on public.project_attachments;
drop policy if exists "Authenticated can insert attachments" on public.project_attachments;
drop policy if exists "Authenticated can update attachments" on public.project_attachments;
drop policy if exists "Authenticated can delete attachments" on public.project_attachments;

create policy "Admin can read all attachments"
on public.project_attachments for select to authenticated
using ((select private.is_admin()));

create policy "Admin can insert attachments"
on public.project_attachments for insert to authenticated
with check ((select private.is_admin()));

create policy "Admin can update attachments"
on public.project_attachments for update to authenticated
using ((select private.is_admin()))
with check ((select private.is_admin()));

create policy "Admin can delete attachments"
on public.project_attachments for delete to authenticated
using ((select private.is_admin()));

-- STAP 5 — storage bucket project-media (lezen blijft publiek)
drop policy if exists "Authenticated can upload to project-media" on storage.objects;
drop policy if exists "Authenticated can update project-media" on storage.objects;
drop policy if exists "Authenticated can delete from project-media" on storage.objects;

create policy "Admin can upload to project-media"
on storage.objects for insert to authenticated
with check (bucket_id = 'project-media' and (select private.is_admin()));

create policy "Admin can update project-media"
on storage.objects for update to authenticated
using (bucket_id = 'project-media' and (select private.is_admin()))
with check (bucket_id = 'project-media' and (select private.is_admin()));

create policy "Admin can delete from project-media"
on storage.objects for delete to authenticated
using (bucket_id = 'project-media' and (select private.is_admin()));

commit;

-- CONTROLE achteraf (los draaien): alleen "Admin can ..." en de publieke leesregels horen er
-- nog te staan.
-- select tablename, policyname, cmd, roles from pg_policies
-- where schemaname in ('public', 'storage') order by tablename, cmd;
