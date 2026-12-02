-- Voegt dossier toe op /projecten: de AI-pilot bij Blue Current (stage, november 2026 – januari 2027),
-- met het tussentijdse verhaal als pdf in de ingebouwde reader (/documenten/…). Eenmalig uitvoeren in
-- de Supabase SQL Editor, NA projecten-2026-09.sql. Veilig om twee keer te draaien. Niet uitgelicht.
-- De bestanden staan in public/ (bewijs/blue-current/, presentaties/, covers/): deploy de site eerst, anders
-- verwijzen de links nergens naartoe.
--
-- Bewust niet op de site: het live KPI-dashboard, het rapport "Always-on-pilot", interne cijfers en
-- namen van collega's, klanten en externe partijen.

begin;

insert into public.projects
  (slug, title, summary, content, cover_image_url, tags, category, project_date, featured, published, sort_order)
select
  'stage-blue-current',
  'Stage: AI-pilot bij Blue Current',
  $md$Samen met een medestudent onderzoek ik met AI hoe aanvragen uit de Always-on-campagnes van Blue Current binnenkomen en worden opgevolgd in HubSpot. In drie weken ging ik van inlezen naar een getoetst processchema, een lijst met datagaten en een live KPI-dashboard dat ik zelf ontwierp en in Claude bouwde.$md$,
  $md$## De opdracht

Blue Current levert laadoplossingen voor elektrische auto's. Via online campagnes die het hele jaar door lopen ("Always-on") vragen bedrijven een laadoplossing aan. Die aanvragen komen binnen in HubSpot, het CRM-systeem, en worden daarna opgevolgd door accountmanagers.

De vraag van de organisatie: welke aanvragen komen binnen, hoe verloopt de opvolging, en waar ontbreekt informatie of ontstaat onnodig handwerk? Het uitgangspunt is eerst begrijpen, dan verbeteren, dan automatiseren.

De pilot loopt van november 2026 tot en met januari 2027, in zes sprints van twee weken. Ik werk er 12 tot 20 uur per week aan, met elke dinsdag een overleg met twee begeleiders en elke week een weekupdate.

## Mijn leerverhaal

> Als AI-werkstudent bij Blue Current wil ik met AI onderzoeken hoe aanvragen uit de Always-on-campagnes binnenkomen en worden opgevolgd in HubSpot. Dat wil ik zichtbaar maken in een live KPI-dashboard, zodat marketing en accountmanagement op betrouwbare cijfers kunnen sturen en we kunnen bepalen waar automatisering het meeste oplevert.

**Wat er moet liggen**

1. **Proces en datagaten in kaart.** Een processchema (Mermaid) van aanvraag tot opvolging, getoetst met twee accountmanagers aan twee echte aanvragen. Plus een lijst met datagaten: wat ontbreekt, wat het raakt en wie het kan oplossen.
2. **Werkend dashboard.** Een live KPI-dashboard in Claude dat alleen leest uit HubSpot, in de huisstijl, met vier KPI's en de bekende datagaten eronder. Ontwerpkeuzes met reden in het besluitenlog.
3. **Opgeleverd en geëvalueerd.** Rapport "Always-on-pilot" v1 opgeleverd op 2 december en besproken in de evaluatie op 8 december, met een vaste vervolgrichting en een reflectie.

**Hoe ik het doe**

1. **AI-uitkomsten getoetst.** Elke bevinding krijgt een label: feit, hypothese, open vraag of besluit. Waar de eerste AI-analyse niet klopte, laat ik zien hoe we dat met echte aanvragen en de accountmanagers hebben rechtgezet.
2. **Eerlijke stuurinformatie.** Elke KPI heeft een vaste definitie en meetperiode. Cijfers die mooier lijken dan ze zijn, worden gecorrigeerd. De kostenanalyse kijkt ook naar wat een kanaal oplevert aan serieuze verkoopkansen.
3. **Verantwoord en overdraagbaar.** Geen persoonsgegevens van klanten in AI, Claude heeft alleen leesrechten en het dashboard toont geen losse aanvragen. Dankzij de mappenstructuur en het besluitenlog kan een nieuwe collega het werk volgen.

## Wat ik heb gedaan (week 1 t/m 3)

