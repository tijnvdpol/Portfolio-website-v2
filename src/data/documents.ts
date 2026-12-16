// Pdf's die volledig op de site te lezen zijn via /documenten/:slug (ingebouwde reader met
// downloadknop). Het bestand staat in public/bewijs/. Koppel een document aan een dossier door
// in de bewijslast van dat project een link naar /documenten/<slug> te zetten.

export type SiteDocument = {
  slug: string
  projectSlug: string // het dossier waar de "terug"-link naartoe gaat
  title: string
  subtitle: string
  file: string // pad in public/
  downloadName: string
}

export const documents: SiteDocument[] = [
  {
    slug: 'beslisoverzicht-claude-inzetten-of-niet',
    projectSlug: 'datacamp-claude-101',
    title: 'Beslisoverzicht: Claude inzetten of niet',
    subtitle:
      'Mijn overzicht van wanneer ik Claude wel en niet inzet, per taak uit mijn studie Finance & Control. Bewijslast bij de DataCamp-cursus Claude 101.',
    file: '/bewijs/beslisoverzicht-claude-inzetten-of-niet.pdf',
    downloadName: 'Beslisoverzicht Claude inzetten of niet.pdf',
  },
  {
    slug: 'stage-blue-current-tussentijds',
    projectSlug: 'stage-blue-current',
    title: 'Mijn stage bij Blue Current: tussentijds verhaal',
    subtitle:
      'Wat ik in de eerste drie weken van de AI-pilot heb gedaan, hoe ik AI daarbij inzet en wat ik heb geleerd. Namen van collega\'s, klanten en externe partijen en interne cijfers zijn bewust weggelaten.',
    file: '/bewijs/blue-current/stage-blue-current-tussentijds-verhaal.pdf',
    downloadName: 'Stage Blue Current - tussentijds verhaal.pdf',
  },
  {
    slug: 'stage-blue-current-tussentijds-deel-2',
    projectSlug: 'stage-blue-current-deel-2',
    title: 'Mijn stage bij Blue Current: tussentijds verhaal (deel 2)',
    subtitle:
      'Week 4 t/m 6 van de AI-pilot: de evaluatie, twee cijfers die elkaar tegenspraken, de herkomst van aanvragen en een nieuw dashboardontwerp. Namen en interne cijfers zijn bewust weggelaten.',
    file: '/bewijs/blue-current/stage-blue-current-tussentijds-verhaal-deel-2.pdf',
    downloadName: 'Stage Blue Current - tussentijds verhaal deel 2.pdf',
  },
]

export function findDocument(slug: string | undefined): SiteDocument | undefined {
  return documents.find((doc) => doc.slug === slug)
}
