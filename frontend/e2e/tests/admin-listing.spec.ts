import { test, expect, type Page } from '@playwright/test';
import { choose } from '../helpers/select';

test('panel consulta el endpoint administrativo y muestra becas inactivas', async ({ page }) => {
  const encoded = Buffer.from(JSON.stringify({ sub: 'admin@example.com', role: 'ADMIN', nombre: 'Admin de prueba', exp: 4_000_000_000 })).toString('base64url');
  await page.addInitScript(token => localStorage.setItem('token', token), `e30.${encoded}.test`);
  const queries: string[] = [];
  await page.route('**/api/becas/administracion?*', async route => {
    const url = new URL(route.request().url());
    queries.push(url.searchParams.get('query') || '');
    await route.fulfill({ json: { status: 200, data: {
      content: [{ idBeca: "00000000-0000-4000-8000-000000000001", nombre: 'Beca inactiva de prueba', estadoActiva: false,
        fechaCierrePostulacion: '2020-01-01', nombreInstitucion: 'Institución de prueba', nombreTipoBeca: 'Arancel' }],
      number: 0, totalPages: 1, totalElements: 1,
    } } });
  });
  await page.goto('/admin/becas');
  await expect(page.getByText('Beca inactiva de prueba', { exact: true })).toBeVisible();
  await expect(page.getByText('Convocatoria cerrada', { exact: true })).toBeVisible();
  await expect(page.getByText('Ficha inactiva', { exact: true })).toBeVisible();
  await page.getByRole('textbox', { name: 'Buscar beca' }).fill('inactiva');
  await expect.poll(() => queries.includes('inactiva')).toBe(true);
});

const fila = { nombreInstitucion: 'Institución de prueba', nombreTipoBeca: 'Arancel' };
const filas = [
  { ...fila, idBeca: 1, publicId: '00000000-0000-4000-8000-000000000001', nombre: 'Beca abierta', estadoActiva: true, publicada: true, estadoPostulacion: 'ABIERTA', fechaCierrePostulacion: '2027-01-15' },
  { ...fila, idBeca: 2, publicId: '00000000-0000-4000-8000-000000000002', nombre: 'Beca anual', estadoActiva: true, publicada: true, estadoPostulacion: 'CONVOCATORIA_ANUAL', convocatoriaAnual: true, fechaCierrePostulacion: null },
  { ...fila, idBeca: 3, publicId: '00000000-0000-4000-8000-000000000003', nombre: 'Beca oculta', estadoActiva: true, publicada: false, estadoPostulacion: 'FECHAS_POR_CONFIRMAR', fechaCierrePostulacion: null },
];

/** Panel con 230 becas simuladas; devuelve los parámetros de cada consulta al listado. */
async function panel(page: Page) {
  const encoded = Buffer.from(JSON.stringify({ sub: 'admin@example.com', role: 'ADMIN', nombre: 'Admin', exp: 4_000_000_000 })).toString('base64url');
  await page.addInitScript(token => localStorage.setItem('token', token), `e30.${encoded}.test`);
  const calls: Record<string, string>[] = [];
  await page.route('**/api/**', async route => {
    const url = new URL(route.request().url());
    let data: unknown = [];
    if (url.pathname.endsWith('/administracion')) {
      const params = Object.fromEntries(url.searchParams);
      calls.push(params);
      data = { content: filas, number: Number(params.page), totalPages: Math.ceil(230 / Number(params.size)), totalElements: 230 };
    }
    if (url.pathname.endsWith('/administracion/resumen')) data = { total: 230, publicadas: 200, noPublicadas: 30, activas: 210, inactivas: 20, cierranPronto: 7, diasCierrePronto: 30,
      porEstado: { ABIERTA: 12, CERRADA: 20, PROXIMA: 3, CONVOCATORIA_ANUAL: 150, FECHAS_POR_CONFIRMAR: 44, EN_REVISION: 1 } };
    if (url.pathname.endsWith('/tipos-institucion')) data = [{ idTipoInst: 1, nombre: 'Universidad' }, { idTipoInst: 2, nombre: 'Municipal' }];
    if (url.pathname.endsWith('/instituciones')) data = [{ idInstitucion: 5, nombre: 'Universidad de prueba', tipoInstitucion: { idTipoInst: 1 } }, { idInstitucion: 6, nombre: 'Municipalidad de prueba', tipoInstitucion: { idTipoInst: 2 } }];
    await route.fulfill({ json: { status: 200, data } });
  });
  return calls;
}

