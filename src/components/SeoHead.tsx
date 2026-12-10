import { Helmet } from 'react-helmet-async'
import { useLocation } from 'react-router-dom'
import { SITE_URL } from '../lib/site'

type SeoHeadProps = {
  title: string
  description: string
  noIndex?: boolean
}

export default function SeoHead({ title, description, noIndex }: SeoHeadProps) {
  const { pathname } = useLocation()
  // Eén officieel adres per pagina, zodat zoekmachines oude adressen niet als dubbele inhoud zien.
  const canonical = `${SITE_URL}${pathname === '/' ? '/' : pathname.replace(/\/+$/, '')}`

  return (
    <Helmet>
      <title>{title}</title>
      <meta name="description" content={description} />
      {noIndex ? (
        <meta name="robots" content="noindex, nofollow" />
      ) : (
        <link rel="canonical" href={canonical} />
      )}
    </Helmet>
  )
}
