-- Revierte el lote 16: restaura estado, monto, fechas y periodo desde becas_respaldo_lote16_20261217, restaura RSH, NEM y
-- primer año desde requisitos_respaldo_lote16_20261217 y borra los documentos listados en documentos_lote16_20261217.
-- Solo si el lote 16 ya se aplicó.
BEGIN;
UPDATE becas b SET estado_activa = r.estado_activa, convocatoria_anual = r.convocatoria_anual, monto_cobertura = r.monto_cobertura,
  fecha_inicio_postulacion = r.fecha_inicio_postulacion, fecha_cierre_postulacion = r.fecha_cierre_postulacion,
  periodo_postulacion = r.periodo_postulacion, version = b.version + 1
FROM becas_respaldo_lote16_20261217 r
WHERE b.public_id = r.public_id AND (b.estado_activa IS DISTINCT FROM r.estado_activa OR b.monto_cobertura IS DISTINCT FROM r.monto_cobertura
  OR b.fecha_cierre_postulacion IS DISTINCT FROM r.fecha_cierre_postulacion OR b.periodo_postulacion IS DISTINCT FROM r.periodo_postulacion);
UPDATE requisitos_perfil p SET rsh_maximo_porcentaje = r.rsh_maximo_porcentaje, nem_minimo = r.nem_minimo, es_para_primer_anio = r.es_para_primer_anio
FROM requisitos_respaldo_lote16_20261217 r WHERE p.id_requisito = r.id_requisito;
DELETE FROM requisitos_perfil p USING becas_respaldo_lote16_20261217 b
WHERE p.id_beca = b.id_beca AND NOT EXISTS (SELECT 1 FROM requisitos_respaldo_lote16_20261217 r WHERE r.id_beca = p.id_beca);
DELETE FROM documentos_requeridos d USING documentos_lote16_20261217 x WHERE d.id_documento = x.id_documento;
DROP TABLE documentos_lote16_20261217;
DROP TABLE requisitos_respaldo_lote16_20261217;
DROP TABLE becas_respaldo_lote16_20261217;
COMMIT;
