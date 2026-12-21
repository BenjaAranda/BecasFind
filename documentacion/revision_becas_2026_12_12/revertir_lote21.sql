-- Revierte el lote 21 desde sus tablas de respaldo. Solo si el lote 21 ya se aplicó.
BEGIN;
UPDATE becas b SET estado_activa = r.estado_activa, convocatoria_anual = r.convocatoria_anual, url_oficial = r.url_oficial,
  monto_cobertura = r.monto_cobertura, fecha_inicio_postulacion = r.fecha_inicio_postulacion,
  fecha_cierre_postulacion = r.fecha_cierre_postulacion, periodo_postulacion = r.periodo_postulacion, version = b.version + 1
FROM becas_respaldo_lote21_20261221 r WHERE b.public_id = r.public_id AND b.version <> r.version;
UPDATE requisitos_perfil p SET rsh_maximo_porcentaje = r.rsh_maximo_porcentaje, nem_minimo = r.nem_minimo,
  paes_minimo = r.paes_minimo, es_para_primer_anio = r.es_para_primer_anio, es_para_curso_superior = r.es_para_curso_superior
FROM requisitos_respaldo_lote21_20261221 r WHERE p.id_requisito = r.id_requisito;
DELETE FROM requisitos_perfil p USING becas_respaldo_lote21_20261221 b
WHERE p.id_beca = b.id_beca AND NOT EXISTS (SELECT 1 FROM requisitos_respaldo_lote21_20261221 r WHERE r.id_beca = p.id_beca);
DELETE FROM documentos_requeridos d USING documentos_lote21_20261221 x WHERE d.id_documento = x.id_documento;
DROP TABLE documentos_lote21_20261221;
DROP TABLE requisitos_respaldo_lote21_20261221;
DROP TABLE becas_respaldo_lote21_20261221;
COMMIT;
