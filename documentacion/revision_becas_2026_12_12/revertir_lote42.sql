-- Deshace el lote 42: devuelve los textos y los requisitos del perfil de las 863 fichas.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_corregidas_lote42_20261224') IS NULL THEN RAISE EXCEPTION 'El lote 42 no está aplicado.'; END IF;
END $g$;
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.descripcion_corta, descripcion_larga = x.descripcion_larga,
  monto_cobertura = x.monto_cobertura, periodo_postulacion = x.periodo_postulacion, estado_activa = x.estado_activa FROM becas_corregidas_lote42_20261224 x WHERE b.public_id = x.public_id;
DELETE FROM requisitos_perfil r USING requisitos_corregidos_lote42_20261224 x, becas b WHERE x.id_requisito IS NULL AND b.public_id = x.public_id AND r.id_beca = b.id_beca;
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh_maximo_porcentaje, nem_minimo = x.nem_minimo, paes_minimo = x.paes_minimo,
  es_para_primer_anio = x.es_para_primer_anio, es_para_curso_superior = x.es_para_curso_superior FROM requisitos_corregidos_lote42_20261224 x WHERE r.id_requisito = x.id_requisito;
DROP TABLE becas_corregidas_lote42_20261224, requisitos_corregidos_lote42_20261224, becas_incompletas_lote42_20261224;
COMMIT;
