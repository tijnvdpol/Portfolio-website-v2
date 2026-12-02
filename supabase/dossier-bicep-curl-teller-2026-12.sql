-- Voegt dossier toe op /projecten: de Bicep Curl Teller, een webapp die met de webcam bicep curls
-- telt en halve herhalingen en zwaaien afkeurt. Eenmalig uitvoeren in de Supabase SQL Editor, NA
-- projecten-2026-09.sql. Veilig om twee keer te draaien. Niet uitgelicht. De app en de cover staan
-- in public/ (demo/, covers/): deploy de site eerst, anders verwijzen de links nergens naartoe.

begin;

insert into public.projects
  (slug, title, summary, content, cover_image_url, tags, category, project_date, featured, published, sort_order)
select
  'bicep-curl-teller',
  'Bicep Curl Teller: herhalingen tellen met je webcam',
  $md$Webapp die met de webcam bicep curls telt, per arm, en halve herhalingen en zwaaien afkeurt. De houdingsherkenning draait helemaal in de browser: er wordt geen beeld verstuurd of opgeslagen.$md$,
  $md$## Wat de app doet

- **Tellen per arm:** links en rechts hebben elk een eigen teller, met een hoekmeter die live de ellebooghoek laat zien. Bovenin staan het totaal en het aantal afgekeurde herhalingen.
- **Afkeuren:** een herhaling telt alleen als de arm helemaal omhoog én weer helemaal gestrekt is geweest. Anders volgt een melding in beeld: "Halve rep – helemaal omhoog!" of "Strek je arm helemaal!".
- **Zwaaien herkennen:** schuift de elleboog te ver naar voren of leun je achterover, dan keurt de app de herhaling af en zegt wat er misging: "Elleboog stilhouden!" of "Niet achteroverleunen!".
- **Groot en duidelijk:** donker thema met grote cijfers, zodat je het ook op een groot scherm of beamer kunt volgen. Een goede herhaling geeft een piepje.
- **Instellingen (toets S):** schuifregelaars voor alle grenshoeken, en een meetblok dat per herhaling laat zien hoe ver elleboog en romp bewogen.

## Hoe het werkt

1. **Houding herkennen:** MediaPipe Pose Landmarker zoekt in elk videoframe 33 punten op het lichaam. Het model wordt één keer gedownload; daarna gebeurt alles lokaal. De app gebruikt de GPU, en valt terug op de processor als dat niet lukt.
2. **Hoeken rekenen:** de ellebooghoek komt uit de 3D-punten van schouder, elleboog en pols, via het inproduct van twee vectoren. Een voortschrijdend gemiddelde over 3 frames vlakt het trillen af.
3. **Toestandsmachine per arm:** elke arm doorloopt vier fasen: wacht, onder (gestrekt), omhoog en boven. Pas bij de overgang van boven terug naar gestrekt telt de herhaling.
4. **Zwaaicontrole:** de app vergelijkt de stand van de bovenarm en de romp met de houding aan het begin van de herhaling. Eén uitschieter telt niet: de beweging moet 3 frames achter elkaar te ver zijn.

## Afstellen: eerst meten, dan grenzen zetten

De eerste versie gaf bij mij steeds "Niet zwaaien!". Op de hoekmeter zag ik waarom: recht voor de camera mat ik gestrekt ongeveer 145° en helemaal gebogen ongeveer 95°. De grenzen stonden op 150° en 58°. Een herhaling werd dus nooit afgesloten, en de zwaaicontrole bleef mijn houding vergelijken met het begin van die ene, eindeloze herhaling. Elke kleine verschuiving telde op tot een melding.

Wat ik aanpaste:

- De grenzen gelden nu op basis van mijn eigen meting, ongeveer 10° binnen elk uiterste: gestrekt boven 135°, gebogen onder 105°.
- De zwaaicontrole kijkt naar de verandering sinds het begin van de herhaling, niet naar een vaste hoek. Bij een hangende arm staat de bovenarm al 10 tot 20° van de romplijn af, omdat de heupen smaller zijn dan de schouders.
- De melding zegt nu wélk deel bewoog, en het meetblok laat de getallen zien. Zo kun je een grens onderbouwd bijstellen in plaats van te gokken.

Dat de gemeten hoeken zo dicht bij elkaar liggen, komt door de camerastand. Van voren wijst de onderarm naar de lens, en die diepte schat het model slecht. Schuin voor de camera staan geeft betrouwbaardere hoeken.

## Techniek

- Eén HTML-bestand met gewone JavaScript, zonder build-stap.
- MediaPipe Tasks Vision (Pose Landmarker) voor de houdingsherkenning, de Web Audio API voor het piepje en een SVG-hoekmeter.
- Privacy: het camerabeeld verlaat de browser niet. Alleen de bibliotheek en het model worden van internet geladen.

## Wat ik ervan leerde

- **Een grens moet passen bij wat je echt meet.** Met grenzen die net buiten de werkelijkheid lagen, kon de app geen herhaling afsluiten en gaf hij vooral valse meldingen. Dat is bij een interne controle niet anders: te veel valse meldingen en niemand neemt ze nog serieus.
- **Een melding moet zeggen wat er misging.** "Niet zwaaien!" was niet genoeg om het probleem te vinden. Met aparte meldingen en zichtbare meetwaarden wel.
- **Meet relatief als het startpunt per persoon verschilt.** Iedereen staat anders. Vergelijken met het begin van de herhaling is eerlijker dan één vaste hoek voor iedereen.$md$,
  '/covers/bicep-curl-teller.jpg',
  array['Webapp', 'AI'],
  'Webapplicatie',
  '2026-12-02',
  false,
  true,
  200
where not exists (select 1 from public.projects where slug = 'bicep-curl-teller');

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('bicep-curl-teller', 'Live applicatie (webcam nodig)', '/demo/bicep-curl-teller.html', 'demo')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
