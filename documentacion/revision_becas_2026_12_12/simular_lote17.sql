-- SIMULACRO (termina en ROLLBACK). Lote 17 · las 35 becas pendientes tras el lote 16: 17 resueltas y 18 sin fuente legible (17-19/12/2026).
-- Se leyeron como imagen los PDF escaneados de Conchalí, La Ligua, Loncoche y Puerto Varas, y se buscaron fuentes oficiales
-- 2026 para las fichas cuyo enlace no respondía o era un compilado de terceros. Cambia 17 fichas: 1 duplicado
-- desactivado (Conchalí), enlaces oficiales nuevos, monto o fechas cuando la fuente 2026 los publica, RSH en 2 fichas y
-- 57 documentos. Detalle por ficha en revision_lote17.csv. Requiere el lote 16 aplicado. Para deshacer: revertir_lote17.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote16_20261217') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 16 (no existe becas_respaldo_lote16_20261217). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote17_20261219') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 17 ya fue aplicado (existe becas_respaldo_lote17_20261219).';
  END IF;
END $g$;

CREATE TEMP TABLE c17 (public_id uuid PRIMARY KEY, desactivar boolean, rsh integer, url text, monto text, ini date, cie date, periodo text) ON COMMIT DROP;
INSERT INTO c17 VALUES
  ('f329850f-2089-4f37-afb8-f733e7c101ed', false, NULL, NULL::text, NULL::text, NULL::date, NULL::date, NULL::text),
  ('e095ad04-0af8-475a-9b00-79a3777d593f', true, NULL, NULL::text, NULL::text, NULL::date, NULL::date, NULL::text),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', false, NULL, NULL::text, NULL::text, NULL::date, NULL::date, 'Se postula cada año en marzo, desde el primer día hábil hasta el 31 de marzo, en DIDECO (reglamento municipal de 2022).'),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', false, NULL, NULL::text, NULL::text, NULL::date, NULL::date, 'Se postula cada año en abril, de forma presencial en el Departamento Social de la municipalidad (ordenanza de 2022).'),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', false, NULL, NULL::text, NULL::text, NULL::date, NULL::date, NULL::text),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', false, NULL, 'https://munialtobiobio.cl/beneficios-educacionales-2026/', NULL::text, NULL::date, DATE '2026-03-20', 'Último proceso conocido: postulación hasta el 20 de marzo de 2026 (Aporte de Arancel y Beca Estadía 2026). Suele abrirse cada año en fechas parecidas.'),
  ('97495e4e-2b93-4704-b80d-308605f92db4', false, NULL, 'https://www.cabrero.cl/transparencia_cabrero/becas/becas.php', NULL::text, NULL::date, NULL::date, NULL::text),
  ('6a0707bc-b5fe-45da-827f-fcd8fb31ba9c', false, NULL, 'http://municipalidadcalama.cl/Noticias/20260925', NULL::text, NULL::date, NULL::date, NULL::text),
  ('d3a5e7e0-c51a-4851-87e2-a827893bd83c', false, NULL, 'https://municipalidadcolbun.cl/becas2026.html', NULL::text, NULL::date, NULL::date, 'Renovación 2026: del 2 de febrero al 10 de marzo de 2026, por correo a la Oficina de Becas.'),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', false, 60, 'https://lebu.cl/bases/comienza-postulacion-a-beca-efectivo-para-educacion-superior/', NULL::text, NULL::date, NULL::date, 'Postulación 2026: 10 días corridos desde el 4 de marzo de 2026. Suele abrirse cada año en fechas parecidas.'),
  ('11c16ffe-0ef6-4e7c-a6c2-05a03404e9e9', false, NULL, 'https://pintana.cl/?p=10392', NULL::text, NULL::date, NULL::date, NULL::text),
  ('b219c6a4-6e29-455a-bb81-2537b50cbe7c', false, NULL, 'https://www.nacimiento.cl/noticias/140-estudiantes-de-educacion-superior-recibieron-l-24003', NULL::text, NULL::date, NULL::date, NULL::text),
  ('e7a527bf-c235-4b3f-a0a6-3a728f415e63', false, NULL, 'https://munininhue.gob.cl/wp-content/uploads/2026/02/Formulario-Postulacion-2026.pdf', NULL::text, NULL::date, NULL::date, NULL::text),
  ('db09f51a-331c-4bae-872d-0df2d9a378e5', false, NULL, 'https://muninogales.cl/2026_becas_estudiantes_739.html', '$100.000 por estudiante depositados en 2026, más un aporte de empresas entregado en cheque; 739 beneficiarios.', NULL::date, NULL::date, NULL::text),
  ('977e9190-46f2-4e17-a190-6a831ce02abd', false, NULL, 'https://www.muniolmue.cl/news_data.php?id=911', NULL::text, NULL::date, NULL::date, 'Renovación del segundo semestre 2026: del 3 al 17 de agosto, en el Departamento Social. Suele abrirse cada año en fechas parecidas.'),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', false, NULL, 'https://municipalidadsanfernando.cl/beca-municipal-2026/', NULL::text, NULL::date, NULL::date, 'Renovación 2026: entrega de documentos del 5 de febrero al 31 de marzo de 2026 en DIDECO. Suele abrirse cada año en fechas parecidas.'),
  ('316b47d8-9980-4673-afd1-d054a9782a4a', false, 80, 'https://villalegre.cl/beca-municipal-educacion-superior-2026/', '$100.000 en un pago único a la Cuenta RUT, desde mayo.', DATE '2026-04-02', DATE '2026-04-23', 'Último proceso conocido: del 2 al 23 de abril de 2026. Suele abrirse cada año en fechas parecidas.');

