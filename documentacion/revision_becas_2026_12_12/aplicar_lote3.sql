-- Lote 3 · revisión de becas del 12/12/2026
-- Fechas y periodos confirmados en páginas oficiales de 2026. No cambia nombres,
-- requisitos, documentos ni textos. Respaldo antes de tocar nada.
-- Fichas en el lote: 27. Aplicar DESPUÉS del lote 2 (o sin él, son independientes).
-- Para deshacer: revertir_lote3.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote3_20261212') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 3 ya fue aplicado (existe becas_respaldo_lote3_20261212).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote3_20261212 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote3 (
  public_id uuid PRIMARY KEY,
  fecha_inicio date,
  fecha_cierre date,
  periodo text
);

INSERT INTO cambios_lote3 (public_id, fecha_inicio, fecha_cierre, periodo) VALUES
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb'::uuid, '2026-05-13'::date, '2026-05-20'::date, 'Postulación presencial en DIDECO del 13 al 20 de mayo de 2026.'),
  ('554478a6-268a-4e26-827d-e56a0d8c011a'::uuid, '2026-03-02'::date, '2026-03-31'::date, 'Postulación del 2 al 31 de marzo de 2026.'),
  ('23daf499-8c7c-4dc7-9a92-3dac13c5a533'::uuid, '2026-03-19'::date, '2026-03-27'::date, 'Recepción de antecedentes del 19 al 27 de marzo de 2026; resultados el 8 de abril de 2026.'),
  ('6cba2ff3-7c1a-4938-b511-d04b384ac4a2'::uuid, '2027-01-04'::date, '2027-01-28'::date, 'Convocatoria para Admisión 2027: postulación del 4 al 28 de enero de 2027.'),
  ('bde44176-44ab-4658-bf1e-f785e009597f'::uuid, '2026-03-30'::date, '2026-04-12'::date, 'Postulación del 30 de marzo al 12 de abril de 2026.'),
  ('c8d21ab3-66b0-45ad-8d2b-17c764918549'::uuid, '2026-09-21'::date, '2026-10-30'::date, 'Convocatoria para Admisión 2027: postulación del 21 de septiembre al 30 de octubre de 2026.'),
  ('214dac55-77e8-440a-80db-37c3c18e15f5'::uuid, '2026-11-19'::date, NULL::date, 'Inicio de postulaciones el 19 de noviembre de 2026; el cierre es en enero de 2027 (día no publicado).'),
  ('4a7282f8-a3fd-4945-90a0-bd43cded6ef3'::uuid, NULL::date, NULL::date, 'Dos convocatorias al año: del 1 al 31 de mayo y del 1 al 31 de octubre.'),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, NULL::date, NULL::date, 'Anual: postulación del 1 al 31 de marzo de cada año.'),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, '2026-03-02'::date, '2026-05-29'::date, 'Postulación desde el primer día hábil de marzo hasta el último día hábil de mayo de 2026.'),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, NULL::date, '2026-03-31'::date, 'Postulación hasta el 31 de marzo de 2026.'),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8'::uuid, NULL::date, '2026-05-11'::date, 'Postulación en la plataforma web hasta el 11 de mayo de 2026.'),
  ('d990dc1f-2449-4123-8078-a3e724ce4ffa'::uuid, NULL::date, '2026-04-24'::date, 'Publicada el 3 de marzo de 2026; postulación hasta el 24 de abril de 2026.'),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, NULL::date, '2026-03-31'::date, 'Postulación hasta el 31 de marzo de 2026, con solicitud de hora y entrevista social en el Departamento Social.'),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12'::uuid, '2026-03-02'::date, '2026-04-02'::date, 'Postulación presencial del 2 de marzo al 2 de abril de 2026.'),
  ('7073f982-63ec-46c1-8938-27c7ee13048c'::uuid, '2026-07-31'::date, '2026-08-10'::date, 'Postulación del 31 de julio al 10 de agosto de 2026 (finalizada; resultados publicados).'),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, '2026-03-09'::date, '2026-03-22'::date, 'Postulación del 9 al 22 de marzo de 2026.'),
  ('9cfd384d-a492-486b-9533-5c25cd7c3dbc'::uuid, '2026-03-01'::date, '2026-03-25'::date, 'Postulación del 1 al 25 de marzo de 2026.'),
  ('d07b4f20-aa32-40bc-b1ab-4a4a651f8e29'::uuid, NULL::date, '2026-03-06'::date, 'Postulación hasta el 6 de marzo de 2026.'),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, '2026-03-02'::date, '2026-03-31'::date, 'Postulación del 2 al 31 de marzo de 2026.'),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, '2026-03-01'::date, '2026-03-31'::date, 'Postulación del 1 al 31 de marzo de 2026; resultados desde el 30 de abril de 2026.'),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, '2026-03-01'::date, '2026-03-31'::date, 'Postulación del 1 al 31 de marzo de 2026; resultados desde el 30 de abril de 2026.'),
  ('267423a8-fee4-4398-a4ea-0c96fdaa894e'::uuid, '2026-01-15'::date, '2026-02-15'::date, 'Postulación 100% online del 15 de enero al 15 de febrero de 2026.'),
  ('780110ee-13c0-409d-82c5-9df2c596b863'::uuid, '2026-01-05'::date, '2026-03-31'::date, 'Postulación del 5 de enero al 31 de marzo de 2026.'),
  ('725bd129-0f0e-4f93-84ae-b2435a4a505a'::uuid, '2026-02-16'::date, '2026-03-31'::date, 'Postulación del 16 de febrero al 31 de marzo de 2026.'),
  ('983d92c4-5857-474a-981c-00eecd86ebef'::uuid, '2026-02-02'::date, '2026-03-02'::date, 'Postulación del 2 de febrero al 2 de marzo de 2026.'),
  ('f10dcc10-b985-4bb8-aa58-329d54d8ed60'::uuid, NULL::date, NULL::date, 'Postulación del 24 de marzo al 13 de abril de 2026 (BECH asistencial).');

DO $conteo$
DECLARE
  n integer;
BEGIN
  SELECT count(*) INTO n FROM cambios_lote3 c JOIN becas b ON b.public_id = c.public_id;
  IF n <> 27 THEN
    RAISE EXCEPTION 'Se esperaban 27 fichas y se encontraron %.', n;
  END IF;
END
$conteo$;

UPDATE becas b SET
  fecha_inicio_postulacion = COALESCE(c.fecha_inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.fecha_cierre, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM cambios_lote3 c
WHERE b.public_id = c.public_id;

COMMIT;
