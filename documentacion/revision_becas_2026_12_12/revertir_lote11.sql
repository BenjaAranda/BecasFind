-- Revierte el lote 11: quita los documentos y el RSH cargados en las tres fichas del lote 11.
-- Antes del lote no había filas en estas fichas (la guardia lo comprueba al aplicar).
BEGIN;

DELETE FROM documentos_requeridos d
USING becas b
WHERE d.id_beca = b.id_beca
  AND b.public_id IN ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, '39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, '2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid);

DELETE FROM requisitos_perfil r
USING becas b
WHERE r.id_beca = b.id_beca
  AND b.public_id IN ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, '39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid);

COMMIT;
