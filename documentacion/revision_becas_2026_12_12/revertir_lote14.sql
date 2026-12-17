-- Revierte el lote 14: vuelve a activar las dos fichas duplicadas desde becas_respaldo_lote14_20261217,
-- deja vacío el RSH de Río Negro y Yungay, y quita los documentos cargados en El Quisco, Río Negro y Rapa Nui.
-- Antes del lote esas fichas no tenían documentos y su RSH estaba vacío (la guardia lo comprueba al aplicar).
-- Solo si el lote 14 ya se aplicó.
BEGIN;

UPDATE becas b SET
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  version = b.version + 1
FROM becas_respaldo_lote14_20261217 r
WHERE b.public_id = r.public_id
  AND b.public_id IN ('6f13d587-6739-4cf2-9c4b-abf87db5d90a'::uuid, '50d864aa-269c-4ee6-a1eb-b685a8841caf'::uuid);

UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = NULL
FROM becas b
WHERE r.id_beca = b.id_beca
  AND b.public_id IN ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, '8aadf4e9-53dc-4ebd-a682-3dd906b13c41'::uuid);

DELETE FROM documentos_requeridos d
USING becas b
WHERE d.id_beca = b.id_beca
  AND b.public_id IN ('30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid, 'e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid,
                      '96d3c47f-d79d-493f-b178-9cfd99714599'::uuid);

COMMIT;
