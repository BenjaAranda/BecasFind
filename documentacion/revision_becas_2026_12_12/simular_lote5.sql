-- Lote 5 (versión 2) · revisión de becas del 12/12/2026
-- Fichas en el lote: 4. Fechas y periodos de 2 fichas, periodo de 1 y
-- activación como convocatoria anual de 2 fichas, según la decisión de Benja del 12/12 a las 16:37 UTC.
-- No cambia nombres, requisitos ni documentos. Para deshacer: revertir_lote5.sql.
-- Simulacro: termina en ROLLBACK.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote5_20261212') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 5 ya fue aplicado (existe becas_respaldo_lote5_20261212).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote5_20261212 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote5 (
  public_id uuid PRIMARY KEY,
  esperada_activa boolean NOT NULL,
  esperada_anual boolean NOT NULL,
  nueva_activa boolean,
  nueva_anual boolean,
  fecha_inicio date,
  fecha_cierre date,
  periodo text
) ON COMMIT DROP;

INSERT INTO cambios_lote5 VALUES
  ('8e7ebac6-bb29-44e4-b665-99063e08117e'::uuid, false, false, NULL, NULL, NULL, '2026-07-28'::date, 'Postulación hasta el 28 de julio de 2026.'),
  ('4c9c4533-7b00-4b77-8542-a3bb88c1b178'::uuid, true, true, NULL, NULL, NULL, NULL, 'Postulación del 3 al 21 de agosto de 2026.'),
  ('711ab725-9055-42c3-98a7-87db939611d0'::uuid, false, false, true, true, NULL, NULL, 'Postulación anual desde el primer día hábil de abril hasta el último día hábil de mayo.'),
  ('27af4caf-be79-4d74-8327-31f118eaf49e'::uuid, false, false, true, true, NULL, NULL, 'Postulación anual hasta el 28 de febrero.');

-- Guardia: las fichas existen y tienen el estado que se revisó.
DO $guardia2$
DECLARE
  encontradas int;
BEGIN
  SELECT count(*) INTO encontradas FROM becas b
  JOIN cambios_lote5 c ON c.public_id = b.public_id
  WHERE b.estado_activa = c.esperada_activa AND b.convocatoria_anual = c.esperada_anual;
  IF encontradas <> 4 THEN
    RAISE EXCEPTION 'Guardia: coinciden % de 4 fichas con el estado revisado. No se aplica nada.', encontradas;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  estado_activa = COALESCE(c.nueva_activa, b.estado_activa),
  convocatoria_anual = COALESCE(c.nueva_anual, b.convocatoria_anual),
  fecha_inicio_postulacion = COALESCE(c.fecha_inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.fecha_cierre, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM cambios_lote5 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote5;

ROLLBACK;
