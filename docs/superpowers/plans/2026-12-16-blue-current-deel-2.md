# Blue Current deel 2 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Een nieuwe presentatiepagina "Twee cijfers, allebei waar" en het stagedossier van Blue Current bijgewerkt tot en met 16 december.

**Architecture:** Statische, zelfstandige HTML-bestanden in `public/presentaties/` (zelfde patroon als de bestaande presentaties). De pdf komt in `public/bewijs/` en wordt geregistreerd in `src/data/documents.ts`. De dossierinhoud staat in Supabase en wordt bijgewerkt met een SQL-bestand dat Tijn zelf draait.

**Tech Stack:** HTML/CSS/vanilla JS, Vite + React + TS (alleen voor de documents-registratie), Postgres-SQL. Tests: `node --test` met `playwright-core` (systeem-Chrome op `/usr/bin/google-chrome`) en `@electric-sql/pglite`, geïnstalleerd in `/home/claude/checks/` buiten de repo. De repo heeft zelf geen testopzet en krijgt er geen bij.

**Spec:** `docs/superpowers/specs/2026-12-16-blue-current-deel-2-design.md`

## Global Constraints

- Nederlands, korte zinnen, toon van `stage-blue-current-pilot.html`.
- Geen namen van collega's, klanten, het marketingbureau of de installatiepartner. Geen logo's of huisstijl van Blue Current. Geen echte cijfers.
- In elke stap van de nieuwe pagina staat "Voorbeeldcijfers" zichtbaar in beeld.
- Fonts: Archivo + JetBrains Mono (Google Fonts, zoals op de bestaande pagina). Kleuren: de CSS-variabelen `--inkt --papier --kaart --lijn --grijs --stroom --stroom-tekst --samen --blauw --scherm` uit `stage-blue-current-pilot.html`.
- Elke stap past zonder scrollen in een viewport van 1280×720 (laptop van 1280×800 min de browserbalk). Bij 390×844 geen horizontale scroll.
- Tijn draait de SQL zelf: niets uitvoeren tegen Supabase. Niet pushen zonder zijn akkoord.
- Voorbeeldcijfers (vastgelegd in dit plan, verzonnen):
  - Alle mediakosten (alle kanalen): € 12.000. Alle aanvragen: 200. Dat geeft het bureaucijfer € 60 per aanvraag.
  - Kosten van één campagne: € 4.500. Trechter van die campagne: 600 klikken, 540 websitebezoeken, 60 aanvragen, 3 gewonnen klanten. Dat geeft € 75 per aanvraag en het eigen cijfer € 1.500 per gewonnen klant.
  - Stapfactoren in de trechter: klik → aanvraag ×10 (€ 7,50 → € 75), aanvraag → klant ×20 (€ 75 → € 1.500). De grootste sprong zit dus bij aanvraag → klant.

## Review Focus

1. **Teller en noemer horen niet bij elkaar** (alle kosten / campagne-aanvragen of campagnekosten / alle aanvragen). Verwacht: het bedrag staat er wel, maar met de waarschuwing "Scheef: teller en noemer gaan niet over dezelfde groep". Nooit een geloofwaardig getal zonder die kanttekening.
2. **Bezoeker zonder presentatiemodus** (telefoon, gewoon scrollen). Verwacht: alle vier de stappen zijn zichtbaar en bruikbaar. Niets zit alleen achter toetsen verstopt.
3. **Projector of laptop met browserbalk** (viewport 1280×720). Verwacht: elke stap past volledig.
4. **SQL twee keer draaien.** Verwacht: geen dubbele bijlagen en geen dubbel toegevoegde tekst.
5. **Lezer denkt dat het echte cijfers zijn.** Verwacht: "Voorbeeldcijfers" staat in elke stap in beeld, en de voetregel zegt "geen interne data".

---

### Task 0: Branch en testomgeving

- [ ] **Step 1:** `cd /home/claude/portfolio && git checkout -b claude/blue-current-deel-2`
- [ ] **Step 2:** `mkdir -p /home/claude/checks && cd /home/claude/checks && npm init -y && npm i playwright-core @electric-sql/pglite`
- [ ] **Step 3:** Commit spec en plan: `git add -- docs/superpowers && git commit -m "Ontwerp en plan: Blue Current deel 2" -- docs/superpowers`

### Task 1: Rekenkern van de pagina

**Files:**
- Create: `public/presentaties/blue-current-twee-cijfers.html` (in deze task alleen het `<script>` met de rekenkern, plus een lege body)
- Test: `/home/claude/checks/twee-cijfers-reken.test.mjs`

