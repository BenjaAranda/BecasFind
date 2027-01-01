import { test, expect } from '@playwright/test';
import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http';
import type { AddressInfo } from 'node:net';

// En orden y en un solo proceso: las funciones leen el origen del API una vez, al importarse.
test.describe.configure({ mode: 'default' });

// Lo que recibe Google: sitemap, robots y el primer HTML de cada ficha. Las funciones de Vercel se prueban contra un API simulado.
const SITE = 'https://becasfind.benjaminaranda.dev';
const id = (n: number) => `00000000-0000-4000-8000-${String(n).padStart(12, '0')}`;
const beca = { idBeca: id(1), nombre: 'Beca "Ñandú" & Cía', descripcionCorta: 'Cubre $100.000 <al mes> y $& más', institucion: { nombre: 'JUNAEB' } };
const TOTAL = 205;

type Handler = (req: IncomingMessage, res: ServerResponse) => unknown;
let servidor: Server, base: string, caido = false;

const escuchar = (server: Server) => new Promise<string>(resolve => server.listen(0, '127.0.0.1', () =>
  resolve(`http://127.0.0.1:${(server.address() as AddressInfo).port}`)));

test.beforeAll(async () => {
  const funciones: Record<string, Handler> = {};
  servidor = createServer(async (req, res) => {
    const { pathname } = new URL(req.url!, 'http://local');
    if (funciones[pathname]) return funciones[pathname](req, res);
    const json = (status: number, data: unknown) => { res.statusCode = status; res.end(JSON.stringify({ data })); };
    if (caido) return json(500, null);
    if (pathname === '/api/becas/catalogo/buscar') {
      let body = '';
      for await (const parte of req) body += parte;
      const { page, size } = JSON.parse(body);
      const content = Array.from({ length: Math.min(size, TOTAL - page * size) }, (_, i) => ({ idBeca: id(page * size + i + 1) }));
      return json(200, { content, totalElements: TOTAL, totalPages: Math.ceil(TOTAL / size) });
    }
    return pathname === `/api/becas/catalogo/${beca.idBeca}` ? json(200, beca) : json(404, null);
  });
  base = await escuchar(servidor);
  process.env.PREVIEW_API_ORIGIN = base;
  funciones['/fn/sitemap'] = (await import('../../api/sitemap.js')).default;
  funciones['/fn/ficha'] = (await import('../../api/ficha.js')).default;
});
test.beforeEach(() => { caido = false; });
test.afterAll(() => { servidor.close(); });

test('el sitemap trae todas las becas públicas, sin repetir', async ({ request }) => {
  const res = await request.get(`${base}/fn/sitemap`);
  expect(res.status()).toBe(200);
  expect(res.headers()['content-type']).toContain('application/xml');
  const urls = [...(await res.text()).matchAll(/<loc>([^<]+)<\/loc>/g)].map(m => m[1]);
  expect(urls.slice(0, 3)).toEqual([`${SITE}/`, `${SITE}/explorar`, `${SITE}/becas/${id(1)}`]);
  expect(new Set(urls).size).toBe(TOTAL + 2);
});

test('si el API falla, el sitemap da un error temporal que no se guarda', async ({ request }) => {
  caido = true;
  const res = await request.get(`${base}/fn/sitemap`);
  expect(res.status()).toBe(503);
  expect(res.headers()['cache-control']).toBe('no-store');
});

test('robots.txt señala el sitemap', async ({ request }) => {
  const res = await request.get('/robots.txt');
  expect(await res.text()).toContain(`Sitemap: ${SITE}/sitemap.xml`);
});

test('la página declara el nombre del sitio, el favicon y la imagen para compartir', async ({ request }) => {
  const html = await (await request.get('/')).text();
  const datos = JSON.parse(html.match(/<script type="application\/ld\+json">(.*?)<\/script>/)![1]);
  expect(datos).toMatchObject({ '@type': 'WebSite', name: 'BecasFind', url: `${SITE}/` });
  expect(html).toContain(`<meta property="og:image" content="${SITE}/compartir.jpg"`);
  // vite preview responde index.html a lo que no existe: el tipo confirma que los archivos están.
  expect((await request.get('/compartir.jpg')).headers()['content-type']).toBe('image/jpeg');
  expect((await request.get('/favicon.ico')).headers()['content-type']).toMatch(/icon/);
});

test('la ficha llega con su título, descripción y dirección, y la web no los duplica', async ({ page, request }) => {
  const res = await request.get(`${base}/fn/ficha?id=${beca.idBeca}`);
  expect(res.status()).toBe(200);
  const html = await res.text();
  expect(html).toContain('<title>Beca &quot;Ñandú&quot; &amp; Cía · BecasFind</title>');
  expect(html).toContain('<meta name="description" content="JUNAEB. Cubre $100.000 &lt;al mes&gt; y $&amp; más. Revisa requisitos');
  expect(html).toContain('<meta property="og:title" content="Beca &quot;Ñandú&quot; &amp; Cía · BecasFind"');
  expect(html).toContain(`<link rel="canonical" href="${SITE}/becas/${beca.idBeca}"`);

  await page.route(`**/api/becas/catalogo/${beca.idBeca}`, route => route.fulfill({
    json: { data: { ...beca, estadoActiva: true, tipoBeca: { nombre: 'Mantención' }, regiones: [], documentosRequeridos: [] } } }));
  await page.route(url => url.pathname === `/becas/${beca.idBeca}`, route => route.fulfill({ contentType: 'text/html; charset=utf-8', body: html }));
  await page.goto(`/becas/${beca.idBeca}`);
  await expect(page.getByRole('heading', { level: 1, name: beca.nombre })).toBeVisible();
  await expect(page).toHaveTitle(`${beca.nombre} · BecasFind`);
  for (const [selector, attr] of [['link[rel="canonical"]', 'href'], ['meta[property="og:url"]', 'content']]) {
    await expect(page.locator(selector)).toHaveCount(1);
    await expect(page.locator(selector)).toHaveAttribute(attr, `${SITE}/becas/${beca.idBeca}`);
  }
});

test('una beca que no existe responde 404 y, si el API falla, la página carga igual', async ({ request }) => {
  for (const malo of [id(999), 'no-es-un-id']) {
    const res = await request.get(`${base}/fn/ficha?id=${malo}`);
    expect(res.status()).toBe(404);
    expect(await res.text()).toContain('<div id="root">');
  }
  caido = true;
  const res = await request.get(`${base}/fn/ficha?id=${beca.idBeca}`);
  expect(res.status()).toBe(200);
  expect(res.headers()['cache-control']).toBe('no-store');
  expect(await res.text()).toContain('<title>BecasFind · Becas para estudiar en Chile</title>');
});
