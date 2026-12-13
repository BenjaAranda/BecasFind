-- Revierte el lote 5 (versión 2) desde becas_respaldo_lote5_20261212, solo las fichas del lote.
BEGIN;
UPDATE becas b SET
  estado_activa = s.estado_activa,
  convocatoria_anual = s.convocatoria_anual,
  fecha_inicio_postulacion = s.fecha_inicio_postulacion,
  fecha_cierre_postulacion = s.fecha_cierre_postulacion,
  periodo_postulacion = s.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote5_20261212 s
WHERE b.id_beca = s.id_beca AND b.public_id IN ('8e7ebac6-bb29-44e4-b665-99063e08117e'::uuid, '4c9c4533-7b00-4b77-8542-a3bb88c1b178'::uuid, '711ab725-9055-42c3-98a7-87db939611d0'::uuid, '27af4caf-be79-4d74-8327-31f118eaf49e'::uuid);
COMMIT;
