import { test, expect, type Page } from '@playwright/test';
import { join } from 'node:path';
import { tmpdir } from 'node:os';

const summary = { idBeca: "00000000-0000-4000-8000-000000000001", nombre: 'Beca de educación superior', descripcionCorta: 'Apoyo para continuar tus estudios en Chile.', estadoActiva: true,
  montoCobertura: 'Hasta $1.000.000 de arancel anual', fechaCierrePostulacion: '2030-12-31', nombreInstitucion: 'Institución de prueba', nombreTipoBeca: 'Arancel', nombreRegion: 'Nacional' };
const detail = { ...summary, fechaInicioPostulacion: '2030-01-01', institucion: { nombre: summary.nombreInstitucion }, tipoBeca: { nombre: 'Arancel' }, regiones: [],
  requisitoPerfil: { rshMaximoPorcentaje: 60, nemMinimo: 5.5, paesMinimo: null, esParaPrimerAnio: true }, documentosRequeridos: [],
  descripcionLarga: 'DOCUMENTOS REQUERIDOS:\n[OPCIONAL] Carta de motivación\n[OPCIONAL] Certificado de matrícula', urlOficial: 'https://example.com/convocatoria' };

async function prepare(page: Page) {
  const token = `e30.${Buffer.from(JSON.stringify({ sub: 'student@example.com', role: 'STUDENT', nombre: 'Estudiante', exp: 4_000_000_000 })).toString('base64url')}.test`;
  await page.addInitScript(token => localStorage.setItem('token', token), token);
  await page.route('**/api/**', route => {
    const path = new URL(route.request().url()).pathname;
    const data = path.endsWith('/buscar') ? { content: [summary, { ...summary, idBeca: "00000000-0000-4000-8000-000000000002", nombre: 'Beca de continuidad académica' }], totalElements: 2, totalPages: 1, number: 0 }
      : path.endsWith('/00000000-0000-4000-8000-000000000001') ? detail : [];
    return route.fulfill({ json: { data } });
  });
}

