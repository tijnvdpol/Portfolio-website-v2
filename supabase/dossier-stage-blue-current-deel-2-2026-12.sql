-- Voegt dossier toe op /projecten: deel 2 van de AI-pilot bij Blue Current (week 4 t/m 6, 3 tot en met
-- 16 december 2026), met de interactieve pagina "Twee cijfers, allebei waar", de bestaande tijdlijn (dezelfde als
-- bij deel 1) en het tussentijdse verhaal deel 2 als pdf in de ingebouwde reader. Eenmalig uitvoeren in de
-- Supabase SQL Editor. Veilig om twee keer te draaien. Niet uitgelicht. Het dossier van deel 1
-- (stage-blue-current) blijft ongewijzigd.
-- De bestanden staan in public/ (presentaties/, bewijs/blue-current/, covers/): deploy de site eerst, anders
-- verwijzen de links nergens naartoe.
--
-- Bewust niet op de site: het live KPI-dashboard, het nieuwe dashboardontwerp, het oplossingsvoorstel, de
-- rapporten, interne cijfers en namen van collega's, klanten en externe partijen. De bedragen op de pagina
-- "Twee cijfers" zijn verzonnen voorbeeldcijfers.

begin;

insert into public.projects
  (slug, title, summary, content, cover_image_url, tags, category, project_date, featured, published, sort_order)
select
  'stage-blue-current-deel-2',
  'Stage: AI-pilot bij Blue Current, deel 2',
  $md$Deel 2 van mijn AI-pilot bij Blue Current (week 4 t/m 6). Na de evaluatie zocht ik met mijn medestudent uit waarom twee kosten-per-klant-cijfers elkaar tegenspraken, waar aanvragen vandaan komen en hoe het dashboard begrijpelijker wordt. Met een interactieve pagina om het zelf na te rekenen.$md$,
  $md$Dit is het vervolg op [deel 1 van mijn stage bij Blue Current](/projecten/stage-blue-current). Daar staan de opdracht, de eerste drie weken en het live KPI-dashboard. Dit dossier gaat over week 4 t/m 6 (3 tot en met 16 december 2026): de evaluatie met de begeleiders, het uitzoekwerk dat daaruit volgde en een nieuw ontwerp voor het dashboard. Op 16 december zat ik in sprint 3 van de 6, ongeveer op de helft van de pilot.

Het totaalbeeld van de pilot staat in de [interactieve tijdlijn](/presentaties/stage-blue-current-pilot.html). De kern van deze periode kun je zelf narekenen in [Twee cijfers, allebei waar](/presentaties/blue-current-twee-cijfers.html).

## Mijn leerverhaal

> Als AI-werkstudent bij Blue Current wil ik met AI uitzoeken waar de cijfers in het KPI-dashboard vandaan komen en waarom ze afwijken van andere rapportages, en het dashboard op basis van de evaluatie en de vakliteratuur opnieuw ontwerpen. Zo kunnen de begeleiders sturen op cijfers die begrijpelijk, eerlijk en goed onderbouwd zijn.

**Wat er moet liggen**

1. **Tegenstrijdige cijfers verklaard.** Het verschil met het cijfer van het marketingbureau is uitgezocht en uitgelegd, met de stappen van klik tot gewonnen klant en een vaste definitie van "eerste aanvraag".
2. **Herkomst van aanvragen onderzocht.** Het deel met onbekende herkomst is omlaag gebracht, de oorzaak bij de bron is beschreven en er ligt een oplossingsvoorstel met per maatregel wie hem kan uitvoeren.
3. **Nieuw dashboardontwerp.** Een ontwerp in drie lagen op basis van principes uit de vakliteratuur, plus een verbeterplan.

**Hoe ik het doe**

1. **AI-uitkomsten nagerekend.** Berekeningen uit Claude reken ik na in Python, en ik laat zien waar AI ernaast zat.
2. **Eerlijke stuurinformatie.** Bij elk bedrag staat waar het per is, cijfers op weinig gevallen zijn voorlopig, en naast elk kostencijfer staat een kwaliteitscijfer.
3. **Verantwoord en beslisbaar.** De werkregels voor AI blijven gelden, en open keuzes liggen er als voorstel met opties en een eigen advies.

## Wat ik heb gedaan (week 4 t/m 6)

