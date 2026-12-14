-- SIMULACRO (termina en ROLLBACK) · Lote 9 · becas municipales con fechas sin fuente vigente (14/12/2026)
-- Nueve fichas tienen fechas de postulación que la fuente que tienen registrada no confirma:
-- reglamentos de 2022 a 2025, documentos de 2024 compartidos con otras municipalidades, cuentas públicas,
-- PDF sin texto legible o notas de prensa sin fechas. Se quitan las fechas (quedan NULL) y el periodo usa
-- el texto estándar de las becas municipales: la municipalidad abre la beca cada año y publica las fechas.
-- Siguen activas y anuales. Para deshacer: revertir_lote9.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote9_20261214') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 9 ya fue aplicado (existe becas_respaldo_lote9_20261214).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote9_20261214 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote9 (
  public_id uuid PRIMARY KEY,
  esperada_activa boolean NOT NULL,
  esperada_anual boolean NOT NULL,
  nueva_activa boolean NOT NULL,
  nueva_anual boolean NOT NULL,
  nuevo_periodo varchar(400),
  quitar_fechas boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO cambios_lote9 VALUES
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('3d0bbdd0-8d31-497a-969a-2ea6ddbeb029'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('a1c86c4a-c48e-40e8-b190-a75e6684fb56'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid, true, true, true, true, 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true);

DO $guardia2$
DECLARE
  esperadas integer := 9;
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas b JOIN cambios_lote9 c ON b.public_id = c.public_id
  WHERE b.estado_activa = c.esperada_activa AND b.convocatoria_anual = c.esperada_anual
    AND (b.fecha_inicio_postulacion IS NOT NULL OR b.fecha_cierre_postulacion IS NOT NULL);
  IF encontradas <> esperadas THEN
    RAISE EXCEPTION 'Guardia de estado: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  estado_activa = c.nueva_activa,
  convocatoria_anual = c.nueva_anual,
  fecha_inicio_postulacion = CASE WHEN c.quitar_fechas THEN NULL ELSE b.fecha_inicio_postulacion END,
  fecha_cierre_postulacion = CASE WHEN c.quitar_fechas THEN NULL ELSE b.fecha_cierre_postulacion END,
  periodo_postulacion = COALESCE(c.nuevo_periodo, b.periodo_postulacion),
  version = b.version + 1
FROM cambios_lote9 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote9;

ROLLBACK;