**Interfaces:**
- Produces: `window.TweeCijfers.bereken(teller, noemer)` met `teller ∈ {'alle-kosten','campagne-kosten'}` en `noemer ∈ {'alle-aanvragen','campagne-aanvragen','gewonnen'}`. Het resultaat is `{ bedrag: number, per: string, scheef: boolean, voorlopig: boolean, n: number }`.
  - `per` is altijd `'per aanvraag'` of `'per gewonnen klant'`.
  - `scheef` geldt als de teller "alle" en de noemer "campagne" is, of andersom. `'gewonnen'` telt als campagne.
  - `voorlopig` is true als `n < 10`.
  - Daarnaast `window.TweeCijfers.formatEuro(n) → string` met nl-NL-notatie: `€ 1.500`, `€ 7,50`, `€ 60`.

- [ ] **Step 1: Schrijf de falende test**

```js
// laadt file:// pagina in headless Chrome, evalueert window.TweeCijfers
test('bureaucijfer', () => eq(bereken('alle-kosten','alle-aanvragen'), {bedrag:60, per:'per aanvraag', scheef:false, voorlopig:false, n:200}))
test('eigen cijfer', () => eq(bereken('campagne-kosten','gewonnen'), {bedrag:1500, per:'per gewonnen klant', scheef:false, voorlopig:true, n:3}))
test('campagne per aanvraag', () => eq(bereken('campagne-kosten','campagne-aanvragen').bedrag, 75))
test('scheef 1', () => assert(bereken('alle-kosten','campagne-aanvragen').scheef))
test('scheef 2', () => assert(bereken('campagne-kosten','alle-aanvragen').scheef))
test('scheef 3', () => assert(bereken('alle-kosten','gewonnen').scheef))
test('euro', () => deepEqual([formatEuro(1500), formatEuro(7.5), formatEuro(60)], ['€ 1.500','€ 7,50','€ 60']))
```

- [ ] **Step 2:** `node --test /home/claude/checks/twee-cijfers-reken.test.mjs`. Verwacht: FAIL (`TweeCijfers` undefined).
- [ ] **Step 3:** Implementeer de rekenkern met de getallen uit Global Constraints als één `DATA`-object bovenin het script.
- [ ] **Step 4:** Draai de test opnieuw. Verwacht: PASS (7/7).
- [ ] **Step 5:** Commit: `git commit -m "Twee cijfers: rekenkern" -- public/presentaties/blue-current-twee-cijfers.html`

### Task 2: De pagina in vier stappen

Laad eerst de frontend-design-skill. Blijf binnen de beeldtaal uit Global Constraints.

**Files:**
- Modify: `public/presentaties/blue-current-twee-cijfers.html`
- Test: `/home/claude/checks/twee-cijfers-ui.test.mjs`

**Interfaces:**
- Consumes: `TweeCijfers.bereken`, `TweeCijfers.formatEuro` (Task 1)
- Produces: secties `<section class="stap" id="stap-1">` t/m `id="stap-4"`. Knopgroepen `[data-teller]` en `[data-noemer]` (radio-achtig, `aria-pressed`). Uitkomst in `#uitkomst-bedrag`, `#uitkomst-per` en `#uitkomst-waarschuwing`.

Inhoud per stap (zoals in de spec):
1. **Haak.** Twee grote bedragen: "Rapportage marketingbureau · € 60 per klant" en "Ons dashboard · € 1.500 per klant", met de vraag "Welke klopt?".
2. **Onthulling.** Teller- en noemerknoppen. Standaardkeuze: `alle-kosten` / `alle-aanvragen`. Als je de knoppen goed zet, staan beide cijfers uit stap 1 er weer. Bij `voorlopig` een label "Voorlopig · 3 gevallen". Bij `scheef` de waarschuwing uit Review Focus 1.
3. **Trechter.** Klik 600 → bezoek 540 → aanvraag 60 → gewonnen 3, met de kosten per stap. De ×20-sprong (aanvraag → klant) is gemarkeerd als grootste sprong. Tussen bezoek en aanvraag twee markeringen: "Cookiebanner: HubSpot meet pas na toestemming" en "Formulier stuurt geen campagnegegevens mee".
4. **Les.** "Zeg altijd waar een bedrag per is." Daaronder twee kanttekeningen: weinig gevallen betekent voorlopig en niet rangschikken; naast elk kostencijfer een kwaliteitscijfer.

- **Navigatie:** `→` / `spatie` / `PageDown` gaat naar de volgende stap, `←` / `PageUp` naar de vorige. Dat werkt via `scrollIntoView` op de volgende `.stap` (scroll-snap), zodat gewoon scrollen ook werkt.
- **Voetregel:** "Voorbeeldcijfers, geen interne data van Blue Current" en de link "← Terug naar het dossier" naar `/projecten/stage-blue-current`.

- [ ] **Step 1: Schrijf de falende tests**

