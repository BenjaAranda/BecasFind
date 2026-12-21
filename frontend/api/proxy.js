// Solo para previews de Vercel: el API exige orígenes exactos (CORS) y rechaza los dominios de preview.
// Compilando con VITE_API_URL=/ la web llama a /api del mismo dominio y esta función reenvía la petición
// al API sin la cabecera Origin. Producción sigue llamando al API directo (VITE_API_URL con su dominio).
const API = process.env.PREVIEW_API_ORIGIN ?? 'https://155-181-41-231.sslip.io';
const skipped = new Set(['host', 'origin', 'referer', 'connection', 'content-length', 'accept-encoding']);

async function readBody(req) {
  const chunks = [];
  for await (const chunk of req) chunks.push(chunk);
  return chunks.length ? Buffer.concat(chunks) : undefined;
}

export default async function handler(req, res) {
  const url = new URL(req.url, 'http://local');
  const path = (url.searchParams.get('p') ?? '').replace(/^\/+/, '');
  url.searchParams.delete('p');
  const headers = {};
  for (const [key, value] of Object.entries(req.headers)) {
    if (!skipped.has(key) && !key.startsWith('x-vercel') && !key.startsWith('x-forwarded') && typeof value === 'string') headers[key] = value;
  }
  const body = ['GET', 'HEAD'].includes(req.method) ? undefined : await readBody(req);
  const search = url.searchParams.toString();
  const response = await fetch(`${API}/api/${path}${search ? `?${search}` : ''}`, { method: req.method, headers, body, redirect: 'manual' });
  res.statusCode = response.status;
  response.headers.forEach((value, key) => {
    if (!['content-encoding', 'transfer-encoding', 'content-length', 'connection'].includes(key)) res.setHeader(key, value);
  });
  res.end(Buffer.from(await response.arrayBuffer()));
}
