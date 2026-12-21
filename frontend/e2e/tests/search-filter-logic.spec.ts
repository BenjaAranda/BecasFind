import { test, expect, type Page } from '@playwright/test';

// Universidad (1) con la U. de Chile (10) en RM (13); Municipalidades (2) en Valparaíso (5), sin institución elegible;
// Organismo Gubernamental (3) con JUNAEB (12) en todo el país.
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
  const institution = page.getByLabel('Institución', { exact: true });
  await expect(institution).toHaveValue('10');
  // Con la U. de Chile elegida, solo quedan las categorías y regiones donde tiene becas.
  await expect(page.getByLabel('Categoría', { exact: true }).locator('option')).toHaveText(['Todas', 'Universidad']);
  // Para pasar a Municipalidades se suelta la institución; entonces aparecen todas las categorías.
  await institution.selectOption({ label: 'Todas' });
  await page.getByLabel('Categoría', { exact: true }).selectOption({ label: 'Municipalidades' });
  await expect(page).toHaveURL(/cat=2/);
  await expect(page).not.toHaveURL(/inst=/);
  await expect(institution).toBeDisabled();
  await expect(page.getByText('No aplica a la categoría elegida.')).toBeVisible();
  await expect(page.getByLabel('Región', { exact: true }).locator('option')).toHaveText(['Todas', 'Valparaíso']);
});

test('un enlace con filtros que no se pueden combinar se corrige solo', async ({ page }) => {
  await prepare(page);
  await page.goto('/explorar?region=5&inst=12');
  await expect(page).toHaveURL(/region=5/);
  await expect(page).not.toHaveURL(/inst=12/);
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
