-- Revierte el lote 6: restaura url_oficial, fecha_inicio_postulacion y version de las 2 fichas
-- desde becas_respaldo_lote6_20261212. Ejecutar solo si el lote 6 ya se aplicó y no hubo cambios posteriores.
BEGIN;

UPDATE becas b SET
  url_oficial = r.url_oficial,
  fecha_inicio_postulacion = r.fecha_inicio_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote6_20261212 r
WHERE b.public_id = r.public_id
  AND b.public_id IN ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, 'a721fbc7-5b58-46db-ac88-5999638e9c38'::uuid);

SELECT count(*) AS fichas_restauradas FROM becas b
JOIN becas_respaldo_lote6_20261212 r ON r.public_id = b.public_id
WHERE b.public_id IN ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, 'a721fbc7-5b58-46db-ac88-5999638e9c38'::uuid)
  AND b.url_oficial = r.url_oficial;

COMMIT;
