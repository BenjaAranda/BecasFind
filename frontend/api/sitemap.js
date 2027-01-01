// /sitemap.xml: todas las becas del catálogo público, siempre al día.
import { API } from '../lib/api-origin.js';
import { xmlSitemap } from '../lib/seo.js';

const POR_PAGINA = 100; // Máximo que acepta el API.

async function pagina(page) {
  const response = await fetch(`${API}/api/becas/catalogo/buscar`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ page, size: POR_PAGINA }),
    signal: AbortSignal.timeout(15000),
  });
  if (!response.ok) throw new Error(`El API respondió ${response.status}`);
  return (await response.json()).data;
}

export default async function handler(_req, res) {
  try {
    const primera = await pagina(0);
    const resto = await Promise.all(Array.from({ length: primera.totalPages - 1 }, (_, i) => pagina(i + 1)));
    const ids = new Set([primera, ...resto].flatMap(p => p.content.map(beca => beca.idBeca)));
    // Una lista incompleta haría creer a Google que faltan becas: mejor un error temporal, que reintenta.
    if (!ids.size || ids.size < primera.totalElements) throw new Error('Catálogo incompleto');
    res.setHeader('Content-Type', 'application/xml; charset=utf-8');
    res.setHeader('Cache-Control', 'public, max-age=0, s-maxage=3600, stale-while-revalidate=86400');
    res.end(xmlSitemap([...ids]));
  } catch (error) {
    console.error('sitemap', error);
    res.statusCode = 503;
    res.setHeader('Retry-After', '600');
    res.setHeader('Cache-Control', 'no-store');
    res.end('Sitemap no disponible por el momento.');
  }
}
