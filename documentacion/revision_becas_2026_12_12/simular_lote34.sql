-- SIMULACRO (termina en ROLLBACK).
-- Lote 34 · Corrige 11 becas activas según su fuente, reactiva 3 inactivas con fuente de 2026 y agrega 21 documentos. No agrega ni borra fichas.
-- Pedido por Benja el 23/12/2026 (continuar la revisión de las becas pendientes).
-- Fuente de cada ficha: fuentes_lote34.csv. Requiere el lote 33 y un pg_dump previo.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_corregidas_lote33_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 33. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_corregidas_lote34_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 34 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE f34 (public_id uuid PRIMARY KEY, corta text, larga text, monto text, url text, periodo text, activa_antes boolean, md5_antes text) ON COMMIT DROP;
INSERT INTO f34 VALUES
  ('245e6918-ab24-47e1-b9b3-589f068d919e', 'Apoyo municipal para que jóvenes de Copiapó estudien Medicina u Odontología en La Rioja, Argentina.', 'BENEFICIO: Apoyo para estudiar Medicina u Odontología en Argentina, mediante convenios con la Universidad Nacional de La Rioja y la Fundación Barceló. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser joven de Copiapó con mérito académico y recursos económicos insuficientes.
LÍMITES: La fuente de 2026 no publica cupos, documentos ni fechas de postulación.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Apoyo para estudiar Medicina u Odontología en Argentina. La fuente no publica el monto.', 'https://www.maray.cl/atacama/17/02/2026/municipio-de-copiapo-se-reune-con-becados-de-medicina-y-proyecta-nuevas-alianzas-academicas-en-la-rioja/', 'La municipalidad informó en febrero de 2026 que el programa sigue activo. Las fechas del próximo proceso no están publicadas.', true, 'a5312550d8e3cb8277a37b7df0b866ad'),
  ('5981f08c-922c-40b5-85c9-7a9f6a510012', '40% del arancel anual en primer año, o 50% si acreditas estar hasta el 90% de vulnerabilidad según la pauta UC.', 'BENEFICIO: 40% del arancel anual en primer año, o 50% si acreditas estar hasta el 90% de vulnerabilidad según la pauta UC.
REQUISITOS PRINCIPALES: Estudiantes nuevos: egreso de enseñanza media el año anterior y puntaje máximo en M2, Ciencias, Historia o Lenguaje junto con estar en el 10% mejor de la carrera, o estar en los primeros lugares de selección; Estudiantes en curso: mejor rendimiento de su promoción y al menos 90 créditos el año anterior (120 con carreras paralelas), sin suspender estudios.
LÍMITES: La asignación es anual. El 50% se pide a la Dirección de Asuntos Estudiantiles (dase@uc.cl); en 2026 fue entre marzo y mayo.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', '40% del arancel anual en primer año, o 50% si acreditas estar hasta el 90% de vulnerabilidad según la pauta UC.', 'https://admision.uc.cl/financiamiento-y-matricula/financiamiento-y-matricula-futuros-estudiantes/premios-a-la-excelencia-academica/premio-a-la-excelencia-academica-matricula-de-honor/', 'La institución ofrece este beneficio cada año; las fechas de postulación o asignación se publican en su sitio oficial.', true, '5eb7718c663551b010a04970a35380f5'),
  ('71d1bd8f-f074-40ad-aac8-80491f02f52e', 'Devolución del costo del pasaje. El monto depende del gasto de cada estudiante.', 'BENEFICIO: Devolución del costo del pasaje. El monto depende del gasto de cada estudiante.
REQUISITOS PRINCIPALES: Residencia en Trehuaco; Ser alumno regular de educación superior; Vulnerabilidad acreditada con el Registro Social de Hogares.
LÍMITES: La última fuente encontrada es de 2024. Confirma en la municipalidad si la beca sigue abierta.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Devolución del costo del pasaje. El monto depende del gasto de cada estudiante.', 'https://direcciones.ucsc.cl/content/uploads/sites/35/2024/12/Becas-Municipales.pdf', 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true, 'a6883c3eb0cc73f6b5b6e2ac5b1b6c4a'),
  ('7551ac2e-dc59-4df5-8acc-ca7b1958473e', 'Aporte económico para estudiantes con rendimiento destacado. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico para estudiantes con rendimiento destacado. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de Chillán; Promedio igual o superior a 5,5; Registro Social de Hogares de hasta 70%.
LÍMITES: Es distinta de la beca municipal de arte, cultura o deporte. La fuente no publica cupos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Aporte económico para estudiantes con rendimiento destacado. La fuente de 2026 no publica el monto.', 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la OMAJ de Chillán, Arauco 983, teléfono 42 283 2842.', false, 'a1d15f57307ad0aff23a12e9ad88aafe'),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Aporte municipal mensual, por hasta ocho meses al año, para estudiantes de educación superior de Pelluhue. Se postula en marzo y en agosto.', 'BENEFICIO: Aporte mensual por un máximo de ocho meses al año, de abril a noviembre. El monto se fija cada año.
REQUISITOS PRINCIPALES: Ser chileno o tener residencia definitiva; Tres años de residencia en Pelluhue según el Registro Social de Hogares; Tramo de hasta 70%; Estar matriculado en educación superior o en una escuela matriz de orden y seguridad; Desde 2027 se pide promedio 5,0 en enseñanza media o 4,5 en educación superior.
LÍMITES: No incluye carreras 100% e-learning; Se entrega a un integrante por familia y, como excepción, a dos; Si hay presupuesto se puede entregar con tramo sobre 70%, pero nunca sobre 90%.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte mensual por un máximo de ocho meses al año, de abril a noviembre. El monto se fija cada año.', 'https://drive.google.com/file/d/1inlWDte29IiUmvQnk8TzgwWWfDm3F4Uo/view', 'Se postula y renueva cada semestre, en marzo y en agosto, de forma presencial en el Departamento de Desarrollo Comunitario. Los días exactos de 2027 no están publicados.', true, 'a4443566c6ba42fb668cbd555cb24038'),
  ('875b069b-2c8b-4685-a262-3f60a3d95745', 'Aporte único de $150.000 por estudiante (valor 2026).', 'BENEFICIO: Aporte único de $150.000 por estudiante (valor 2026). La municipalidad la llama Beca de Educación Superior «Profesor Carlos Herrera Ferrada» y en 2026 la recibieron 566 estudiantes.
REQUISITOS PRINCIPALES: Residencia local, alumno regular superior, vulnerabilidad hasta 60%; Notas de media 6,0 o superior 5,0.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Aporte único de $150.000 por estudiante (valor 2026).', 'https://www.munimacul.cl/portalnv/index.php/2026/09/03/566-estudiantes-de-macul-recibieron-la-beca-de-educacion-superior-profesor-carlos-herrera-ferrada/', 'Último proceso conocido: del 9 de marzo al 9 de abril de 2026, presencial en el Departamento Social. Suele abrirse cada año en fechas parecidas.', true, 'c1b79a8d9a70365bf298d1c1eeccb9a4'),
  ('890fd860-4849-4926-b966-f5bff508a257', 'Aporte municipal de $100.000 por estudiante de educación superior de San Ramón. En octubre de 2026 la recibieron 180 estudiantes.', 'BENEFICIO: $100.000 por estudiante. En octubre de 2026 la recibieron 180 estudiantes, por quinto año consecutivo.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de San Ramón; No contar con otros beneficios socioeconómicos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', '$100.000 por estudiante (entrega 2026).', 'https://municipalidadsanramon.cl/2026/10/08/180-estudiantes-de-san-ramon-recibieron-beca-de-educacion-superior/', 'La municipalidad abre esta beca cada año; las fechas del próximo proceso se publican en su sitio oficial.', true, 'cd5c1acc5d767740c651ab3882372e91'),
  ('963b7c61-9e4b-46f5-8bc4-379299acfc03', '$300.000 para carreras universitarias de 5 o más años y $150.000 para carreras técnicas, en dos cuotas al año (valor 2026).', 'BENEFICIO: $300.000 para carreras universitarias de 5 o más años y $150.000 para carreras técnicas, en dos cuotas al año (valor 2026).
REQUISITOS PRINCIPALES: Residencia en La Cruz según el Registro Social de Hogares; Ser alumno regular de una institución de educación superior; Acreditar la situación socioeconómica en una entrevista presencial con el Departamento Social.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$300.000 para carreras universitarias de 5 o más años y $150.000 para carreras técnicas, en dos cuotas al año (valor 2026).', 'https://www.observador.cl/la-cruz-abre-postulaciones-a-la-beca-municipal-de-educacion-superior-2026/', 'Último proceso conocido: del 22 de enero al 15 de febrero de 2026, con formulario en lacruz.cl y luego una entrevista presencial. Suele abrirse cada año en fechas parecidas.', true, '757ffdcf5cefb7c1e5647d18729f2751'),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', '$210.000 por estudiante, en una cuota al año (valor 2026). Hasta 400 cupos.', 'BENEFICIO: $210.000 por estudiante, en una cuota al año (valor 2026). Hasta 400 cupos.
REQUISITOS PRINCIPALES: Domicilio y Registro Social de Hogares en Chillán Viejo; Matrícula en una universidad, CFT, escuela de las Fuerzas Armadas o carrera profesional de un IP reconocidos; Primer ingreso: promedio de cuarto medio 5,5; Si ya estudias: todas las asignaturas del semestre anterior aprobadas y promedio 5,0.
LÍMITES: No cubre posgrados; Si vienes de una carrera técnica, puedes postular al continuar en la misma carrera profesional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$210.000 por estudiante, en una cuota al año (valor 2026). Hasta 400 cupos.', 'https://chillanviejo.cl/wp-content/uploads/2026/02/REGLAMENTO-BECA-MUNICIPAL-2026.pdf', 'Último proceso conocido: del 16 de febrero al 17 de abril de 2026, en sobre cerrado en la Oficina de Partes de la municipalidad. Las fechas del próximo proceso no están publicadas.', true, 'c67b94997562f59179ecc6aa1186e2cb'),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Aporte económico anual. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico anual. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Registro Social de Hogares vigente en Machalí, de hasta 60%; Promedio 5,5 si egresaste de cuarto medio, o 5,0 si ya estudias en la educación superior; No tener ramos reprobados.
LÍMITES: Consultas al teléfono 72 274 6815.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte económico anual. La fuente de 2026 no publica el monto.', 'https://machaliconectado.cl/revisa-como-postular-a-la-beca-municipal-de-educacion-superior-2026/', 'Último proceso conocido: del 14 de marzo al 10 de abril de 2026, de forma presencial en las oficinas 1 y 2 de la DIDECO. Las fechas del próximo proceso no están publicadas.', false, '1cb6f4864e03108c43a7bf556baeb281'),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Aporte económico para traslado o conectividad. La fuente no publica el monto.', 'BENEFICIO: Aporte económico para traslado o conectividad. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Matrícula vigente en una institución de educación superior; Registro Social de Hogares de María Pinto, dentro del 70% de menores ingresos.
LÍMITES: El segundo llamado de 2026 cubrió de agosto a diciembre. La postulación es solo en línea.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte económico para traslado o conectividad. La fuente no publica el monto.', 'https://www.radioprensa.cl/noticia/maria-pinto-abre-postulaciones-para-la-beca-de-traslado-y-conectividad-de-educacion-superior-2026', 'Último proceso conocido: postulación en línea del 23 de febrero al 7 de marzo de 2026, con un segundo llamado hasta el 28 de agosto. Suele abrirse cada año en fechas parecidas.', true, 'eab66513f384d816b8c0f916badefa01'),
  ('b502e036-516c-4dee-bc40-297480b3804a', 'Aporte económico para cubrir parte del costo de la matrícula. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico para cubrir parte del costo de la matrícula. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ingresar a la educación superior o estar cursándola; Ser de la comuna de Hualqui.
LÍMITES: La fuente de 2026 no publica promedio, tramo ni cupos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Aporte económico para cubrir parte del costo de la matrícula. La fuente de 2026 no publica el monto.', 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la DIDECO de Hualqui, La Concepción 499, teléfono (43) 2 218411.', false, 'd4b169e6f5bbe4288f2d7b45303c7c5d'),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236', 'Aporte único de $150.000; 400 cupos.', 'BENEFICIO: Aporte único de $150.000; 400 cupos.
REQUISITOS PRINCIPALES: Residencia en Renca; Primer año superior en institución reconocida; Egreso de media 2023–2025; Nota de cuarto medio mínima 5,5; RSH entre 40% y 70% a diciembre de 2025; Evaluación social y cuenta bancaria.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte único de $150.000; 400 cupos.', 'https://renca.cl/wp-content/uploads/2026/02/DECRETO-496-APRUEBA-BASES-DE-POSTULACION-A-LA-BECA-MUNICIPAL-DE-INCENTIVO-A-LAS-TRAYECTORIAS-EDUCATIVAS-1.pdf', 'Último proceso conocido: del 2 de marzo de 2026 al 27 de marzo de 2026. Suele abrirse cada año en fechas parecidas.', true, 'cd4ec27e5825714d62a0be379cb4ae23'),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Apoyo económico para matrícula, movilización, materiales y necesidades personales; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico para matrícula, movilización, materiales y necesidades personales; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia permanente local y RSH con antigüedad de seis meses; Promedio anual 5,0; Carrera técnica desde segundo año o práctica y universitaria desde segundo hasta séptimo año en institución reconocida; Necesidad socioeconómica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Apoyo económico para matrícula, movilización, materiales y necesidades personales; la fuente no publica el monto.', 'https://loncochetransparente.cl/dmdocuments/normativo/modificacion%20beca%20municipal.pdf', 'Se postula cada año en abril, de forma presencial en el Departamento Social de la municipalidad (ordenanza de 2022).', true, '686c3fc52a4bc260a838eba9eaa67fd6');
CREATE TEMP TABLE d34 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d34 VALUES
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Carta compromiso firmada al postular o renovar', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Certificado de la escuela de formación de orden y seguridad, si corresponde', false),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Formulario de postulación (Anexo 1), completo y firmado', true),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Fotocopia de la cédula de identidad', true),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Comprobante de matrícula o certificado de alumno regular vigente', true),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Certificado de notas de cuarto medio, si es tu primer ingreso', false),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Licencia de enseñanza media del Mineduc, si es tu primer ingreso', false),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Certificado de notas con firma, timbre y membrete, si ya estudias', false),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Certificado de nacimiento de tus hijos a cargo en el Registro Social de Hogares, si corresponde', false),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'Credencial de discapacidad, si corresponde', false),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Formulario de postulación, que se completa en el área social de la DIDECO', true),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Fotocopia de la cédula de identidad por ambos lados, tuya y de tu grupo familiar', true),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Documentos de ingresos del grupo familiar: tres últimas liquidaciones, pensiones u honorarios, o declaración jurada si no hay ingresos formales', true),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Certificado de alumno regular del año', true),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Certificado de concentración de notas del último año cursado', true),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Cartola del Registro Social de Hogares actualizada', true),
  ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 'Declaración de gastos, con al menos 3 boletas de servicios', true),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Certificado médico, si corresponde', false),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'Certificado de matrícula de otros integrantes de la familia que estudian, si corresponde', false),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Cartola del Registro Social de Hogares y declaración de gastos mensuales, firmada por el jefe de hogar y el postulante', true),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Autorización, si postula otra persona en tu lugar', false);
