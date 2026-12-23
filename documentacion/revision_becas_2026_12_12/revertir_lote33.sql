-- Quita solo los 114 documentos agregados en el lote 33 y devuelve las 33 fichas a su texto anterior.
BEGIN;
DELETE FROM documentos_requeridos WHERE id_documento IN (SELECT id_documento FROM documentos_agregados_lote33_20261223);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.descripcion_corta, descripcion_larga = x.descripcion_larga, monto_cobertura = x.monto_cobertura, url_oficial = x.url_oficial FROM becas_corregidas_lote33_20261223 x WHERE b.public_id = x.public_id;
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh_maximo_porcentaje FROM requisitos_respaldo_lote33_20261223 x WHERE r.id_requisito = x.id_requisito;
DROP TABLE requisitos_respaldo_lote33_20261223, documentos_agregados_lote33_20261223, becas_corregidas_lote33_20261223;
COMMIT;
