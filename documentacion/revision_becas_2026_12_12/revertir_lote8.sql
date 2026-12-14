-- Revierte el lote 8: restaura fechas, periodo, estado_activa y convocatoria_anual de las 8 fichas
-- desde becas_respaldo_lote8_20261214. Solo si el lote 8 ya se aplicó.
BEGIN;

UPDATE becas b SET
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  fecha_inicio_postulacion = r.fecha_inicio_postulacion,
  fecha_cierre_postulacion = r.fecha_cierre_postulacion,
  periodo_postulacion = r.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote8_20261214 r
WHERE b.public_id = r.public_id
  AND b.public_id IN (
    '6e1979d4-9c61-4b08-a45b-6b6d6e2525ca'::uuid,
    'ccffe04f-d144-4837-b452-b7dacf9c6bce'::uuid,
    '10cdc994-9b07-4f5f-994d-e269c935b2cf'::uuid,
    '74742803-319e-4295-b5a4-c29eb9f43f8a'::uuid,
    '2120c1b4-12d2-48d4-9ae2-460317c24da5'::uuid,
    'f34f34e9-bb29-47a7-8dfb-6c1c470da438'::uuid,
    '0573fb91-8350-4e79-850c-322ffc876913'::uuid,
    'c8982c95-c281-4d09-9cf7-317a8de7b21a'::uuid);

COMMIT;
