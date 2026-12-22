import { test, expect, type Page } from '@playwright/test';
import { choose, optionTexts } from '../helpers/select';

// Universidad (1) con la U. de Chile (10) en RM (13); Municipalidades (2) en Valparaíso (5), sin institución elegible;
// Organismo Gubernamental (3) con JUNAEB (12) en todo el país (fila sin región = nacional).
const filtros = {
  regiones: [{ id: 5, nombre: 'Valparaíso' }, { id: 13, nombre: 'Metropolitana' }],
  categorias: [{ id: 1, nombre: 'Universidad' }, { id: 2, nombre: 'Municipal' }, { id: 3, nombre: 'Organismo Gubernamental' }],
  instituciones: [{ id: 10, nombre: 'Universidad de Chile' }, { id: 12, nombre: 'JUNAEB' }],
  tiposBeca: [{ id: 1, nombre: 'Arancel' }, { id: 2, nombre: 'Alimentación' }],
  combinaciones: [[13, 1, 10, 1], [5, 1, null, 2], [null, 2, 12, 3], [13, 2, 12, 3]],
};
const beca = { idBeca: '00000000-0000-4000-8000-000000000001', nombre: 'Beca de prueba', descripcionCorta: 'Apoyo.', estadoActiva: true,
  montoCobertura: '', fechaCierrePostulacion: '2030-12-31', nombreInstitucion: 'Universidad de Chile', nombreTipoBeca: 'Arancel', nombreRegion: 'Nacional', urlOficial: '' };

async function prepare(page: Page) {
  await page.route('**/api/**', route => {
    const path = new URL(route.request().url()).pathname;
    const data = path.endsWith('/filtros') ? filtros : path.endsWith('/buscar') ? { content: [beca], totalElements: 1, totalPages: 1, number: 0 } : [];
    return route.fulfill({ json: { data } });
  });
}

test('cada filtro ofrece solo opciones compatibles y Municipalidades deja la institución sin opciones', async ({ page }) => {
  await prepare(page);
  await page.goto('/explorar?inst=10');
  const institution = page.getByRole('combobox', { name: 'Institución', exact: true });
  await expect(institution).toHaveText('Universidad de Chile');
  // Con la U. de Chile elegida, solo quedan las categorías y regiones donde tiene becas.
  expect(await optionTexts(page, 'Categoría')).toEqual(['Todas', 'Universidad']);
  // Para pasar a Municipalidades se suelta la institución; entonces aparecen todas las categorías.
  await choose(page, 'Institución', 'Todas');
  await choose(page, 'Categoría', 'Municipalidades');
  await expect(page).toHaveURL(/cat=2/);
  await expect(page).not.toHaveURL(/inst=/);
  await expect(institution).toBeDisabled();
  await expect(page.getByText('No aplica a la categoría elegida.')).toBeVisible();
  expect(await optionTexts(page, 'Región')).toEqual(['Todas', 'Valparaíso']);
});

test('un enlace con filtros que no se pueden combinar se corrige solo', async ({ page }) => {
  await prepare(page);
  await page.goto('/explorar?region=5&inst=10');
  await expect(page).toHaveURL(/region=5/);
  await expect(page).not.toHaveURL(/inst=10/);
});

test('las becas nacionales se ofrecen en todas las regiones', async ({ page }) => {
  await prepare(page);
  await page.goto('/explorar?region=5&inst=12');
  // JUNAEB no tiene región propia: con Valparaíso elegida se mantiene y la U. de Chile (solo RM) no aparece.
  await expect(page).toHaveURL(/inst=12/);
  expect(await optionTexts(page, 'Institución')).toEqual(['Todas', 'JUNAEB']);
  await choose(page, 'Región', 'Todas');
  await choose(page, 'Institución', 'JUNAEB');
  expect(await optionTexts(page, 'Región')).toEqual(['Todas', 'Valparaíso', 'Metropolitana']);
});

test('la hoja móvil explica por qué la institución no aplica', async ({ page }) => {
  await prepare(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/explorar?cat=2');
  await page.getByRole('button', { name: /^Filtrar/ }).click();
  const sheet = page.getByRole('dialog', { name: 'Filtrar y ordenar' });
  await sheet.getByRole('tab', { name: /^Institución/ }).click();
  await expect(sheet.getByText(/No aplica a la categoría elegida/)).toBeVisible();
});

test('la lista de un filtro se abre pegada al botón, del mismo ancho, y se maneja con teclado', async ({ page }) => {
  await prepare(page);
  await page.goto('/explorar');
  const box = page.getByRole('combobox', { name: 'Región', exact: true });
  await box.click();
  const list = page.getByRole('listbox', { name: 'Región', exact: true });
  await expect(list).toBeVisible();
  const [b, l] = [await box.boundingBox(), await list.boundingBox()];
  expect(Math.round(l!.x)).toBe(Math.round(b!.x));
  expect(Math.round(l!.width)).toBe(Math.round(b!.width));
  expect(Math.abs(l!.y - (b!.y + b!.height - 1))).toBeLessThanOrEqual(1);
  await box.press('ArrowDown');
  await box.press('Enter');
  await expect(list).toBeHidden();
  await expect(page).toHaveURL(/region=5/);
  await box.click();
  await page.getByRole('heading', { name: /becas? encontradas?/ }).click();
  await expect(list).toBeHidden();
});

test('las categorías van en el orden pedido y pasar el cursor no mueve la lista', async ({ page }) => {
  await prepare(page);
  await page.route('**/api/becas/catalogo/filtros**', route => route.fulfill({ json: { data: { ...filtros, combinaciones: undefined,
    categorias: [{ id: 2, nombre: 'Centro de Formación Técnica' }, { id: 1, nombre: 'Instituto Profesional' }, { id: 6, nombre: 'Municipal' },
      { id: 3, nombre: 'Organismo Gubernamental' }, { id: 4, nombre: 'Universidad' }] } } }));
  await page.goto('/explorar?cat=2');
  await expect(page.getByRole('combobox', { name: 'Categoría', exact: true })).toHaveText('Centro de Formación Técnica');
  expect(await optionTexts(page, 'Categoría')).toEqual(['Todas', 'Universidad', 'Instituto Profesional', 'Municipalidades',
    'Organismo Gubernamental', 'Centro de Formación Técnica']);
  await page.getByRole('combobox', { name: 'Categoría', exact: true }).click();
  const list = page.getByRole('listbox', { name: 'Categoría', exact: true });
  const heights = () => list.getByRole('option').evaluateAll(items => items.map(item => item.getBoundingClientRect().height));
  await list.getByRole('option', { name: 'Centro de Formación Técnica' }).hover();
  const before = await heights();
  await list.getByRole('option', { name: 'Instituto Profesional' }).hover();
  expect(await heights()).toEqual(before);
});