```js
test('vier stappen', ...)            // 4 × .stap
test('voorbeeldcijfers per stap', ...) // elke .stap bevat tekst "Voorbeeldcijfers"
test('knoppen geven bureaucijfer', ...) // klik alle-kosten + alle-aanvragen → #uitkomst-bedrag "€ 60", #uitkomst-per "per aanvraag"
test('knoppen geven eigen cijfer', ...) // campagne-kosten + gewonnen → "€ 1.500", "per gewonnen klant", tekst "Voorlopig · 3 gevallen" zichtbaar
test('scheef zichtbaar', ...)        // alle-kosten + gewonnen → #uitkomst-waarschuwing zichtbaar, bevat "Scheef"
test('pijl rechts → stap 2', ...)    // na ArrowRight ligt #stap-2 top binnen 0..10px van viewport-top
test('past op 1280×720', ...)        // voor elke .stap: scrollHeight <= 720
test('mobiel geen h-scroll', ...)    // 390×844: document.documentElement.scrollWidth <= 390
test('geen verboden namen', ...)     // body-tekst bevat geen "HubSpot-logo", geen bureaunaam; alleen "Blue Current" in voetregel/titel
```

- [ ] **Step 2:** Draai de tests. Verwacht: FAIL.
- [ ] **Step 3:** Bouw de pagina.
- [ ] **Step 4:** Draai de tests. Verwacht: PASS (9/9).
- [ ] **Step 5:** Maak met playwright screenshots van elke stap op 1280×720 en op 390×844, en bekijk ze met Read. Controleer of de tekst leesbaar is, er niets overlapt, het één beeldtaal is met de laadbalk-pagina en de haak in één oogopslag te snappen is. Herstel wat niet klopt.
- [ ] **Step 6:** Commit: `git commit -m "Twee cijfers: pagina in vier stappen" -- public/presentaties/blue-current-twee-cijfers.html`

### Task 3: Laadbalk-tijdlijn bijwerken

**Files:**
- Modify: `public/presentaties/stage-blue-current-pilot.html`
- Test: `/home/claude/checks/tijdlijn.test.mjs`

- Zet de constanten `KLAAR = 6` en `BEZIG = 7` (week 6 van 12, 50%). Werk de teksten van stand en percentage bij. Werk `<meta description>` bij ("eerste zes weken").
- De stap "8 december · Evaluatie" krijgt `rol: 'samen'`, met wat er besloten is: eerst een werkende versie, kosten per aanvraag en alleen de eerste aanvraag, officiële koppelingen. Les: "je krijgt wat je meet".
- Vervang "Daarna · Automatiseringsvoorstellen". Nieuwe stappen in volgorde:
  - Week 4 · Dashboard naar de wensen van de opdrachtgever (`samen`): MVP, tabblad Datakwaliteit, herkomstregel als voorstel met aan-uitknop, procesbeschrijving v3 gevalideerd.
  - Week 5 · Twee cijfers verklaard (`samen`): met een link naar `blue-current-twee-cijfers.html`.
  - Week 5 · Huisstijl als design system (`eigen`).
  - Week 5 · Tips voor werken met Claude (`samen`).
  - Week 6 · Waar aanvragen vandaan komen (`samen`): voorstel van 16 december.
  - Week 6 · Nieuw dashboardontwerp en verbeterplan (`samen`; het verbeterplan is `eigen`, dat staat in de tekst). Intern: "Het ontwerp is intern; de lessen staan op de pagina Twee cijfers."
  - Gepland: 22 december · keuzes voor de opdrachtgever; Daarna · live dashboard op echte data; Januari · praktijktest en overdracht.
- De lessen komen letterlijk inhoudelijk uit "Wat ik geleerd heb" van het tussentijdse verhaal deel 2.

- [ ] **Step 1: Falende tests:** het percentage toont "50%". Er staat geen stap met titel "Evaluatie" en rol `gepland`. Er bestaat een link naar `blue-current-twee-cijfers.html`. Het aantal stappen is 13. De pagina past nog op 1280×800 (`document.body.scrollHeight <= 800` op de beginstand).
- [ ] **Step 2:** Draai de tests. Verwacht: FAIL.
- [ ] **Step 3:** Pas de pagina aan.
- [ ] **Step 4:** Draai de tests. Verwacht: PASS. Maak een screenshot op 1280×800 en bekijk die.
- [ ] **Step 5:** Commit: `git commit -m "Tijdlijn Blue Current tot en met week 6" -- public/presentaties/stage-blue-current-pilot.html`

### Task 4: Pdf deel 2 in de reader

