-- SIMULACRO (termina en ROLLBACK). Lote 12 · duplicado de la beca municipal de Quilicura (14/12/2026)
-- Las fichas 9cb796f5 («Beca Municipal de Educación Superior Quilicura») y da8bdcfe («Beca Municipal para
-- Estudios Superiores Amanda Labarca») apuntan a la misma fuente oficial: las bases 2026 de la beca
-- «Amanda Labarca» (BASES_3.pdf), con el mismo monto y el mismo proceso (postulación del 4 al 31 de mayo de 2026).
-- Se desactiva la ficha duplicada 9cb796f5 y se conserva da8bdcfe, con el nombre de las bases. Nada se borra.
-- Para deshacer: revertir_lote12.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote12_20261214') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 12 ya fue aplicado (existe becas_respaldo_lote12_20261214).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote12_20261214 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote12 (
  public_id uuid PRIMARY KEY,
  nueva_activa boolean NOT NULL,
  nueva_anual boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO cambios_lote12 VALUES
  ('9cb796f5-6d14-44ed-a5d4-3f0e0447c2d4'::uuid, false, false);

DO $guardia2$
DECLARE
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas
  WHERE public_id IN ('9cb796f5-6d14-44ed-a5d4-3f0e0447c2d4'::uuid, 'da8bdcfe-2746-4a95-92c0-852042f7a903'::uuid)
    AND estado_activa AND convocatoria_anual
    AND url_oficial = 'https://becasmunicipales.quilicura.cl/Doc/BASES_3.pdf';
  IF encontradas <> 2 THEN
    RAISE EXCEPTION 'Guardia de estado: coinciden % de 2 fichas. No se aplica nada.', encontradas;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  estado_activa = c.nueva_activa,
  convocatoria_anual = c.nueva_anual,
  version = b.version + 1
FROM cambios_lote12 c
WHERE b.public_id = c.public_id;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote12;

ROLLBACK;
