-- SIMULACRO (termina en ROLLBACK). Lote 10 · fechas del Programa de Residencia Universitaria UChile y fechas sin fuente oficial (14/12/2026)
-- 1. Residencia UChile (6321fa90): fechas del proceso 2027 publicadas en uchile.cl/dbe/residencias.
--    Estudiantes nuevos: del 20 al 22 de enero de 2027. Antiguos: desde el 13 de octubre de 2026, cierre según cada unidad.
-- 2. Quita fechas que la fuente oficial no muestra: dos becas INACAP (portal.inacap.cl, sin fechas en la ficha),
--    Residencia UMAG y tres becas UMAG cuyo rango 2 de marzo a 30 de abril de 2026 no aparece en la fuente oficial
--    (Servicios y Beneficios Universitarios, Admisión 2027). Siguen activas y anuales.
-- Para deshacer: revertir_lote10.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote10_20261214') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 10 ya fue aplicado (existe becas_respaldo_lote10_20261214).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote10_20261214 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote10 (
  public_id uuid PRIMARY KEY,
  nueva_inicio date,
  nueva_cierre date,
  nuevo_periodo varchar(400)
) ON COMMIT DROP;

INSERT INTO cambios_lote10 VALUES
  ('6321fa90-534d-4031-acb2-39e78afb3c6c'::uuid, '2027-01-20'::date, '2027-01-22'::date, 'Estudiantes antiguos: postulación desde el 13 de octubre de 2026; el cierre lo fija el calendario de la Unidad de Bienestar de cada facultad. Estudiantes nuevos: del 20 al 22 de enero de 2027.'),
  ('f10dcc10-b985-4bb8-aa58-329d54d8ed60'::uuid, NULL, NULL, 'La institución ofrece esta beca cada año; las fechas de postulación se publican en el portal de becas de INACAP.'),
  ('cc02bb04-7363-4469-bc08-965b3c22b50b'::uuid, NULL, NULL, 'La institución ofrece esta beca cada año; las fechas de postulación se publican en el portal de becas de INACAP.'),
  ('29e88760-f0c1-427d-a27c-8a6496624a5a'::uuid, NULL, NULL, 'La institución ofrece este beneficio cada año; las fechas de postulación o asignación se publican en su sitio oficial.'),
  ('3112dffa-bfb6-4917-884b-1bc63e2fe7c6'::uuid, NULL, NULL, NULL),
  ('a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid, NULL, NULL, NULL),
  ('98c9d555-3d2d-4934-b772-de3c7829fc89'::uuid, NULL, NULL, NULL);

DO $guardia2$
DECLARE
  esperadas integer := 7;
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas b JOIN cambios_lote10 c ON b.public_id = c.public_id
  WHERE b.estado_activa AND b.convocatoria_anual;
  IF encontradas <> esperadas THEN
    RAISE EXCEPTION 'Guardia de estado: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  fecha_inicio_postulacion = c.nueva_inicio,
  fecha_cierre_postulacion = c.nueva_cierre,
  periodo_postulacion = COALESCE(c.nuevo_periodo, b.periodo_postulacion),
  version = b.version + 1
FROM cambios_lote10 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote10;

ROLLBACK;
