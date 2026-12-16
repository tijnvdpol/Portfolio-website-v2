-- Voegt dossier toe op /projecten: de V8 met roots-blower, een interactieve 3D-motor voor de grow &
-- show. Eenmalig uitvoeren in de Supabase SQL Editor, NA projecten-2026-09.sql. Veilig om twee keer
-- te draaien. Niet uitgelicht. De cover staat in public/covers/: deploy de site eerst. De app zelf
-- staat op Vercel (project auto-motor), de code op GitHub (tijnvdpol/Auto-motor).

begin;

insert into public.projects
  (slug, title, summary, content, cover_image_url, tags, category, project_date, featured, published, sort_order)
select
  'v8-roots-blower',
  'V8 met roots-blower: een motor in 3D die je uit elkaar haalt',
  $md$Een draaiende V8 met supercharger in de browser, gebouwd voor de grow & show. Je stelt het toerental in, haalt de motor in fasen uit elkaar, klikt op een onderdeel voor uitleg en maakt in de foto-modus een fotorealistisch beeld. Alles zit in één HTML-bestand.$md$,
  $md$## Wat de app doet

- **Een draaiende motor:** een V8 met 90° crossplane-krukas en ontstekingsvolgorde 1-8-4-3-6-5-7-2. Het klepmechaniek beweegt mee: nokkenas, stoters, stoterstangen, tuimelaars, kleppen en veren. De roots-blower bovenop draait via een getande riem 1,5 keer zo snel als de krukas.
- **Gas geven:** met de schuif *Toerental* ga je van 0 tot 7000 toeren per minuut, en de gaskleppen gaan mee open. Met *Slow-motion* vertraag je alles tot 60 keer, zodat je ziet wat de kleppen en zuigers doen.
- **Uit elkaar halen (E):** de motor valt in fasen uit elkaar, van buiten naar binnen: eerst de carburateurs en de kabels, dan de blower en de poelies, en zo verder tot het blok.
- **Uitleg per onderdeel:** klik op een onderdeel en er verschijnt een infokaart met wat het is en wat het op dat moment doet. Met *Doorkijk* wordt de behuizing doorzichtig.
- **Show-modus (S):** een camerarit van ongeveer 45 seconden langs de motor, voor op de beamer.
- **Foto-modus (F):** de motor bevriest en een path tracer bouwt een fotorealistisch beeld op, tot 600 samples. Je kunt onscherpte en belichting instellen, op een onderdeel scherpstellen en het beeld als PNG opslaan.

## Hoe ik het bouwde

Ik bouwde de motor met Claude Code, in vier stappen. Vóór elke stap legden we vast wat er moest gebeuren.

1. **Werkende motor (fase 1 tot 3):** de mechaniek met krukas, kleppen en blower. Daarna de exploded view, de infokaarten, de show-modus en de foto-modus.
2. **Ontwerp voor een echter uiterlijk:** de eerste versie werkte, maar zag eruit als een nette CAD-tekening. Alles was even schoon en glanzend. Mijn referentie was een foto van een street machine met blower. In een ontwerpdocument stonden de doelen en ook de **anti-doelen**: wanneer is het mislukt, ook als het werkt? Bijvoorbeeld als de demo schokkeriger wordt, als nieuwe onderdelen geen uitleg hebben of in de exploded view door elkaar zweven, of als de foto-modus vlekken geeft.
3. **Vier verbeterstappen:** echte studioverlichting (een HDRI-opname van Poly Haven) en materialen met eigen karakter, zoals gietwerk, gepolijst aluminium, chroom en rubber. Daarna een geribde blower met twee carburateurs, een brede getande riem met opengewerkte poelies, en ten slotte de onderdelen die je bij een echte motor meteen herkent: waterpomp, dynamo, verdeler met bougiekabels, oliefilter, slangen en motorsteunen.
4. **Keuzes die ik zelf maakte:** de motor staat los in een studio, zonder motorruimte eromheen. Het blok is zwart gelakt. En alles is zelf gebouwd in plaats van kant-en-klare 3D-modellen, omdat de onderdelen moeten bewegen, uit elkaar gaan en aanklikbaar zijn.

## Techniek

- Eén HTML-bestand met Three.js, zonder build-stap. De path tracer (three-gpu-pathtracer) wordt pas geladen als je de foto-modus opent.
- Een budget voor de rekenkracht: maximaal ongeveer 1000 draw calls op kwaliteit "hoog". Na alle extra onderdelen zit de motor op 813 tot 823. Onderdelen met hetzelfde materiaal zijn daarvoor samengevoegd. Haalt de computer het niet, dan schakelt de app zelf terug naar "laag".
- Terugvalopties: lukt het laden van de studio-HDRI of de oppervlaktetexturen niet, dan gebruikt de motor een ingebouwde omgeving en zelfgetekende texturen.
- Getest zonder grafische kaart met Playwright: screenshots vanuit vijf standpunten, een controle of elk onderdeel een infokaart en een plek in de exploded view heeft, en of het met de muis aan te wijzen is.

## Wat ik ervan leerde

- **Schrijf op wanneer iets mislukt is, niet alleen wat het moet worden.** De anti-doelen hielden de verbeteringen eerlijk: een mooiere motor die schokt op de beamer is geen verbetering.
- **Spreek een budget af en meet het.** Met een grens van 1000 draw calls kon ik bij elke stap zien of er nog ruimte was, in plaats van te wachten tot het traag werd.
- **Bouw in kleine stappen die je los kunt bekijken.** Elke stap was een eigen versie. Zo zag ik meteen wat een verandering deed, en kon ik kiezen, zoals bij de kleur van het blok.$md$,
  '/covers/v8-roots-blower.jpg',
  array['Webapp', '3D'],
  'Webapplicatie',
  '2026-12-15',
  false,
  true,
  210
where not exists (select 1 from public.projects where slug = 'v8-roots-blower');

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('v8-roots-blower', 'Live applicatie', 'https://auto-motor-alpha.vercel.app/', 'demo'),
    ('v8-roots-blower', 'Broncode op GitHub', 'https://github.com/tijnvdpol/Auto-motor', 'github')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
