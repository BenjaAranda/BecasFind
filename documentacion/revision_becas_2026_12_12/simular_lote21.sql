-- SIMULACRO (termina en ROLLBACK). Lote 21 · Fichas con texto genérico de UFT, UdeC y UDLA, con sus páginas oficiales leídas el 21/12/2026.
-- Fuentes: admision.finis.cl/becas-y-beneficios/ (UFT, modificada 01/12/2026), admision.udec.cl/beneficios/ (UdeC, modificada 18/12/2026) y admision.udla.cl/diurno/becas/ (UDLA, modificada 19/11/2026).
-- Cambia 7 fichas: enlace oficial, monto y periodo (último proceso conocido) en las 7, 5 requisitos y 11 documentos. Beca Familiar AIEP queda sin cambios. Requiere el lote 20 aplicado. Para deshacer: revertir_lote21.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote20_20261221') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 20 (no existe becas_respaldo_lote20_20261221). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote21_20261221') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 21 ya fue aplicado (existe becas_respaldo_lote21_20261221).';
  END IF;
END $g$;

CREATE TEMP TABLE c21 (public_id uuid PRIMARY KEY, url text, monto text, periodo text, primer boolean, nem numeric, paes integer) ON COMMIT DROP;
INSERT INTO c21 VALUES
  ('51454f1c-5ff8-40a4-aacd-cbeff79838db', 'https://admision.finis.cl/becas-y-beneficios/', '20% de descuento en el arancel anual, asignado de forma automática.', 'Se asigna automáticamente a quienes ingresen por admisión centralizada y alcancen el puntaje ponderado mínimo de su carrera, entre 700 y 950 puntos. Su mantención depende del Reglamento de Becas de la UFT. No requiere FUAS.', true, NULL, NULL),
  ('e367096b-2790-45ea-904e-5e5373a90e08', 'https://admision.finis.cl/becas-y-beneficios/', 'Rebaja del arancel anual, sin matrícula: hasta dos becas de hasta 100%, que pueden dividirse en becas de menor porcentaje.', 'Requiere postular con FUAS 2027 y contactar al Director de Deportes de la UFT. Un comité asigna las becas según el desarrollo deportivo del estudiante.', NULL, NULL, NULL),
  ('fa7f66c1-8d80-4594-ba58-be96dc378931', 'https://admision.finis.cl/becas-y-beneficios/', '10% de descuento en el arancel anual.', 'Para alumni de pregrado de la UFT que quieran cursar una segunda carrera. No requiere FUAS.', NULL, NULL, NULL),
  ('d2d2f486-7d6e-4ae6-85ff-8f19587f7c65', 'https://admision.udec.cl/beneficios/', 'Exención de la cuota básica y del arancel anual de matrícula, con residencia y asignaciones de alimentación y transporte si corresponde.', 'Corresponde a la Beca Enrique Molina Garmendia (Decreto UdeC 2021-076). Requiere promedio PAES de Lectora y Matemática 1 de al menos 880, NEM de 6,0 o más y situación socioeconómica. Último proceso conocido: matrículas del 20 al 29 de enero de 2026, con formulario y documentos enviados a bienestar@udec.cl. Son 36 becas anuales.', true, 6.0, 880),
  ('ff4ef933-fe40-48f6-a450-ddf0bd6f59a3', 'https://admision.udec.cl/beneficios/', NULL, 'Corresponde a la Beca de Residencia Doctor Virginio Gómez (Decreto UdeC 2021-079). Solo para mujeres egresadas de enseñanza media y matriculadas en primer año, con domicilio familiar fuera de la provincia de Concepción, NEM de 6,0 o más, PAES de 880 o más y situación socioeconómica. Último proceso conocido: matrículas del 20 al 29 de enero de 2026.', true, 6.0, 880),
  ('6294c915-cdf0-42fd-9108-f26391938851', 'https://admision.udla.cl/diurno/becas/', '100% del copago en carreras profesionales; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.', 'Para beneficiarios de la Beca Bicentenario. Cubre la diferencia entre el arancel lista y la Beca Bicentenario, y requiere pagaré firmado en el banco que define UDLA. Renovación con promedio de 5,5 o más y progreso de 70% o más.', NULL, NULL, NULL),
  ('7dab4aa9-2da1-48f5-b984-e14ffcd7ece3', 'https://admision.udla.cl/diurno/becas/', '100% de la diferencia entre el arancel lista y el arancel de referencia en carreras profesionales; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.', 'Para estudiantes con Crédito con Garantía Estatal (CAE). Cubre la diferencia entre el arancel lista y el arancel de referencia, y requiere pagaré firmado en el banco que define UDLA. Renovación con promedio de 5,5 o más y progreso de 70% o más.', NULL, NULL, NULL);

CREATE TEMP TABLE d21 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d21 VALUES
  ('e367096b-2790-45ea-904e-5e5373a90e08', 'FUAS 2027 (Formulario Único de Acreditación Socioeconómica)', true),
  ('e367096b-2790-45ea-904e-5e5373a90e08', 'Acreditación de desarrollo deportivo destacado', true),
  ('d2d2f486-7d6e-4ae6-85ff-8f19587f7c65', 'Formulario de postulación a Becas UdeC', true),
  ('d2d2f486-7d6e-4ae6-85ff-8f19587f7c65', 'Documentación socioeconómica solicitada por Bienestar UdeC', true),
  ('ff4ef933-fe40-48f6-a450-ddf0bd6f59a3', 'Formulario de postulación a Becas UdeC', true),
  ('ff4ef933-fe40-48f6-a450-ddf0bd6f59a3', 'Documentación socioeconómica solicitada por Bienestar UdeC', true),
  ('ff4ef933-fe40-48f6-a450-ddf0bd6f59a3', 'Certificado de residencia MINEDUC', true),
  ('6294c915-cdf0-42fd-9108-f26391938851', 'Beca Bicentenario asignada', true),
  ('6294c915-cdf0-42fd-9108-f26391938851', 'Pagaré firmado en el banco definido por UDLA', true),
  ('7dab4aa9-2da1-48f5-b984-e14ffcd7ece3', 'Crédito con Garantía Estatal (CAE) asignado', true),
  ('7dab4aa9-2da1-48f5-b984-e14ffcd7ece3', 'Pagaré firmado en el banco definido por UDLA', true);

DO $g2$
DECLARE n integer; docs integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c21 c ON c.public_id = b.public_id WHERE b.estado_activa AND b.convocatoria_anual;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de fichas: % de 7 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca JOIN c21 c ON c.public_id = b.public_id;
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote21_20261221 AS SELECT b.* FROM becas b JOIN c21 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote21_20261221 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c21 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote21_20261221 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM c21 c WHERE c.public_id = b.public_id;

INSERT INTO requisitos_perfil (id_beca, nem_minimo, paes_minimo, es_para_primer_anio)
SELECT b.id_beca, c.nem, c.paes, COALESCE(c.primer, false) FROM c21 c JOIN becas b ON b.public_id = c.public_id
WHERE c.primer IS NOT NULL OR c.nem IS NOT NULL OR c.paes IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET
  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo),
  paes_minimo = COALESCE(EXCLUDED.paes_minimo, requisitos_perfil.paes_minimo),
  es_para_primer_anio = requisitos_perfil.es_para_primer_anio OR EXCLUDED.es_para_primer_anio;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d21 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote21_20261221 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote21_20261221 r ON r.public_id = b.public_id WHERE b.version <> r.version) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote21_20261221) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c21 c ON c.public_id = b.public_id
     WHERE c.primer AND r.es_para_primer_anio) AS primer_anio_cargados;

ROLLBACK;
