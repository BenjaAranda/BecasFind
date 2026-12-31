import { useLocation } from 'react-router-dom';

/** Dominio público del sitio. becasfind.vercel.app sigue activo, pero cada página indica esta dirección como la principal. */
const SITE = 'https://becasfind.benjaminaranda.dev';

/**
 * Dirección oficial de cada ruta (canonical y og:url), sin filtros ni parámetros. No va fija en index.html porque ese
 * archivo es el mismo para todas las rutas y haría que cada ficha apuntara a la portada. React lleva las etiquetas al <head>.
 */
export default function PageUrl() {
  const { pathname } = useLocation();
  const url = SITE + (pathname.replace(/\/+$/, '') || '/');
  return <>
    <link rel="canonical" href={url} />
    <meta property="og:url" content={url} />
  </>;
}
