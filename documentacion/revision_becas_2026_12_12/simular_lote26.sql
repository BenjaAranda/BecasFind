-- SIMULACRO (termina en ROLLBACK).
-- Lote 26 · Agrega 13 becas del Estado que faltaban: 6 de JUNAEB y 7 del Ministerio de Educación.
-- Elegido por Benja el 22/12/2026 («Las 13 del Estado»). Fuente: fichas oficiales de ChileAtiende, leídas una a una.
-- Requiere el lote 25 y un pg_dump previo. Detalle: agregadas_lote26.csv. No cambia ninguna ficha existente.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_borradas_lote25_20261222') IS NULL THEN RAISE EXCEPTION 'Falta el lote 25. No se agrega nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote26_20261222') IS NOT NULL THEN RAISE EXCEPTION 'El lote 26 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE n26 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n26 VALUES
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'JUNAEB', 'Beca de Mantención', 'Beca Residencia Indígena para la Educación Superior', 'Aporte de $992.150 al año para arriendo o pensión de estudiantes indígenas que se cambian de ciudad para estudiar. En Magallanes son $1.301.400.', 'BENEFICIO: Aporte de $992.150 al año, pagado en hasta 10 cuotas, para financiar el arriendo de un inmueble o una pensión. Si vives en la Región de Magallanes y la Antártica Chilena, el aporte es de $1.301.400.
REQUISITOS PRINCIPALES: Ascendencia indígena acreditada por Conadi; Estar en el 60% más vulnerable del Registro Social de Hogares; Promedio mínimo de 5,0 si egresas de enseñanza media, o de 4,5 si ya cursas educación superior; Carrera presencial de pregrado en una institución de educación superior reconocida por el Estado; Provenir de una comuna distinta de la que tiene la sede de estudios; Residir en Arica y Parinacota, Tarapacá, Antofagasta, Atacama, Valparaíso, Maule, Biobío, Ñuble, La Araucanía, Los Ríos, Los Lagos o Magallanes; Para renovar: estar en el 70% más vulnerable y promedio mínimo de 4,5 en educación superior.
LÍMITES: No pueden postular estudiantes extranjeros. No pueden postular quienes ya tienen un título técnico o profesional, ni quienes cursan carreras a distancia, semipresenciales o de postgrado. Cada semestre hay que acreditar el uso del beneficio con una declaración jurada simple.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/12006 (revisada el 22/12/2026).', '$992.150 al año, pagados en hasta 10 cuotas ($1.301.400 en la Región de Magallanes).', 'DESCONOCIDA', NULL, '2026-12-01', '2027-01-29', 'https://www.chileatiende.gob.cl/fichas/12006', 'Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.', 60, 5.0, NULL, false, false),
  ('b9713b73-ce4a-5cd2-9f07-51b5035f7f94', 'JUNAEB', 'Beca de Mantención', 'Beca Aysén', 'Aporte de libre disposición de $1.423.000 al año para estudiantes de la Región de Aysén que estudian en la misma región.', 'BENEFICIO: Aporte de libre disposición de $1.423.000 al año como valor referencial, pagado en hasta 10 cuotas.
REQUISITOS PRINCIPALES: Vivir en la Región de Aysén, según el Registro Social de Hogares; Haber estudiado los cuatro años de enseñanza media en la Región de Aysén; Carrera presencial de pregrado en una institución de educación superior reconocida por el Estado; Sede ubicada en la Región de Aysén; NEM igual o superior a 5,0 si cursas primer año; Si ingresaste en años anteriores o renuevas, haber aprobado el 70% de las asignaturas del último año académico.
LÍMITES: La fuente pide tener Registro Social de Hogares, pero no fija un tramo máximo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/44425 (revisada el 22/12/2026).', '$1.423.000 al año como valor referencial, pagados en hasta 10 cuotas.', 'MONETARIA', 1423000, '2026-12-01', '2027-01-29', 'https://www.chileatiende.gob.cl/fichas/44425', 'Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.', NULL, 5.0, NULL, true, true),
  ('9675354d-114b-5a24-9a43-d9409d0cc6c8', 'JUNAEB', 'Beca de Mantención', 'Beca Patagonia Aysén', 'Aporte de $1.905.150 al año para estudiantes de la Región de Aysén que estudian fuera de la región, más alimentación y traslado.', 'BENEFICIO: Aporte de $1.905.150 al año como valor referencial para mantención, más $420.000 de alimentación y $251.830 de traslado. Se paga en hasta 10 cuotas.
REQUISITOS PRINCIPALES: Vivir en la Región de Aysén, según el Registro Social de Hogares; Haber estudiado los cuatro años de enseñanza media en la Región de Aysén; NEM igual o superior a 5,5 si ingresas a la educación superior este año; Carrera presencial de pregrado en una institución de educación superior reconocida por el Estado; Sede ubicada fuera de la Región de Aysén; Si ingresaste en años anteriores o renuevas, haber aprobado el 70% de las asignaturas del último año académico.
LÍMITES: La fuente pide tener Registro Social de Hogares, pero no fija un tramo máximo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/12436 (revisada el 22/12/2026).', '$1.905.150 al año para mantención, más $420.000 de alimentación y $251.830 de traslado (valores referenciales).', 'DESCONOCIDA', NULL, '2026-12-01', '2027-01-29', 'https://www.chileatiende.gob.cl/fichas/12436', 'Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.', NULL, 5.5, NULL, true, true),
  ('e4119a1e-95b0-53fa-a937-2d4b8f67c2af', 'JUNAEB', 'Beca de Mantención', 'Beca Magallanes y Antártica Chilena', 'Aporte de libre disposición de $1.090.650 al año para estudiantes con domicilio familiar en la Región de Magallanes.', 'BENEFICIO: Aporte de libre disposición de $1.090.650 al año, distribuido en hasta 10 cuotas.
REQUISITOS PRINCIPALES: Haber egresado de enseñanza media en un establecimiento de la Región de Magallanes y la Antártica Chilena; NEM igual o superior a 5,0; Estar en el 80% más vulnerable del Registro Social de Hogares; Domicilio familiar en la región, según el Registro Social de Hogares; Carrera presencial de pregrado en una institución de educación superior reconocida por el Estado; Quienes postulan deben ingresar a la educación superior el mismo año del proceso; Para renovar: haber aprobado al menos el 70% de los ramos inscritos el año anterior.
LÍMITES: La ficha oficial se contradice sobre la sede de estudios: la descripción dice que debe estar en la Región de Magallanes y la lista de requisitos dice que debe estar fuera. Confírmalo con Junaeb antes de postular.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/10450 (revisada el 22/12/2026).', '$1.090.650 al año, distribuidos en hasta 10 cuotas.', 'MONETARIA', 1090650, '2026-12-01', '2027-01-29', 'https://www.chileatiende.gob.cl/fichas/10450', 'Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.', 80, 5.0, NULL, true, false),
  ('c7e4ff66-5e49-5306-af43-89a19c6c7dc4', 'JUNAEB', 'Beca de Mantención', 'Beca Polimetales para la Educación Superior', 'Aporte de 12,4 UTM al año para estudiantes de educación superior afectados por la contaminación de polimetales en Arica.', 'BENEFICIO: Aporte de 12,4 UTM al año para educación superior, pagado en hasta 10 cuotas.
REQUISITOS PRINCIPALES: Tener la condición de persona afectada por la contaminación de polimetales de la comuna de Arica; Estar matriculado en una institución de educación superior reconocida por el Estado, en una carrera de al menos dos años o cuatro semestres; Para renovar: contar con al menos el 50% de las asignaturas aprobadas el año anterior o inscritas en el año.
LÍMITES: No pueden postular quienes ya tienen un título técnico o profesional, ni quienes cursan carreras a distancia, semipresenciales o de postgrado.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/44225 (revisada el 22/12/2026).', '12,4 UTM al año para educación superior, pagadas en hasta 10 cuotas.', 'DESCONOCIDA', NULL, '2026-12-01', '2027-01-29', 'https://www.chileatiende.gob.cl/fichas/44225', 'Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.', NULL, NULL, NULL, false, false),
  ('f34ce858-5ae1-5ba4-9da2-848c2163af7f', 'JUNAEB', 'Beca de Mantención', 'Beca Residencia Insular', 'Aporte de $981.580 para el arriendo de estudiantes de Juan Fernández o Isla de Pascua (Rapa Nui).', 'BENEFICIO: Aporte de $981.580 para pagar el arriendo de una pieza, pensión o vivienda en el lugar donde estudiarás.
REQUISITOS PRINCIPALES: Vivir en la Isla Juan Fernández o en Isla de Pascua (Rapa Nui); Estar matriculado o cursar estudios regulares en una institución de educación superior reconocida por el Estado; Contar con Registro Social de Hogares.
LÍMITES: No pueden postular quienes ya tienen un título técnico o profesional, ni quienes cursan carreras a distancia, semipresenciales o de postgrado. La fuente no fija un tramo máximo del Registro Social de Hogares. El pago depende de entregar cada semestre la declaración de uso del beneficio.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/140884 (revisada el 22/12/2026).', '$981.580 para gastos de arriendo.', 'DESCONOCIDA', NULL, '2026-12-01', '2027-01-29', 'https://www.chileatiende.gob.cl/fichas/140884', 'Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.', NULL, NULL, NULL, false, false),
  ('8adda4f1-d303-52f0-be3c-e884057218a2', 'Ministerio de Educación', 'Beca de Arancel', 'Beca Vocación de Profesor', 'Financia la matrícula y el arancel anual de carreras de pedagogía acreditadas, sin mirar la situación socioeconómica.', 'BENEFICIO: Financia la matrícula y la totalidad del arancel anual. Según el puntaje, en primer año puede cubrir la matrícula o el arancel completo. Quienes terminan una licenciatura pueden recibir además $898.750 al año por medio de Junaeb, si tuvieron 800 puntos promedio en la PAES o 700 en la PDT o PSU y hay presupuesto.
REQUISITOS PRINCIPALES: Primer año de pedagogía, educación parvularia o educación diferencial acreditada: promedio de 625 puntos o más en las pruebas obligatorias de la PAES; También desde 595 puntos si estás en el 10% de mejores egresados de un establecimiento municipal, particular subvencionado o de administración delegada, e ingresas al año siguiente de egresar; Estudiantes de licenciatura: renovantes que cursaron su último año y aprobaron el 70% de los ramos inscritos; Licenciados y profesionales: matricularse en un programa de formación pedagógica elegible (500 cupos).
LÍMITES: Al titularte debes trabajar al menos tres años, con 44 horas lectivas semanales, en un establecimiento municipal, subvencionado o de administración delegada. Tienes siete años para cumplirlo.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/2224 (revisada el 22/12/2026).', 'Matrícula y totalidad del arancel anual.', 'DESCONOCIDA', NULL, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/2224', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, NULL, NULL, false, false),
  ('96beedff-05d8-5938-a85d-ae61543c38ae', 'Ministerio de Educación', 'Beca de Arancel', 'Beca Distinción a las Trayectorias Educativas (DTE)', 'Hasta $1.150.000 del arancel anual para quienes obtuvieron una Distinción a las Trayectorias Educativas.', 'BENEFICIO: Financia hasta $1.150.000 del arancel anual durante la duración reglamentaria de la carrera.
REQUISITOS PRINCIPALES: Haber obtenido al menos una Distinción a las Trayectorias Educativas; Estar en el 80% más vulnerable del Registro Social de Hogares; Egresar de un establecimiento municipal, de un servicio local, de administración delegada o particular subvencionado; Ingresar a la educación superior el año siguiente al egreso de enseñanza media; Institución acreditada al 31 de diciembre de 2026; Medicina, Odontología y Pedagogía: carrera acreditada o en proceso al 31 de enero de 2027.
LÍMITES: Las distinciones premian puntajes destacados por situación de discapacidad, pueblo originario, modalidad de enseñanza y territorio.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/110432 (revisada el 22/12/2026).', 'Hasta $1.150.000 del arancel anual.', 'MONETARIA', 1150000, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/110432', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', 80, NULL, NULL, true, false),
  ('6e30a0a4-d615-5a76-b863-db43bc492a75', 'Ministerio de Educación', 'Beca de Arancel', 'Beca Excelencia Técnica', 'Hasta $900.000 del arancel de referencia anual para carreras técnico-profesionales. Tiene 4.000 cupos.', 'BENEFICIO: Financia hasta $900.000 del arancel de referencia anual de una carrera técnico-profesional. Tiene 4.000 cupos.
REQUISITOS PRINCIPALES: Estar en el 70% más vulnerable del Registro Social de Hogares; NEM igual o superior a 5,0; Haber egresado de enseñanza media entre 2022 y 2025; No tener un título técnico o profesional ni una licenciatura terminal; No haber recibido dos veces becas de arancel del Mineduc como estudiante de primer año; Institución acreditada al 31 de diciembre de 2026, o instituto o CFT eximido por el Mineduc para 2027.
LÍMITES: Para seleccionar se consideran tus notas de enseñanza media y las de tu establecimiento. No cubre el periodo de titulación ni las prácticas que estén fuera de la malla.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/15006 (revisada el 22/12/2026).', 'Hasta $900.000 del arancel de referencia anual.', 'MONETARIA', 900000, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/15006', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', 70, 5.0, NULL, false, false),
  ('5a648129-b992-5b8d-8bf9-71c09266a039', 'Ministerio de Educación', 'Beca de Arancel', 'Beca de Articulación', 'Hasta $750.000 del arancel anual para titulados técnicos que siguen estudios profesionales.', 'BENEFICIO: Financia total o parcialmente el arancel anual, con un máximo de $750.000.
REQUISITOS PRINCIPALES: Haber egresado o haberte titulado de una carrera técnica de nivel superior durante 2025 o 2026; Continuar estudios para obtener un título profesional; Estar en el 70% más vulnerable del Registro Social de Hogares; NEM igual o superior a 5,0; No haber recibido dos veces becas de arancel del Mineduc como estudiante de primer año; Institución acreditada al 31 de diciembre de 2026; Medicina, Odontología y Pedagogía: la carrera también debe estar acreditada.
LÍMITES: No aplica a programas a distancia o semipresenciales, programas especiales de titulación, postgrados ni postítulos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/17226 (revisada el 22/12/2026).', 'Hasta $750.000 del arancel anual.', 'MONETARIA', 750000, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/17226', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', 70, 5.0, NULL, false, false),
  ('0e12bdae-0c84-5988-aca6-0c7942faa166', 'Ministerio de Educación', 'Beca de Arancel', 'Beca para Hijas e Hijos de Profesionales de la Educación', '$500.000 del arancel anual para hijas e hijos de profesionales o asistentes de la educación.', 'BENEFICIO: Financia $500.000 del arancel anual.
REQUISITOS PRINCIPALES: Ser hija o hijo de profesionales o asistentes de la educación que trabajan en establecimientos municipales, particulares subvencionados o de administración delegada; Estar en el 80% más vulnerable del Registro Social de Hogares; PAES: promedio de 510 puntos o más en las pruebas obligatorias; NEM igual o superior a 5,5; Institución acreditada al 31 de diciembre de 2026; Si ya cursas una carrera: haber aprobado el 60% de las asignaturas al pasar a segundo año y el 70% desde tercero.
LÍMITES: Quienes ingresan por el Programa PACE quedan eximidos de los requisitos de puntaje y notas. Quienes rindieron PDT o PSU necesitan 500 puntos promedio.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/15134 (revisada el 22/12/2026).', '$500.000 del arancel anual.', 'MONETARIA', 500000, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/15134', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', 80, 5.5, 510, true, true),
  ('5af94af1-4d8d-520b-84a3-5f22971bd8ef', 'Ministerio de Educación', 'Beca de Arancel', 'Beca para Estudiantes en Situación de Discapacidad', 'Financia total o parcialmente el arancel anual de estudiantes inscritos en el Registro Nacional de la Discapacidad.', 'BENEFICIO: El monto depende de la institución. Universidades del Consejo de Rectores: arancel de referencia (250 cupos de la Beca Bicentenario). Instituciones privadas acreditadas: hasta $1.150.000 (250 cupos de la Beca Juan Gómez Millas). Carreras técnicas o profesionales de institutos: entre $600.000 y $860.000 (250 cupos de la Beca Nuevo Milenio).
REQUISITOS PRINCIPALES: Nacionalidad chilena; Estar inscrito en el Registro Nacional de la Discapacidad al 31 de diciembre de 2026; NEM igual o superior a 5,0; Estar en el 70% más vulnerable del Registro Social de Hogares; No tener un título técnico o profesional ni una licenciatura terminal; No haber recibido dos veces becas de arancel del Mineduc como estudiante de primer año; Institución acreditada al 31 de diciembre de 2026.
LÍMITES: Si estudiaste con gratuidad, solo puedes obtenerla en una carrera distinta.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/36380 (revisada el 22/12/2026).', 'Arancel de referencia en universidades del Consejo de Rectores; hasta $1.150.000 en privadas acreditadas; entre $600.000 y $860.000 en carreras de institutos.', 'DESCONOCIDA', NULL, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/36380', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', 70, 5.0, NULL, false, false),
  ('bcc381c1-c70e-5243-af4a-f883607ef336', 'Ministerio de Educación', 'Beca de Arancel', 'Beca de Reparación Valech', 'Matrícula y arancel completos para titulares del Informe Valech. También se puede traspasar a una hija, hijo, nieta o nieto.', 'BENEFICIO: Titulares: matrícula y totalidad del arancel anual. Traspaso: matrícula y arancel de referencia en universidades del Consejo de Rectores; hasta $1.150.000 en universidades privadas y carreras profesionales de institutos; hasta $600.000 en centros de formación técnica y carreras técnicas de institutos.
REQUISITOS PRINCIPALES: Figurar en el Informe de la Comisión Valech, o ser hija, hijo, nieta o nieto a quien se traspasa el beneficio; Estudiar en una institución con reconocimiento oficial; Para cursos superiores y traspasos: institución acreditada al 31 de diciembre de 2026; Traspaso en Medicina, Odontología o Pedagogía: carrera acreditada o en proceso al 31 de enero de 2027.
LÍMITES: Los documentos se cargan en el sitio del FUAS en las fechas que fija el Mineduc.
DOCUMENTOS REQUERIDOS: Titulares: ver la lista de la ficha. Traspaso: certificado de nacimiento, cédula por ambos lados, licencia de enseñanza media legalizada, comprobante de matrícula, carta de aceptación (anexo 5) y formulario de traspaso ante notario; si el titular es abuela o abuelo, certificado de nacimiento del padre o la madre. Si el titular falleció se agregan otros documentos, según el caso.
FUENTE OFICIAL: https://www.chileatiende.gob.cl/fichas/2278 (revisada el 22/12/2026).', 'Titular: matrícula y arancel completos. Traspaso: arancel de referencia, o hasta $1.150.000 o $600.000 según la institución.', 'DESCONOCIDA', NULL, '2026-10-01', '2026-11-06', 'https://www.chileatiende.gob.cl/fichas/2278', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, NULL, NULL, false, false);
CREATE TEMP TABLE d26 (public_id uuid, documento text) ON COMMIT DROP;
INSERT INTO d26 VALUES
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'Registro Social de Hogares actualizado (cartola)'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'Certificado o registro de calidad indígena emitido por Conadi'),
  ('b9713b73-ce4a-5cd2-9f07-51b5035f7f94', 'Registro Social de Hogares actualizado (cartola)'),
  ('9675354d-114b-5a24-9a43-d9409d0cc6c8', 'Registro Social de Hogares actualizado (cartola)'),
  ('e4119a1e-95b0-53fa-a937-2d4b8f67c2af', 'Registro Social de Hogares actualizado (cartola)'),
  ('f34ce858-5ae1-5ba4-9da2-848c2163af7f', 'Registro Social de Hogares actualizado (cartola)'),
  ('bcc381c1-c70e-5243-af4a-f883607ef336', 'Titular: formulario de aceptación del beneficio de la Ley 19.992 (anexo 4)'),
  ('bcc381c1-c70e-5243-af4a-f883607ef336', 'Titular: fotocopia de la cédula de identidad'),
  ('bcc381c1-c70e-5243-af4a-f883607ef336', 'Titular: licencia de enseñanza media o fotocopia legalizada'),
  ('bcc381c1-c70e-5243-af4a-f883607ef336', 'Titular: comprobante de matrícula con la carrera y el arancel del año');
CREATE TEMP TABLE r26 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r26 VALUES
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'XV'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'I'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'II'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'III'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'V'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'VII'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'VIII'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'XVI'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'IX'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'XIV'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'X'),
  ('ec08efa1-e1b1-5f39-bce9-a41ca0b74859', 'XII'),
  ('b9713b73-ce4a-5cd2-9f07-51b5035f7f94', 'XI'),
  ('9675354d-114b-5a24-9a43-d9409d0cc6c8', 'XI'),
  ('e4119a1e-95b0-53fa-a937-2d4b8f67c2af', 'XII'),
  ('c7e4ff66-5e49-5306-af43-89a19c6c7dc4', 'XV'),
  ('f34ce858-5ae1-5ba4-9da2-848c2163af7f', 'V');
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n26 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 13 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 13. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r26 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 17 THEN RAISE EXCEPTION 'Guardia de regiones: % de 17. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n26 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq')));
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, CASE WHEN x.importe IS NOT NULL THEN 'ANUAL' END,
  x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n26 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n26 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, true FROM d26 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r26 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_agregadas_lote26_20261222 AS SELECT public_id FROM n26;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote26_20261222 USING (public_id);
  IF n <> 13 THEN RAISE EXCEPTION 'Guardia final: % de 13. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote26_20261222) AS agregadas, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
