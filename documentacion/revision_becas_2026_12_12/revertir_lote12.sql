-- Revierte el lote 12: vuelve a activar y a anual la ficha 9cb796f5 desde becas_respaldo_lote12_20261214.
-- Solo si el lote 12 ya se aplicó.
BEGIN;

UPDATE becas b SET
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  version = b.version + 1
FROM becas_respaldo_lote12_20261214 r
WHERE b.public_id = r.public_id
  AND b.public_id = '9cb796f5-6d14-44ed-a5d4-3f0e0447c2d4'::uuid;

COMMIT;
