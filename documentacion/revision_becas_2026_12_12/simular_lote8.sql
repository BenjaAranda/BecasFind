-- SIMULACRO (termina en ROLLBACK) · Lote 8 · becas universitarias con calendario sin fuente oficial (13 y 14/12/2026)
-- Fuente: «Servicios y Beneficios Universitarios» (DEMRE, Admisión 2027, publicado el 20/11/2026) y páginas oficiales de cada universidad.
-- 1) Siete fichas tenían fechas de postulación que ninguna fuente oficial confirma (UBB, ULagos, UCSH).
--    El texto de la fuente solo dice que la beca se asigna cada año según reglamento y acreditación socioeconómica.
--    Se borran las fechas (quedan NULL) y el periodo dice eso. Siguen activas y anuales.
-- 2) Beca Excelencia Académica UMAG (c8982c95): duplicada de Beca Mayor Puntaje PAES UMAG (3112dffa). Misma fecha
--    y misma beca según la fuente oficial, que solo lista un beneficio de puntaje PAES en UMAG. Se desactiva; no se borra.
-- Para deshacer: revertir_lote8.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote8_20261214') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 8 ya fue aplicado (existe becas_respaldo_lote8_20261214).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote8_20261214 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote8 (
  public_id uuid PRIMARY KEY,
  esperada_activa boolean NOT NULL,
  esperada_anual boolean NOT NULL,
  nueva_activa boolean NOT NULL,
  nueva_anual boolean NOT NULL,
  nuevo_periodo varchar(400),
  quitar_fechas boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO cambios_lote8 VALUES
  ('6e1979d4-9c61-4b08-a45b-6b6d6e2525ca'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. La universidad la asigna cada año según su reglamento y la acreditación socioeconómica.', true),
  ('ccffe04f-d144-4837-b452-b7dacf9c6bce'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. La universidad la asigna cada año según su reglamento y la acreditación socioeconómica.', true),
  ('10cdc994-9b07-4f5f-994d-e269c935b2cf'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. La universidad la asigna cada año según su reglamento y la acreditación socioeconómica.', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. La universidad la asigna cada año según su reglamento y la acreditación socioeconómica.', true),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. La universidad la asigna cada año según su reglamento y la acreditación socioeconómica.', true),
  ('f34f34e9-bb29-47a7-8dfb-6c1c470da438'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. Se asigna al egresar con promedio igual o superior a 6,0, según el reglamento de la universidad.', true),
  ('0573fb91-8350-4e79-850c-322ffc876913'::uuid, true, true, true, true, 'Sin fechas fijas en la fuente oficial. La universidad la asigna cada año según su reglamento y la acreditación socioeconómica.', true),
  ('c8982c95-c281-4d09-9cf7-317a8de7b21a'::uuid, true, true, false, false, NULL, false);

DO $guardia2$
DECLARE
  esperadas integer := 8;
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas b JOIN cambios_lote8 c ON b.public_id = c.public_id
  WHERE b.estado_activa = c.esperada_activa AND b.convocatoria_anual = c.esperada_anual;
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
FROM cambios_lote8 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote8;

ROLLBACK;
