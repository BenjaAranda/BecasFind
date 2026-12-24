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
      porEstado: { ABIERTA: 12, CERRADA: 20, PROXIMA: 3, CONVOCATORIA_ANUAL: 150, FECHAS_POR_CONFIRMAR: 44, EN_REVISION: 1 },
      porCategoria: [{ id: 1, nombre: 'Universidad', total: 150 }, { id: 2, nombre: 'Municipal', total: 80 }],
      porTipo: Array.from({ length: 8 }, (_, i) => ({ id: i + 1, nombre: `Tipo ${i + 1}`, total: 40 - i })),
      porRegion: [{ id: 7, nombre: 'Metropolitana de Santiago', total: 120 }, { id: 3, nombre: 'Aysén', total: 0 }],
      porInstitucion: [{ id: 5, nombre: 'Universidad de prueba', total: 30 }],
      cierresPorMes: ['2026-12', '2027-01', '2027-02', '2027-03', '2027-04', '2027-05', '2027-06', '2027-07', '2027-08', '2027-09', '2027-10', '2027-11'].map((mes, i) => ({ mes, total: i })),
      datosFaltantes: { CIERRE: 90, MONTO: 12, ENLACE: 0, DESCRIPCION: 3 } };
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

test('filtros, páginas y cantidad consultan el listado y quedan en la URL', async ({ page }) => {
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
  const filtros = page.getByRole('group', { name: 'Filtros de becas' });
  await filtros.getByRole('button', { name: 'Todos los años' }).click();
  await expect(filtros.getByRole('button', { name: 'Todos los años' })).toHaveAttribute('aria-pressed', 'true');
  // Se presiona el texto visible, como una persona: el radio va oculto y Firefox no recibe el clic en su píxel.
  await filtros.getByText('No publicadas', { exact: true }).click();
  await expect(filtros.getByRole('radio', { name: 'No publicadas' })).toBeChecked();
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

  // Volver a presionar un estado lo quita; los plazos y los datos que faltan también consultan el listado.
  await toggle.or(page.getByRole('button', { name: /^Filtros, / })).click();
  await filtros.getByRole('button', { name: 'Todos los años' }).click();
  await filtros.getByText('30 días', { exact: true }).click();
  await filtros.getByRole('button', { name: 'Sin monto' }).click();
  await expect.poll(last).toEqual({ page: '0', size: '25', publicada: 'false', cierraEnDias: '30', falta: 'MONTO' });

  // En Becas queda solo la lista: el resumen y los gráficos viven en el Dashboard.
  await expect(page.getByRole('region', { name: 'Resumen de becas' })).toHaveCount(0);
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

test('en el teléfono los filtros usan la hoja del explorador', async ({ page }) => {
  const calls = await panel(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/admin/becas');
  const open = page.getByRole('button', { name: /^Filtros/ });
  await open.click();
  const sheet = page.getByRole('dialog', { name: 'Filtrar becas' });
  await expect(sheet.getByRole('tab')).toHaveText([/^Región/, /^Categoría/, /^Institución/, /^Tipo de beca/, /^Estado/, /^Explorador público/, /^Ficha/, /^Cierre/, /^Solo en administración/, /^Datos que faltan/]);
  await sheet.getByRole('tab', { name: /^Institución/ }).click();
  await sheet.getByText('Universidad de prueba', { exact: true }).click();
  await expect.poll(() => calls.at(-1)).toMatchObject({ idInstitucion: '5' });
  // Una categoría que no calza suelta la institución, también en la hoja.
  await sheet.getByRole('tab', { name: /^Categoría/ }).click();
  await sheet.getByText('Municipalidades', { exact: true }).click();
  await expect(sheet.getByRole('tab', { name: /^Institución/ })).toContainText('Todas');
  await sheet.getByRole('tab', { name: /^Estado/ }).click();
  await sheet.getByText('Postulación abierta', { exact: true }).click();
  await expect.poll(() => calls.at(-1)).toEqual({ page: '0', size: '50', idTipoInstitucion: '2', estado: 'ABIERTA' });
  await sheet.getByRole('button', { name: 'Ver 230 becas' }).click();
  await expect(sheet).toHaveCount(0);
  await page.getByRole('button', { name: 'Filtros, 2 en uso' }).click();
  await sheet.getByRole('button', { name: 'Reiniciar filtros' }).click();
  await expect.poll(() => calls.at(-1)).toEqual({ page: '0', size: '50' });
  await page.keyboard.press('Escape');
  await expect(sheet).toHaveCount(0);
});

test('el Dashboard muestra los estados y los gráficos, y cada cifra abre su lista', async ({ page }) => {
  const calls = await panel(page);
  await page.goto('/admin/dashboard');
  const nav = page.getByRole('navigation', { name: 'Administración' });
  await expect(nav.getByRole('link')).toHaveText(['Becas', 'Usuarios', 'Dashboard']);
  await expect(nav.getByRole('link', { name: 'Dashboard' })).toHaveAttribute('aria-current', 'page');
  for (const name of ['Becas por estado', 'Cierres por mes', 'Próximas en cerrar', 'Becas por categoría', 'Becas por tipo', 'Becas por región', 'Instituciones con más becas', 'Datos que faltan']) {
    await expect(page.getByRole('region', { name })).toBeVisible();
  }
  const link = (region: string, name: RegExp) => page.getByRole('region', { name: region }).getByRole('link', { name });
  await expect(link('Becas por categoría', /^Municipalidades/)).toHaveAttribute('href', '/admin/becas?cat=2');
  await expect(link('Becas por región', /^Metropolitana/)).toHaveAttribute('href', '/admin/becas?region=7');
  await expect(link('Instituciones con más becas', /^Universidad de prueba/)).toHaveAttribute('href', '/admin/becas?inst=5');
  await expect(link('Resumen de becas', /^No publicadas/)).toHaveAttribute('href', '/admin/becas?publicada=no');
  await expect(link('Becas por tipo', /^Tipo/)).toHaveCount(6);
  await page.getByRole('button', { name: 'Ver las 8 opciones' }).click();
  await expect(link('Becas por tipo', /^Tipo/)).toHaveCount(8);
  await expect(page.getByRole('region', { name: 'Cierres por mes' }).getByText('enero de 2027: 1', { exact: true })).toBeAttached();

  await link('Datos que faltan', /^Sin monto/).click();
  await expect.poll(() => calls.at(-1)).toEqual({ page: '0', size: '50', falta: 'MONTO' });
  await expect(page.getByRole('button', { name: 'Quitar filtro Datos que faltan: Sin monto' })).toBeVisible();
  await page.goBack();
  await link('Becas por estado', /^Postulación abierta/).click();
  await expect.poll(() => calls.at(-1)).toEqual({ page: '0', size: '50', estado: 'ABIERTA' });
});

test('en el teléfono el Dashboard se recorre por secciones y recuerda la última', async ({ page }) => {
  await panel(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/admin/dashboard');
  const nav = page.getByRole('navigation', { name: 'Secciones del Dashboard' });
  await expect(page.getByRole('region', { name: 'Becas por estado' })).toBeVisible();
  await expect(page.getByRole('region', { name: 'Becas por región' })).toHaveCount(0);
  await nav.getByRole('button', { name: 'Lugares' }).click();
  await expect(nav.getByRole('button', { name: 'Lugares' })).toHaveAttribute('aria-current', 'true');
  await expect(page.getByRole('region', { name: 'Becas por estado' })).toHaveCount(0);
  await page.getByRole('region', { name: 'Becas por región' }).getByRole('link', { name: /^Metropolitana/ }).click();
  await expect(page).toHaveURL(/\/admin\/becas\?region=7$/);
  await page.goBack();
  await expect(page.getByRole('region', { name: 'Becas por región' })).toBeVisible();
  await page.setViewportSize({ width: 1280, height: 900 });
  await expect(nav).toHaveCount(0);
  await expect(page.getByRole('region', { name: 'Becas por estado' })).toBeVisible();
});

test('si el Dashboard falla se puede reintentar', async ({ page }) => {
  await panel(page);
  let fail = true;
  await page.route('**/administracion/resumen', route => fail ? route.fulfill({ status: 500, json: {} }) : route.fallback());
  await page.goto('/admin/dashboard');
  await expect(page.getByRole('alert')).toContainText('No se pudieron cargar los datos');
  fail = false;
  await page.getByRole('button', { name: 'Reintentar' }).click();
  await expect(page.getByRole('region', { name: 'Becas por estado' })).toBeVisible();
});

test('el panel abre en el Dashboard en el teléfono y en Becas en el computador', async ({ page }) => {
  await panel(page);
  await page.goto('/admin');
  await expect(page).toHaveURL(/\/admin\/becas$/);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/admin');
  await expect(page).toHaveURL(/\/admin\/dashboard$/);
  await expect(page.getByRole('navigation', { name: 'Administración' }).getByRole('link')).toHaveText(['Dashboard', 'Becas', 'Usuarios']);
});

for (const width of [360, 768, 1024, 1280]) {
  test(`el Dashboard no desborda a ${width}px`, async ({ page }) => {
    await panel(page);
    await page.setViewportSize({ width, height: 900 });
    for (const [ver, name] of [['', 'Becas por estado'], ['fechas', 'Cierres por mes'], ['tipos', 'Becas por tipo'], ['lugares', 'Becas por región'], ['faltan', 'Datos que faltan']]) {
      await page.goto(`/admin/dashboard?ver=${ver}`);
      await expect(page.getByRole('region', { name })).toBeVisible();
      expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true);
      expect(await page.evaluate(() => [...document.querySelectorAll('main section, main a, main nav, main nav button')].filter(e => e.scrollWidth > e.clientWidth + 1).map(e => e.textContent))).toEqual([]);
    }
  });
}

test('las opciones de los filtros siguen el orden del explorador', async ({ page }) => {
  await panel(page);
  const categorias = ['Centro de Formación Técnica', 'Instituto Profesional', 'Municipal', 'Organismo Gubernamental', 'Universidad'].map((nombre, i) => ({ idTipoInst: i + 1, nombre }));
  await page.route('**/api/tipos-institucion', route => route.fulfill({ json: { status: 200, data: categorias } }));
  await page.route('**/api/instituciones', route => route.fulfill({ json: { status: 200, data: [['CFT A', 0], ['Instituto B', 1], ['Municipalidad C', 2], ['Organismo D', 3], ['Universidad Z', 4], ['Universidad E', 4]]
    .map(([nombre, tipo], i) => ({ idInstitucion: i + 1, nombre, tipoInstitucion: categorias[tipo as number] })) } }));
  await page.goto('/admin/becas');
  await page.getByRole('button', { name: 'Filtros', exact: true }).click();
  const options = async (name: string, expected: string[]) => {
    await page.getByRole('combobox', { name }).click();
    await expect(page.getByRole('option')).toHaveText(expected);
    await page.keyboard.press('Escape');
  };
  await options('Categoría', ['Todas', 'Universidad', 'Instituto Profesional', 'Municipalidades', 'Organismo Gubernamental', 'Centro de Formación Técnica']);
  await options('Institución', ['Todas', 'Universidad E', 'Universidad Z', 'Instituto B', 'CFT A', 'Organismo D', 'Municipalidad C']);
});

test('una ficha apartada del explorador muestra su clasificación y se puede filtrar', async ({ page }) => {
  const calls = await panel(page);
  await page.route('**/api/becas/administracion?*', async route => {
    calls.push(Object.fromEntries(new URL(route.request().url()).searchParams));
    await route.fulfill({ json: { status: 200, data: { number: 0, totalPages: 1, totalElements: 2, content: [
      { ...filas[2], estadoActiva: false, informacion: 'POR_COMPLETAR', motivoInformacion: 'No se conoce el monto.' },
      { ...filas[2], idBeca: 4, nombre: 'Beca antigua', estadoActiva: false, informacion: 'INSUFICIENTE', motivoInformacion: 'La última información es de 2015.' }] } } });
  });
  await page.goto('/admin/becas');
  const row = (name: string) => page.getByRole('row').filter({ hasText: name });
  await expect(row('Beca oculta')).toContainText('Por completar: No se conoce el monto.');
  await expect(row('Beca antigua')).toContainText('Información insuficiente: La última información es de 2015.');
  await page.getByRole('button', { name: 'Filtros' }).click();
  await page.getByRole('group', { name: 'Solo en administración' }).getByRole('button', { name: 'Por completar' }).click();
  await expect.poll(() => calls.at(-1)?.informacion).toBe('POR_COMPLETAR');
  await expect(page).toHaveURL(/info=POR_COMPLETAR/);
});