- **Dashboard naar de wensen van de opdrachtgever.** Een begeleider stuurde welke KPI's zij willen zien. Daarop bouwden we een eerste werkende versie, met een nieuw tabblad Datakwaliteit: acht indicatoren die per maand laten zien waar gegevens ontbreken. Een regel om de herkomst van aanvragen te herstellen bouwde ik bewust in als voorstel met een aan-uitknop, omdat de opdrachtgever daar nog over beslist. De procesbeschrijving (versie 3) is gevalideerd door de accountmanagers en gaat in de wiki.
- **De evaluatie op 8 december.** Het werkt, maar het is te technisch en te vol. Besloten: eerst een werkende versie afmaken, kosten per aanvraag rekenen en voorlopig alleen de eerste aanvraag van een contact tellen, en de advertentieplatforms via de officiële koppelingen aansluiten.
- **Twee cijfers die elkaar tegenspraken.** Onze kosten per gewonnen klant lagen vele malen hoger dan het bedrag van het marketingbureau. Het bleek geen fout, maar een andere telling: het bureau deelt alle mediakosten door alle aanvragen, wij de kosten van één campagne door de gewonnen klanten. Ik legde ook vast wat "eerste aanvraag" precies betekent, en testte dat het dashboard dat kan meten zonder namen op te halen. Met voorbeeldcijfers kun je het zelf narekenen in [Twee cijfers, allebei waar](/presentaties/blue-current-twee-cijfers.html).
- **Huisstijl als design system (eigen werk).** Ik legde de huisstijl vast als design system in Claude: vaste regels voor kleuren, letters, iconen en opmaak die Claude bij elk document, dashboard en elke slide gebruikt. Waar het brandbook niets zegt, maakte ik zelf keuzes, zoals: een status staat altijd ook als woord of icoon in beeld, nooit alleen als kleur.
- **Tips voor werken met Claude.** Een tipsdocument en een korte presentatie over skills en geplande taken, zo geschreven dat collega's het los kunnen lezen en doorsturen.
- **Waar aanvragen vandaan komen.** Bij een groot deel van de aanvragen was niet te zien uit welke campagne ze kwamen. Met vier extra regels, allemaal af te lezen in HubSpot, ging dat deel flink omlaag. De herkomst gaat vaak verloren op de website: HubSpot meet pas na toestemming in de cookiebanner, en het formulier stuurt de campagnegegevens niet mee. Een deel van de onbekende aanvragen bleek van bestaande klanten te komen; die krijgen een eigen categorie. Wat daarna overblijft, is achteraf niet meer te achterhalen. Op 16 december ging een oplossingsvoorstel naar de begeleiders, met per maatregel wie hem kan uitvoeren.
- **Nieuw dashboardontwerp.** Uit de vakliteratuur kwamen twaalf principes, zoals werken in drie lagen (sturen, details, uitleg van de methode) en kleur nooit als enige signaal. Daarmee maakten we een nieuw ontwerp met voorbeeldcijfers. Ik liep het met een frisse blik na en maakte een verbeterplan: drie schermen gebruikten verschillende periodes en telwijzen zonder dat te zeggen.

Het nieuwe ontwerp en het oplossingsvoorstel zijn intern en staan daarom niet op deze site.

## Werkregels voor AI

- Geen persoonsgegevens van klanten in de AI.
- De AI wijzigt niets in HubSpot: Claude heeft alleen leesrechten.
- Elke bevinding krijgt een label: feit (gecontroleerd), hypothese, open vraag of besluit.
- Nieuw: Claude vinkt een taak alleen af als er bewijs is dat hij klaar is.
- Nieuw: Claude verstuurt nooit zelf een mail, maar zet een concept klaar dat wij nakijken.

Ook AI-verslagen van overleggen controleren we. De automatische samenvatting van de evaluatie noemde de deelnemers alleen "Spreker 1 tot 4" en bevatte transcriptiefouten; die zetten we eerst recht.

## Wat ik heb geleerd

De belangrijkste les: **een dashboard is voor de lezer, niet voor de maker.** De feedback "te technisch en te vol" was terecht. Ik had alles laten zien wat we wisten, in plaats van wat de begeleiders nodig hebben om te sturen.

Daarnaast:

- **Twee cijfers die elkaar tegenspreken, kunnen allebei kloppen.** Het hangt af van welke kosten je door welk aantal deelt, net als bij kostprijsberekening in Finance & Control. Sindsdien zeg ik bij een bedrag altijd waar het per is.
- **Een cijfer op een handvol gevallen is geen stuurcijfer.** Zo'n cijfer toon ik als voorlopig, met het aantal gevallen erbij, en ik rangschik er niet op.
- **Je krijgt wat je meet.** Naast elk kosten- of volumecijfer hoort een kwaliteitscijfer, zoals hoeveel aanvragen klant worden.
- **Data achteraf repareren heeft grenzen.** De echte oplossing ligt bij de bron, en die ligt buiten ons team. Daarom staat bij elke maatregel wie hem kan uitvoeren.
- **AI controleren blijft nodig.** Een methode om de herkomst te bepalen leek logisch, maar gaf bij navragen per geval in ruim de helft van de gevallen een verkeerde uitkomst. Die gebruiken we niet. Ook het automatische verslag van een overleg moesten we corrigeren.

Lastig vond ik dat veel afhangt van anderen: besluiten, toegang tot systemen en een uitzondering op de regels voor koppelingen. Ik heb geleerd daar niet op te wachten, maar voorstellen uit te werken met opties en een eigen advies.

## Vooruitblik

Op 22 december bespreken we het voorstel over de herkomst van aanvragen. Er liggen drie keuzes voor de opdrachtgever: komt de herstelregel in het dashboard, welke normen gelden voor de datakwaliteit, en telt een gewonnen tweede aanvraag van dezelfde klant mee. Daarna bouwen we de live versie van het nieuwe dashboard op echte HubSpot-data. In januari volgen een kleine praktijktest met meting, een eindadvies, een presentatie en een overdracht, zodat de organisatie zelf verder kan.$md$,
  '/covers/stage-blue-current.jpg',
  array['Stage', 'AI', 'Datavisualisatie', 'Data-analyse'],
  'Stage',
  '2026-12-16',
  false,
  true,
  230
where not exists (select 1 from public.projects where slug = 'stage-blue-current-deel-2');

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('stage-blue-current-deel-2', 'Interactief: twee cijfers, allebei waar', '/presentaties/blue-current-twee-cijfers.html', 'document'),
    ('stage-blue-current-deel-2', 'Interactief: de pilot in één beeld', '/presentaties/stage-blue-current-pilot.html', 'document'),
    ('stage-blue-current-deel-2', 'Tussentijds verhaal deel 2 lezen (pdf, 6 pagina''s)', '/documenten/stage-blue-current-tussentijds-deel-2', 'document')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
