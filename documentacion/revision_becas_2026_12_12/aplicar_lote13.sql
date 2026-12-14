-- Lote 13 · becas municipales con fuente oficial vigente (14/12/2026)
-- Quellón (bases 2026, PDF B.-Beca-Municipal-2026.pdf): enlace nuevo, postulación del 10/04 al 11/05/2026,
--   RSH con tramo de 71 a 80% y lista de documentos. El NEM tiene dos umbrales (6,0 y 5,0), por eso no se carga.
-- Cobquecura (bases 2025, enlace subido en mayo de 2026): enlace nuevo y lista de documentos. El monto ya está en la ficha.
-- Pitrufquén (bases 2026, BASES_BECAS_ESTUDIANTES_2026.pdf): enlace al PDF vigente, nombre de la beca de pasajes
--   con excelencia académica, RSH hasta 70% y lista de documentos. Las fechas (20/07 al 20/08/2026) y el monto ya coinciden.
-- Mostazal (noticia oficial del 10/07/2026): monto confirmado para la Beca Concejo Municipal. La Beca Samuel Ovalle
--   queda sin cifra porque la fuente no la confirma.
-- Renca (decreto 0496 de 27/02/2026, leído como imagen): RSH hasta 70%, NEM 5,5 para primer año y lista de documentos.
--   Enlace, fechas y monto ya coinciden con el decreto.
-- Antes del lote, cada ficha tenía una fila de requisitos vacía (RSH, NEM y PAES en NULL) y ningún documento.
-- Esa fila se completa; no se crea otra.
-- Para deshacer: revertir_lote13.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote13_20261214') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 13 ya fue aplicado (existe becas_respaldo_lote13_20261214).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote13_20261214 AS SELECT * FROM becas;

DO $guardia2$
DECLARE
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas b
  JOIN (VALUES
    ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'https://muniquellon.cl/wp-content/uploads/2025/03/Bases-Beca-Municipal-2025.pdf'),
    ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'https://cobquecura.cl/wp-content/uploads/BASES-APORTE-EDUCACION-SUPERIOR-ANO-2025.pdf'),
    ('f3610e47-c31f-4c26-8536-03cd63cec234'::uuid, 'https://mostazal.cl/wp-content/uploads/2025/04/Cuenta_Publica_gestion_2024_digital.pdf'),
    ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 'https://www.mpitrufquen.cl/portal/publicaciones/2026/publicaciones/Postulacion_a_Becas_de_Pasajes_para_Estudiantes_de_Educacion_Superior_2026_6a5e6d15e3545/BASES_BECAS_ESTUDIANTES_2026.pdf')
  ) AS v(public_id, url) ON b.public_id = v.public_id AND b.url_oficial = v.url
  WHERE b.estado_activa AND b.convocatoria_anual;
  IF encontradas <> 4 THEN
    RAISE EXCEPTION 'Guardia de estado: coinciden % de 4 fichas con el enlace anterior. No se aplica nada.', encontradas;
  END IF;

  SELECT count(*) INTO encontradas
  FROM becas
  WHERE public_id = 'b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid AND estado_activa AND convocatoria_anual;
  IF encontradas <> 1 THEN
    RAISE EXCEPTION 'Guardia de estado: la ficha de Renca no está activa y anual. No se aplica nada.';
  END IF;
END
$guardia2$;

DO $guardia3$
DECLARE
  n integer;
BEGIN
  SELECT count(*) INTO n
  FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
  WHERE b.public_id IN ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid)
    AND (r.rsh_maximo_porcentaje IS NOT NULL OR r.nem_minimo IS NOT NULL OR r.paes_minimo IS NOT NULL
         OR r.es_para_primer_anio OR r.es_para_curso_superior);
  IF n > 0 THEN
    RAISE EXCEPTION 'Estas fichas ya tienen requisitos con datos (% filas). No se aplica nada.', n;
  END IF;

  SELECT count(*) INTO n
  FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id IN ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid);
  IF n > 0 THEN
    RAISE EXCEPTION 'Estas fichas ya tienen documentos cargados (% filas). No se aplica nada.', n;
  END IF;
END
$guardia3$;

-- Fichas: enlace, nombre, fechas y monto. Cada cambio sube la versión de la ficha.
UPDATE becas SET
  url_oficial = 'https://muniquellon.cl/wp-content/uploads/2026/04/B.-Beca-Municipal-2026.pdf',
  fecha_inicio_postulacion = DATE '2026-04-10',
  fecha_cierre_postulacion = DATE '2026-05-11',
  periodo_postulacion = 'Último proceso conocido: del 10 de abril al 11 de mayo de 2026. Suele abrirse cada año en fechas parecidas.',
  version = version + 1
