-- SIMULACRO (termina en ROLLBACK).
-- Lote 25 · Borra 57 fichas: 44 repetidas, 8 que no son becas y 5 terminadas o sin prueba de existir.
-- Aprobado por Benja el 22/12/2026. Requiere el lote 24 y un pg_dump previo. Detalle: borradas_lote25.csv.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote24_20261222') IS NULL THEN RAISE EXCEPTION 'Falta el lote 24. No se borra nada.'; END IF;
  IF to_regclass('public.becas_borradas_lote25_20261222') IS NOT NULL THEN RAISE EXCEPTION 'El lote 25 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE c25 (public_id uuid PRIMARY KEY, conservada uuid, motivo text) ON COMMIT DROP;
INSERT INTO c25 VALUES
  ('bd9baef7-1706-4674-94a8-c32ca1671df2', 'e411bffb-2c8b-432b-975f-fd0e372505e0', 'repetida'),
  ('80dd62b0-76c2-4f53-87ef-efd5584104a7', 'dff6bcf3-3b12-46e8-835b-94c2bd179624', 'repetida'),
  ('6f13d587-6739-4cf2-9c4b-abf87db5d90a', '30f29987-93c4-41f1-a0f6-1a49de76d07e', 'repetida'),
  ('617a1559-c694-4506-a665-acee0f9899f7', 'c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'repetida'),
  ('87e0f3a8-aac5-4be8-b93f-e922e26819ac', 'c5993f59-b9d2-482f-b670-5f63d97bd9de', 'repetida'),
  ('50d864aa-269c-4ee6-a1eb-b685a8841caf', '24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'repetida'),
  ('436dd866-ffd8-48a5-90b6-18cde836cd74', '0ae3b7e4-d5e4-463d-bc04-89aaa0f8fc4b', 'repetida'),
  ('e8f3a485-41c5-4b85-a991-cfefd7879b56', '11561d59-e96a-41b2-ae65-1468a1288f39', 'repetida'),
  ('84f4de8c-14a6-4f74-979b-4ee171ac3d77', '82238e26-0d6e-456b-92be-b1deef4a2b8b', 'repetida'),
  ('1d094e6a-ce66-4551-80e9-476525a1bcad', 'e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'repetida'),
  ('88ac6a26-91b8-4051-82dd-e61355adeff4', '7d95bc16-d5ae-43cd-93de-ffb012951f37', 'repetida'),
  ('3f0c550a-ea26-4661-91e5-b391c64cebc9', 'e13bb095-b015-44e3-8918-58345717512c', 'repetida'),
  ('b9a756ea-f0e9-4b1a-957d-bc604fc1b1e7', '8f084c77-beea-4f88-b3e5-05b9ce35152f', 'repetida'),
  ('cffd021b-f721-4d79-9fa9-32bb12028090', 'd717e436-d0e3-4c58-92d8-bb338f3b0222', 'repetida'),
  ('e095ad04-0af8-475a-9b00-79a3777d593f', 'f329850f-2089-4f37-afb8-f733e7c101ed', 'repetida'),
  ('e5d013bd-2dad-4fca-976b-d5ad691e9deb', '6b2016bd-a299-4f14-9db5-77053657f98c', 'repetida'),
  ('2083137e-35a7-4d96-bf4b-c66e7718fecf', '9e484e32-0f14-42f4-b385-418e1ce29c65', 'repetida'),
  ('9cb796f5-6d14-44ed-a5d4-3f0e0447c2d4', 'da8bdcfe-2746-4a95-92c0-852042f7a903', 'repetida'),
  ('d2244da5-c569-444f-bfcf-3f3c5911828c', 'c4c03c84-80b6-4411-92eb-03da217bd0a6', 'repetida'),
  ('8c1071d7-0d47-49f1-83c0-e6abe4d9f62d', '981ee801-3c80-4888-877b-db29c7dea7a7', 'repetida'),
  ('848def6c-70a5-4a0d-825c-12bef34e5387', 'ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'repetida'),
  ('c8982c95-c281-4d09-9cf7-317a8de7b21a', '3112dffa-bfb6-4917-884b-1bc63e2fe7c6', 'repetida'),
  ('c40dabd6-af08-4c3d-a6e3-3c320a4c3717', '3e8215fc-2554-465f-bedd-5d8dcf7a5f6a', 'repetida'),
  ('af9ca817-b275-4731-9980-4fe8e515d7f8', '548e96a8-e7d8-4b16-b549-c802242d17a4', 'repetida'),
  ('524d17dd-63f5-4a06-a779-e6fae7eaed90', 'ecb2bda1-fffc-4c4a-a1ef-d3682dece301', 'repetida'),
  ('1fcb8847-91d8-40af-96e7-7511810fe763', '384afa53-cbcf-4992-a20c-44fc5a01ed44', 'repetida'),
  ('05be509f-114c-4cd5-8b00-72dae5895b54', '9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'repetida'),
  ('51d66b19-417a-4121-9791-ae9548f60718', '7c6bc61b-739a-4360-91c8-f9840922bb00', 'repetida'),
  ('a5192944-d1bc-45c8-9ffa-f7557a0b0c4d', '141e3bc2-0962-4b38-8346-f90376d92bef', 'repetida'),
  ('75c283b9-ad88-47c7-9e36-2a52051dcd98', 'f91de4a7-3178-4533-a21c-e8f1ea113fc4', 'repetida'),
  ('b1d62d46-4a52-4e7d-8636-fada31c21cb9', '8e7ebac6-bb29-44e4-b665-99063e08117e', 'repetida'),
  ('93008537-4ee1-48d7-83d4-93c47f3095da', '3d270aac-ca38-4f1a-b69c-dcfa1eecf09b', 'repetida'),
  ('94d04245-92e0-4f04-ba1a-ab3271853edd', '01bfbc25-aaac-4c9b-b767-194e4508d3a8', 'repetida'),
  ('c697c921-e233-4110-8b15-cadd757a3529', '6de0793f-f3f3-453e-a1db-7b79bd796c88', 'repetida'),
  ('a45dd673-3a60-4ab7-ad2f-7776047c5211', 'eaaeaf30-b43e-4562-b9db-e5c6facb46e5', 'repetida'),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642', 'c889de93-82ea-49c6-8744-4673f20071e8', 'repetida'),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0', 'c3185637-8e0b-47ff-bd29-c1304407c9ad', 'repetida'),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d', '1ef19ead-4f2a-489a-9f51-f7c966f6abd9', 'repetida'),
  ('ab635eb3-897f-4358-8b8a-26488351e033', '3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f', 'repetida'),
  ('a01d0d98-da82-4111-9030-344bedcc65ef', 'e2213b53-51f8-4b59-b02c-f90a5fc88c4b', 'repetida'),
  ('91f1a6fe-7d85-4079-8b30-c123669e2eab', '2bcd548a-5a13-41b9-8764-2a8bd1c07541', 'repetida'),
  ('bd0b68e3-6abc-411a-9e55-01f918483576', '2df0d353-0c2f-433b-8ddf-a9397e2aff6b', 'repetida'),
  ('057d6d1a-dbc6-4479-a2e1-1cdfebc8eec8', 'f761a86e-2e8e-4a5f-80b2-0212c05522d6', 'repetida'),
  ('3bf8f23b-f3d9-460e-9698-2e11e06653fc', 'af85d9b4-2afa-46b3-a8ac-1abfa270ffc1', 'repetida'),
  ('0db85f64-d53b-4dff-a8d1-a18392827cc8', NULL, 'Es una vía de admisión directa a Medicina, no una beca'),
  ('3a29abc6-6e21-4163-8685-ec15dbd96e4f', NULL, 'Es articulación de estudios (convalidar un título técnico), no una beca'),
  ('3ddcf8c8-2a70-40ca-9632-45e470c8385e', NULL, 'Es una ayuda social general para pasajes, no para estudiantes'),
  ('4d26d644-2873-4438-bda7-51b05e6e4f09', NULL, 'Es una ayuda social general del municipio, no una beca'),
  ('ac0a9ea4-cb5c-4df2-b260-651ef3dc5a89', NULL, 'La fuente solo dice que el municipio hace informes sociales para otras becas'),
  ('f203e82f-69fd-49ad-a55b-594fb8c78124', NULL, 'Es un descuento en cursos para trabajadores de una empresa'),
  ('9635ce70-13f6-427d-a012-6d470a51d2d0', NULL, 'Es un descuento en un curso corto para titulados'),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc', NULL, 'Es un apoyo para deportistas que prohíbe usarlo en matrícula o arancel'),
  ('bc02cf2f-a0e5-44a1-8c16-c372a1ea186b', NULL, 'Solo existió para Trabajo Social en 2021 y no se renueva'),
  ('ab08a79f-417d-426b-b966-9a561ad7a1dc', NULL, 'Se basaba en la PSU y no aparece en el reglamento 2026'),
  ('73e995f5-9a74-40b3-980c-86433f6f2982', NULL, 'Solo para quienes ingresaron hasta 2023; no admite postulantes nuevos'),
  ('bbf5e9c1-7545-40a9-800b-4973dd056260', NULL, 'No hay prueba de que exista: el enlace era de Arauco'),
  ('fa4f6465-132e-4722-aede-f9dd25d63cd7', NULL, 'No hay prueba de que exista: el enlace era de San Pedro de Melipilla');
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c25 c USING (public_id);
  IF n <> 57 THEN RAISE EXCEPTION 'Guardia de fichas: % de 57. No se borra nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c25 c USING (public_id) WHERE b.estado_activa;
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de activas: % fichas siguen activas. No se borra nada.', n; END IF;
  SELECT count(*) INTO n FROM c25 c WHERE c.conservada IS NOT NULL AND (NOT EXISTS (SELECT 1 FROM becas b WHERE b.public_id = c.conservada) OR EXISTS (SELECT 1 FROM c25 x WHERE x.public_id = c.conservada));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de conservadas: faltan %. No se borra nada.', n; END IF;
  SELECT count(*) INTO n FROM becas_favoritas f JOIN becas b USING (id_beca) JOIN c25 c USING (public_id);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de favoritos: % guardadas por usuarios. No se borra nada.', n; END IF;
  SELECT count(*) INTO n FROM pg_constraint WHERE contype = 'f' AND confrelid = 'public.becas'::regclass
    AND conrelid::regclass::text NOT IN ('becas_favoritas', 'becas_regiones', 'requisitos_perfil', 'documentos_requeridos');
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de relaciones: hay % tablas no previstas. No se borra nada.', n; END IF;
END $g$;
CREATE TABLE becas_borradas_lote25_20261222 AS SELECT b.* FROM becas b JOIN c25 USING (public_id);
CREATE TABLE becas_regiones_borradas_lote25_20261222 AS SELECT t.* FROM becas_regiones t JOIN becas_borradas_lote25_20261222 b USING (id_beca);
CREATE TABLE requisitos_perfil_borradas_lote25_20261222 AS SELECT t.* FROM requisitos_perfil t JOIN becas_borradas_lote25_20261222 b USING (id_beca);
CREATE TABLE documentos_requeridos_borradas_lote25_20261222 AS SELECT t.* FROM documentos_requeridos t JOIN becas_borradas_lote25_20261222 b USING (id_beca);
DELETE FROM becas b USING c25 c WHERE b.public_id = c.public_id;
SELECT (SELECT count(*) FROM becas_borradas_lote25_20261222) AS borradas, (SELECT count(*) FROM becas) AS quedan;
ROLLBACK;
