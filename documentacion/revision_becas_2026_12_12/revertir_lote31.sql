-- Quita solo los 164 documentos agregados en el lote 31 y devuelve las 28 fichas a su texto anterior.
BEGIN;
DELETE FROM documentos_requeridos WHERE id_documento IN (SELECT id_documento FROM documentos_agregados_lote31_20261223);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.descripcion_corta, descripcion_larga = x.descripcion_larga, monto_cobertura = x.monto_cobertura, url_oficial = x.url_oficial FROM becas_corregidas_lote31_20261223 x WHERE b.public_id = x.public_id;
DROP TABLE documentos_agregados_lote31_20261223, becas_corregidas_lote31_20261223;
COMMIT;
