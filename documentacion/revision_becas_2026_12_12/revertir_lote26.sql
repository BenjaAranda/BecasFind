-- Quita solo las 13 fichas agregadas en el lote 26. Se detiene si algún usuario ya guardó una.
BEGIN;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas_favoritas f JOIN becas b USING (id_beca) JOIN becas_agregadas_lote26_20261222 USING (public_id);
  IF n <> 0 THEN RAISE EXCEPTION 'Hay % favoritas de usuarios. No se quita nada.', n; END IF;
END $g$;
DELETE FROM becas_regiones WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote26_20261222 USING (public_id));
DELETE FROM documentos_requeridos WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote26_20261222 USING (public_id));
DELETE FROM requisitos_perfil WHERE id_beca IN (SELECT id_beca FROM becas JOIN becas_agregadas_lote26_20261222 USING (public_id));
DELETE FROM becas WHERE public_id IN (SELECT public_id FROM becas_agregadas_lote26_20261222);
DROP TABLE becas_agregadas_lote26_20261222;
COMMIT;
