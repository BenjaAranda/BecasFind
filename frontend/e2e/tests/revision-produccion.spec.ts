import { test, expect } from '@playwright/test';

// Hallazgos de la revisión de producción del 10/12/2026.
const beca = { idBeca: '00000000-0000-4000-8000-000000000001', nombre: 'Beca Indígena', estadoActiva: true,
  descripcionCorta: 'Apoyo para estudiantes de pueblos originarios', montoCobertura: '$100.000', fechaCierrePostulacion: '2030-01-01',
  nombreInstitucion: 'JUNAEB', nombreTipoBeca: 'Mantención', nombreRegion: 'Nacional', urlOficial: 'https://example.com/becas' };

test.beforeEach(async ({ page }) => {
  await page.route(url => url.pathname === '/api/becas/catalogo/filtros', route => route.fulfill({
    json: { data: { regiones: [], tiposBeca: [], instituciones: [], categorias: [] } },
  }));
  await page.route('**/api/becas/**buscar', route => route.fulfill({ json: { data: { content: [beca], totalElements: 1, totalPages: 1, number: 0, size: 25 } } }));
  await page.route(url => url.pathname === `/api/becas/catalogo/${beca.idBeca}`, route => route.fulfill({
    json: { data: { ...beca, institucion: { nombre: 'JUNAEB' }, tipoBeca: { nombre: 'Mantención' }, regiones: [], documentosRequeridos: [] } },
  }));
});

test('el texto con tildes se conserva al teclear letra a letra', async ({ page }) => {
  await page.goto('/explorar');
  const input = page.getByLabel('Buscar', { exact: true });
  await input.pressSequentially('indígena', { delay: 60 });
  await expect(input).toHaveValue('indígena');
  await expect(page).toHaveURL(/q=ind%C3%ADgena/);
});

test('el título de la tarjeta es un enlace a la ficha', async ({ page }) => {
  await page.goto('/explorar');
  await expect(page.getByRole('link', { name: 'Beca Indígena', exact: true })).toHaveAttribute('href', `/becas/${beca.idBeca}`);
});

test('el enlace para saltar llega a los resultados', async ({ page }) => {
  await page.goto('/explorar');
  await page.keyboard.press('Tab');
  const skip = page.getByRole('link', { name: 'Saltar a los resultados' });
  await expect(skip).toBeFocused();
  await page.keyboard.press('Enter');
  await expect(page.locator('#resultados')).toBeFocused();
});

test('cada página tiene su título y la ficha usa el nombre de la beca', async ({ page }) => {
  await page.goto('/explorar');
  await expect(page).toHaveTitle('Explorar becas · BecasFind');
  await page.goto(`/becas/${beca.idBeca}`);
  await expect(page).toHaveTitle('Beca Indígena · BecasFind');
  await expect(page.getByRole('link', { name: /Ver convocatoria oficial/ })).toBeInViewport();
});

test('cada ruta declara su propia dirección, sin filtros', async ({ page }) => {
  const site = 'https://becasfind.benjaminaranda.dev';
  const expectUrl = async (path: string) => {
    await expect(page.locator('link[rel="canonical"]')).toHaveCount(1);
    await expect(page.locator('link[rel="canonical"]')).toHaveAttribute('href', site + path);
    await expect(page.locator('meta[property="og:url"]')).toHaveCount(1);
    await expect(page.locator('meta[property="og:url"]')).toHaveAttribute('content', site + path);
  };
  await page.goto('/');
  await expectUrl('/');
  await page.goto('/explorar?q=beca&page=1');
  await expectUrl('/explorar');
  await page.getByRole('link', { name: 'Beca Indígena', exact: true }).click();
  await expectUrl(`/becas/${beca.idBeca}`);
  await page.goto('/login/');
  await expectUrl('/login');
});
