import { test, expect, type Page } from '@playwright/test';

const becas = Array.from({ length: 25 }, (_, i) => ({
  idBeca: `00000000-0000-4000-8000-${String(i + 1).padStart(12, '0')}`, nombre: `Beca número ${i + 1}`,
  estadoActiva: true, estadoPostulacion: 'CONVOCATORIA_ANUAL', fechaCierrePostulacion: null,
  nombreInstitucion: 'Universidad de prueba', nombreTipoBeca: 'Arancel', nombreRegion: 'Nacional',
  descripcionCorta: 'Apoyo para continuar estudios.', descripcionLarga: 'Beneficio: cubre el arancel.\n'.repeat(40),
  institucion: { nombre: 'Universidad de prueba' }, regiones: [], documentosRequeridos: [], urlOficial: 'https://example.org/beca',
}));

async function mockApi(page: Page) {
  let searches = 0;
  await page.route('**/api/**', async route => {
    const path = new URL(route.request().url()).pathname;
    if (path.endsWith('/buscar')) searches += 1;
    const data = path.endsWith('/buscar') ? { content: becas, totalElements: 60, totalPages: 3 }
      : path.endsWith('/filtros') ? { regiones: [], tiposBeca: [], instituciones: [], categorias: [] }
        : becas.find(beca => path.endsWith(beca.idBeca)) ?? [];
    // Respuesta lenta, como la API real: la pantalla no debe saltar mientras llega.
    await new Promise(resolve => setTimeout(resolve, 300));
    return route.fulfill({ json: { data } });
  });
  return () => searches;
}

async function stableScroll(page: Page) {
  let last = -1;
  for (let i = 0; i < 40; i++) {
    const y = await page.evaluate(() => scrollY);
    if (y === last) return y;
    last = y;
    await page.waitForTimeout(150);
  }
  return last;
}

for (const width of [390, 1280]) test(`la ficha abre arriba y el explorador vuelve a su lugar (${width}px)`, async ({ page }) => {
  await page.setViewportSize({ width, height: 800 });
  const searches = await mockApi(page);
  await page.goto('/explorar');
  const card = page.getByRole('link', { name: 'Beca número 17', exact: true });
  await card.scrollIntoViewIfNeeded();
  await page.mouse.wheel(0, 120);
  // Firefox desplaza la rueda con suavidad: se espera a que la pantalla quede quieta antes de medir.
  const before = await stableScroll(page);
  expect(before).toBeGreaterThan(600);

  await card.click();
  await expect(page.getByRole('heading', { level: 1, name: 'Beca número 17', exact: true })).toBeVisible();
  await page.waitForTimeout(500);
  expect(await page.evaluate(() => scrollY)).toBe(0);
  await page.mouse.wheel(0, 900);
  await page.waitForTimeout(300);

  // Volver con el botón del navegador.
  await page.goBack();
  await expect(card).toBeVisible();
  await page.waitForTimeout(600);
  expect(Math.abs(await page.evaluate(() => scrollY) - before)).toBeLessThan(3);
  expect(searches()).toBe(1);

  // Volver con el botón «Volver» de la ficha.
  await card.click();
  await expect(page.getByRole('heading', { level: 1, name: 'Beca número 17', exact: true })).toBeVisible();
  await page.waitForTimeout(500);
  expect(await page.evaluate(() => scrollY)).toBe(0);
  await page.getByRole('button', { name: 'Volver', exact: true }).click();
  await expect(card).toBeVisible();
  await page.waitForTimeout(600);
  expect(Math.abs(await page.evaluate(() => scrollY) - before)).toBeLessThan(3);
});

test('las páginas entran con una animación que termina limpia', async ({ page }) => {
  await mockApi(page);
  await page.goto('/');
  await page.waitForTimeout(600);
  await expect(page.locator('[data-route-anim]')).toHaveCount(0);
  await page.goto('/explorar');
  await page.getByRole('link', { name: 'Beca número 2', exact: true }).click();
  // A mitad de la entrada la ficha todavía se está mostrando.
  await page.waitForTimeout(250);
  const mid = await page.locator('main').evaluate(el => Number(getComputedStyle(el).opacity));
  expect(mid).toBeLessThan(1);
  await page.waitForTimeout(600);
  await expect(page.locator('[data-route-anim]')).toHaveCount(0);
  expect(await page.locator('main').evaluate(el => getComputedStyle(el).translate)).toBe('none');
});

test('sin animaciones si el sistema pide reducir el movimiento', async ({ page }) => {
  await page.emulateMedia({ reducedMotion: 'reduce' });
  await mockApi(page);
  await page.goto('/explorar');
  await page.getByRole('link', { name: 'Beca número 2', exact: true }).click();
  await expect(page.getByRole('button', { name: 'Volver', exact: true })).toBeVisible();
  await expect(page.locator('[data-route-anim]')).toHaveCount(0);
  expect(await page.locator('main').evaluate(el => Number(getComputedStyle(el).opacity))).toBe(1);
});
