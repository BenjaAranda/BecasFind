-- SIMULACRO (termina en ROLLBACK). Lote 19 · becas inconclusas del lote 17 que ahora tienen fuente oficial (19/12/2026).
-- UdAlba y UNAP: enlaces oficiales nuevos (Coltauco quedó en el lote 18). UC (2) y UFRO Excelencia se leyeron en el
-- navegador y coinciden: sin cambios. Cambia 3 fichas: enlaces oficiales nuevos en las 3 y 1 documento. Detalle por ficha en revision_lote19.csv. Requiere el lote 18 aplicado. Para deshacer: revertir_lote19.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote18_20261219') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 18 (no existe becas_respaldo_lote18_20261219). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote19_20261219') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 19 ya fue aplicado (existe becas_respaldo_lote19_20261219).';
  END IF;
END $g$;

CREATE TEMP TABLE c19 (public_id uuid PRIMARY KEY, desactivar boolean, rsh integer, url text, monto text, ini date, cie date, periodo text) ON COMMIT DROP;
INSERT INTO c19 VALUES
  ('14fac1a4-44e1-40c1-b927-2b071b584fab', false, NULL, 'https://udalba.cl/content/uploads/2026/06/reglamento-de-becas-asistencialidad-estudiantil.pdf', NULL::text, NULL::date, NULL::date, NULL::text),
  ('6df00ebf-d945-4d8d-8281-c5ce0c8d4e72', false, NULL, 'https://www3.unap.cl/prontus_unap/site/artic/20230926/pags/20230926171445.html', NULL::text, NULL::date, NULL::date, NULL::text),
  ('07ea6341-bf45-4a3d-b0dd-7335383d4ab0', false, NULL, 'https://www3.unap.cl/prontus_unap/site/artic/20230926/pags/20230926171445.html', NULL::text, NULL::date, NULL::date, NULL::text);

CREATE TEMP TABLE d19 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d19 VALUES
  ('14fac1a4-44e1-40c1-b927-2b071b584fab', 'Documento que acredite la ciudad y región donde cursó 4° medio', true);

DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c19 c ON c.public_id = b.public_id WHERE b.estado_activa AND b.convocatoria_anual;
  IF n <> 3 THEN RAISE EXCEPTION 'Guardia de fichas: % de 3 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca WHERE b.public_id IN (SELECT public_id FROM d19);
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c19 c ON c.public_id = b.public_id
   WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % fichas ya tienen RSH. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote19_20261219 AS SELECT b.* FROM becas b JOIN c19 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote19_20261219 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c19 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote19_20261219 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET estado_activa = false, convocatoria_anual = false, version = b.version + 1
FROM c19 c WHERE c.public_id = b.public_id AND c.desactivar;

UPDATE becas b SET
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  fecha_inicio_postulacion = COALESCE(c.ini, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.cie, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM c19 c WHERE c.public_id = b.public_id
  AND (c.url IS NOT NULL OR c.monto IS NOT NULL OR c.ini IS NOT NULL OR c.cie IS NOT NULL OR c.periodo IS NOT NULL);

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, c.rsh FROM c19 c JOIN becas b ON b.public_id = c.public_id WHERE c.rsh IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d19 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote19_20261219 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN c19 c ON c.public_id = b.public_id WHERE c.desactivar AND NOT b.estado_activa) AS desactivadas,
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote19_20261219 r ON r.public_id = b.public_id WHERE b.version <> r.version) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote19_20261219) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c19 c ON c.public_id = b.public_id
     WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje = c.rsh) AS rsh_cargados;

ROLLBACK;
