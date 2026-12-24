-- Quita solo las 4 fichas y las instituciones agregadas en el lote 40, y devuelve los nombres anteriores de 30 becas y 56 municipalidades. Se detiene si algún usuario ya guardó una ficha nueva.
BEGIN;
DO $g$ DECLARE n integer; BEGIN
  SELECT (SELECT count(*) FROM becas_favoritas JOIN becas b USING (id_beca) JOIN becas_agregadas_lote40_20261224 USING (public_id))
    + (SELECT count(*) FROM perfiles_estudiante p JOIN instituciones i USING (id_institucion) JOIN instituciones_agregadas_lote40_20261224 USING (nombre)) INTO n;
  IF n <> 0 THEN RAISE EXCEPTION 'Hay % datos de usuarios ligados a este lote. No se quita nada.', n; END IF;
END $g$;
DELETE FROM becas_regiones WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote40_20261224 USING (public_id));
DELETE FROM documentos_requeridos WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote40_20261224 USING (public_id));
DELETE FROM requisitos_perfil WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote40_20261224 USING (public_id));
DELETE FROM becas WHERE public_id IN (SELECT public_id FROM becas_agregadas_lote40_20261224);
DELETE FROM instituciones WHERE nombre IN (SELECT nombre FROM instituciones_agregadas_lote40_20261224);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre FROM becas_corregidas_lote40_20261224 x WHERE b.public_id = x.public_id;
UPDATE instituciones i SET nombre = x.nombre FROM instituciones_corregidas_lote40_20261224 x WHERE i.id_institucion = x.id_institucion;
DROP TABLE becas_agregadas_lote40_20261224, instituciones_agregadas_lote40_20261224, becas_corregidas_lote40_20261224, instituciones_corregidas_lote40_20261224;
COMMIT;