test('filtros móviles se despliegan y quitar un filtro conserva el resto', async ({ page }) => {
  await prepare(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/explorar?q=educación&tipo=1');
  // El buscador de texto y la barra Filtrar/Ordenar quedan a la vista; los filtros se abren en una hoja inferior.
  await expect(page.getByLabel('Buscar', { exact: true })).toHaveValue('educación');
  const sheet = page.getByRole('dialog', { name: 'Filtrar y ordenar' });
  await expect(sheet).toHaveCount(0);
  await page.getByRole('button', { name: /^Filtrar/ }).click();
  // Hoja tipo tienda: categorías a la izquierda (en el orden pedido) y opciones a la derecha.
  await expect(sheet.getByRole('tab')).toHaveText([/^Ordenar/, /^Sección/, /^Región/, /^Categoría/, /^Institución/, /^Tipo de beca/]);
  await sheet.getByRole('tab', { name: /^Tipo de beca/ }).click();
  await expect(sheet.getByRole('radiogroup', { name: 'Tipo de beca' })).toBeVisible();
  await page.keyboard.press('Escape');
  await expect(sheet).toHaveCount(0);
  await page.getByRole('button', { name: 'Quitar filtro Texto: educación' }).click();
  await expect(page.getByLabel('Buscar', { exact: true })).toHaveValue('');
  await expect(page).toHaveURL(/tipo=1/);
  await page.getByRole('button', { name: /^Filtrar/ }).click();
  await page.getByRole('button', { name: 'Cerrar filtros' }).click();
  await expect(sheet).toHaveCount(0);
});

test('la hoja móvil permite cambiar de sección y reiniciar filtros', async ({ page }) => {
  await prepare(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/explorar?tipo=1');
  await page.getByRole('button', { name: /^Filtrar/ }).click();
  const sheet = page.getByRole('dialog', { name: 'Filtrar y ordenar' });
  await sheet.getByRole('tab', { name: /^Sección/ }).click();
  await sheet.getByText('Postulaciones abiertas', { exact: true }).click();
  await expect(page).toHaveURL(/vista=abiertas/);
  await sheet.getByRole('button', { name: 'Reiniciar filtros' }).click();
  await expect(page).not.toHaveURL(/tipo=1/);
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true);
});

test('favorito es independiente de abrir la tarjeta y el título funciona con teclado', async ({ page }) => {
  await prepare(page);
  await page.goto('/explorar');
  const save = page.getByRole('button', { name: 'Guardar en favoritos' }).first();
  await save.click();
  await expect(page.getByRole('button', { name: 'Quitar de favoritos' })).toHaveAttribute('aria-pressed', 'true');
  await expect(page).toHaveURL(/\/explorar$/);
  const title = page.getByRole('link', { name: summary.nombre, exact: true });
  await title.focus();
  await page.keyboard.press('Enter');
  await expect(page).toHaveURL(/\/becas\/00000000-0000-4000-8000-000000000001$/);
});

test('detalle fallido permite reintentar y abrir un enlace directo vuelve al buscador', async ({ page }) => {
  await prepare(page);
  let calls = 0;
  await page.route('**/api/becas/**00000000-0000-4000-8000-000000000001', route => ++calls === 1 ? route.fulfill({ status: 500, json: { message: 'Error' } }) : route.fulfill({ json: { data: detail } }));
  await page.goto('/becas/00000000-0000-4000-8000-000000000001');
  await expect(page.getByRole('alert')).toContainText('No pudimos abrir');
  await expect(page).toHaveURL(/\/becas\/00000000-0000-4000-8000-000000000001$/);
  await page.getByRole('button', { name: 'Reintentar' }).click();
  await expect(page.getByRole('heading', { name: summary.nombre, exact: true })).toBeVisible();
  await page.getByRole('button', { name: 'Volver', exact: true }).click();
  await expect(page).toHaveURL(/\/explorar$/);
});

test('favorito fallido revierte el estado y bloquea escrituras mientras espera', async ({ page }) => {
  await prepare(page);
  let release!: () => void;
  const pending = new Promise<void>(resolve => { release = resolve; });
  let writes = 0;
  await page.route('**/api/favoritos/00000000-0000-4000-8000-000000000001', async route => {
    writes++;
    await pending;
    await route.fulfill({ status: 500, json: { message: 'Error' } });
  });
  await page.goto('/explorar');
  await page.getByRole('button', { name: 'Guardar en favoritos' }).first().click();
  await expect(page.getByRole('button', { name: 'Quitar de favoritos' })).toBeDisabled();
  await expect.poll(() => writes).toBe(1);
  release();
  await expect(page.getByRole('alert')).toContainText('No pudimos actualizar tus favoritos');
  await expect(page.getByRole('button', { name: 'Guardar en favoritos' }).first()).toBeEnabled();
  await expect(page.getByRole('button', { name: 'Quitar de favoritos' })).toHaveCount(0);
  expect(writes).toBe(1);
});

test('detalle muestra documentos solo opcionales y Escape cierra el menú sin salir', async ({ page }) => {
  await prepare(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/becas/00000000-0000-4000-8000-000000000001');
  await expect(page.getByRole('heading', { name: 'Documentos requeridos' })).toBeVisible();
  await expect(page.getByRole('listitem')).toHaveCount(2);
  await expect(page.getByRole('listitem').first()).toContainText('Carta de motivación');
  await expect(page.getByRole('listitem').first()).not.toContainText('Certificado de matrícula');
  await page.getByRole('button', { name: 'Abrir menú' }).click();
  await page.keyboard.press('Escape');
  await expect(page).toHaveURL(/\/becas\/00000000-0000-4000-8000-000000000001$/);
  await expect(page.getByRole('button', { name: 'Abrir menú' })).toBeFocused();
  await expect(page.getByRole('link', { name: 'Ver convocatoria oficial' })).toHaveAttribute('href', detail.urlOficial);
});

for (const width of [390, 1280]) {
  test(`buscador y detalle a ${width}px mantienen lectura sin desbordar`, async ({ page }) => {
    await prepare(page);
    await page.setViewportSize({ width, height: 900 });
    for (const [path, name] of [['/explorar', 'search'], ['/becas/00000000-0000-4000-8000-000000000001', 'detail']]) {
      await page.goto(path);
      await expect(page.getByText(summary.nombre, { exact: true })).toBeVisible();
      expect(await page.evaluate(() => document.documentElement.scrollWidth <= window.innerWidth)).toBe(true);
      await page.screenshot({ path: join(tmpdir(), `becasfind-${name}-phase9-${width}.png`), fullPage: true });
    }
  });
}

test('en móvil el menú queda fijo y el buscador con los filtros aparece de a poco al subir', async ({ page }) => {
  await prepare(page);
  await page.route('**/api/becas/**buscar', route => route.fulfill({ json: { data: {
    content: Array.from({ length: 12 }, (_, i) => ({ ...summary, idBeca: `00000000-0000-4000-8000-0000000001${String(i).padStart(2, '0')}`, nombre: `Beca ${i + 1}` })),
    totalElements: 12, totalPages: 1, number: 0 } } }));
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/explorar');
  await expect(page.getByText('Beca 12', { exact: true })).toBeAttached();
  const search = page.getByRole('search', { name: 'Buscar becas' });
  const filter = page.getByRole('button', { name: /^Filtrar/ });
  const top = (target: typeof search) => target.evaluate(element => element.getBoundingClientRect().top);
  // La espera deja terminar el suavizado; si la barra se completara sola, la medida lo delataría.
  const scrollBy = async (y: number) => { await page.evaluate(y => window.scrollBy({ top: y, behavior: 'instant' }), y); await page.waitForTimeout(900); };
  const menuFixed = async () => expect(await top(page.getByRole('banner'))).toBe(0);

  // Por posición y no con toBeInViewport: la barra termina detrás del menú, dentro de la pantalla, y Firefox no cuenta el recorte.
  const behindMenu = () => expect.poll(async () => {
    const [button, menu] = await Promise.all([filter, page.getByRole('banner')].map(target => target.evaluate(element => element.getBoundingClientRect().bottom)));
    return button <= menu;
  }).toBe(true);

  // Antes de pasar «N becas encontradas» nada se esconde.
  await scrollBy(40);
  await expect(search).toBeInViewport();
  await scrollBy(200);
  const shown = await top(search);
  expect(shown).toBeGreaterThan(68);

  // Al bajar por los resultados se esconde solo la barra; el menú sigue en pantalla.
  await scrollBy(1500);
  await behindMenu();
  await menuFixed();

  // Al subir aparece más lento que la página (0,4 px por píxel) y se queda ahí.
  const hidden = await top(search);
  await scrollBy(-30);
  expect(await top(search) - hidden).toBeCloseTo(12, 0);
  await scrollBy(-40);
  expect(await top(search) - hidden).toBeCloseTo(28, 0);
  await scrollBy(20);
  expect(await top(search) - hidden).toBeCloseTo(8, 0);
  await menuFixed();
  await scrollBy(-400);
  expect(await top(search)).toBeCloseTo(shown, 0);
  await expect(filter).toBeInViewport();

  // Volver arriba de un salto la deja completa y en su lugar.
  await scrollBy(1000);
  await page.evaluate(() => window.scrollTo({ top: 0, behavior: 'instant' }));
  await expect(search).toBeInViewport();
  await expect(filter).toBeInViewport();
  await menuFixed();

  // Con teclado, enfocar la barra escondida la muestra completa.
  await scrollBy(1500);
  await behindMenu();
  await page.getByLabel('Buscar', { exact: true }).evaluate((element: HTMLElement) => element.focus({ preventScroll: true }));
  expect(await top(search)).toBeCloseTo(shown, 0);
});
