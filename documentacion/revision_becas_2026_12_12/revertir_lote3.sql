-- Revierte el lote 3 desde becas_respaldo_lote3_20261212.
-- Si también se aplicó el lote 2, revertir primero este lote 3.
BEGIN;
UPDATE becas b SET
  fecha_inicio_postulacion = s.fecha_inicio_postulacion,
  fecha_cierre_postulacion = s.fecha_cierre_postulacion,
  periodo_postulacion = s.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_lote3_20261212 s
WHERE b.id_beca = s.id_beca
  AND b.public_id IN ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb'::uuid, '554478a6-268a-4e26-827d-e56a0d8c011a'::uuid, '23daf499-8c7c-4dc7-9a92-3dac13c5a533'::uuid, '6cba2ff3-7c1a-4938-b511-d04b384ac4a2'::uuid, 'bde44176-44ab-4658-bf1e-f785e009597f'::uuid, 'c8d21ab3-66b0-45ad-8d2b-17c764918549'::uuid, '214dac55-77e8-440a-80db-37c3c18e15f5'::uuid, '4a7282f8-a3fd-4945-90a0-bd43cded6ef3'::uuid, 'dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, '6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, 'ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, 'b7d2fd6e-db4b-4b4f-aa54-dd24152507f8'::uuid, 'd990dc1f-2449-4123-8078-a3e724ce4ffa'::uuid, 'bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, 'bc110abe-9d75-4a65-b6de-82eef4db4c12'::uuid, '7073f982-63ec-46c1-8938-27c7ee13048c'::uuid, '0714d240-79cc-4583-83cc-b5cff8246167'::uuid, '9cfd384d-a492-486b-9533-5c25cd7c3dbc'::uuid, 'd07b4f20-aa32-40bc-b1ab-4a4a651f8e29'::uuid, '976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, '1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, 'fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, '267423a8-fee4-4398-a4ea-0c96fdaa894e'::uuid, '780110ee-13c0-409d-82c5-9df2c596b863'::uuid, '725bd129-0f0e-4f93-84ae-b2435a4a505a'::uuid, '983d92c4-5857-474a-981c-00eecd86ebef'::uuid, 'f10dcc10-b985-4bb8-aa58-329d54d8ed60'::uuid);
COMMIT;
