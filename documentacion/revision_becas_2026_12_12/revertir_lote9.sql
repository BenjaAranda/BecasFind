-- Revierte el lote 9: restaura fechas, periodo, estado_activa y convocatoria_anual de las 9 fichas
-- desde becas_respaldo_lote9_20261214. Solo si el lote 9 ya se aplicó.
BEGIN;

UPDATE becas b SET
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  fecha_inicio_postulacion = r.fecha_inicio_postulacion,
  fecha_cierre_postulacion = r.fecha_cierre_postulacion,
  periodo_postulacion = r.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote9_20261214 r
WHERE b.public_id = r.public_id
  AND b.public_id IN (
    'a9d0f01b-1b36-432b-8f9f-20151ec88fc1'::uuid,
    '3d0bbdd0-8d31-497a-969a-2ea6ddbeb029'::uuid,
    'a1c86c4a-c48e-40e8-b190-a75e6684fb56'::uuid,
    '6ec7f358-681e-43d2-a8cc-5a8d7a27da76'::uuid,
    '61fdbc15-b108-4d89-9657-8fdda6b595e1'::uuid,
    '3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3'::uuid,
    '9b9a66e2-2676-45ee-9b76-f9032fa0df06'::uuid,
    '61343ed1-6067-4ff3-a855-8359299426c4'::uuid,
    '2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid);

COMMIT;
