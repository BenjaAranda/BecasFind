-- Revierte el lote 5 desde becas_respaldo_lote5_20261212 (solo las fichas del lote).
BEGIN;
UPDATE becas b SET
  fecha_inicio_postulacion = s.fecha_inicio_postulacion,
  fecha_cierre_postulacion = s.fecha_cierre_postulacion,
  periodo_postulacion = s.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote5_20261212 s
WHERE b.id_beca = s.id_beca AND b.public_id IN ('8e7ebac6-bb29-44e4-b665-99063e08117e'::uuid);
COMMIT;