WHERE public_id = '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid;

UPDATE becas SET
  url_oficial = 'https://municipalidadcobquecura.cl/wp-content/uploads/2026/05/BASES-APORTE-EDUCACION-SUPERIOR-ANO-2025.pdf',
  version = version + 1
WHERE public_id = 'e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid;

UPDATE becas SET
  url_oficial = 'https://www.mostazal.cl/noticias/municipalidad-de-mostazal-entrego-la-beca-concejo-municipal-a-146-estudiantes-de-educacion-superior/',
  monto_cobertura = 'Beca Concejo Municipal 2026: $600.000 en dos cuotas de $300.000. Beca Samuel Ovalle: monto no confirmado por la fuente oficial.',
  version = version + 1
WHERE public_id = 'f3610e47-c31f-4c26-8536-03cd63cec234'::uuid;

UPDATE becas SET
  url_oficial = 'https://mpitrufquen.cl/api/media/file/BASES_BECAS_ESTUDIANTES_2026.pdf',
  nombre = 'Beca de Pasajes para Estudiantes de Educación Superior con Excelencia Académica, Pitrufquén',
  version = version + 1
WHERE public_id = 'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid;

-- Requisitos de perfil (RSH, NEM de primer año). Cada ficha ya tiene una fila vacía: se completa.
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo, es_para_primer_anio)
SELECT b.id_beca, v.rsh, v.nem, v.primer
FROM (VALUES
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 70, 5.5::numeric, true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 80, NULL::numeric, false),
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 70, NULL::numeric, false)
) AS v(public_id, rsh, nem, primer)
JOIN becas b ON b.public_id = v.public_id
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje,
  nem_minimo = EXCLUDED.nem_minimo,
  es_para_primer_anio = EXCLUDED.es_para_primer_anio;

-- Documentos requeridos.
CREATE TEMP TABLE docs_lote13 (
  public_id uuid NOT NULL,
  nombre_documento varchar(255) NOT NULL,
  es_obligatorio boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO docs_lote13 VALUES
  -- Renca (decreto 0496, 2026)
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Cédula de identidad', true),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Certificado de alumno regular 2026 de primer año, emitido hasta 60 días antes de la postulación', true),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Certificado de notas de cuarto medio, con promedio 5,5', true),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Cartola del Registro Social de Hogares vigente a diciembre de 2025, con tramo de hasta 70%', true),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Certificado de licencia de educación media', true),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Documentos de situaciones especiales de vulnerabilidad', false),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, 'Carta de voluntariado 2026', false),
  -- Quellón (bases 2026)
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Formulario de postulación', true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Cédula de identidad del postulante, por ambos lados', true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Certificado de notas de cuarto medio, o concentración de notas 2025 si cursa educación superior', true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Certificado de alumno regular 2026', true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Cartola del Registro Social de Hogares con tramo de vulnerabilidad de 71 a 80%', true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Cédula de identidad de padres, tutores o de quien esté a cargo del postulante', true),
  ('8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'Documentos de ingresos del grupo familiar según situación laboral, como liquidaciones de sueldo de 12 meses o formulario 22', true),
  -- Cobquecura (bases 2025, artículo 5)
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Solicitud escrita de postulación', true),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Cédula de identidad vigente del postulante, por ambos lados', true),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Certificado de alumno regular vigente del año en curso', true),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Certificado, cartola o concentración de calificaciones del año en curso', true),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Cartola del Registro Social de Hogares con vigencia máxima de 60 días', true),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Cédula de identidad del jefe de hogar, por ambos lados', true),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid, 'Autorización para transferencia bancaria electrónica, con datos de la cuenta bancaria', true),
  -- Pitrufquén (bases 2026)
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 'Formulario de postulación', true),
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 'Cédula de identidad vigente', true),
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 'Certificado de egreso de cuarto medio de un liceo de la comuna de Pitrufquén', true),
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 'Certificado de alumno regular 2026, en original', true),
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid, 'Concentración de notas universitarias del primer semestre 2026, con firma y timbre digital', true);

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, d.nombre_documento, d.es_obligatorio
FROM docs_lote13 d JOIN becas b ON b.public_id = d.public_id;

SELECT
  (SELECT count(*) FROM becas_respaldo_lote13_20261214) AS fichas_en_respaldo,
  (SELECT count(*) FROM docs_lote13) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
    WHERE b.public_id IN ('b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid, '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid, 'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid)) AS requisitos_nuevos;

COMMIT;
