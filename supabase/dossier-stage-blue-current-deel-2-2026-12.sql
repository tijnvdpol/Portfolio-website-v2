-- Werkt het dossier "Stage: AI-pilot bij Blue Current" bij tot en met 16 december 2026 (tussentijds verhaal
-- deel 2) en voegt twee bijlagen toe: de interactieve pagina "Twee cijfers, allebei waar" en deel 2 als pdf in
-- de ingebouwde reader. Eenmalig uitvoeren in de Supabase SQL Editor, NA dossier-stage-blue-current-2026-12.sql.
-- Veilig om twee keer te draaien: de tekst wordt in zijn geheel vervangen en bijlagen worden niet dubbel toegevoegd.
-- LET OP: dit script overschrijft de volledige dossiertekst (summary en content). Heb je het dossier sinds deel 1
-- via /admin aangepast, neem die wijzigingen dan eerst over in dit bestand.
-- De bestanden staan in public/ (presentaties/, bewijs/blue-current/): deploy de site eerst, anders verwijzen de
-- links nergens naartoe.
--
-- Bewust niet op de site: het live KPI-dashboard, het nieuwe dashboardontwerp, het oplossingsvoorstel, de
-- rapporten, interne cijfers en namen van collega's, klanten en externe partijen. De bedragen op de pagina
-- "Twee cijfers" zijn verzonnen voorbeeldcijfers.

begin;

update public.projects
set
  summary = $md$Samen met een medestudent onderzoek ik met AI hoe aanvragen uit de Always-on-campagnes van Blue Current binnenkomen en worden opgevolgd in HubSpot. In de eerste helft van de pilot ging ik van inlezen naar een getoetst processchema, een live KPI-dashboard dat ik zelf ontwierp en bouwde, en een verklaring voor twee cijfers die elkaar tegenspraken.$md$,
  content = $md$## De opdracht

Blue Current levert laadoplossingen voor elektrische auto's. Via online campagnes die het hele jaar door lopen ("Always-on") vragen bedrijven een laadoplossing aan. Die aanvragen komen binnen in HubSpot, het CRM-systeem, en worden daarna opgevolgd door accountmanagers.

De vraag van de organisatie: welke aanvragen komen binnen, hoe verloopt de opvolging, en waar ontbreekt informatie of ontstaat onnodig handwerk? Het uitgangspunt is eerst begrijpen, dan verbeteren, dan automatiseren.

De pilot loopt van november 2026 tot en met januari 2027, in zes sprints van twee weken. Op 16 december zat ik in sprint 3, ongeveer op de helft. Ik werk er 12 tot 20 uur per week aan, met elke dinsdag een overleg met twee begeleiders en elke week een weekupdate.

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

## Week 4 t/m 6: van eerste dashboard naar betrouwbare cijfers

> Als AI-werkstudent bij Blue Current wil ik met AI uitzoeken waar de cijfers in het KPI-dashboard vandaan komen en waarom ze afwijken van andere rapportages, en het dashboard op basis van de evaluatie en de vakliteratuur opnieuw ontwerpen. Zo kunnen de begeleiders sturen op cijfers die begrijpelijk, eerlijk en goed onderbouwd zijn.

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
- Claude vinkt een taak alleen af als er bewijs is dat hij klaar is.
- Claude verstuurt nooit zelf een mail: het zet een concept klaar dat wij nakijken.

Ook AI-verslagen van overleggen controleren we. De automatische samenvatting van de evaluatie noemde de deelnemers alleen "Spreker 1 tot 4" en bevatte transcriptiefouten; die zetten we eerst recht.

## Wat ik heb geleerd

- **Een AI-uitkomst is een begin, geen conclusie.** Een paar eerste signalen uit de AI-analyse bleken bij controle anders te liggen. Toetsen met echte aanvragen en met de mensen die het werk doen voorkwam verkeerde conclusies.
- **Een cijfer zegt pas iets als de definitie vaststaat.** Een contact is iets anders dan een aanvraag, en recente aanvragen kunnen nog worden gewonnen.
- **Goedkoop is niet altijd beter.** Het kanaal met de laagste kosten per aanvraag leverde naar verhouding minder serieuze verkoopkansen op dan een duurder kanaal. Je kijkt niet alleen naar kosten, maar naar wat ze opleveren.
- **Toegang en data zijn vaak de bottleneck, niet de AI.** Veel tijd ging naar rechten, koppelingen en afspraken over welke data we mogen gebruiken.
- **Professioneel samenwerken is een vak.** Een agenda maken, een overleg binnen het uur houden en besluiten vastleggen.

Daarna kwamen er zes lessen bij:

- **Een dashboard is voor de lezer, niet voor de maker.** Ik had alles laten zien wat we wisten, in plaats van wat de begeleiders nodig hebben om te sturen.
- **Twee cijfers die elkaar tegenspreken, kunnen allebei kloppen.** Het hangt af van welke kosten je door welk aantal deelt, net als bij kostprijsberekening in Finance & Control. Sindsdien zeg ik bij een bedrag altijd waar het per is.
- **Een cijfer op een handvol gevallen is geen stuurcijfer.** Zo'n cijfer toon ik als voorlopig, met het aantal gevallen erbij, en ik rangschik er niet op.
- **Je krijgt wat je meet.** Naast elk kosten- of volumecijfer hoort een kwaliteitscijfer, zoals hoeveel aanvragen klant worden.
- **Data achteraf repareren heeft grenzen.** De echte oplossing ligt bij de bron, en die ligt buiten ons team. Daarom staat bij elke maatregel wie hem kan uitvoeren.
- **AI controleren blijft nodig.** Een methode om de herkomst te bepalen leek logisch, maar gaf bij navragen per geval in ruim de helft van de gevallen een verkeerde uitkomst. Die gebruiken we niet. Ook het automatische verslag van een overleg moesten we corrigeren.

Lastig vond ik dat veel afhangt van anderen: besluiten, toegang tot systemen en een uitzondering op de regels voor koppelingen. Ik heb geleerd daar niet op te wachten, maar voorstellen uit te werken met opties en een eigen advies.

## Vooruitblik

Op 22 december bespreken we het voorstel over de herkomst van aanvragen. Er liggen drie keuzes voor de opdrachtgever: komt de herstelregel in het dashboard, welke normen gelden voor de datakwaliteit, en telt een gewonnen tweede aanvraag van dezelfde klant mee. Daarna bouwen we de live versie van het nieuwe dashboard op echte HubSpot-data. In januari volgen een kleine praktijktest met meting, een eindadvies, een presentatie en een overdracht, zodat de organisatie zelf verder kan.$md$,
  project_date = '2026-12-16'
where slug = 'stage-blue-current';

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('stage-blue-current', 'Interactief: twee cijfers, allebei waar', '/presentaties/blue-current-twee-cijfers.html', 'document'),
    ('stage-blue-current', 'Tussentijds verhaal deel 2 lezen (pdf, 6 pagina''s)', '/documenten/stage-blue-current-tussentijds-deel-2', 'document')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
