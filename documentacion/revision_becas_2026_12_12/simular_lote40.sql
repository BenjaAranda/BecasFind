-- SIMULACRO (termina en ROLLBACK).
-- Lote 40 · Agrega 4 becas municipales de 3 comunas y corrige el nombre de 30 becas y 56 municipalidades (sobre todo tildes). No borra fichas.
-- Pedido por Benja el 24/12/2026 («publica el PR 68 en producción, API y web y continua»). Comparadas con las 865 fichas para no repetir.
-- Requiere el lote 39 y un pg_dump previo. Detalle: agregadas_lote40.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote39_20261224') IS NULL THEN RAISE EXCEPTION 'Falta el lote 39. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote40_20261224') IS NOT NULL THEN RAISE EXCEPTION 'El lote 40 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i40 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i40 VALUES
  ('Municipalidad de Mulchén', 'IMP-dd884489', 'Municipal'),
  ('Municipalidad de San Rosendo', 'IMP-a4267354', 'Municipal'),
  ('Municipalidad de Vilcún', 'IMP-76e44bcc', 'Municipal');
CREATE TEMP TABLE n40 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n40 VALUES
  ('4aea797e-56c5-55e7-a722-025c998ab346', 'Municipalidad de Mulchén', 'Beca de Excelencia Académica', 'Beca Universitaria Fray Alejandro Manera Mulchén', '1,5 UTM al mes, de marzo a diciembre.', 'BENEFICIO: 1,5 UTM al mes, de marzo a diciembre.
REQUISITOS PRINCIPALES: Entrar por primera vez a una universidad del Consejo de Rectores; Carrera de al menos 4 años; Haber egresado de 4.º medio el año anterior en el Liceo B-69 Miguel Ángel Cerda Leiva, el Liceo Bicentenario Nuevo Mundo o el Liceo Crisol; Promedio de notas de 6,0 o más; Situación socioeconómica que justifique la ayuda.
LÍMITES: La página pide una universidad estatal y, más abajo, una del Consejo de Rectores: confirma con la municipalidad. En 2025 se informaron 6 cupos nuevos por año, más las renovaciones. Es distinta de la Beca de Apoyo al Estudiante.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.munimulchen.cl/becas-estudiantiles-2026/ y https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html (revisada el 24/12/2026).', '1,5 UTM al mes, de marzo a diciembre.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.munimulchen.cl/becas-estudiantiles-2026/', 'La página municipal publicó la convocatoria de 2026 sin fechas. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO.', NULL, 6.0, NULL, true, false),
  ('2dc1fd4e-fd47-5016-996a-9a08e26e3722', 'Municipalidad de San Rosendo', 'Beca de Mantención', 'Beca Municipal para Egresados del Liceo San Rosendo', '$250.000 (valor informado en 2025).', 'BENEFICIO: $250.000 (valor informado en 2025).
REQUISITOS PRINCIPALES: Haber cursado la enseñanza media en el liceo de San Rosendo; Estudiar en educación superior.
LÍMITES: La fuente no publica los demás requisitos ni los documentos. Es distinta de la Beca de Apoyo en Gastos Estudiantiles.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html (revisada el 24/12/2026).', '$250.000 (valor informado en 2025).', 'MONETARIA', 250000, 'ANUAL', NULL, NULL, 'https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html', 'El alcalde la informó en febrero de 2025. Las fechas del próximo proceso no están publicadas. Consulta en el Departamento Social o en becas@municipalidadsanrosendo.cl.', NULL, NULL, NULL, true, true),
  ('59140ae2-079e-5c22-b14f-8ccd7a314314', 'Municipalidad de San Rosendo', 'Beca de Arancel', 'Beca de Devolución de Matrícula San Rosendo', 'Pago de la mitad de la matrícula, sin importar su valor.', 'BENEFICIO: Pago de la mitad de la matrícula, sin importar su valor.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de San Rosendo.
LÍMITES: La fuente no publica los demás requisitos ni los documentos. Es distinta de la Beca de Apoyo en Gastos Estudiantiles.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html (revisada el 24/12/2026).', 'Pago de la mitad de la matrícula, sin importar su valor.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html', 'El alcalde la informó en febrero de 2025. Las fechas del próximo proceso no están publicadas. Consulta en el Departamento Social o en becas@municipalidadsanrosendo.cl.', NULL, NULL, NULL, true, true),
  ('d58ca2eb-d72c-565c-8926-31b67aa7d070', 'Municipalidad de Vilcún', 'Beca de Mantención', 'Beca de Escolaridad Vilcún', '$100.000 por estudiante (valor 2025).', 'BENEFICIO: $100.000 por estudiante (valor 2025).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior o de enseñanza media de la comuna de Vilcún.
LÍMITES: En 2025 la recibieron 1.376 estudiantes de enseñanza media y educación superior. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://regionesnoticias.cl/la-araucania/2025/07/14/mas-de-1-300-estudiantes-de-vilcun-recibieron-su-beca-de-escolaridad-2025/62434 (revisada el 24/12/2026).', '$100.000 por estudiante (valor 2025).', 'MONETARIA', 100000, 'ANUAL', NULL, NULL, 'https://regionesnoticias.cl/la-araucania/2025/07/14/mas-de-1-300-estudiantes-de-vilcun-recibieron-su-beca-de-escolaridad-2025/62434', 'Último proceso conocido: la beca de 2025 se entregó en julio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true);
CREATE TEMP TABLE d40 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d40 VALUES
  ('4aea797e-56c5-55e7-a722-025c998ab346', 'Formulario de postulación', true);
CREATE TEMP TABLE r40 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r40 VALUES
  ('4aea797e-56c5-55e7-a722-025c998ab346', 'VIII'),
  ('2dc1fd4e-fd47-5016-996a-9a08e26e3722', 'VIII'),
  ('59140ae2-079e-5c22-b14f-8ccd7a314314', 'VIII'),
  ('d58ca2eb-d72c-565c-8926-31b67aa7d070', 'IX');
CREATE TEMP TABLE x40 (public_id uuid PRIMARY KEY, antes text, despues text) ON COMMIT DROP;
INSERT INTO x40 VALUES
  ('1a82484e-1c2b-4867-a6b9-1f84c46c42d6', 'Beca Titulado Santo Tomas', 'Beca Titulado Santo Tomás'),
  ('21bd74a2-b2a0-49b8-944a-266a7718641c', 'Beca Excelencia Académica Santo Tomas', 'Beca Excelencia Académica Santo Tomás'),
  ('23278ac1-625b-4224-b952-043c07b75daa', 'Beca Municipal y Beca de Devolución de Matrícula', 'Beca de Apoyo en Gastos Estudiantiles San Rosendo'),
  ('2e77097d-1a77-46ff-b96a-9ebfa81e5036', 'Beca Municipal Educación Superior Mafil', 'Beca Municipal Educación Superior Máfil'),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Beca Municipal de Enseñanza Superior Los Alamos', 'Beca Municipal de Enseñanza Superior Los Álamos'),
  ('3bb27b3c-bca1-48d3-b322-dfa8c6e15d11', 'Beca Educación Superior Santa Maria', 'Beca Educación Superior Santa María'),
  ('47306906-36c3-4a5a-b429-2204e715c9a0', 'Beca Municipal Educación Superior Futaleufu', 'Beca Municipal Educación Superior Futaleufú'),
  ('4d808fec-66c5-4d13-9b72-b5265fc7fe68', 'Beca Convenio Empresas Santo Tomas', 'Beca Convenio Empresas Santo Tomás'),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'Beca Municipal Educación Superior Aysen', 'Beca Municipal Educación Superior Aysén'),
  ('69d26871-62e4-435a-a231-35e4d0474262', 'Beca de Educación Superior Maria Elena', 'Beca de Educación Superior María Elena'),
  ('6c1ff549-5685-4ec0-a645-b2294d25b12c', 'Beca Municipal Isla Lemuy - Puqueldon', 'Beca Municipal Isla Lemuy - Puqueldón'),
  ('7551ac2e-dc59-4df5-8acc-ca7b1958473e', 'Beca Educación Superior DIDECO Chillan', 'Beca Educación Superior DIDECO Chillán'),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Beca a Estudiantes de Enseñanza Superior Los Angeles', 'Beca a Estudiantes de Enseñanza Superior Los Ángeles'),
  ('82ef63fe-7a67-4c02-9145-dea0daf8fcf8', 'Beca de Mantención Educación Superior Hualpen', 'Beca de Mantención Educación Superior Hualpén'),
  ('86a972ff-4d96-4866-8e70-af58d0271f31', 'Beca de Apoyo a la Educación Superior Tirua', 'Beca de Apoyo a la Educación Superior Tirúa'),
  ('89aa67b1-a632-4585-b51b-60ce5d4c75cc', 'Beca Municipal de Educación Superior Combarbala', 'Beca Municipal de Educación Superior Combarbalá'),
  ('8b13ae4f-4d2c-4e03-8da1-54f5f424fea8', 'Beca de Educación Superior Ilustre Municipalidad de Curacavi', 'Beca de Educación Superior Ilustre Municipalidad de Curacaví'),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37', 'Beca Deportiva Santo Tomas', 'Beca Deportiva Santo Tomás'),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060', 'Beca de Educación Superior Penalolen', 'Beca de Educación Superior Peñalolén'),
  ('977e9190-46f2-4e17-a190-6a831ce02abd', 'Programa Beca Municipal (BM) Olmue', 'Programa Beca Municipal (BM) Olmué'),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'Beca Municipal Educación Superior Alto Biobio', 'Beca Municipal Educación Superior Alto Biobío'),
  ('9fdb4f03-cc8c-43a2-8a30-b1151e929efc', 'Beca Residencia Estudiantil Ranquil', 'Beca Residencia Estudiantil Ránquil'),
  ('b00bde27-8092-4216-9774-8745ec78d9a4', 'Beca Copago Santo Tomas', 'Beca Copago Santo Tomás'),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Beca Municipal Estudiantil Maria Pinto', 'Beca Municipal Estudiantil María Pinto'),
  ('bf5876ae-5c03-4e17-956e-befbdf065784', 'Beca Municipal de Educación Superior La Union', 'Beca Municipal de Educación Superior La Unión'),
  ('d4e9691e-bef1-478e-af0e-2a5e8f01012e', 'Beca Municipal Educación Superior Alhue', 'Beca Municipal Educación Superior Alhué'),
  ('dc45574b-ef2c-42e6-919f-bc0bf6f308fb', 'Beca Municipal Educación Superior Tolten', 'Beca Municipal Educación Superior Toltén'),
  ('ea8f47d1-b670-4afc-a1e3-73626eb14baf', 'Beca Familiar Santo Tomas', 'Beca Familiar Santo Tomás'),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd', 'Beca Municipal Educación Superior Vichuquen', 'Beca Municipal Educación Superior Vichuquén'),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'Beca Municipal Educación Superior Conchali', 'Beca Municipal Educación Superior Conchalí');
CREATE TEMP TABLE y40 (antes text PRIMARY KEY, despues text UNIQUE) ON COMMIT DROP;
INSERT INTO y40 VALUES
  ('Municipalidad de Alhue', 'Municipalidad de Alhué'),
  ('Municipalidad de Alto Biobio', 'Municipalidad de Alto Biobío'),
  ('Municipalidad de Canete', 'Municipalidad de Cañete'),
  ('Municipalidad de Chaiten', 'Municipalidad de Chaitén'),
  ('Municipalidad de Chanaral', 'Municipalidad de Chañaral'),
  ('Municipalidad de Chillan', 'Municipalidad de Chillán'),
  ('Municipalidad de Chillan Viejo', 'Municipalidad de Chillán Viejo'),
  ('Municipalidad de Colbun', 'Municipalidad de Colbún'),
  ('Municipalidad de Combarbala', 'Municipalidad de Combarbalá'),
  ('Municipalidad de Conchali', 'Municipalidad de Conchalí'),
  ('Municipalidad de Concon', 'Municipalidad de Concón'),
  ('Municipalidad de Constitucion', 'Municipalidad de Constitución'),
  ('Municipalidad de Copiapo', 'Municipalidad de Copiapó'),
  ('Municipalidad de Curacavi', 'Municipalidad de Curacaví'),
  ('Municipalidad de Curaco de Velez', 'Municipalidad de Curaco de Vélez'),
  ('Municipalidad de Donihue', 'Municipalidad de Doñihue'),
  ('Municipalidad de Futaleufu', 'Municipalidad de Futaleufú'),
  ('Municipalidad de Hualpen', 'Municipalidad de Hualpén'),
  ('Municipalidad de La Union', 'Municipalidad de La Unión'),
  ('Municipalidad de Licanten', 'Municipalidad de Licantén'),
  ('Municipalidad de Longavi', 'Municipalidad de Longaví'),
  ('Municipalidad de Los Alamos', 'Municipalidad de Los Álamos'),
  ('Municipalidad de Los Angeles', 'Municipalidad de Los Ángeles'),
  ('Municipalidad de Machali', 'Municipalidad de Machalí'),
  ('Municipalidad de Mafil', 'Municipalidad de Máfil'),
  ('Municipalidad de Maipu', 'Municipalidad de Maipú'),
  ('Municipalidad de Marchigue', 'Municipalidad de Marchigüe'),
  ('Municipalidad de Maria Elena', 'Municipalidad de María Elena'),
  ('Municipalidad de Maria Pinto', 'Municipalidad de María Pinto'),
  ('Municipalidad de Maullin', 'Municipalidad de Maullín'),
  ('Municipalidad de Mulchen', 'Municipalidad de Mulchén'),
  ('Municipalidad de Olmue', 'Municipalidad de Olmué'),
  ('Municipalidad de Penaflor', 'Municipalidad de Peñaflor'),
  ('Municipalidad de Penalolen', 'Municipalidad de Peñalolén'),
  ('Municipalidad de Pitrufquen', 'Municipalidad de Pitrufquén'),
  ('Municipalidad de Puchuncavi', 'Municipalidad de Puchuncaví'),
  ('Municipalidad de Pucon', 'Municipalidad de Pucón'),
  ('Municipalidad de Puerto Aysen', 'Municipalidad de Puerto Aysén'),
  ('Municipalidad de Puqueldon', 'Municipalidad de Puqueldón'),
  ('Municipalidad de Quellon', 'Municipalidad de Quellón'),
  ('Municipalidad de Ranquil', 'Municipalidad de Ránquil'),
  ('Municipalidad de Requinoa', 'Municipalidad de Requínoa'),
  ('Municipalidad de Rio Bueno', 'Municipalidad de Río Bueno'),
  ('Municipalidad de Rio Ibanez', 'Municipalidad de Río Ibáñez'),
  ('Municipalidad de Rio Negro', 'Municipalidad de Río Negro'),
  ('Municipalidad de Rio Verde', 'Municipalidad de Río Verde'),
  ('Municipalidad de San Fabian', 'Municipalidad de San Fabián'),
  ('Municipalidad de San Jose de Maipo', 'Municipalidad de San José de Maipo'),
  ('Municipalidad de San Ramon', 'Municipalidad de San Ramón'),
  ('Municipalidad de Santa Barbara', 'Municipalidad de Santa Bárbara'),
  ('Municipalidad de Santa Maria', 'Municipalidad de Santa María'),
  ('Municipalidad de Tirua', 'Municipalidad de Tirúa'),
  ('Municipalidad de Tolten', 'Municipalidad de Toltén'),
  ('Municipalidad de Traiguen', 'Municipalidad de Traiguén'),
  ('Municipalidad de Vichuquen', 'Municipalidad de Vichuquén'),
  ('Municipalidad de Vicuna', 'Municipalidad de Vicuña');
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN x40 x USING (public_id) WHERE b.nombre = x.antes;
  IF n <> 30 THEN RAISE EXCEPTION 'Guardia de nombres de becas: % de 30. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM instituciones i JOIN y40 y ON y.antes = i.nombre;
  IF n <> 56 THEN RAISE EXCEPTION 'Guardia de nombres de municipalidades: % de 56. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM instituciones i JOIN y40 y ON y.despues = i.nombre;
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % municipalidades ya existen con tilde. No se cambia nada.', n; END IF;
END $g$;
CREATE TABLE becas_corregidas_lote40_20261224 AS SELECT b.public_id, b.nombre FROM becas b JOIN x40 USING (public_id);
CREATE TABLE instituciones_corregidas_lote40_20261224 AS SELECT i.id_institucion, i.nombre FROM instituciones i JOIN y40 y ON y.antes = i.nombre;
UPDATE becas b SET version = b.version + 1, nombre = x.despues FROM x40 x WHERE b.public_id = x.public_id;
UPDATE instituciones i SET nombre = y.despues FROM y40 y WHERE i.nombre = y.antes;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote40_20261224 AS SELECT x.nombre FROM i40 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i40 x JOIN instituciones_agregadas_lote40_20261224 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n40 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 4 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 4. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r40 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 4 THEN RAISE EXCEPTION 'Guardia de regiones: % de 4. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n40 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n40 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n40 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d40 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r40 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_agregadas_lote40_20261224 AS SELECT public_id FROM n40;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote40_20261224 USING (public_id);
  IF n <> 4 THEN RAISE EXCEPTION 'Guardia final: % de 4. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote40_20261224) AS agregadas, (SELECT count(*) FROM becas_corregidas_lote40_20261224) AS corregidas, (SELECT count(*) FROM instituciones_corregidas_lote40_20261224) AS municipalidades, (SELECT count(*) FROM instituciones_agregadas_lote40_20261224) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
