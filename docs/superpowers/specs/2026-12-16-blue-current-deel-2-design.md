# Ontwerp: Blue Current deel 2 op de portfolio

Datum: 16 december 2026 · Status: ter goedkeuring

## Waarom
Bij de grow & show heeft Tijn ongeveer een minuut per onderdeel. In die minuut moet blijven hangen wat hij in sprint 3 van de pilot deed (3–16 december): AI kritisch gebruiken, met een controllersblik. Wat hij maakt moet ook daarna op de portfolio blijven staan en zonder uitleg te volgen zijn.

## Doelen
1. Een nieuwe interactieve pagina, **"Twee cijfers, allebei waar"**, voor de grow & show-minuut.
2. Het bestaande dossier "Stage: AI-pilot bij Blue Current" bijwerken tot en met 16 december.

## Niet-doelen
- Het echte dashboard, het nieuwe dashboardontwerp of de rapporten nabouwen.
- Interactie met het publiek: Tijn bedient de pagina zelf.

## Anti-doelen (dan is het mislukt, ook als het werkt)
- De pagina lijkt echte Blue Current-cijfers te tonen. Daarom: duidelijk zichtbaar "voorbeeldcijfers" en ronde, verzonnen getallen.
- Namen van collega's, klanten, het bureau of de installatiepartner, of logo's en huisstijl van Blue Current.
- Meer dan één scherm nodig hebben om de kern te snappen.

## Randvoorwaarden
- Eén zelfstandig HTML-bestand in `public/presentaties/`, net als de andere presentaties. Het moet passen op één scherm van 1280×800 (de grow & show-laptop) en ook werken op een telefoon.
- Dezelfde beeldtaal als `stage-blue-current-pilot.html` (Archivo en JetBrains Mono, papier/inkt, groen voor "stroom", blauwe links), zodat het één dossier blijft.
- Tijn draait de SQL zelf: hij krijgt het SQL-bestand, ik voer het niet uit.
- Er wordt niets gepusht zonder zijn akkoord.

## Aanpakken (overwogen)
- **A. Alleen de tijdlijn bijwerken:** het minste werk, maar bij grow & show is het dan dezelfde pagina als de vorige keer.
- **B. Nieuwe pagina "Twee cijfers, allebei waar" plus A:** gekozen. Een sterk openingsmoment, veilig met voorbeeldcijfers, en het laat de controllersles zien.
- **C. Het dashboard voor en na:** afgevallen. Het nieuwe ontwerp staat in de huisstijl van Blue Current en het oude draaide op echte data. Namaken met nepcijfers haalt de kracht eruit.

## De pagina "Twee cijfers, allebei waar"
Bestand: `public/presentaties/blue-current-twee-cijfers.html`

**Stap 1, de haak.** Twee grote bedragen naast elkaar: "Rapportage marketingbureau: € 60 per klant" en "Ons dashboard: € 1.500 per klant" (voorbeeldcijfers). De vraag eronder: "Welke klopt?"

**Stap 2, de onthulling.** Twee keuzeknoppen:
- **Teller:** alle mediakosten (alle kanalen) / kosten van één campagne
- **Noemer:** alle aanvragen / aanvragen uit die campagne / gewonnen klanten

Het bedrag rekent live mee. Het label zegt altijd waar het per is ("per aanvraag", "per gewonnen klant"). Uit de combinaties komen het bureaucijfer en het eigen cijfer precies terug. Antwoord: ze kloppen allebei.

**Stap 3, de trechter.** Van klik op advertentie, via websitebezoek en aanvraag, naar gewonnen klant. Daarin is aangegeven:
- waar de grootste sprong zit (tussen aanvraag en gewonnen klant);
- waar de herkomst verloren gaat (de cookiebanner, en het formulier dat geen campagnegegevens meestuurt).

**Stap 4, de les.** "Zeg altijd waar een bedrag per is." Daarbij de twee kanttekeningen:
- Op een handvol gewonnen klanten is een cijfer voorlopig. Toon het aantal gevallen erbij en rangschik er niet op.
- Naast elk kostencijfer hoort een kwaliteitscijfer.

**Bediening.** Met pijltjes, spatie of klikken loop je door stap 1 t/m 4 (presentatiemodus). Losse bezoekers kunnen ook gewoon scrollen en alle knoppen gebruiken.

**Voetregel.** "Voorbeeldcijfers, geen interne data van Blue Current", met een link terug naar het dossier.

## Dossier bijwerken (A)
- **Laadbalk-tijdlijn** (`stage-blue-current-pilot.html`): de stand gaat naar week 6 van 12 (de helft). De evaluatie van 8 december wordt afgerond. Nieuwe stappen:
  - week 4: MVP met tabblad Datakwaliteit, procesbeschrijving v3;
  - week 5: cijfers verklaard, design system, tips voor Claude;
  - week 6: herkomst van aanvragen, nieuw dashboardontwerp.

  Gepland: 22 december, de live versie op echte data, januari. Voor elke stap staat erbij of het eigen werk is of samen met de medestudent, volgens het tussentijdse verhaal.
- **Pdf deel 2** in `public/bewijs/blue-current/`, toegevoegd aan `src/data/documents.ts`, zodat de ingebouwde reader hem toont.
- **SQL-bestand** `supabase/dossier-stage-blue-current-deel-2-2026-12.sql`. Het werkt de inhoud van het dossier bij met een stuk "Week 4 t/m 6" (de vier lessen en een nieuwe vooruitblik), zet de projectdatum op 16 december, en voegt twee bijlagen toe: de nieuwe pagina en de pdf. Het is veilig om twee keer te draaien.

## Gemaakte keuzes (te controleren)
- De voorbeeldcijfers (€ 60 tegenover € 1.500) zijn verzonnen en rond. Ze laten alleen de orde van het verschil zien.
- Er komt geen apart nieuw dossier: deel 2 hoort bij hetzelfde stagedossier.
- Bij de bouw gebruik ik de frontend-design-skill, binnen de bestaande beeldtaal. Daarna controleer ik de pagina visueel op 1280×800 en op telefoonformaat.

## Aan de bouwer
De exacte voorbeeldgetallen in de trechter, de animaties en de tekst per stap (kort, in de stijl van de bestaande pagina).