CREATE TEMP TABLE m34 (public_id uuid, antes text, despues text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO m34 VALUES
  ('b5a8075b-4929-4962-9250-e02ee9fa6236', 'Carta de voluntariado 2026', 'Carta de voluntariado 2026, opcional', false),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236', 'Documentos de situaciones especiales de vulnerabilidad', 'Credencial de discapacidad o certificado médico de hasta 6 meses, si acreditas una situación especial de vulnerabilidad', false),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'Certificado del Registro Social de Hogares con antigüedad de hasta 6 meses', 'Certificado del Registro Social de Hogares, con una antigüedad de 6 meses', true);
CREATE TEMP TABLE r34 (public_id uuid, rsh integer) ON COMMIT DROP;
INSERT INTO r34 VALUES ('7551ac2e-dc59-4df5-8acc-ca7b1958473e', 70), ('9d824eb2-83ac-43a6-b0e7-0c5f745b04a8', 60);
UPDATE f34 SET larga = replace(larga, chr(13), '');
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: la ficha pública corta la nota interna «TRAZABILIDAD EDITORIAL:», que la base conserva.
  SELECT count(*) INTO n FROM becas b JOIN f34 x USING (public_id) WHERE b.estado_activa = x.activa_antes AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga, ''), '(?i)\s*TRAZABILIDAD EDITORIAL:.*$', '')) = x.md5_antes;
  IF n <> 14 THEN RAISE EXCEPTION 'Guardia de textos: % de 14. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos d JOIN becas b USING (id_beca) JOIN d34 x ON x.public_id = b.public_id AND x.documento = d.nombre_documento;
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: % ya existen. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos d JOIN becas b USING (id_beca) JOIN m34 x ON x.public_id = b.public_id AND x.antes = d.nombre_documento;
  IF n <> 3 THEN RAISE EXCEPTION 'Guardia de documentos por corregir: % de 3. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM requisitos_perfil r JOIN becas b USING (id_beca) JOIN r34 x USING (public_id) WHERE r.rsh_maximo_porcentaje IS NULL;
  IF n <> 2 THEN RAISE EXCEPTION 'Guardia de RSH: % de 2. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día el contador de id si va atrasado; nunca lo retrocede.
