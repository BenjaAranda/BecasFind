import { test, expect } from '@playwright/test';

const beca = { idBeca: "00000000-0000-4000-8000-000000000001", nombre: 'Beca de educación', estadoActiva: true,
  fechaInicioPostulacion: '2026-01-01', fechaCierrePostulacion: '2026-12-31',
  descripcionCorta: 'Apoyo para estudiar', descripcionLarga: '', montoCobertura: '$100.000',
  urlOficial: 'https://example.com/becas', regiones: [], requisitoPerfil: null,
  institucion: { nombre: 'Institución de prueba' }, tipoBeca: { nombre: 'Arancel' },
  documentosRequeridos: [
    { idDocumento: 1, nombreDocumento: 'Certificado de matrícula', esObligatorio: true },
    { idDocumento: 2, nombreDocumento: 'Carta de motivación', esObligatorio: false },
  ] };

test('CP-61: detalle muestra documentos obligatorios y opcionales', async ({ page }) => {
  await page.route('**/api/becas/**00000000-0000-4000-8000-000000000001', route => route.fulfill({ json: { data: beca } }));
  await page.goto('/becas/00000000-0000-4000-8000-000000000001');
  await expect(page.getByRole('heading', { name: beca.nombre, exact: true })).toBeVisible();
  await expect(page.getByRole('heading', { name: 'Documentos requeridos' })).toBeVisible();
  const required = page.getByRole('listitem').filter({ hasText: 'Certificado de matrícula' });
  await expect(required).toContainText('(Obligatorio)');
  const optional = page.getByRole('listitem').filter({ hasText: 'Carta de motivación' });
  await expect(optional).toContainText('(Opcional)');
});

test('CP-62: detalle identifica una beca vencida', async ({ page }) => {
  await page.route('**/api/becas/**00000000-0000-4000-8000-000000000006', route => route.fulfill({ json: { data: {
    ...beca, idBeca: "00000000-0000-4000-8000-000000000006", fechaCierrePostulacion: '2024-03-01',
  } } }));
  await page.goto('/becas/00000000-0000-4000-8000-000000000006');
  await expect(page.getByRole('heading', { name: beca.nombre, exact: true })).toBeVisible();
  await expect(page.getByText('Convocatoria cerrada', { exact: true })).toBeVisible();
  await expect(page.getByText('Vigente', { exact: true })).toHaveCount(0);
  await expect(page.getByText('1 de marzo de 2024', { exact: true })).toBeVisible();
});

test('detalle ordena la descripción en secciones y recomienda revisar las bases', async ({ page }) => {
  await page.route('**/api/becas/**00000000-0000-4000-8000-000000000007', route => route.fulfill({ json: { data: {
    ...beca, idBeca: '00000000-0000-4000-8000-000000000007', documentosRequeridos: [],
    descripcionLarga: 'ALCANCE VERIFICADO: reglas 2026\nBENEFICIO: Ocho cuotas mensuales.\nREQUISITOS PRINCIPALES: Pregrado regular; afiliación de salud.\nLÍMITES: Incompatible con otras becas. Sin activación ni sobrescritura de base.\nDOCUMENTOS REQUERIDOS:\n[OBLIGATORIO] Cédula de identidad.\n[OPCIONAL] Carta de motivación.',
  } } }));
  await page.goto('/becas/00000000-0000-4000-8000-000000000007');
  await expect(page.getByRole('heading', { name: 'Descripción', exact: true })).toBeVisible();
  await expect(page.getByText('Descripción completa')).toHaveCount(0);
  for (const name of ['Beneficio', 'Requisitos', 'Documentos requeridos', 'Restricciones y aclaraciones']) {
    await expect(page.getByRole('heading', { name, exact: true })).toBeVisible();
  }
  await expect(page.getByRole('listitem').filter({ hasText: 'Afiliación de salud' })).toBeVisible();
  await expect(page.getByRole('listitem').filter({ hasText: 'Cédula de identidad' })).toContainText('(Obligatorio)');
  await expect(page.getByRole('listitem').filter({ hasText: 'Carta de motivación' })).toContainText('(Opcional)');
  await expect(page.getByText('Sin activación')).toHaveCount(0);
  await expect(page.getByRole('heading', { name: 'Se recomienda verificar las bases oficiales' })).toBeVisible();
  await expect(page.getByRole('link', { name: /Ir a la convocatoria oficial/ })).toHaveAttribute('href', beca.urlOficial);
});

test('detalle no muestra notas internas de la revisión ni un perfil vacío', async ({ page }) => {
  await page.route('**/api/becas/**00000000-0000-4000-8000-000000000008', route => route.fulfill({ json: { data: {
    ...beca, idBeca: '00000000-0000-4000-8000-000000000008',
    requisitoPerfil: { rshMaximoPorcentaje: null, nemMinimo: null, paesMinimo: null, esParaPrimerAnio: false, esParaCursoSuperior: false },
    descripcionLarga: 'BENEFICIO: Aporte anual.\nFUENTE OFICIAL: https://example.com/fuente\nANTECEDENTES CONSERVADOS: dictamen previo.\nTRAZABILIDAD EDITORIAL:\nLÍMITES: nota interna.',
  } } }));
  await page.goto('/becas/00000000-0000-4000-8000-000000000008');
  await expect(page.getByText('Aporte anual')).toBeVisible();
  for (const interno of [/revisión documental/i, /dictamen previo/i, /nota interna/i, /example\.com\/fuente/, /Sin restricción/]) {
    await expect(page.getByText(interno)).toHaveCount(0);
  }
  await expect(page.getByRole('heading', { name: 'Requisitos del perfil' })).toHaveCount(0);
});

test('detalle explica RSH y NEM en los requisitos del perfil', async ({ page }) => {
  await page.route('**/api/becas/**00000000-0000-4000-8000-000000000009', route => route.fulfill({ json: { data: {
    ...beca, idBeca: '00000000-0000-4000-8000-000000000009',
    requisitoPerfil: { rshMaximoPorcentaje: 60, nemMinimo: 5.5, paesMinimo: null, esParaPrimerAnio: true, esParaCursoSuperior: true },
  } } }));
  await page.goto('/becas/00000000-0000-4000-8000-000000000009');
  await expect(page.getByRole('heading', { name: 'Requisitos del perfil' })).toBeVisible();
  await expect(page.getByText('60%', { exact: true })).toBeVisible();
  await expect(page.getByText('Registro Social de Hogares', { exact: true })).toBeVisible();
  await expect(page.getByText('Promedio de enseñanza media', { exact: true })).toBeVisible();
  await expect(page.getByText('Primer año / Curso superior', { exact: true })).toBeVisible();
});
