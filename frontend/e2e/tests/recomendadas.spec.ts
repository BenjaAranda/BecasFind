import { test, expect } from '@playwright/test';

const beca = { idBeca: '00000000-0000-4000-8000-000000000001', nombre: 'Beca Deportiva Duoc UC', estadoActiva: true,
  descripcionCorta: 'Rebaja de arancel para deportistas', montoCobertura: '20% de rebaja del arancel.', fechaCierrePostulacion: '2030-01-01',
  nombreInstitucion: 'DUOC UC', nombreTipoBeca: 'Beca Deportiva', nombreRegion: 'Nacional', urlOficial: 'https://example.com/becas' };

test('«Recomendadas» usa el ancho completo y muestra el perfil con RSH y NEM', async ({ page }) => {
  const payload = Buffer.from(JSON.stringify({ sub: 'student@example.com', role: 'STUDENT', nombre: 'Estudiante', exp: 4_000_000_000 })).toString('base64url');
  await page.addInitScript(token => localStorage.setItem('token', token), `e30.${payload}.test`);
  await page.route('**/api/favoritos', route => route.fulfill({ json: { data: [] } }));
  await page.route(url => url.pathname === '/api/becas/catalogo/filtros', route => route.fulfill({ json: { data: { regiones: [], tiposBeca: [], instituciones: [], categorias: [] } } }));
  await page.route(url => url.pathname === '/api/perfil', route => route.fulfill({ json: { data: {
    idPerfil: 1, rshPorcentaje: 40, nemPromedio: 5.8, region: { idRegion: 13, nombre: 'Metropolitana de Santiago' }, institucion: { idInstitucion: 1, nombre: 'DUOC UC' },
    carreraInteres: null, esPrimerAnio: true, esCursoSuperior: false } } }));
  await page.route(url => url.pathname.startsWith('/api/becas/recomendadas'), route => route.fulfill({ json: { data: { content: [beca, { ...beca, idBeca: '00000000-0000-4000-8000-000000000002', nombre: 'Beca Hermano' }], totalElements: 2, totalPages: 1, number: 0, size: 12 } } }));

  await page.setViewportSize({ width: 1280, height: 900 });
  await page.goto('/explorar?mode=recomendar');
  const card = page.getByRole('article').first();
  await expect(card).toBeVisible();
  // Antes las tarjetas caían en la columna de 16,5 rem del panel lateral y quedaban de ~100 px.
  expect((await card.boundingBox())!.width).toBeGreaterThan(300);
  await expect(page.getByRole('complementary', { name: 'Tu perfil' })).toContainText('40%');
  await expect(page.getByRole('complementary', { name: 'Tu perfil' })).toContainText('5,8');
  await expect(page.getByRole('link', { name: 'Editar mi perfil' })).toHaveAttribute('href', '/perfil');
  // RSH y NEM no aparecen como filtros del buscador.
  await expect(page.getByLabel('RSH (%)')).toHaveCount(0);
});