SELECT setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq')));
CREATE TABLE becas_corregidas_lote34_20261223 AS SELECT b.public_id, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial, b.periodo_postulacion, b.fecha_inicio_postulacion, b.fecha_cierre_postulacion, b.estado_activa, b.convocatoria_anual FROM becas b JOIN f34 USING (public_id);
CREATE TABLE requisitos_respaldo_lote34_20261223 AS SELECT r.id_requisito, r.rsh_maximo_porcentaje FROM requisitos_perfil r JOIN becas b USING (id_beca) JOIN r34 USING (public_id);
CREATE TABLE documentos_respaldo_lote34_20261223 AS SELECT d.id_documento, d.nombre_documento, d.es_obligatorio FROM documentos_requeridos d JOIN becas b USING (id_beca) JOIN m34 x ON x.public_id = b.public_id AND x.antes = d.nombre_documento;
UPDATE becas b SET version = b.version + 1, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url, periodo_postulacion = x.periodo, estado_activa = true, convocatoria_anual = true,
  fecha_inicio_postulacion = CASE WHEN x.activa_antes THEN b.fecha_inicio_postulacion END, fecha_cierre_postulacion = CASE WHEN x.activa_antes THEN b.fecha_cierre_postulacion END
FROM f34 x WHERE b.public_id = x.public_id;
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh FROM becas b JOIN r34 x USING (public_id) WHERE r.id_beca = b.id_beca;
UPDATE documentos_requeridos d SET nombre_documento = x.despues, es_obligatorio = x.obligatorio FROM becas b JOIN m34 x USING (public_id) WHERE d.id_beca = b.id_beca AND d.nombre_documento = x.antes;
CREATE TABLE documentos_agregados_lote34_20261223 (id_documento bigint PRIMARY KEY);
WITH nuevos AS (
  INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
  SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d34 d JOIN becas b USING (public_id) RETURNING id_documento)
INSERT INTO documentos_agregados_lote34_20261223 SELECT id_documento FROM nuevos;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM documentos_agregados_lote34_20261223;
  IF n <> 21 THEN RAISE EXCEPTION 'Guardia final: % de 21 documentos. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM requisitos_perfil r JOIN becas b USING (id_beca) JOIN r34 x USING (public_id) WHERE r.rsh_maximo_porcentaje = x.rsh;
  IF n <> 2 THEN RAISE EXCEPTION 'Guardia final de RSH: % de 2. No se cambia nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_corregidas_lote34_20261223) AS fichas, (SELECT count(*) FROM becas_corregidas_lote34_20261223 WHERE NOT estado_activa) AS reactivadas, (SELECT count(*) FROM documentos_agregados_lote34_20261223) AS documentos, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
