-- SIMULACRO (termina en ROLLBACK) · Lote 7c · corrección de saltos de línea del lote 2 (13/12/2026)
-- El lote 2 se aplicó desde una copia de Windows con saltos CRLF, y 16 descripciones largas
-- quedaron con «\r\n» en lugar de «\n». Este lote solo cambia esos saltos; el texto queda idéntico
-- al del lote 2. No toca otras columnas ni otras fichas.
-- Para deshacer: revertir_lote7c.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote7c_20261213') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 7c ya fue aplicado (existe becas_respaldo_lote7c_20261213).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote7c_20261213 AS
SELECT id_beca, public_id, descripcion_larga, version
FROM becas
WHERE descripcion_larga LIKE '%' || chr(13) || '%';

DO $guardia2$
DECLARE
  n integer;
BEGIN
  SELECT count(*) INTO n FROM becas_respaldo_lote7c_20261213;
  IF n <> 16 THEN
    RAISE EXCEPTION 'Guardia: se esperaban 16 fichas con CR y hay %. No se aplica nada.', n;
  END IF;
  SELECT count(*) INTO n FROM becas_respaldo_lote7c_20261213
  WHERE replace(descripcion_larga, chr(13) || chr(10), chr(10)) LIKE '%' || chr(13) || '%';
  IF n <> 0 THEN
    RAISE EXCEPTION 'Guardia: % fichas tienen CR fuera de CRLF. No se aplica nada.', n;
  END IF;
END
$guardia2$;

UPDATE becas b SET
  descripcion_larga = replace(b.descripcion_larga, chr(13) || chr(10), chr(10)),
  version = b.version + 1
FROM becas_respaldo_lote7c_20261213 r
WHERE b.id_beca = r.id_beca;

SELECT
  (SELECT count(*) FROM becas_respaldo_lote7c_20261213) AS fichas_cambiadas,
  (SELECT count(*) FROM becas WHERE descripcion_larga LIKE '%' || chr(13) || '%') AS quedan_con_cr;

ROLLBACK;
