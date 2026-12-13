-- Deshace el lote 7c: devuelve las 16 descripciones largas a su texto anterior (con CRLF).
BEGIN;

UPDATE becas b SET
  descripcion_larga = r.descripcion_larga,
  version = b.version + 1
FROM becas_respaldo_lote7c_20261213 r
WHERE b.id_beca = r.id_beca;

DROP TABLE becas_respaldo_lote7c_20261213;

COMMIT;
