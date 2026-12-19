-- SIMULACRO (termina en ROLLBACK).
-- Lote 18 · Beca Municipal Estudiantil de Coltauco (de87f683). Requisitos según la ordenanza municipal sobre becas
-- (Decreto 835, 10/08/2021; la única publicada en la lista de ordenanzas del sitio municipal).
-- Art. 5.1, educación superior: residencia en Coltauco, vulnerabilidad en el Registro Social de Hogares hasta 80%,
-- cédula, certificado de alumno regular del año en curso y certificado de notas del último semestre.
-- No cambia monto, fechas, enlace ni estado. Para deshacer: revertir_lote18.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote18_20261219') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 18 ya fue aplicado (existe becas_respaldo_lote18_20261219).';
  END IF;
  IF to_regclass('public.becas_respaldo_lote17_20261219') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 17 (no existe becas_respaldo_lote17_20261219). No se aplica nada.';
  END IF;
END $g$;

-- Guardias: la ficha existe, está activa y anual, no tiene documentos y no tiene RSH cargado.
DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas WHERE public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21' AND estado_activa AND convocatoria_anual;
  IF n <> 1 THEN RAISE EXCEPTION 'Guardia de ficha: la ficha no está activa y anual. No se aplica nada.'; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21';
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en la ficha. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
   WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21' AND r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: la ficha ya tiene RSH. No se aplica nada.'; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote18_20261219 AS SELECT b.* FROM becas b WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21';
CREATE TABLE requisitos_respaldo_lote18_20261219 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21';
CREATE TABLE documentos_lote18_20261219 (id_documento bigint PRIMARY KEY);

-- 1. Versión de la ficha.
UPDATE becas SET version = version + 1 WHERE public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21';

-- 2. RSH hasta 80% (la fila de requisitos ya existe y está vacía; si no existiera, se crea).
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, 80 FROM becas b WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21'
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

-- 3. Documentos.
WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre, true FROM becas b
  CROSS JOIN (VALUES
    ('Fotocopia de la cédula de identidad'),
    ('Certificado de alumno regular del año en curso'),
    ('Certificado de notas del último semestre académico'),
    ('Cartola del Registro Social de Hogares vigente')
  ) AS d(nombre)
  WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21'
  RETURNING id_documento)
INSERT INTO documentos_lote18_20261219 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM documentos_lote18_20261219) AS documentos_nuevos,
  (SELECT r.rsh_maximo_porcentaje FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca WHERE b.public_id = 'de87f683-7d4e-4dba-86ee-eedf62f0ae21') AS rsh_cargado;

ROLLBACK;