**Files:**
- Create: `public/bewijs/blue-current/stage-blue-current-tussentijds-verhaal-deel-2.pdf` (kopie van `/mnt/user-data/uploads/c6f4fc57-Mijn_stage_bij_Blue_Current___tussentijds_verhaal_deel_2.pdf`)
- Modify: `src/data/documents.ts`. Voeg een item toe na `stage-blue-current-tussentijds`:
  - slug: `'stage-blue-current-tussentijds-deel-2'`
  - projectSlug: `'stage-blue-current'`
  - title: `'Mijn stage bij Blue Current: tussentijds verhaal (deel 2)'`
  - subtitle: `'Week 4 t/m 6 van de AI-pilot: de evaluatie, twee cijfers die elkaar tegenspraken, de herkomst van aanvragen en een nieuw dashboardontwerp. Namen en interne cijfers zijn bewust weggelaten.'`
  - downloadName: `'Stage Blue Current - tussentijds verhaal deel 2.pdf'`

- [ ] **Step 1:** Kopieer de pdf en voeg het item toe.
- [ ] **Step 2:** Draai `npm ci && npm run build && npm run lint`. Verwacht: build slaagt, lint geeft geen nieuwe fouten.
- [ ] **Step 3:** `npm run preview` en open `/documenten/stage-blue-current-tussentijds-deel-2` met playwright. Verwacht: de pdf-reader toont pagina 1 met de titel "Mijn stage bij Blue Current – tussentijds verhaal (deel 2)".
- [ ] **Step 4:** Commit: `git commit -m "Tussentijds verhaal deel 2 in de reader" -- public/bewijs/blue-current src/data/documents.ts`

### Task 5: SQL voor het dossier

**Files:**
- Create: `supabase/dossier-stage-blue-current-deel-2-2026-12.sql`
- Test: `/home/claude/checks/sql.test.mjs`

**Interfaces:**
- Consumes: de rij `projects.slug = 'stage-blue-current'` (uit `dossier-stage-blue-current-2026-12.sql`); de documentslug uit Task 4; het bestand uit Task 2.

**Gedrag:**
- In één transactie, met een kopcommentaar zoals in het bestaande bestand: na welk bestand je dit draait, dat je eerst deployt, en wat bewust niet op de site staat.
- `update public.projects set content = $md$…$md$, summary = $md$…$md$, project_date = '2026-12-16' where slug = 'stage-blue-current'`. Dit is de volledige nieuwe inhoud, niet een append. Daardoor is twee keer draaien vanzelf veilig.
- De nieuwe content behoudt de secties van deel 1. Vervangen worden: de kop "Wat ik heb gedaan (week 1 t/m 3)", die nu "week 1 t/m 6" wordt met een subkop "Week 4 t/m 6"; "Wat ik heb geleerd", die de vijf lessen van deel 2 krijgt; en "Vooruitblik", nu 22 december, de live versie en januari. Er komt een link naar `/presentaties/blue-current-twee-cijfers.html`.
- Twee bijlagen met het `where not exists`-patroon:
  - `'Interactief: twee cijfers, allebei waar'` → `/presentaties/blue-current-twee-cijfers.html`
  - `'Tussentijds verhaal deel 2 lezen (pdf, 6 pagina''s)'` → `/documenten/stage-blue-current-tussentijds-deel-2`

- [ ] **Step 1: Falende test.** In pglite: maak minimale tabellen `projects(id, slug, title, summary, content, cover_image_url, tags text[], category, project_date date, featured, published, sort_order)` en `project_attachments(id, project_id, file_name, file_url, file_type)`. Draai `dossier-stage-blue-current-2026-12.sql` en daarna het nieuwe bestand **twee keer**. Assert:
  - het aantal bijlagen voor `stage-blue-current` is 4;
  - `content` bevat precies één keer "Week 4 t/m 6";
  - `content` bevat "blue-current-twee-cijfers";
  - `project_date` is `2026-12-16`.
- [ ] **Step 2:** Draai de test. Verwacht: FAIL (bestand bestaat niet).
- [ ] **Step 3:** Schrijf het SQL-bestand.
- [ ] **Step 4:** Draai de test. Verwacht: PASS.
- [ ] **Step 5:** Commit: `git commit -m "SQL: stagedossier Blue Current deel 2" -- supabase/dossier-stage-blue-current-deel-2-2026-12.sql`

### Task 6: Eindcontrole en oplevering

- [ ] **Step 1:** Draai alle tests in `/home/claude/checks`, en daarna `npm run build` en `npm run lint`. Verwacht: alles PASS en een geslaagde build.
- [ ] **Step 2:** Lees de nieuwe pagina's en de SQL-tekst nog één keer met de bril van de anti-doelen: geen namen, geen echte cijfers, overal "Voorbeeldcijfers".
- [ ] **Step 3:** Stuur Tijn de nieuwe pagina en het SQL-bestand. Vraag akkoord om de branch `claude/blue-current-deel-2` te pushen en een PR te openen. Zeg erbij dat de SQL pas werkt na de deploy.
