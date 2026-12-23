-- Quita los 21 documentos agregados en el lote 34 y devuelve las 14 fichas a su estado anterior (3 vuelven a inactivas).
BEGIN;
DELETE FROM documentos_requeridos WHERE id_documento IN (SELECT id_documento FROM documentos_agregados_lote34_20261223);
UPDATE documentos_requeridos d SET nombre_documento = x.nombre_documento, es_obligatorio = x.es_obligatorio FROM documentos_respaldo_lote34_20261223 x WHERE d.id_documento = x.id_documento;
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh_maximo_porcentaje FROM requisitos_respaldo_lote34_20261223 x WHERE r.id_requisito = x.id_requisito;
UPDATE becas b SET version = b.version + 1, descripcion_corta = x.descripcion_corta, descripcion_larga = x.descripcion_larga, monto_cobertura = x.monto_cobertura, url_oficial = x.url_oficial, periodo_postulacion = x.periodo_postulacion, fecha_inicio_postulacion = x.fecha_inicio_postulacion, fecha_cierre_postulacion = x.fecha_cierre_postulacion, estado_activa = x.estado_activa, convocatoria_anual = x.convocatoria_anual FROM becas_corregidas_lote34_20261223 x WHERE b.public_id = x.public_id;
DROP TABLE documentos_agregados_lote34_20261223, documentos_respaldo_lote34_20261223, requisitos_respaldo_lote34_20261223, becas_corregidas_lote34_20261223;
COMMIT;
