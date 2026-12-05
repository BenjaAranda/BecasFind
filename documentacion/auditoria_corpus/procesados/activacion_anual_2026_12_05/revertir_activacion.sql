-- Revierte la activación del 05/12/2026 con el respaldo que dejó aplicar_activacion.sql.
BEGIN;
UPDATE becas b SET estado_activa = r.estado_activa, convocatoria_anual = r.convocatoria_anual,
       periodo_postulacion = r.periodo_postulacion, fecha_inicio_postulacion = r.fecha_inicio_postulacion,
       fecha_cierre_postulacion = r.fecha_cierre_postulacion, url_oficial = r.url_oficial
FROM becas_respaldo_activacion_20261205 r WHERE b.id_beca = r.id_beca;
DROP TABLE becas_respaldo_activacion_20261205;
COMMIT;
