// Maakt dist/sitemap.xml na de build, zodat zoekmachines alle pagina's vinden.
// - Vaste pagina's staan hieronder.
// - Rapporten en documenten worden uit src/data/*.ts gelezen.
// - Gepubliceerde projecten worden met de publieke anon key uit Supabase gehaald.
// Lukt dat laatste niet (geen env-variabelen of geen verbinding), dan komt er een sitemap zonder
// projecten en faalt de build niet.
import { existsSync, readFileSync, writeFileSync } from 'node:fs'

const SITE_URL = 'https://tijnvanderpol.vercel.app'
const STATIC_PATHS = ['/', '/projecten', '/audit-trail', '/over-mij']

function readEnv() {
  const env = { ...process.env }
  for (const file of ['.env', '.env.local']) {
    if (!existsSync(file)) continue
    for (const line of readFileSync(file, 'utf8').split('\n')) {
      const match = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/)
      if (match && env[match[1]] === undefined) env[match[1]] = match[2].replace(/^["']|["']$/g, '')
    }
  }
  return env
}

// Pakt `slug: '...'` uit de lijsten in src/data (niet projectSlug).
function slugsFrom(file) {
  const source = readFileSync(file, 'utf8')
  return [...source.matchAll(/^\s+slug:\s*'([a-z0-9-]+)'/gm)].map((m) => m[1])
}

async function publishedProjects(env) {
  const url = env.VITE_SUPABASE_URL
  const key = env.VITE_SUPABASE_ANON_KEY
  if (!url || !key) {
    console.warn('[sitemap] Geen Supabase-gegevens gevonden; projecten worden overgeslagen.')
    return []
  }
  try {
    const res = await fetch(`${url}/rest/v1/projects?select=slug,updated_at&published=eq.true`, {
      headers: { apikey: key, Authorization: `Bearer ${key}` },
      signal: AbortSignal.timeout(10_000),
    })
    if (!res.ok) throw new Error(`HTTP ${res.status}`)
    return await res.json()
  } catch (err) {
    console.warn(`[sitemap] Projecten ophalen mislukt (${err.message}); ze worden overgeslagen.`)
    return []
  }
}

const escapeXml = (s) =>
  s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')

const env = readEnv()
const projects = await publishedProjects(env)
const entries = [
  ...STATIC_PATHS.map((path) => ({ path })),
  ...projects.map((p) => ({ path: `/projecten/${p.slug}`, lastmod: p.updated_at?.slice(0, 10) })),
  ...slugsFrom('src/data/reports.ts').map((slug) => ({ path: `/rapporten/${slug}` })),
  ...slugsFrom('src/data/documents.ts').map((slug) => ({ path: `/documenten/${slug}` })),
]

const xml = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${entries
  .map(
    ({ path, lastmod }) =>
      `  <url><loc>${escapeXml(SITE_URL + path)}</loc>${lastmod ? `<lastmod>${lastmod}</lastmod>` : ''}</url>`,
  )
  .join('\n')}
</urlset>
`

writeFileSync('dist/sitemap.xml', xml)
console.log(`[sitemap] dist/sitemap.xml geschreven met ${entries.length} pagina's.`)
