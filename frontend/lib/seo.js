// Textos para buscadores y vistas previas. Lo usan las funciones de Vercel (api/ficha.js y api/sitemap.js).

/** Dominio principal, el mismo que declara src/components/router/PageUrl.tsx. */
export const SITE = 'https://becasfind.benjaminaranda.dev';
const MAX_DESCRIPCION = 200;

const ENTIDADES = { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' };
export const escapar = texto => String(texto).replace(/[&<>"']/g, c => ENTIDADES[c]);

const limpiar = texto => (texto ?? '').replace(/\s+/g, ' ').trim();

/** Mismo formato que usePageTitle, para que la pestaña no cambie al cargar la página. */
export const tituloFicha = beca => `${limpiar(beca.nombre)} · BecasFind`;

/** «Universidad X. Cubre el 50% del arancel. Revisa requisitos, plazos y la convocatoria oficial.» */
export function descripcionFicha(beca) {
  const partes = [limpiar(beca.institucion?.nombre), limpiar(beca.descripcionCorta)]
    .filter(Boolean).map(p => (/[.!?…]$/.test(p) ? p : `${p}.`));
  const cierre = 'Revisa requisitos, plazos y la convocatoria oficial.';
  const texto = partes.join(' ');
  if (texto.length + cierre.length < MAX_DESCRIPCION) return `${texto} ${cierre}`.trim();
  if (texto.length <= MAX_DESCRIPCION) return texto;
  return `${texto.slice(0, MAX_DESCRIPCION).replace(/\s+\S*$/, '').replace(/[\s,;:.]+$/, '')}…`;
}

/** Pone en el index.html ya compilado el título, la descripción y la dirección de una beca. */
export function htmlFicha(plantilla, beca) {
  const titulo = escapar(tituloFicha(beca));
  const descripcion = escapar(descripcionFicha(beca));
  const url = `${SITE}/becas/${beca.idBeca}`;
  // Reemplazos con función: un «$» del texto (montos) no debe leerse como patrón.
  return plantilla
    .replace(/<title>[^<]*<\/title>/, () => `<title>${titulo}</title>`)
    .replace(/(<meta name="description" content=")[^"]*/, (_, inicio) => inicio + descripcion)
    .replace(/(<meta property="og:title" content=")[^"]*/, (_, inicio) => inicio + titulo)
    .replace(/(<meta property="og:description" content=")[^"]*/, (_, inicio) => inicio + descripcion)
    // data-inicial: main.tsx las quita al arrancar, porque PageUrl pone las suyas en cada ruta.
    .replace('</head>', () => `  <link rel="canonical" href="${url}" data-inicial />\n    <meta property="og:url" content="${url}" data-inicial />\n  </head>`);
}

/** Las páginas públicas fijas y una entrada por beca. */
export function xmlSitemap(ids) {
  const urls = ['/', '/explorar', ...ids.map(id => `/becas/${id}`)];
  return `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${
    urls.map(ruta => `  <url><loc>${escapar(SITE + ruta)}</loc></url>`).join('\n')}\n</urlset>\n`;
}
