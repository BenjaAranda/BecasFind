-- Lote 5 · revisión de becas del 12/12/2026
-- Fichas inactivas con página oficial legible: fechas de cierre y periodo que la página confirma.
-- Fichas en el lote: 1. No activa fichas ni cambia nombres, requisitos ni documentos.
-- Para deshacer: revertir_lote5.sql.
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
  fecha_inicio date,
  fecha_cierre date,
  periodo text
) ON COMMIT DROP;

INSERT INTO cambios_lote5 (public_id, fecha_inicio, fecha_cierre, periodo) VALUES
  ('8e7ebac6-bb29-44e4-b665-99063e08117e'::uuid, NULL, '2026-07-28'::date, 'Postulación hasta el 28 de julio de 2026.');

-- Guardia: las fichas existen y siguen inactivas, como se revisó.
DO $guardia2$
DECLARE
  encontradas int;
BEGIN
  SELECT count(*) INTO encontradas FROM becas b
  WHERE b.public_id IN ('8e7ebac6-bb29-44e4-b665-99063e08117e'::uuid) AND b.estado_activa = false;
  IF encontradas <> 1 THEN
    RAISE EXCEPTION 'Guardia: coinciden % de 1 fichas inactivas. No se aplica nada.', encontradas;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  fecha_inicio_postulacion = COALESCE(c.fecha_inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.fecha_cierre, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM cambios_lote5 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote5;

ROLLBACK;
