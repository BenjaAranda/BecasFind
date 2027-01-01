// /becas/:id: la misma página de siempre, pero con el título y la descripción de la beca desde el primer HTML.
// Si el API falla, entrega la página sin cambios y la web muestra la ficha o su aviso como antes.
import { readFile } from 'node:fs/promises';
import { API } from '../lib/api-origin.js';
import { htmlFicha } from '../lib/seo.js';

const UUID = /^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;
// vercel.json incluye dist/index.html en esta función (includeFiles).
const plantilla = readFile(new URL('../dist/index.html', import.meta.url), 'utf8');

async function buscar(id, catalogo) {
  if (!UUID.test(id)) return { existe: false };
  const response = await fetch(`${API}/api/becas/${catalogo ? 'catalogo/' : ''}${id}`, { signal: AbortSignal.timeout(4000) });
  if (response.status === 404) return { existe: false };
  if (!response.ok) throw new Error(`El API respondió ${response.status}`);
  return { existe: true, beca: (await response.json()).data };
}

export default async function handler(req, res) {
  const params = new URL(req.url, 'http://local').searchParams;
  const html = await plantilla;
  res.setHeader('Content-Type', 'text/html; charset=utf-8');
  try {
    // ?catalogo=0 abre la ficha fuera del catálogo público, igual que en BecaDetailPage.
    const { existe, beca } = await buscar(params.get('id') ?? '', params.get('catalogo') !== '0');
    if (!existe) res.statusCode = 404;
    res.setHeader('Cache-Control', `public, max-age=0, s-maxage=${existe ? 3600 : 60}${existe ? ', stale-while-revalidate=86400' : ''}`);
    res.end(existe ? htmlFicha(html, beca) : html);
  } catch (error) {
    console.error('ficha', error);
    res.setHeader('Cache-Control', 'no-store');
    res.end(html);
  }
}
