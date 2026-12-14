-- Revierte el lote 10: restaura fechas y periodo de las 7 fichas desde becas_respaldo_lote10_20261214.
-- Solo si el lote 10 ya se aplicó.
BEGIN;

UPDATE becas b SET
  fecha_inicio_postulacion = r.fecha_inicio_postulacion,
  fecha_cierre_postulacion = r.fecha_cierre_postulacion,
  periodo_postulacion = r.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote10_20261214 r
WHERE b.public_id = r.public_id
  AND b.public_id IN (
    '6321fa90-534d-4031-acb2-39e78afb3c6c'::uuid,
    'f10dcc10-b985-4bb8-aa58-329d54d8ed60'::uuid,
    'cc02bb04-7363-4469-bc08-965b3c22b50b'::uuid,
    '29e88760-f0c1-427d-a27c-8a6496624a5a'::uuid,
    '3112dffa-bfb6-4917-884b-1bc63e2fe7c6'::uuid,
    'a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid,
    '98c9d555-3d2d-4934-b772-de3c7829fc89'::uuid);

COMMIT;