CREATE TEMP TABLE d17 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d17 VALUES
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Fotocopia de la cédula de identidad vigente del postulante', true),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Certificado anual de notas del último año cursado', true),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Certificado de alumno regular y de matrícula del año de postulación', true),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Documentos de ingresos del postulante y de los mayores de 18 años del hogar (liquidaciones, cotizaciones, boletas o pensiones)', true),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Documentos de pago de servicios básicos y otros compromisos del mes anterior', true),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Credencial de discapacidad, si procede', false),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Certificado de matrícula o alumno regular de hermanos o hijos del postulante', false),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Certificados médicos por enfermedades crónicas o de alto costo en la familia', false),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', 'Formulario de beca municipal (DIDECO)', true),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', 'Cartola hogar del Registro Social de Hogares o certificado de residencia de la junta de vecinos', true),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', 'Certificado de matrícula o de alumno regular', true),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', 'Certificado anual de estudios y concentración de notas del periodo anterior', true),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', 'Cédula de identidad', true),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Formulario de Postulación Beca Municipal', true),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Cédula de identidad del alumno', true),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Certificado del Registro Social de Hogares con antigüedad de hasta 6 meses', true),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Certificado de concentración de notas anual del año anterior', true),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Certificado de alumno regular original, firmado y timbrado', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Formulario de postulación a la Beca Municipal', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Fotocopia de la cédula de identidad del postulante', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Certificado de alumno regular', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Certificado de concentración de notas (enseñanza media o último periodo cursado)', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Registro Social de Hogares actualizado en la comuna', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Certificado de residencia de la junta de vecinos o unión comunal', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Declaración jurada simple (formato municipal)', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Datos de una cuenta bancaria a nombre del postulante o tutor', true),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'Carta dirigida al alcalde con intereses y proyecciones', true),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'Cédula de identidad por ambos lados', true),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'Solicitud dirigida al alcalde, con correo electrónico', true),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'Certificado de alumno regular 2026', true),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'Cartola del Registro Social de Hogares', true),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'Pagaré o contrato de arancel (solo aporte de arancel)', false),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'Certificado de residencia', true),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'Certificado de notas', true),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'Certificado del Registro Social de Hogares', true),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'Fotocopia de la cédula de identidad', true),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'Fotocopia de cuenta bancaria', true),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'Malla curricular', true),
  ('d3a5e7e0-c51a-4851-87e2-a827893bd83c', 'Foto de la cédula de identidad por ambos lados', true),
  ('d3a5e7e0-c51a-4851-87e2-a827893bd83c', 'Notas del primer y segundo semestre del año anterior', true),
  ('d3a5e7e0-c51a-4851-87e2-a827893bd83c', 'Certificado de alumno regular', true),
  ('d3a5e7e0-c51a-4851-87e2-a827893bd83c', 'Formulario de renovación completado y firmado', true),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'Fotocopia de la cédula de identidad por ambos lados de todos los integrantes del grupo familiar', true),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'Certificado de residencia emitido por la junta de vecinos', true),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'Cartola del Registro Social de Hogares con antigüedad de hasta 30 días', true),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'Concentración de notas (enseñanza media) o certificado de notas (educación superior)', true),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'Certificado de alumno regular 2026', true),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'Carpeta tributaria de los adultos responsables', true),
  ('977e9190-46f2-4e17-a190-6a831ce02abd', 'Certificado de notas del primer semestre', true),
  ('977e9190-46f2-4e17-a190-6a831ce02abd', 'Certificado de alumno regular', true),
  ('977e9190-46f2-4e17-a190-6a831ce02abd', 'Cartola del Registro Social de Hogares', true),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'Fotocopia de la cédula de identidad', true),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'Comprobantes de ingresos económicos del grupo familiar según su situación', true),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'Certificado original de notas del año académico cursado', true),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'Certificado de matrícula del año', true),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'Malla curricular', true),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'Certificados médicos, si corresponde', false);

DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c17 c ON c.public_id = b.public_id WHERE b.estado_activa AND b.convocatoria_anual;
  IF n <> 17 THEN RAISE EXCEPTION 'Guardia de fichas: % de 17 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca WHERE b.public_id IN (SELECT public_id FROM d17);
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c17 c ON c.public_id = b.public_id
   WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % fichas ya tienen RSH. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote17_20261219 AS SELECT b.* FROM becas b JOIN c17 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote17_20261219 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c17 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote17_20261219 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET estado_activa = false, convocatoria_anual = false, version = b.version + 1
FROM c17 c WHERE c.public_id = b.public_id AND c.desactivar;

UPDATE becas b SET
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  fecha_inicio_postulacion = COALESCE(c.ini, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.cie, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM c17 c WHERE c.public_id = b.public_id
  AND (c.url IS NOT NULL OR c.monto IS NOT NULL OR c.ini IS NOT NULL OR c.cie IS NOT NULL OR c.periodo IS NOT NULL);

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, c.rsh FROM c17 c JOIN becas b ON b.public_id = c.public_id WHERE c.rsh IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d17 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote17_20261219 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN c17 c ON c.public_id = b.public_id WHERE c.desactivar AND NOT b.estado_activa) AS desactivadas,
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote17_20261219 r ON r.public_id = b.public_id WHERE b.version <> r.version) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote17_20261219) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c17 c ON c.public_id = b.public_id
     WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje = c.rsh) AS rsh_cargados;

ROLLBACK;
