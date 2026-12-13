-- SIMULACRO (termina en ROLLBACK) · Lote 6 · revisión de becas del 12/12/2026 (continuación del 13/12)
-- Becas abiertas: enlace oficial de la Beca de Atención Económica (UChile) con fecha de inicio,
-- y enlace oficial de la Beca Deportiva UNAB (la ficha apuntaba a una nota de prensa).
-- No cambia estado_activa, convocatoria_anual, fechas de cierre ni textos.
-- Para deshacer: revertir_lote6.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote6_20261212') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 6 ya fue aplicado (existe becas_respaldo_lote6_20261212).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote6_20261212 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote6 (
  public_id uuid PRIMARY KEY,
  url_esperada text NOT NULL,
  url_nueva text NOT NULL,
  fecha_inicio date
) ON COMMIT DROP;

INSERT INTO cambios_lote6 VALUES
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, 'https://uchile.cl/noticias/246596/u-de-chile-abre-postulaciones-a-becas-y-beneficios-para-2027', 'https://uchile.cl/convocatorias/7734/beca-de-atencion-economica-bae-', '2026-10-13'::date),
  ('a721fbc7-5b58-46db-ac88-5999638e9c38'::uuid, 'https://explora.unab.cl/deportes-unab-formacion-apoyo-y-oportunidades-para-compatibilizar-los-estudios-con-el-alto-rendimiento/', 'https://admision.unab.cl/becas-unab/', NULL);

DO $guardia2$
DECLARE
  esperadas integer := 2;
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas b JOIN cambios_lote6 c ON b.public_id = c.public_id
  WHERE b.url_oficial = c.url_esperada;
  IF encontradas <> esperadas THEN
    RAISE EXCEPTION 'Guardia: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  url_oficial = c.url_nueva,
  fecha_inicio_postulacion = COALESCE(c.fecha_inicio, b.fecha_inicio_postulacion),
  version = b.version + 1
FROM cambios_lote6 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote6;

ROLLBACK;
