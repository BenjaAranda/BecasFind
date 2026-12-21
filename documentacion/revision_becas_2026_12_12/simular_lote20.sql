-- SIMULACRO (termina en ROLLBACK). Lote 20 · La Cruz, Macul y María Pinto con publicaciones oficiales 2026 de sus municipalidades (21/12/2026).
-- Fuente: publicaciones de las cuentas oficiales de cada municipalidad en Facebook, leídas en el navegador sin iniciar sesión.
-- Cambia 3 fichas: enlace y fechas 2026 en las 3, monto en Macul, RSH en 2 fichas y 6 documentos. Detalle por ficha en revision_lote20.csv. Requiere el lote 19 aplicado. Para deshacer: revertir_lote20.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote19_20261219') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 19 (no existe becas_respaldo_lote19_20261219). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote20_20261221') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 20 ya fue aplicado (existe becas_respaldo_lote20_20261221).';
  END IF;
END $g$;

CREATE TEMP TABLE c20 (public_id uuid PRIMARY KEY, desactivar boolean, rsh integer, url text, monto text, ini date, cie date, periodo text) ON COMMIT DROP;
INSERT INTO c20 VALUES
  ('963b7c61-9e4b-46f5-8bc4-379299acfc03', false, NULL, 'https://www.facebook.com/LACRUZ.CL/photos/-postula-a-la-beca-municipal-de-educaci%C3%B3n-superior-2026-apoyamos-a-estudiantes-d/1328708679299100/', NULL::text, DATE '2026-01-22', DATE '2026-02-15', 'Último proceso conocido: primera etapa del 22 de enero al 15 de febrero de 2026, con formulario digital. Suele abrirse cada año en fechas parecidas.'),
  ('875b069b-2c8b-4685-a262-3f60a3d95745', false, 60, 'https://www.facebook.com/muni.macul/posts/becas-de-ense%C3%B1anza-superior-en-macul-si-est%C3%A1s-estudiando-en-la-educaci%C3%B3n-superio/1265489752339341/', '$150.000 por estudiante (Beca de Enseñanza Superior Profesor Carlos Herrera Ferrada, 2026).', DATE '2026-03-09', DATE '2026-04-09', 'Último proceso conocido: del 9 de marzo al 9 de abril de 2026, presencial en el Departamento Social. Suele abrirse cada año en fechas parecidas.'),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', false, 70, 'https://www.facebook.com/munimariapinto/posts/-beca-de-traslado-yo-conectividad-para-la-educaci%C3%B3n-superior-2026si-estudias-en-/1341576008009196/', NULL::text, DATE '2026-02-23', DATE '2026-03-07', 'Último proceso conocido: postulación en línea del 23 de febrero al 7 de marzo de 2026; aporte de abril a diciembre. Suele abrirse cada año en fechas parecidas.');

CREATE TEMP TABLE d20 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d20 VALUES
  ('963b7c61-9e4b-46f5-8bc4-379299acfc03', 'Cartola del Registro Social de Hogares que acredite residencia en la comuna', true),
  ('963b7c61-9e4b-46f5-8bc4-379299acfc03', 'Certificado de alumno regular vigente', true),
  ('963b7c61-9e4b-46f5-8bc4-379299acfc03', 'Documentos que acrediten la situación socioeconómica', false),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Cédula de identidad', true),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Certificado de alumno regular', true),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Cartola del Registro Social de Hogares en la comuna de María Pinto', true);

DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c20 c ON c.public_id = b.public_id WHERE b.estado_activa AND b.convocatoria_anual;
  IF n <> 3 THEN RAISE EXCEPTION 'Guardia de fichas: % de 3 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca WHERE b.public_id IN (SELECT public_id FROM d20);
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c20 c ON c.public_id = b.public_id
   WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % fichas ya tienen RSH. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote20_20261221 AS SELECT b.* FROM becas b JOIN c20 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote20_20261221 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c20 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote20_20261221 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET estado_activa = false, convocatoria_anual = false, version = b.version + 1
FROM c20 c WHERE c.public_id = b.public_id AND c.desactivar;

UPDATE becas b SET
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  fecha_inicio_postulacion = COALESCE(c.ini, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.cie, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM c20 c WHERE c.public_id = b.public_id
  AND (c.url IS NOT NULL OR c.monto IS NOT NULL OR c.ini IS NOT NULL OR c.cie IS NOT NULL OR c.periodo IS NOT NULL);

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, c.rsh FROM c20 c JOIN becas b ON b.public_id = c.public_id WHERE c.rsh IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d20 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote20_20261221 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN c20 c ON c.public_id = b.public_id WHERE c.desactivar AND NOT b.estado_activa) AS desactivadas,
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote20_20261221 r ON r.public_id = b.public_id WHERE b.version <> r.version) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote20_20261221) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c20 c ON c.public_id = b.public_id
     WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje = c.rsh) AS rsh_cargados;

ROLLBACK;
