-- Voegt dossier toe op /projecten: Spierfunctie, een 3D-lichaam waarin je een spier aanklikt en ziet
-- wat hij doet. Eenmalig uitvoeren in de Supabase SQL Editor, NA projecten-2026-09.sql. Veilig om twee
-- keer te draaien. Niet uitgelicht. De cover staat in public/covers/: deploy de site eerst. De app
-- zelf staat op Vercel (project spierfunctie), de code op GitHub (tijnvdpol/3D-spier).

begin;

insert into public.projects
  (slug, title, summary, content, cover_image_url, tags, category, project_date, featured, published, sort_order)
select
  'spierfunctie',
  'Spierfunctie: klik een spier aan en zie wat hij doet',
  $md$Een webapp die ik voor mezelf bouwde om te leren wat spieren doen. Je draait een 3D-lichaam, klikt een spier aan en ziet waar hij begint en aanhecht, bij welke bewegingen hij meedoet en hoe hij daarbij korter wordt. De inhoud is gecontroleerd tegen bronnen voordat ik hem vertrouw.$md$,
  $md$## Waarom ik dit bouwde

Ik train veel, en ik wilde beter begrijpen welke spier wat doet bij een oefening. Boeken en sites geven lijsten met oorsprong, aanhechting en functie, maar die blijven bij mij niet hangen. Ik wilde de spier zien zitten en zien bewegen. Daarom bouwde ik een app voor mezelf: een lichaam dat je kunt draaien, en per spier een uitleg met een animatie.

## Wat de app doet

- **3D-lichaam:** slepen is draaien, scrollen is zoomen, klikken is een spier kiezen. Links en rechts lichten samen op. Een klik op een pees gaat erdoorheen naar de spier eronder, een klik op een bot doet niets.
- **Uitlegpaneel:** de Latijnse naam met de Nederlandse naam erbij, waar de spier begint en aanhecht, een korte uitleg, oefeningen en de bronnen.
- **Bewegingen met animatie:** per beweging een 2D-animatie die laat zien hoe de spier korter wordt, met de rol van de spier (hoofdbeweger of helper) en welke andere spieren meedoen.
- **Zoeken zoals in de sportschool:** het zoekveld vindt spieren op Latijnse en Nederlandse naam, maar ook op "lats", "traps" of "rotator cuff". Kies je een resultaat, dan draait de camera naar de spier.
- **Doorzichtig maken:** een spier die over een andere ligt, maak je doorzichtig. Dan klik je erdoorheen naar de spier eronder.
- **Nu uitgewerkt:** 20 spieren van schouder, borst, bovenrug en arm, met 17 bewegingen. Het model bevat het hele lichaam: een spier die nog niet is uitgewerkt, toont zijn Latijnse naam en "nog niet uitgewerkt".

## Inhoud die je kunt vertrouwen

De uitleg bij de spieren is met AI geschreven. Dat is snel, maar een fout in een leerapp leer je jezelf gewoon aan. Daarom heeft elke spier een status: *alleen naam*, *concept* of *gecontroleerd*. Een conceptspier krijgt in de app het label "nog niet gecontroleerd". Alleen ik zet een spier op gecontroleerd, na mijn eigen controle.

Voor de schouder werd elke bewering vergeleken met Kenhub, TeachMeAnatomy, de UW Muscle Atlas, Wikipedia en EMG-onderzoek. Dat gaf 28 bevindingen: 2 fout, 12 onnauwkeurig en 14 suggesties. Een voorbeeld: de app zei dat de supraspinatus vooral aan het begin van het zijwaarts heffen werkt. EMG-onderzoek laat zien dat hij door de hele beweging meewerkt. De duidelijke fouten zijn verwerkt. Zeven punten waar bronnen het oneens zijn, liggen bij mij om te beslissen. Nu staan 5 spieren op gecontroleerd en 15 op concept.

## Techniek

- React en TypeScript met react-three-fiber voor het 3D-lichaam. De animaties zijn SVG-tekeningen die door rekenfuncties worden aangestuurd.
- Het model komt uit Z-Anatomy (open data, licentie CC BY-SA 4.0). Een eigen script zet het om: fascia's en slijmbeurzen die klikken zouden onderscheppen, gaan eruit, en alles wordt vereenvoudigd en gecomprimeerd tot ongeveer 7,4 MB. De bronvermelding staat altijd in beeld.
- De app laadt niets van internet: geen lettertypen, geen CDN. Na het bouwen draait hij ook zonder netwerk.
- Tests voor de data en de rollen, het zoeken, de geometrie, de animaties en het paneel, plus een controle met Playwright dat de app offline werkt.

## Wat ik ervan leerde

- **AI-inhoud is een concept tot iemand het controleert.** Met een status per spier zie ik in één oogopslag wat ik kan vertrouwen. Dat is hetzelfde als bij een controller: werk is pas af na het vier-ogenprincipe.
- **Bronnen zijn het niet altijd eens.** Leerboeken en meetonderzoek zeggen soms iets anders. Dan moet je kiezen en opschrijven waarom, in plaats van de eerste bron te volgen.
- **Begin met het grootste risico.** Eerst moest het 3D-model werken en klein genoeg zijn. Pas daarna had het zin om inhoud te schrijven.

## Volgende stap

De set die ik wil uitwerken telt 45 spieren. Na schouder en arm komen het been en daarna de romp.$md$,
  '/covers/spierfunctie.jpg',
  array['Webapp', '3D'],
  'Webapplicatie',
  '2026-12-15',
  false,
  true,
  220
where not exists (select 1 from public.projects where slug = 'spierfunctie');

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('spierfunctie', 'Live applicatie', 'https://spierfunctie.vercel.app/', 'demo'),
    ('spierfunctie', 'Broncode op GitHub', 'https://github.com/tijnvdpol/3D-spier', 'github')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
