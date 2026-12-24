-- Quita solo las 5 fichas y las instituciones agregadas en el lote 41, y devuelve las 7 corregidas o reactivadas a su estado anterior. Se detiene si algún usuario ya guardó una ficha nueva.
BEGIN;
DO $g$ DECLARE n integer; BEGIN
  SELECT (SELECT count(*) FROM becas_favoritas JOIN becas b USING (id_beca) JOIN becas_agregadas_lote41_20261224 USING (public_id))
    + (SELECT count(*) FROM perfiles_estudiante p JOIN instituciones i USING (id_institucion) JOIN instituciones_agregadas_lote41_20261224 USING (nombre)) INTO n;
  IF n <> 0 THEN RAISE EXCEPTION 'Hay % datos de usuarios ligados a este lote. No se quita nada.', n; END IF;
END $g$;
DELETE FROM becas_regiones WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote41_20261224 USING (public_id));
DELETE FROM documentos_requeridos WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote41_20261224 USING (public_id));
DELETE FROM requisitos_perfil WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote41_20261224 USING (public_id));
-- Las reactivadas no tenían documentos antes de este lote. La activa corregida (Teno) conserva los suyos.
DELETE FROM documentos_requeridos WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_corregidas_lote41_20261224 x USING (public_id) WHERE NOT x.estado_activa);
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh_maximo_porcentaje FROM requisitos_corregidos_lote41_20261224 x WHERE r.id_requisito = x.id_requisito;
UPDATE instituciones i SET nombre = x.nombre FROM instituciones_corregidas_lote41_20261224 x WHERE i.id_institucion = x.id_institucion;
DELETE FROM becas WHERE public_id IN (SELECT public_id FROM becas_agregadas_lote41_20261224);
DELETE FROM instituciones WHERE nombre IN (SELECT nombre FROM instituciones_agregadas_lote41_20261224);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.descripcion_corta, descripcion_larga = x.descripcion_larga, monto_cobertura = x.monto_cobertura, url_oficial = x.url_oficial, periodo_postulacion = x.periodo_postulacion, estado_activa = x.estado_activa, convocatoria_anual = x.convocatoria_anual, fecha_inicio_postulacion = x.fecha_inicio_postulacion, fecha_cierre_postulacion = x.fecha_cierre_postulacion FROM becas_corregidas_lote41_20261224 x WHERE b.public_id = x.public_id;
DROP TABLE becas_agregadas_lote41_20261224, instituciones_agregadas_lote41_20261224, becas_corregidas_lote41_20261224, requisitos_corregidos_lote41_20261224, instituciones_corregidas_lote41_20261224;
COMMIT;
