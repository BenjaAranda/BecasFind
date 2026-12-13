-- Revierte el lote 7: restaura estado_activa y convocatoria_anual de Ovalle y Petorca,
-- y elimina el documento agregado a Beca Ejército UANDES. Solo si el lote 7 ya se aplicó.
BEGIN;

UPDATE becas b SET
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  version = b.version + 1
FROM becas_respaldo_lote7_20261213 r
WHERE b.public_id = r.public_id
  AND b.public_id IN ('55a8c454-252a-4cab-a93f-5237f5cd5b51'::uuid, '75e2f5b1-e021-4fe4-8534-fd2b2cf2c085'::uuid);

DELETE FROM documentos_requeridos d
USING becas b
WHERE d.id_beca = b.id_beca
  AND b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid
  AND d.nombre_documento LIKE 'Certificado emitido, timbrado y firmado por la Dirección de Bienestar%';

COMMIT;