test('cada beca muestra su estado específico y si está publicada', async ({ page }) => {
  await panel(page);
  await page.goto('/admin/becas');
  const row = (name: string) => page.getByRole('row').filter({ hasText: name });
  await expect(row('Beca abierta')).toContainText('Postulación abierta');
  await expect(row('Beca abierta')).toContainText('Cierra el 15-01-2027');
  await expect(row('Beca anual')).toContainText('Disponible todos los años');
  await expect(row('Beca anual').getByText('Publicada', { exact: true })).toBeVisible();
  await expect(row('Beca anual').getByRole('link', { name: 'Ver detalle de Beca anual' })).toBeVisible();
  await expect(row('Beca oculta').getByText('No publicada', { exact: true })).toBeVisible();
  await expect(row('Beca oculta').getByRole('link')).toHaveCount(0);
});

test('filtros, resumen, páginas y cantidad consultan el listado y quedan en la URL', async ({ page }) => {
  const calls = await panel(page);
  await page.goto('/admin/becas');
  const last = () => calls.at(-1);
  await expect.poll(last).toEqual({ page: '0', size: '50' });

  await page.getByRole('button', { name: 'Página siguiente' }).click();
  await page.getByRole('button', { name: 'Página 3' }).click();
  await expect.poll(last).toEqual({ page: '2', size: '50' });
  await expect(page.getByText('101–150 de 230')).toBeVisible();
  // Al cambiar la cantidad se conserva el lugar: la beca 101 queda en la página 5 de a 25.
  await choose(page, 'Becas por página', '25');
  await expect.poll(last).toEqual({ page: '4', size: '25' });

  const toggle = page.getByRole('button', { name: 'Filtros', exact: true });
  await expect(toggle).toHaveAttribute('aria-expanded', 'false');
  await toggle.click();
  await expect(page.getByRole('group', { name: 'Filtros de becas' })).toBeVisible();
  await choose(page, 'Estado', 'Disponible todos los años');
  await choose(page, 'Explorador público', 'No publicadas');
  await expect.poll(last).toEqual({ page: '0', size: '25', estado: 'CONVOCATORIA_ANUAL', publicada: 'false' });
  await choose(page, 'Institución', 'Universidad de prueba');
  await expect.poll(last).toMatchObject({ idInstitucion: '5' });
  await choose(page, 'Categoría', 'Municipalidades');
  await expect.poll(last).toEqual({ page: '0', size: '25', estado: 'CONVOCATORIA_ANUAL', publicada: 'false', idTipoInstitucion: '2' });
  await expect(page).toHaveURL(/estado=CONVOCATORIA_ANUAL&publicada=no&cat=2&size=25$/);

  await page.reload();
  await expect.poll(last).toEqual({ page: '0', size: '25', estado: 'CONVOCATORIA_ANUAL', publicada: 'false', idTipoInstitucion: '2' });
  await page.getByRole('button', { name: 'Quitar filtro Categoría: Municipalidades' }).click();
  await expect.poll(last).toEqual({ page: '0', size: '25', estado: 'CONVOCATORIA_ANUAL', publicada: 'false' });

  const resumen = page.getByRole('region', { name: 'Resumen de becas' });
  await expect(resumen.getByRole('button', { name: /^No publicadas/ })).toHaveAttribute('aria-pressed', 'true');
  await resumen.getByRole('button', { name: /^Todas las becas/ }).click();
  await expect.poll(last).toEqual({ page: '0', size: '25' });
  await resumen.getByRole('button', { name: /^Cierran pronto/ }).click();
  await expect.poll(last).toEqual({ page: '0', size: '25', cierraEnDias: '30' });
});

for (const width of [360, 768, 1024]) {
  test(`el panel con filtros abiertos no desborda a ${width}px`, async ({ page }) => {
    await panel(page);
    await page.setViewportSize({ width, height: 900 });
    await page.goto('/admin/becas');
    await page.getByRole('button', { name: 'Filtros', exact: true }).click();
    await expect(page.getByText('Beca oculta')).toBeVisible();
    expect(await page.evaluate(() => {
      const main = document.querySelector('main')!;
      const card = document.querySelector('table')?.parentElement;
      return document.documentElement.scrollWidth <= innerWidth && main.scrollWidth <= main.clientWidth && (!card || card.scrollWidth <= card.clientWidth);
    })).toBe(true);
  });
}
