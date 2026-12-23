-- SIMULACRO (termina en ROLLBACK).
-- Lote 29 · Une 7 instituciones escritas dos veces (con y sin tilde) y corrige el texto de la BEA y de Nuevo Milenio II.
-- No agrega ni quita becas: el catálogo sigue en 710 fichas y no hace falta publicar la API ni la web.
-- Borra solo la fila repetida de cada institución, después de pasar sus becas y perfiles a la escrita con tilde. Requiere el lote 28 y un pg_dump previo.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote28_20261222') IS NULL THEN RAISE EXCEPTION 'Falta el lote 28. No se cambia nada.'; END IF;
  IF to_regclass('public.instituciones_unidas_lote29_20261222') IS NOT NULL THEN RAISE EXCEPTION 'El lote 29 ya fue aplicado.'; END IF;
END $g$;
LOCK TABLE becas, instituciones, perfiles_estudiante IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE p29 (repetida text PRIMARY KEY, correcta text) ON COMMIT DROP;
INSERT INTO p29 VALUES
  ('Universidad Adolfo Ibanez', 'Universidad Adolfo Ibáñez'),
  ('Universidad de Las Americas', 'Universidad de Las Américas'),
  ('Universidad de Tarapaca', 'Universidad de Tarapacá'),
  ('Universidad Católica de la Santisima Concepción', 'Universidad Católica de la Santísima Concepción'),
  ('Universidad del Bio-Bio', 'Universidad del Bío-Bío'),
  ('Municipalidad de San Joaquin', 'Municipalidad de San Joaquín'),
  ('Municipalidad de Tome', 'Municipalidad de Tomé');
CREATE TEMP TABLE c29 (public_id uuid PRIMARY KEY, larga text, md5_antes text) ON COMMIT DROP;
INSERT INTO c29 VALUES
  ('e2213b53-51f8-4b59-b02c-f90a5fc88c4b', 'BENEFICIO: Financia hasta $1.150.000 del arancel anual de una carrera de pregrado.
REQUISITOS PRINCIPALES: Personas chilenas egresadas de enseñanza media el año inmediatamente anterior; Rendimiento entre el 10% superior del establecimiento o distinción DTE conforme a la normativa; Hasta el 80% de menores ingresos; Matrícula presencial de pregrado en institución acreditada.
LÍMITES: El tope se imputa al arancel anual y no es dinero libre.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', '4a045d42ac832aaab666b8f923e702e5'),
  ('5f919505-ad66-404a-bb3c-33dd6995265d', 'BENEFICIO: Hasta $860.000 del arancel anual.
REQUISITOS PRINCIPALES: Nacionalidad chilena; pertenecer al 50% de menores ingresos según el Registro Social de Hogares; promedio de enseñanza media de 5,0 o más; matricularse en un CFT, instituto profesional, universidad o escuela de las Fuerzas Armadas acreditada al 31 de diciembre de 2026 por tres años.
CURSOS SUPERIORES: También pueden postular. Para pasar a segundo año hay que haber aprobado el 60% de las asignaturas inscritas en primero; para pasar a tercero, el 70% de las inscritas en segundo. Este grupo debe estar en un CFT, instituto profesional o universidad.
LÍMITES: No tener un título profesional o técnico de nivel superior ni una licenciatura terminal; no haber recibido dos veces becas de arancel del Mineduc como estudiante de primer año.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/15118-beca-nuevo-milenio (revisada el 22/12/2026).', 'b2b78bfe0494505288f8e2fbcfa8aec9');
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM p29 JOIN instituciones r ON r.nombre = repetida JOIN instituciones c ON c.nombre = correcta AND c.id_tipo_inst = r.id_tipo_inst;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de instituciones: % de 7. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM p29 JOIN instituciones r ON r.nombre = repetida JOIN instituciones c ON c.nombre = correcta
    JOIN becas a ON a.id_institucion = r.id_institucion JOIN becas b ON b.id_institucion = c.id_institucion AND lower(b.nombre) = lower(a.nombre);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de becas con el mismo nombre: %. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c29 x USING (public_id) WHERE md5(b.descripcion_larga) = x.md5_antes;
  IF n <> 2 THEN RAISE EXCEPTION 'Guardia de textos: % de 2. No se cambia nada.', n; END IF;
END $g$;
CREATE TABLE instituciones_unidas_lote29_20261222 AS SELECT r.*, c.id_institucion AS id_correcta FROM p29 JOIN instituciones r ON r.nombre = repetida JOIN instituciones c ON c.nombre = correcta;
CREATE TABLE becas_movidas_lote29_20261222 AS SELECT b.public_id, b.id_institucion FROM becas b JOIN instituciones_unidas_lote29_20261222 USING (id_institucion);
CREATE TABLE perfiles_movidos_lote29_20261222 AS SELECT p.id_perfil, p.id_institucion FROM perfiles_estudiante p JOIN instituciones_unidas_lote29_20261222 USING (id_institucion);
CREATE TABLE becas_corregidas_lote29_20261222 AS SELECT b.public_id, b.descripcion_larga FROM becas b JOIN c29 USING (public_id);
UPDATE becas b SET version = b.version + 1, id_institucion = u.id_correcta FROM instituciones_unidas_lote29_20261222 u WHERE b.id_institucion = u.id_institucion;
UPDATE perfiles_estudiante p SET id_institucion = u.id_correcta FROM instituciones_unidas_lote29_20261222 u WHERE p.id_institucion = u.id_institucion;
UPDATE becas b SET version = b.version + 1, descripcion_larga = x.larga FROM c29 x WHERE b.public_id = x.public_id;
DELETE FROM instituciones i USING instituciones_unidas_lote29_20261222 u WHERE i.id_institucion = u.id_institucion;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b LEFT JOIN instituciones i USING (id_institucion) WHERE i.id_institucion IS NULL;
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia final: % becas sin institución. No se cambia nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM instituciones_unidas_lote29_20261222) AS unidas, (SELECT count(*) FROM becas_movidas_lote29_20261222) AS becas_movidas, (SELECT count(*) FROM becas_corregidas_lote29_20261222) AS textos, (SELECT count(*) FROM perfiles_movidos_lote29_20261222) AS perfiles_movidos;
ROLLBACK;
