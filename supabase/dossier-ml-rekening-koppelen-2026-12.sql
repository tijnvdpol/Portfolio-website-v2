-- Voegt dossier toe op /projecten: leerverhaal waarin ik zelf een machine-learningmodel train dat
-- banktransacties aan grootboekrekeningen koppelt, en het vergelijk met Claude. Eenmalig uitvoeren
-- in de Supabase SQL Editor, NA projecten-2026-09.sql. Veilig om twee keer te draaien. Niet
-- uitgelicht. De bestanden staan in public/ (presentaties/, covers/): deploy de site eerst, anders
-- verwijzen de links nergens naartoe. Alle transacties en bedrijven in de dataset zijn fictief.

begin;

insert into public.projects
  (slug, title, summary, content, cover_image_url, tags, category, project_date, featured, published, sort_order)
select
  'ml-rekening-koppelen',
  'Eigen ML-model tegen Claude: wie boekt een bankafschrift beter?',
  $md$Ik trainde zelf een machine-learningmodel dat banktransacties aan grootboekrekeningen koppelt, en liet Claude dezelfde testset boeken. Bij bekende leveranciers scoren ze allebei 93,8%. Bij nieuwe leveranciers boekt mijn model er 1 van de 16 goed, Claude alle 16.$md$,
  $md$## Aanleiding

Boekhoudpakketten zoals Exact en Twinfield doen steeds vaker een "voorgestelde boeking". Als toekomstig controller wil ik begrijpen hoe dat werkt, en wanneer ik zo'n automatische boeking kan vertrouwen. Daarom trainde ik zelf een model, in plaats van er alleen over te lezen.

## Wat ik bouwde

- **Een fictieve dataset** van 400 banktransacties van een kleine webshop in sportvoeding, verdeeld over 10 grootboekrekeningen. De data is bewust rommelig, zoals echte afschriften: `BEA NR:4X21 ...`, SEPA-incasso's, kenmerken, dezelfde leverancier in verschillende schrijfwijzen en twijfelgevallen. Een script met een vaste seed maakt de data, zodat hij elke keer precies hetzelfde is.
- **Een Google Colab-notebook** dat het model traint: TF-IDF op woorden en op lettercombinaties, plus het bedrag, met logistische regressie (scikit-learn). Dat model is uitlegbaar: je kunt zien welke woorden voor welke rekening meewegen.
- **Een demo "Probeer zelf"**: je typt een transactie in en krijgt de top-3 rekeningen met de zekerheid. Onder de 50% zegt het model: laat een mens kijken.
- **Een leerlog** met mijn leervragen, bronnen, een log per sessie, de prompts die het best werkten en mijn eindreflectie.

Ik lees bijna geen Python. Daarom schreef AI de code, in kleine stappen en met uitleg per regel. Per stap schreef ik eerst een controlecel, zodat ik zelf kon zien of het klopte. De uitleg bij elke stap schreef ik in mijn eigen woorden.

## Testopzet

- Een testset van 80 transacties (20%) die het model nooit zag.
- 16 daarvan komen van leveranciers die helemaal niet in de trainingsdata staan: nieuwe leveranciers.
- Claude (Opus 5.5) boekte dezelfde 80 transacties in een privéchat, met alleen het rekeningschema en een korte omschrijving per rekening. Claude kreeg geen trainingsdata en geen antwoorden, zodat de vergelijking eerlijk is.

## Resultaat

| Testset | Mijn model | Claude |
|---|---|---|
| Totaal (80) | 76,2% (61 goed) | 95,0% (76 goed) |
| Bekende leveranciers (64) | 93,8% (60 goed) | 93,8% (60 goed) |
| Nieuwe leveranciers (16) | 6,2% (1 goed) | 100% (16 goed) |

**Mijn doel van 85% voor het eigen model heb ik niet gehaald.** Ik heb de data niet makkelijker gemaakt om het toch te halen. Bij bekende leveranciers zit het model ruim boven het doel. Bij nieuwe leveranciers mist het de kennis: het model kijkt alleen naar woorden en lettercombinaties die het al eens zag, en weet verder niets van de wereld.

## Wat me opviel

- **Mijn model kent het bedrijf, Claude kent de wereld.** Het model weet niet wat Primera voor winkel is. Bij een pinbetaling bij Primera die ik zelf intypte, keek het naar de vorm: een pinbetaling met een plaatsnaam, zoals bij tankstations. Het koos Autokosten (41%), met Kantoorbenodigdheden op twee (36%). Omdat het onder de 50% bleef, gaf het zelf aan dat een mens moest kijken. Claude herkent zo'n winkel meteen.
- **Het model leert interne afspraken.** Bij Albert Heijn bepaalt het bedrag de rekening: een klein bedrag is Kantoorbenodigdheden, een groot bedrag Marketing. Dat haalde het model zelf uit de data.
- **Claude kent die afspraken niet.** Een klein bedrag bij een tankstation boekte Claude twee keer op Autokosten. Bij zo'n bedrag is het waarschijnlijk eten of drinken, geen brandstof.
- **Eén woord maakt veel uit.** Toen ik bij Primera "kantoorartikelen" in de omschrijving zette, ging Kantoorbenodigdheden van 36% naar 53%, en stond die rekening op één. Een spelfout ("Alberth heijen") bracht het model juist in de war. Op een echt afschrift komt dat weinig voor, want dat maakt een systeem.

## Wat dit betekent voor een controller

1. **Laat de zekerheid zien.** Ik vertrouw een automatische boeking pas als ik kan zien hoe zeker het model is. Bij een lage zekerheid controleert een mens de boeking.
2. **Houd een steekproef, ook bij hoge zekerheid.** Een model kan zeker zijn en toch fout zitten.
3. **Combineer kennis van het bedrijf met kennis van de wereld.** Een eigen model voor vaste leveranciers en een taalmodel voor nieuwe zou beide zwakke plekken opvangen.

## Kritische noot

De data is fictief en gemaakt door een script. Echte afschriften zijn nog rommeliger, en een echte administratie heeft veel meer rekeningen. De testset is klein: bij nieuwe leveranciers zijn het maar 16 transacties. En Claude is een algemeen taalmodel: het boekt goed, maar je ziet niet waarom, en je kunt het niet zelf bijsturen met de interne afspraken van een bedrijf.

## Wat ik heb geleerd

- Machine learning leert van eerdere data: het herkent woorden en lettercombinaties en koppelt die aan een rekening. De tekst zelf begrijpt het niet.
- Je test een model op data die het nooit zag. Anders lijkt de score beter dan hij in werkelijkheid is.
- Een controlecel vooraf maakt "klaar" objectief, ook als je de code zelf niet kunt schrijven.
- AI werkt het best als docent: laat het uitleggen en je eigen test beoordelen, in plaats van alleen het resultaat over te nemen.$md$,
  '/covers/ml-rekening-koppelen.jpg',
  array['AI', 'Data-analyse', 'Interne beheersing'],
  'Machine learning',
  '2026-11-30',
  false,
  true,
  190
where not exists (select 1 from public.projects where slug = 'ml-rekening-koppelen');

insert into public.project_attachments (project_id, file_name, file_url, file_type)
select p.id, v.file_name, v.file_url, v.file_type
from (
  values
    ('ml-rekening-koppelen', 'Presentatie: mijn model tegen Claude, op 80 testtransacties', '/presentaties/ml-rekening-koppelen.html', 'document')
) as v (slug, file_name, file_url, file_type)
join public.projects p on p.slug = v.slug
where not exists (
  select 1 from public.project_attachments a where a.project_id = p.id and a.file_url = v.file_url
);

commit;