- **De vraag leren kennen.** Ingelezen in het bedrijf, de campagnes en de route van aanvraag naar verkoop. Samen de scope afgebakend, een onderzoeksplan voor zes sprints geschreven (een hoofdvraag en vijf deelvragen) en een begrippenlijst gemaakt, zodat iedereen hetzelfde bedoelt met lead, deal en conversie.
- **Een gedeelde werkomgeving met AI.** Ik heb het gezamenlijke Claude-project ingericht: één bronmap als bron van waarheid, vaste mappen van context tot logboek, en een besluitenlog met datum, wie het besloot en de bron.
- **Het proces getoetst in de praktijk.** Een eerdere AI-analyse van de HubSpot-data hebben we niet zomaar overgenomen. Twee accountmanagers corrigeerden ons beeld aan de hand van twee echte aanvragen: één die normaal verloopt en één die volledig afwijkt. Daaruit kwam een processchema dat als inwerkmateriaal gebruikt gaat worden.
- **Datagaten en kosten.** Meegewerkt aan de lijst met datagaten en aan de analyse van de kosten per aanvraag per advertentiekanaal, plus een stappenplan om advertentieplatforms met alleen leesrechten aan Claude te koppelen.
- **Live KPI-dashboard (mijn grootste eigen bijdrage).** Ontworpen en in Claude gebouwd. Het leest live en alleen lezend uit HubSpot en toont vier KPI's voor marketing en accountmanagement, met de bekende datagaten eronder.

## Ontwerpkeuzes in het dashboard

| Keuze | Waarom |
|---|---|
| Alleen aantallen, nooit losse aanvragen | Er komen geen klantnamen in beeld |
| Automatische mails apart bij de opvolgsnelheid | Anders lijkt "eerste contact" sneller dan het is |
| Vastgelopen aanvragen gesplitst in recent en oude achterstand | Recent vraagt om actie, oud om opruimen |
| Huisstijl met een kleur per doelgroep, alleen een signaalkleur voor aandacht | Het oog gaat naar wat aandacht nodig heeft |

Het dashboard en het rapport "Always-on-pilot" v1 (opgeleverd op 2 december) zijn intern en staan daarom niet op deze site. Het totaalbeeld van de pilot staat in de [interactieve tijdlijn](/presentaties/stage-blue-current-pilot.html).

## Werkregels voor AI

- Geen persoonsgegevens van klanten in de AI.
- De AI wijzigt niets in HubSpot: Claude heeft alleen leesrechten.
- Elke bevinding krijgt een label: feit (gecontroleerd), hypothese, open vraag of besluit.

## Wat ik heb geleerd

- **Een AI-uitkomst is een begin, geen conclusie.** Een paar eerste signalen uit de AI-analyse bleken bij controle anders te liggen. Toetsen met echte aanvragen en met de mensen die het werk doen voorkwam verkeerde conclusies.
- **Een cijfer zegt pas iets als de definitie vaststaat.** Een contact is iets anders dan een aanvraag, en recente aanvragen kunnen nog worden gewonnen.
- **Goedkoop is niet altijd beter.** Het kanaal met de laagste kosten per aanvraag leverde naar verhouding minder serieuze verkoopkansen op dan een duurder kanaal. Je kijkt niet alleen naar kosten, maar naar wat ze opleveren.
- **Toegang en data zijn vaak de bottleneck, niet de AI.** Veel tijd ging naar rechten, koppelingen en afspraken over welke data we mogen gebruiken.
- **Professioneel samenwerken is een vak.** Een agenda maken, een overleg binnen het uur houden en besluiten vastleggen.

## Vooruitblik

Op 8 december evalueren we het rapport en het dashboard met de begeleiders en kiezen we de vervolgrichting. Daarna ligt de focus op automatiseringsvoorstellen: per voorstel wat het een collega oplevert en wat er aan datakwaliteit nodig is. In januari volgen een kleine praktijktest met meting, een eindadvies, een presentatie en een overdracht.$md$,
  '/covers/stage-blue-current.jpg',
  array['Stage', 'AI', 'Datavisualisatie', 'Data-analyse'],
  'Stage',
  '2026-12-02',
  false,
  true,
  190
where not exists (select 1 from public.projects where slug = 'stage-blue-current');

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('stage-blue-current', 'Interactief: de pilot in één beeld', '/presentaties/stage-blue-current-pilot.html', 'document'),
    ('stage-blue-current', 'Tussentijds verhaal lezen (pdf, 4 pagina''s)', '/documenten/stage-blue-current-tussentijds', 'document')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
