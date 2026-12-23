-- Quita solo las 24 fichas y las instituciones agregadas en el lote 35, y devuelve las 6 reactivadas a su estado anterior. Se detiene si algún usuario ya guardó una ficha nueva.
BEGIN;
DO $g$ DECLARE n integer; BEGIN
  SELECT (SELECT count(*) FROM becas_favoritas JOIN becas b USING (id_beca) JOIN becas_agregadas_lote35_20261223 USING (public_id))
    + (SELECT count(*) FROM perfiles_estudiante p JOIN instituciones i USING (id_institucion) JOIN instituciones_agregadas_lote35_20261223 USING (nombre)) INTO n;
  IF n <> 0 THEN RAISE EXCEPTION 'Hay % datos de usuarios ligados a este lote. No se quita nada.', n; END IF;
END $g$;
DELETE FROM becas_regiones WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote35_20261223 USING (public_id));
DELETE FROM documentos_requeridos WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote35_20261223 USING (public_id));
DELETE FROM requisitos_perfil WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote35_20261223 USING (public_id));
DELETE FROM becas WHERE public_id IN (SELECT public_id FROM becas_agregadas_lote35_20261223);
DELETE FROM instituciones WHERE nombre IN (SELECT nombre FROM instituciones_agregadas_lote35_20261223);
DELETE FROM documentos_requeridos WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_reactivadas_lote35_20261223 USING (public_id));
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh_maximo_porcentaje FROM requisitos_respaldo_lote35_20261223 x WHERE r.id_requisito = x.id_requisito;
UPDATE becas b SET version = b.version + 1, descripcion_corta = x.descripcion_corta, descripcion_larga = x.descripcion_larga, monto_cobertura = x.monto_cobertura, url_oficial = x.url_oficial, periodo_postulacion = x.periodo_postulacion, fecha_inicio_postulacion = x.fecha_inicio_postulacion, fecha_cierre_postulacion = x.fecha_cierre_postulacion, estado_activa = x.estado_activa, convocatoria_anual = x.convocatoria_anual FROM becas_reactivadas_lote35_20261223 x WHERE b.public_id = x.public_id;
DROP TABLE becas_agregadas_lote35_20261223, instituciones_agregadas_lote35_20261223, becas_reactivadas_lote35_20261223, requisitos_respaldo_lote35_20261223;
COMMIT;
