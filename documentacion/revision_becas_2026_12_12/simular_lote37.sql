-- SIMULACRO (termina en ROLLBACK).
-- Lote 37 · Agrega 6 becas nuevas (municipios de Ñuble y Los Lagos, el Hogar del Valle del Itata y la UCSC), reactiva 1 y corrige 1. No borra fichas.
-- Pedido por Benja el 23/12/2026 («publica el PR 64 en producción, API y web y continua»). Comparadas con las 835 fichas para no repetir.
-- Requiere el lote 36 y un pg_dump previo. Detalle: agregadas_lote37.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote36_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 36. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote37_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 37 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i37 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i37 VALUES
  ('Municipalidad de San Ignacio', 'IMP-9f22080e', 'Municipal'),
  ('Municipalidad de El Carmen', 'IMP-c8933289', 'Municipal'),
  ('Municipalidad de Quirihue', 'IMP-17d693af', 'Municipal'),
  ('Asociación de Municipalidades del Valle del Itata', 'IMP-52471ade', 'Municipal'),
  ('Municipalidad de San Juan de la Costa', 'IMP-c1655f66', 'Municipal'),
  ('Universidad Católica de la Santísima Concepción', 'IMP-877cd6a7', 'Universidad');
CREATE TEMP TABLE n37 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n37 VALUES
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Municipalidad de San Ignacio', 'Beca de Mantención', 'Beca Municipal de Educación Superior San Ignacio', 'Aporte económico para tus estudios. La municipalidad no publica el monto.', 'BENEFICIO: Aporte económico para tus estudios. La municipalidad no publica el monto.
REQUISITOS PRINCIPALES: Tener el domicilio familiar en San Ignacio (Ñuble), aunque estudies fuera de la comuna; Haber egresado de cuarto medio hace dos años o menos; Promedio de enseñanza media de 6,0 o más; Registro Social de Hogares de hasta 60%; Estar matriculado en una universidad, instituto profesional o CFT reconocido por el Estado.
LÍMITES: Si tu grupo familiar vive una situación médica especial, puedes presentar un certificado médico aunque no cumplas todo; la DIDECO evalúa cada caso.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://munisanignacio.cl/beneficios/beca-municipal-educacion-superior/ (revisada el 23/12/2026).', 'Aporte económico para tus estudios. La municipalidad no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://munisanignacio.cl/beneficios/beca-municipal-educacion-superior/', 'La municipalidad no publica las fechas. Se postula en la DIDECO, en Manuel Jesús Ortiz 599, o con el formulario en línea de su sitio. Consultas en el 42 265 1007.', 60, 6.0, NULL, true, true),
  ('a0dd9187-2ea3-51dd-a0dc-ea7efabbb9ac', 'Municipalidad de El Carmen', 'Beca de Mantención', 'Beca Social Municipal El Carmen', '$120.000 al año, en un pago por semestre (valor 2026).', 'BENEFICIO: $120.000 al año, en un pago por semestre (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de El Carmen (Ñuble); Completar el formulario de postulación y entregar los documentos que pide la municipalidad.
LÍMITES: Es de libre disposición y se renueva para el segundo semestre. En 2026 hubo 416 postulantes y 361 becados.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: http://portal.municipalidadelcarmen.cl/2026/05/el-carmen-aumento-a-361-estudiantes-beneficiados-con-su-beca-universitaria-2026/ y https://ladiscusion.cl/el-carmen-aumenta-monto-de-beca-de-educacion-superior-y-cantidad-de-beneficiarios/ (revisada el 23/12/2026).', '$120.000 al año, en un pago por semestre (valor 2026).', 'MONETARIA', 120000, 'ANUAL', NULL, NULL, 'http://portal.municipalidadelcarmen.cl/2026/05/el-carmen-aumento-a-361-estudiantes-beneficiados-con-su-beca-universitaria-2026/', 'La beca de 2026 se pagó desde mayo. En 2025 se postuló del 30 de enero al 31 de marzo. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO de El Carmen.', NULL, NULL, NULL, true, true),
  ('536b86aa-d913-5ea9-b397-afc1adec3d5f', 'Municipalidad de Quirihue', 'Beca de Mantención', 'Becas Municipales de Residencia, Mantención y Transporte Quirihue', 'Apoyo económico para alojamiento, alimentación y traslado. La municipalidad no publica el monto.', 'BENEFICIO: Apoyo económico para alojamiento, alimentación y traslado. La municipalidad no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Quirihue.
LÍMITES: También hay becas para voluntarios de Bomberos. En 2025 las recibieron más de 200 estudiantes. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.muniquirihue.cl/2025/entrega-de-becas-municipales-2025/ (revisada el 23/12/2026).', 'Apoyo económico para alojamiento, alimentación y traslado. La municipalidad no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.muniquirihue.cl/2025/entrega-de-becas-municipales-2025/', 'Último proceso conocido: las becas de 2025 se entregaron en junio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true),
  ('92ec6d68-1446-5a46-9567-56ff16868f69', 'Asociación de Municipalidades del Valle del Itata', 'Beca de Mantención', 'Hogar Estudiantil Valle del Itata', 'Alojamiento en dormitorios compartidos, once, cena y servicios básicos, de lunes a viernes, en el hogar de Penco.', 'BENEFICIO: Alojamiento en dormitorios compartidos, once, cena y servicios básicos, de lunes a viernes, en el hogar de Penco.
REQUISITOS PRINCIPALES: Ser de Coelemu, Ninhue, Portezuelo, Quillón, Quirihue, Ránquil, San Nicolás o Trehuaco; Estudiar en una institución de educación superior reconocida por el Estado en la provincia de Concepción; Que tu familia sea vulnerable según el Registro Social de Hogares.
LÍMITES: Los requisitos son los que publica Portezuelo; confirma los de tu comuna. Si te seleccionan, el hogar pide además una ficha de ingreso, contratos y tu horario de clases.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://mportezuelo.cl/Inicio/becas-y-beneficios-estudiantiles/ y https://www.muniquirihue.cl/2025/alcaldes-del-valle-del-itata-sostienen-reunion-con-jefa-de-division-de-subdere/ (revisada el 23/12/2026).', 'Alojamiento en dormitorios compartidos, once, cena y servicios básicos, de lunes a viernes, en el hogar de Penco.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://mportezuelo.cl/Inicio/becas-y-beneficios-estudiantiles/', 'Las fechas no están publicadas. El cupo se pide en la municipalidad de tu comuna, con una solicitud dirigida al alcalde.', NULL, NULL, NULL, true, true),
  ('2200eb33-c1c4-5d8e-a8c0-1470184cf9e5', 'Municipalidad de San Juan de la Costa', 'Beca de Mantención', 'Beca Municipal de Residencia Estudiantil San Juan de la Costa', 'Aporte para los gastos de vivir en otra ciudad mientras estudias. La fuente no publica el monto.', 'BENEFICIO: Aporte para los gastos de vivir en otra ciudad mientras estudias. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser de San Juan de la Costa; Cursar educación superior y tener que vivir fuera de la comuna para estudiar.
LÍMITES: Es compatible con la Beca Indígena, la Beca Presidente de la República y las demás becas municipales. Las bases y el formulario se descargan del sitio municipal, y la postulación se entrega en la Oficina de Partes.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://sanjuandelacosta.cl/2026/06/01/municipalidad-de-san-juan-de-la-costa-invita-a-postular-a-las-becas-municipales-2026/ y https://miradasurtv.cl/san-juan-de-la-costa-lanza-tres-becas-municipales-con-inversion-de-16-millones-en-2026/ (revisada el 23/12/2026).', 'Aporte para los gastos de vivir en otra ciudad mientras estudias. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://sanjuandelacosta.cl/2026/06/01/municipalidad-de-san-juan-de-la-costa-invita-a-postular-a-las-becas-municipales-2026/', 'Último proceso conocido: se abrió en junio de 2026 y los resultados salieron en agosto. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('79fe5e90-de3c-5feb-b72c-7f31122577bc', 'Universidad Católica de la Santísima Concepción', 'Beca de Arancel', 'Beca Carreras Paralelas UCSC', 'Si cursas dos carreras a la vez, no pagas el arancel de una de ellas.', 'BENEFICIO: Si cursas dos carreras a la vez, no pagas el arancel de una de ellas.
REQUISITOS PRINCIPALES: Estar matriculado en dos carreras de la UCSC que lleven a licenciatura o título profesional; Tener ramos inscritos en ambas carreras; No tener notas finales pendientes al postular.
LÍMITES: Sin gratuidad, becas del Mineduc, Fondo Solidario ni CAE, pagas la carrera más cara. Con alguno de ellos en tu carrera de origen, la segunda no tiene costo. Se pierde al terminar la primera carrera. No incluye Medicina ni se suma con otros beneficios de la UCSC.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://sube.ucsc.cl/beneficios-ucsc/beca-carreras-paralelas/ (revisada el 23/12/2026).', 'Si cursas dos carreras a la vez, no pagas el arancel de una de ellas.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://sube.ucsc.cl/beneficios-ucsc/beca-carreras-paralelas/', 'Las fechas de postulación no están publicadas. Consulta en sube.ucsc.cl.', NULL, NULL, NULL, false, true);
CREATE TEMP TABLE d37 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d37 VALUES
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Concentración de notas de enseñanza media', true),
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Certificado de alumno regular de educación superior', true),
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Cartola del Registro Social de Hogares', true),
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Fotocopia de la Cuenta RUT', true),
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'Certificado médico, si hay una situación de salud especial', false),
  ('92ec6d68-1446-5a46-9567-56ff16868f69', 'Solicitud dirigida al alcalde', true),
  ('92ec6d68-1446-5a46-9567-56ff16868f69', 'Cédula de identidad', true),
  ('92ec6d68-1446-5a46-9567-56ff16868f69', 'Comprobante de matrícula o certificado de alumno regular', true),
  ('2200eb33-c1c4-5d8e-a8c0-1470184cf9e5', 'Formulario de postulación a las becas municipales', true);
CREATE TEMP TABLE r37 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r37 VALUES
  ('5b85537e-e01e-553d-b55d-7346a759c15c', 'XVI'),
  ('a0dd9187-2ea3-51dd-a0dc-ea7efabbb9ac', 'XVI'),
  ('536b86aa-d913-5ea9-b397-afc1adec3d5f', 'XVI'),
  ('92ec6d68-1446-5a46-9567-56ff16868f69', 'XVI'),
  ('2200eb33-c1c4-5d8e-a8c0-1470184cf9e5', 'X');
CREATE TEMP TABLE x37 (public_id uuid PRIMARY KEY, nombre text, corta text, monto text, larga text, url text, periodo text, reactivar boolean, md5_antes text) ON COMMIT DROP;
INSERT INTO x37 VALUES
  ('809d36ee-134e-49c3-b9fd-463c42791633', 'Beca Municipal de Educación Superior Portezuelo', '$200.000 al año, en cuatro cuotas (valor 2025).', '$200.000 al año, en cuatro cuotas (valor 2025).', 'BENEFICIO: $200.000 al año, en cuatro cuotas (valor 2025).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Portezuelo; Estar matriculado en una universidad, instituto profesional o CFT reconocido por el Estado.
LÍMITES: Se entrega por los semestres que dura la carrera. Es compatible con la gratuidad y otras ayudas, pero no con el Hogar Estudiantil Valle del Itata. En 2025 la recibieron 167 estudiantes: 71 nuevos y 96 que renovaron.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://mportezuelo.cl/Inicio/direccion-de-desarrollo-comunitario/ y https://ladiscusion.cl/167-estudiantes-de-portezuelo-reciben-beca-universitaria-con-aporte-municipal-de-37-millones/ (revisada el 23/12/2026).', 'https://mportezuelo.cl/Inicio/direccion-de-desarrollo-comunitario/', 'Último proceso conocido: las becas de 2025 se entregaron el 30 de mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad, en el 42 220 0800.', true, '7760316fae9104f5d94ee916e44ba1d5'),
  ('4bbcb873-bb2c-43ae-bada-8786fbbe32a4', 'Beca Municipal Alberto Antonio Herrera Cardenas', 'Educación superior técnica: $200.000; universitaria: $250.000 por beneficiario.', 'Educación superior técnica: $200.000; universitaria: $250.000 por beneficiario.', 'BENEFICIO: Educación superior técnica: $200.000; universitaria: $250.000 por beneficiario.
REQUISITOS PRINCIPALES: Alumno regular; Haber estudiado básica en San Juan de la Costa un mínimo de cinco años continuos o discontinuos; Evaluación socioeconómica municipal; Primer año superior: promedio de media 5,5; Continuidad: 5,0.
LÍMITES: Es compatible con la Beca Indígena, la Beca Presidente de la República y las demás becas municipales. Los montos y requisitos son los del decreto de 2023; confírmalos en las bases de 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://sanjuandelacosta.cl/archivostransparencia/dctos_concejo/2023/junio/14-06-2023.pdf y https://sanjuandelacosta.cl/2026/06/01/municipalidad-de-san-juan-de-la-costa-invita-a-postular-a-las-becas-municipales-2026/ (revisada el 23/12/2026).', 'https://sanjuandelacosta.cl/2026/06/01/municipalidad-de-san-juan-de-la-costa-invita-a-postular-a-las-becas-municipales-2026/', 'Último proceso conocido: se abrió en junio de 2026 y los resultados salieron en agosto. Las fechas del próximo proceso no están publicadas. La postulación se entrega en la Oficina de Partes de la municipalidad.', false, '86d3bd66128756eaeb08b277ac2ce7bf');
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: sin la nota interna «TRAZABILIDAD EDITORIAL:».
  SELECT count(*) INTO n FROM becas b JOIN x37 x USING (public_id) WHERE b.estado_activa = NOT x.reactivar AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga,''),'(?i)\s*TRAZABILIDAD EDITORIAL:.*$','')) = x.md5_antes;
  IF n <> 2 THEN RAISE EXCEPTION 'Guardia de fichas existentes: % de 2. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote37_20261223 AS SELECT x.nombre FROM i37 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i37 x JOIN instituciones_agregadas_lote37_20261223 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n37 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 6 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 6. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r37 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 5 THEN RAISE EXCEPTION 'Guardia de regiones: % de 5. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n37 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n37 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n37 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d37 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r37 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_corregidas_lote37_20261223 AS SELECT b.public_id, b.nombre, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial, b.periodo_postulacion, b.estado_activa, b.convocatoria_anual, b.fecha_inicio_postulacion, b.fecha_cierre_postulacion FROM becas b JOIN x37 USING (public_id);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url, periodo_postulacion = x.periodo, estado_activa = true, convocatoria_anual = true,
  fecha_inicio_postulacion = CASE WHEN x.reactivar THEN NULL ELSE b.fecha_inicio_postulacion END, fecha_cierre_postulacion = CASE WHEN x.reactivar THEN NULL ELSE b.fecha_cierre_postulacion END FROM x37 x WHERE b.public_id = x.public_id;
CREATE TABLE becas_agregadas_lote37_20261223 AS SELECT public_id FROM n37;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote37_20261223 USING (public_id);
  IF n <> 6 THEN RAISE EXCEPTION 'Guardia final: % de 6. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote37_20261223) AS agregadas, (SELECT count(*) FROM becas_corregidas_lote37_20261223) AS corregidas, (SELECT count(*) FROM instituciones_agregadas_lote37_20261223) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
