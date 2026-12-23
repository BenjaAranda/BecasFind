-- SIMULACRO (termina en ROLLBACK).
-- Lote 35 · Agrega 24 becas municipales nuevas y reactiva 7 inactivas que una fuente de 2026 muestra vigentes. No borra fichas.
-- Pedido por Benja el 23/12/2026 («publica el PR 62 en producción, continua y reporta situacion actual»). Comparadas con las 792 fichas para no repetir.
-- Requiere el lote 34 y un pg_dump previo. Detalle: agregadas_lote35.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_corregidas_lote34_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 34. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote35_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 35 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i35 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i35 VALUES
  ('Municipalidad de Quinta de Tilcoco', 'IMP-4f8536de', 'Municipal'),
  ('Municipalidad de Ñuñoa', 'IMP-403be072', 'Municipal'),
  ('Municipalidad de Canete', 'IMP-d929d11b', 'Municipal'),
  ('Municipalidad de San Carlos', 'IMP-c661de94', 'Municipal'),
  ('Municipalidad de Ñiquén', 'IMP-84175a8f', 'Municipal'),
  ('Municipalidad de Coihueco', 'IMP-98ab2f5e', 'Municipal'),
  ('Municipalidad de Pemuco', 'IMP-1b6376ac', 'Municipal'),
  ('Municipalidad de Pinto', 'IMP-8e225141', 'Municipal'),
  ('Municipalidad de Quillón', 'IMP-a9daa826', 'Municipal'),
  ('Municipalidad de Coronel', 'IMP-fff03599', 'Municipal'),
  ('Municipalidad de Chillan', 'IMP-9d3384a9', 'Municipal'),
  ('Municipalidad de La Reina', 'IMP-5f4f441d', 'Municipal'),
  ('Municipalidad de Villarrica', 'IMP-6c290a62', 'Municipal'),
  ('Municipalidad de Castro', 'IMP-f1668395', 'Municipal'),
  ('Municipalidad de Hualaihué', 'IMP-e1b2f687', 'Municipal'),
  ('Municipalidad de Río Hurtado', 'IMP-930d5680', 'Municipal'),
  ('Municipalidad de Monte Patria', 'IMP-77cdc088', 'Municipal'),
  ('Municipalidad de Punta Arenas', 'IMP-63c5c8bb', 'Municipal');
CREATE TEMP TABLE n35 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n35 VALUES
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Municipalidad de Quinta de Tilcoco', 'Beca de Excelencia Académica', 'Beca al Mérito Académico Educación Superior', '$200.000 en una cuota única (valor 2026).', 'BENEFICIO: $200.000 en una cuota única (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Quinta de Tilcoco junto a tu grupo familiar, según el Registro Social de Hogares; Estar matriculado en un CFT, instituto profesional o universidad acreditada; Registro Social de Hogares de hasta 60%; Primer año: promedio de enseñanza media de 6,0 o más; Desde segundo año: promedio de 5,0 o más.
LÍMITES: Se entrega a un integrante por familia y no se puede recibir dos veces en el año. No pueden postular funcionarios municipales ni hijos de directivos. El segundo llamado de 2026 tuvo 130 cupos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.quintadetilcoco.cl/wp-content/uploads/2026/11/bases-beca-merito-academico-segundo-llamado-2026.pdf (revisada el 23/12/2026).', '$200.000 en una cuota única (valor 2026).', 'MONETARIA', 200000, 'UNICA', NULL, NULL, 'https://www.quintadetilcoco.cl/wp-content/uploads/2026/11/bases-beca-merito-academico-segundo-llamado-2026.pdf', 'Último proceso conocido: segundo llamado del 4 al 13 de noviembre de 2026, en sobre cerrado en la oficina de asistencialidad de la DIDECO. Hay dos entregas al año, en mayo y noviembre. Las fechas del próximo proceso no están publicadas.', 60, NULL, NULL, true, true),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'Municipalidad de Ñuñoa', 'Beca de Arancel', 'Beca Matrícula de Educación Superior Ñuñoa', 'Reembolso de la matrícula pagada, con un tope de 7 UTM en universidades, 5 UTM en institutos profesionales y 4 UTM en centros de formación técnica.', 'BENEFICIO: Reembolso de la matrícula pagada, con un tope de 7 UTM en universidades, 5 UTM en institutos profesionales y 4 UTM en centros de formación técnica.
REQUISITOS PRINCIPALES: Vivir de forma permanente en Ñuñoa; Ingresos familiares totales de hasta 25 UTM; Si egresaste de enseñanza media en 2025: promedio de 5,5 o más; Si ya cursas educación superior: promedio de 5,0 o más en el último año.
LÍMITES: Se paga con cheque a nombre del estudiante. Si después obtienes la gratuidad, debes devolver lo recibido.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.nunoa.cl/beca-matricula-educacion-superior-2026-postula-al-reembolso-de-tu-matricula-del-2-al-31-de-marzo/ (revisada el 23/12/2026).', 'Reembolso de la matrícula pagada, con un tope de 7 UTM en universidades, 5 UTM en institutos profesionales y 4 UTM en centros de formación técnica.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.nunoa.cl/beca-matricula-educacion-superior-2026-postula-al-reembolso-de-tu-matricula-del-2-al-31-de-marzo/', 'Último proceso conocido: del 2 al 31 de marzo de 2026, presencial y con citación pedida a ngonzalezp@nunoa.cl. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Municipalidad de Canete', 'Beca de Mantención', 'Beca Hogar Estudiantil Cañete', 'Alojamiento en el hogar municipal de Concepción para estudiantes de Cañete.', 'BENEFICIO: Alojamiento en el hogar municipal de Concepción para estudiantes de Cañete.
REQUISITOS PRINCIPALES: Vivir en Cañete y cursar educación superior en Concepción; Registro Social de Hogares de hasta 70%; Notas de 5,5 o más en el año anterior o en el último período aprobado.
LÍMITES: En 2026 el hogar de damas recibió postulaciones y renovaciones; el de varones, solo renovaciones.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://municanete.cl/v2/elementor-22059/ (revisada el 23/12/2026).', 'Alojamiento en el hogar municipal de Concepción para estudiantes de Cañete.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://municanete.cl/v2/elementor-22059/', 'Último proceso conocido: del 15 al 30 de enero de 2026, en sobre cerrado en la Oficina de Partes de la municipalidad. Las fechas del próximo proceso no están publicadas.', 70, NULL, NULL, true, true),
  ('136f21df-e291-5801-855c-adc125f4b1d0', 'Municipalidad de San Carlos', 'Beca de Excelencia Académica', 'Beca de Excelencia Académica San Carlos', '$45.000 mensuales durante diez meses (valor 2026).', 'BENEFICIO: $45.000 mensuales durante diez meses (valor 2026).
REQUISITOS PRINCIPALES: Nota de egreso de enseñanza media de 6,7 o más; Ser de la comuna de San Carlos; Tener matrícula vigente en el año; Registro Social de Hogares entre 40% y 70%.
LÍMITES: Es compatible con la gratuidad. La municipalidad pide además documentos académicos, sociales y económicos, que se suben a su plataforma.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/ (revisada el 23/12/2026).', '$45.000 mensuales durante diez meses (valor 2026).', 'MONETARIA', 45000, 'MENSUAL', NULL, NULL, 'https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/', 'Último proceso conocido: del 15 de enero al 15 de febrero de 2026, 100% en línea en munisancarlos.cl. Las fechas del próximo proceso no están publicadas.', 70, 6.7, NULL, true, false),
  ('5de45180-b07b-5c23-8bc3-e5766ff9b09e', 'Municipalidad de San Carlos', 'Beca de Mantención', 'Beca Escuelas Matrices San Carlos', '$45.000 mensuales durante diez meses, por el período de formación (valor 2026).', 'BENEFICIO: $45.000 mensuales durante diez meses, por el período de formación (valor 2026).
REQUISITOS PRINCIPALES: Estudiar en una escuela matriz; Ser de la comuna de San Carlos; Tener matrícula vigente en el año; Registro Social de Hogares entre 40% y 70%.
LÍMITES: La municipalidad pide además documentos académicos, sociales y económicos, que se suben a su plataforma.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/ (revisada el 23/12/2026).', '$45.000 mensuales durante diez meses, por el período de formación (valor 2026).', 'MONETARIA', 45000, 'MENSUAL', NULL, NULL, 'https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/', 'Último proceso conocido: del 15 de enero al 15 de febrero de 2026, 100% en línea en munisancarlos.cl. Las fechas del próximo proceso no están publicadas.', 70, NULL, NULL, true, true),
  ('331ae9dd-f59d-5dc6-bd9e-e36eeed8acc0', 'Municipalidad de San Carlos', 'Beca de Mantención', 'Beca Especial de Gratuidad San Carlos', '$25.000 mensuales durante diez meses (valor 2026).', 'BENEFICIO: $25.000 mensuales durante diez meses (valor 2026).
REQUISITOS PRINCIPALES: Tener la gratuidad; Ser de la comuna de San Carlos; Tener matrícula vigente en el año; Registro Social de Hogares entre 40% y 70%.
LÍMITES: La municipalidad pide además documentos académicos, sociales y económicos, que se suben a su plataforma.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/ (revisada el 23/12/2026).', '$25.000 mensuales durante diez meses (valor 2026).', 'MONETARIA', 25000, 'MENSUAL', NULL, NULL, 'https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/', 'Último proceso conocido: del 15 de enero al 15 de febrero de 2026, 100% en línea en munisancarlos.cl. Las fechas del próximo proceso no están publicadas.', 70, NULL, NULL, true, true),
  ('4d177b7e-252b-55a1-9cc8-45c83675cbb3', 'Municipalidad de San Carlos', 'Beca de Mantención', 'Residencia Universitaria Mixta en Concepción San Carlos', 'Alojamiento de lunes a viernes en Concepción.', 'BENEFICIO: Alojamiento de lunes a viernes en Concepción.
REQUISITOS PRINCIPALES: Estudiar en Concepción; Ser de la comuna de San Carlos; Tener matrícula vigente en el año; Registro Social de Hogares entre 40% y 70%.
LÍMITES: En 2026 tuvo ocho cupos. La municipalidad pide además documentos académicos, sociales y económicos, que se suben a su plataforma.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/ (revisada el 23/12/2026).', 'Alojamiento de lunes a viernes en Concepción.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://munisancarlos.cl/municipio-de-san-carlos-inicia-postulacion-a-becas-municipales-y-aumenta-su-presupuesto-en-mas-del-27/', 'Último proceso conocido: del 15 de enero al 15 de febrero de 2026, 100% en línea en munisancarlos.cl. Las fechas del próximo proceso no están publicadas.', 70, NULL, NULL, true, true),
  ('1162ec98-b561-53d0-b71b-901ad83d39b1', 'Municipalidad de San Carlos', 'Beca Cultural', 'Beca Arte y Cultura San Carlos', 'Aporte económico de libre disposición. La fuente no publica el monto.', 'BENEFICIO: Aporte económico de libre disposición. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Continuar estudios superiores; Destacar en el área artística o cultural; Ser de la comuna de San Carlos.
LÍMITES: La fuente no publica cupos ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte económico de libre disposición. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en becas@sancarlos.cl o al 42 225 9627. La postulación es presencial.', NULL, NULL, NULL, true, true),
  ('fc6cff90-9afc-5237-815a-d7a46b82ea37', 'Municipalidad de Ñiquén', 'Beca de Mantención', 'Beca Municipal de Educación Superior Ñiquén', 'Aporte económico. La fuente no publica el monto.', 'BENEFICIO: Aporte económico. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Vivir en Ñiquén; Continuar estudios en educación superior.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte económico. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la DIDECO, Estado 188, San Gregorio, teléfono (42) 297 2983.', NULL, NULL, NULL, true, true),
  ('695eb6a3-1d8c-5bee-ae1d-ca8cf007f0c7', 'Municipalidad de Coihueco', 'Beca de Mantención', 'Beca Municipal de Educación Superior Coihueco', 'Aporte para alimentación, transporte o residencia. La fuente no publica el monto.', 'BENEFICIO: Aporte para alimentación, transporte o residencia. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Continuar estudios superiores.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte para alimentación, transporte o residencia. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en el 42 247 1002, anexo 232. Se postula en un portal habilitado por la municipalidad.', NULL, NULL, NULL, true, true),
  ('b39fa4be-e27f-5c48-af26-4c88a8e1b254', 'Municipalidad de Coihueco', 'Beca de Movilidad', 'Beca de Transporte Coihueco', 'Aporte para gastos de transporte. La fuente no publica el monto.', 'BENEFICIO: Aporte para gastos de transporte. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar una carrera de educación superior; Vivir en Coihueco o haberte cambiado de región para estudiar.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte para gastos de transporte. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en el 42 247 1002, anexo 232. Se postula en un portal habilitado por la municipalidad.', NULL, NULL, NULL, true, true),
  ('094f96ad-619e-5ae1-95d4-02d5f49f8e3b', 'Municipalidad de Coihueco', 'Beca de Excelencia Académica', 'Beca Puntaje PAES Destacado Coihueco', 'Aporte económico. La fuente no publica el monto.', 'BENEFICIO: Aporte económico. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Haber obtenido un puntaje destacado en la PAES; Ingresar a la educación superior.
LÍMITES: La fuente no dice qué puntaje se considera destacado.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte económico. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en el 42 247 1002, anexo 232. Se postula en un portal habilitado por la municipalidad.', NULL, NULL, NULL, true, false),
  ('d387be9f-6a49-5dbc-880e-da6af3be9cd3', 'Municipalidad de Pemuco', 'Beca de Movilidad', 'Beca Municipal de Transporte Pemuco', 'Aporte para gastos de transporte. La fuente no publica el monto.', 'BENEFICIO: Aporte para gastos de transporte. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar una carrera de educación superior; Haber egresado del liceo Tomás Herrera Vega.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte para gastos de transporte. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en becamunicipal@munipemuco.cl o al 42 225 9520.', NULL, NULL, NULL, true, true),
  ('7451e342-05be-58ec-ae2b-a201e79e87fe', 'Municipalidad de Pinto', 'Beca de Movilidad', 'Beca Municipal de Transporte Pinto', 'Aporte para gastos de transporte. La fuente no publica el monto.', 'BENEFICIO: Aporte para gastos de transporte. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar una carrera de educación superior.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte para gastos de transporte. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la DIDECO, Ernesto Riquelme 269, teléfono 42 283 4012. El formulario se retira ahí y la postulación es presencial.', NULL, NULL, NULL, true, true),
  ('f7eb06c1-6274-5e9b-9961-0b57364059cf', 'Municipalidad de Quillón', 'Beca de Mantención', 'Beca Municipal de Educación Superior Quillón', 'Aporte económico. La fuente no publica el monto.', 'BENEFICIO: Aporte económico. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Vivir en Quillón; Cursar estudios superiores.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte económico. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la DIDECO, El Roble 299, primer piso, teléfono 42 220 6600.', NULL, NULL, NULL, true, true),
  ('ce22cfae-399f-5995-82d9-0eacb812c969', 'Municipalidad de Coronel', 'Beca de Movilidad', 'Beca Municipal de Subvención de Pasajes Coronel', 'Ayuda para pagar la locomoción. La fuente no publica el monto.', 'BENEFICIO: Ayuda para pagar la locomoción. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de una familia vulnerable de Coronel.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Ayuda para pagar la locomoción. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la Oficina de Becas de la DIDECO, Bannen 70, primer piso.', NULL, NULL, NULL, true, true),
  ('fae64d75-338e-5cbf-ac89-2be0142a9437', 'Municipalidad de Chillan', 'Beca Cultural', 'Beca Arte, Cultura y Deporte Chillán', 'Aporte económico. La fuente no publica el monto.', 'BENEFICIO: Aporte económico. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar estudios superiores; Destacar en actividades artísticas, culturales o deportivas.
LÍMITES: Es distinta de la beca municipal por rendimiento académico. La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf (revisada el 23/12/2026).', 'Aporte económico. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://direcciones.ucsc.cl/content/uploads/sites/35/2026/01/Becas-Municipales-2026.pdf', 'La beca aparece en la lista de becas municipales de 2026. Las fechas no están publicadas; consulta en la OMAJ, Arauco 983, de lunes a viernes de 8:30 a 14:00, teléfono 42 283 2842.', NULL, NULL, NULL, true, true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Municipalidad de La Reina', 'Beca de Mantención', 'Beca Municipal para Estudiantes de Enseñanza Superior La Reina', 'Aporte en dinero de libre disposición, una vez al año. La fuente no publica el monto.', 'BENEFICIO: Aporte en dinero de libre disposición, una vez al año. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Vivir en La Reina; Ser alumno regular de educación superior; Promedio de 5,0 o más en el último año cursado; Tener el Registro Social de Hogares vigente en tu dirección actual; Acreditar la situación social y económica de tu grupo familiar.
LÍMITES: Se considera un Registro Social de Hogares de hasta 60%, pero superarlo no te deja fuera.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://lareina.cl/beca-municipal-2026/ (revisada el 23/12/2026).', 'Aporte en dinero de libre disposición, una vez al año. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://lareina.cl/beca-municipal-2026/', 'Último proceso conocido: del 2 al 20 de marzo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('e42f4fb0-0ba9-5ed6-8ee3-4acd10ac68c3', 'Municipalidad de Villarrica', 'Beca de Mantención', 'Beca Municipal de Educación Superior Villarrica', 'Aporte único de $150.000 de libre disposición (valor 2026).', 'BENEFICIO: Aporte único de $150.000 de libre disposición (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Villarrica; Cursar segundo año o más de educación superior o de una escuela matriz; Tener el Registro Social de Hogares vigente en la comuna.
LÍMITES: En 2026 hubo 346 postulaciones y 200 estudiantes seleccionados.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.munivillarrica.cl/oficina-de-becas/ ; https://www.vadmedia.cl/2026/07/24/municipalidad-de-villarrica-compartio-desayuno-con-estudiantes-beneficiados-con-la-beca-municipal-de-educacion-superior-2026/ ; https://regionesnoticias.cl/la-araucania/2025/03/26/en-abril-se-abren-postulaciones-a-beca-municipal-de-educacion-superior-en-villarrica/54015 (revisada el 23/12/2026).', 'Aporte único de $150.000 de libre disposición (valor 2026).', 'MONETARIA', 150000, 'UNICA', NULL, NULL, 'https://www.munivillarrica.cl/oficina-de-becas/', 'Se postula una vez al año. En 2025 fue del 1 al 30 de abril, en la Oficina de Becas o por correo. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'Municipalidad de Castro', 'Beca de Mantención', 'Beca de Educación Superior Concejo Municipal de Castro', 'Aporte económico. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser de la comuna de Castro; Primer año: promedio de egreso de enseñanza media de 5,5 o más; Desde segundo año: promedio anual de 5,0 o más; Cursar una carrera de al menos ocho semestres; Tener el Registro Social de Hogares actualizado.
LÍMITES: Puede postular otra persona por ti con un poder simple. Solo se reciben postulaciones completas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://elinsular.cl/2026/05/30/comienzan-las-postulaciones-a-la-beca-de-educacion-superior-concejo-municipal-de-castro-2026/ (revisada el 23/12/2026).', 'Aporte económico. La fuente de 2026 no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://elinsular.cl/2026/05/30/comienzan-las-postulaciones-a-la-beca-de-educacion-superior-concejo-municipal-de-castro-2026/', 'Último proceso conocido: del 1 al 13 de junio de 2026, presencial en la Dirección Social Comunal. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('5614ca50-7051-5a80-86ae-55c5a4bf46ba', 'Municipalidad de Hualaihué', 'Beca de Mantención', 'Beca Municipal Hijos e Hijas de Hualaihué', '$300.000 por estudiante (valor 2026).', 'BENEFICIO: $300.000 por estudiante (valor 2026).
REQUISITOS PRINCIPALES: Ser de la comuna de Hualaihué; Comenzar la educación superior.
LÍMITES: En 2026 la recibieron 82 estudiantes. La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://elhuemul.cl/2026/03/09/82-estudiantes-de-hualaihue-recibieron-beca-municipal-de-300-mil-pesos-en-innedita-iniciativa-de-apoyo-a-la-educacion-superior/ (revisada el 23/12/2026).', '$300.000 por estudiante (valor 2026).', 'MONETARIA', 300000, 'UNICA', NULL, NULL, 'https://elhuemul.cl/2026/03/09/82-estudiantes-de-hualaihue-recibieron-beca-municipal-de-300-mil-pesos-en-innedita-iniciativa-de-apoyo-a-la-educacion-superior/', 'Se entregó por primera vez en marzo de 2026. Las fechas de postulación no están publicadas; consulta en la municipalidad.', NULL, NULL, NULL, true, false),
  ('2b6f2869-31b9-5fe8-9664-7234d806a0cf', 'Municipalidad de Río Hurtado', 'Beca de Mantención', 'Beca Municipal de Educación Superior Río Hurtado', 'Aporte económico. La fuente no publica el monto.', 'BENEFICIO: Aporte económico. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser de la comuna de Río Hurtado; Cursar educación superior.
LÍMITES: La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://radiorutanorte.cl/noticias/rio-hurtado-inicia-transferencia-de-beca-municipal-para-educacion-superior (revisada el 23/12/2026).', 'Aporte económico. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://radiorutanorte.cl/noticias/rio-hurtado-inicia-transferencia-de-beca-municipal-para-educacion-superior', 'En 2026 se comenzó a pagar en junio. Las fechas de postulación no están publicadas; consulta en la municipalidad.', NULL, NULL, NULL, true, true),
  ('1827d56e-90b5-5758-bdf8-de5bfff765ad', 'Municipalidad de Monte Patria', 'Beca de Mantención', 'Hogar Universitario Limarí', 'Alojamiento y alimentación en La Serena.', 'BENEFICIO: Alojamiento y alimentación en La Serena.
REQUISITOS PRINCIPALES: Venir de una comuna rural, como Monte Patria, Punitaqui, Río Hurtado, Canela o Alto del Carmen; Cursar educación superior en La Serena.
LÍMITES: Lo administra la Municipalidad de Monte Patria. En 2026 recibió a 85 estudiantes.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://laserenaonline.cl/2026/03/01/mas-de-80-estudiantes-alberga-el-hogar-universitario-limari-en-la-serena/ (revisada el 23/12/2026).', 'Alojamiento y alimentación en La Serena.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://laserenaonline.cl/2026/03/01/mas-de-80-estudiantes-alberga-el-hogar-universitario-limari-en-la-serena/', 'En 2026 comenzó a recibir estudiantes en marzo. Las fechas de postulación no están publicadas; consulta en la municipalidad de tu comuna.', NULL, NULL, NULL, true, true),
  ('edfe6fbf-13ea-5a39-b63a-f001f7cc50ed', 'Municipalidad de Punta Arenas', 'Beca de Mantención', 'Beca SIPEE Punta Arenas y Universidad de Chile', '$1.500.000 al año, en diez cuotas mensuales, por hasta cinco años.', 'BENEFICIO: $1.500.000 al año, en diez cuotas mensuales, por hasta cinco años.
REQUISITOS PRINCIPALES: Haber estudiado en un establecimiento público de Punta Arenas; Promedio de 5,5 o más; Pertenecer a la población más vulnerable de la comuna; Haber rendido la PAES del año en que postulas; Ingresar a la Universidad de Chile por el sistema SIPEE.
LÍMITES: En mayo de 2026 quedaban nueve cupos. La fuente no publica documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://elmagallanico.com/2026/05/05/estudiante-de-punta-arenas-recibio-beca-sipee/ (revisada el 23/12/2026).', '$1.500.000 al año, en diez cuotas mensuales, por hasta cinco años.', 'MONETARIA', 1500000, 'ANUAL', NULL, NULL, 'https://elmagallanico.com/2026/05/05/estudiante-de-punta-arenas-recibio-beca-sipee/', 'Se postula al ingresar a la Universidad de Chile por la vía SIPEE. La fuente no publica días exactos; consulta en la DIDECO de Punta Arenas.', NULL, NULL, NULL, true, false);
CREATE TEMP TABLE d35 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d35 VALUES
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Ficha de postulación', true),
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Carta de solicitud', true),
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Copia de la cédula de identidad', true),
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Certificado de alumno regular', true),
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Certificado de notas anual, o de notas de enseñanza media si estás en primer año', true),
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'Certificado de nacimiento de tu hijo, si corresponde', false),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'Formulario de inscripción', true),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'Identificación del postulante y de su grupo familiar', true),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'Informe social y documentos que acrediten los ingresos familiares', true),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'Boleta original del pago de la matrícula del año', true),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'Certificado de notas original', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Ficha de postulación', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Carta de compromiso firmada', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Comprobante de matrícula del año', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Fotocopia de la cédula de identidad', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Certificado de notas del año anterior o del último período aprobado', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Liquidación de sueldo o colilla de pensión de diciembre, o declaración de gastos', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Horario de clases', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Registro Social de Hogares', true),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Certificado de nacimiento de tu hijo, si corresponde', false),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Certificado de alumno regular de tu hermano, si corresponde', false),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'Certificado médico de un familiar con enfermedad grave, si corresponde', false),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Fotocopia de la cédula de identidad', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Certificado de notas del último año cursado', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Certificado de alumno regular del año', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Cartola del Registro Social de Hogares', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Certificado de residencia de la junta de vecinos', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Documentos de identificación de todo el grupo familiar', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Documentos de ingresos de la familia de los últimos tres meses', true),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'Certificados de enfermedad, discapacidad u otra situación especial, si corresponde', false),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'Formulario único de postulación municipal', true),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'Certificado de alumno regular', true),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'Documentos de la situación laboral del grupo familiar', true),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'Fotocopia de la Cuenta RUT o libreta de ahorro del postulante', true),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'Certificados de situaciones de vulnerabilidad, si corresponde', false);
CREATE TEMP TABLE r35 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r35 VALUES
  ('91b4fddd-10ec-5808-b7ca-c3b61e7f291e', 'VI'),
  ('ba67c535-2a7f-516b-893b-776517cd9410', 'RM'),
  ('bec94d84-db39-5609-b6e9-f6ff02e14b86', 'VIII'),
  ('136f21df-e291-5801-855c-adc125f4b1d0', 'XVI'),
  ('5de45180-b07b-5c23-8bc3-e5766ff9b09e', 'XVI'),
  ('331ae9dd-f59d-5dc6-bd9e-e36eeed8acc0', 'XVI'),
  ('4d177b7e-252b-55a1-9cc8-45c83675cbb3', 'XVI'),
  ('1162ec98-b561-53d0-b71b-901ad83d39b1', 'XVI'),
  ('fc6cff90-9afc-5237-815a-d7a46b82ea37', 'XVI'),
  ('695eb6a3-1d8c-5bee-ae1d-ca8cf007f0c7', 'XVI'),
  ('b39fa4be-e27f-5c48-af26-4c88a8e1b254', 'XVI'),
  ('094f96ad-619e-5ae1-95d4-02d5f49f8e3b', 'XVI'),
  ('d387be9f-6a49-5dbc-880e-da6af3be9cd3', 'XVI'),
  ('7451e342-05be-58ec-ae2b-a201e79e87fe', 'XVI'),
  ('f7eb06c1-6274-5e9b-9961-0b57364059cf', 'XVI'),
  ('ce22cfae-399f-5995-82d9-0eacb812c969', 'VIII'),
  ('fae64d75-338e-5cbf-ac89-2be0142a9437', 'XVI'),
  ('7080de0d-1342-5fb0-8931-3898746b80d8', 'RM'),
  ('e42f4fb0-0ba9-5ed6-8ee3-4acd10ac68c3', 'IX'),
  ('a51659e7-e6d2-523f-b7d8-b56b973bcedf', 'X'),
  ('5614ca50-7051-5a80-86ae-55c5a4bf46ba', 'X'),
  ('2b6f2869-31b9-5fe8-9664-7234d806a0cf', 'IV'),
  ('1827d56e-90b5-5758-bdf8-de5bfff765ad', 'IV'),
  ('1827d56e-90b5-5758-bdf8-de5bfff765ad', 'III'),
  ('edfe6fbf-13ea-5a39-b63a-f001f7cc50ed', 'XII');
CREATE TEMP TABLE x35 (public_id uuid PRIMARY KEY, monto text, larga text, url text, periodo text, md5_antes text) ON COMMIT DROP;
INSERT INTO x35 VALUES
  ('e825b39c-c393-4952-aaa0-4c36120da38d', 'Aporte económico. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de Antofagasta; Registro Social de Hogares de hasta 70%; Promedio de 6,0 o más en el año anterior.
LÍMITES: También hay líneas por discapacidad, deporte, arte y cultura, con sus propios requisitos. Los documentos se suben en PDF.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'https://www.municipalidaddeantofagasta.cl/index.php/noticias/4678-becas-municipales-2026-alcanzan-cifra-historica-de-postulaciones-y-amplian-cobertura-a-cerca-de-3-mil-estudiantes', 'Último proceso conocido: del 22 de septiembre al 5 de octubre de 2026, en línea o en la DIDECO. Los resultados se publican en febrero de 2027. Las fechas del próximo proceso no están publicadas.', '9316f815b76b1d88567cd213b747bead'),
  ('56c64afc-2bed-48b1-8354-d536bcbeef39', 'Aporte económico por excelencia académica. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico por excelencia académica. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Vivir en Calbuco; Si vienes de enseñanza media: promedio de 6,0 o más, de primero a cuarto medio; Si ya estudias: promedio de 5,0 o más y todos los ramos del último semestre aprobados; Estar matriculado en una carrera de al menos dos años, con clases presenciales de lunes a viernes.
LÍMITES: La municipalidad la llama Beca Excelencia Académica.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'https://www.municipalidadcalbuco.cl/?page_id=58411', 'Último proceso conocido: hasta el 15 de marzo de 2026, en línea en el sitio de la municipalidad. Las fechas del próximo proceso no están publicadas.', '1ae3fcefecdeb1cde34c0523d7d07e22'),
  ('4f7fa0dd-0c21-4d29-9580-7aa4701eed98', 'Aporte económico municipal. La fuente de 2026 no publica el monto por estudiante.', 'BENEFICIO: Aporte económico municipal. La fuente de 2026 no publica el monto por estudiante.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de Parral.
LÍMITES: En octubre de 2026 se entregaron 281 becas, en las líneas Nivel Superior, Especial, Deportiva y CFT. La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'https://elmauleinforma.cl/municipalidad-de-parral-entrega-281-becas-a-estudiantes-de-la-educacion-superior/', 'Las becas de 2026 se entregaron en octubre. Las fechas de postulación no están publicadas; consulta en la Oficina Comunal de Becas, DIDECO, San Martín 727.', 'e5483a6ef12e088359fb0a67266e94b5'),
  ('141e3bc2-0962-4b38-8346-f90376d92bef', 'Aporte municipal para pagar parte del arancel. La fuente no publica el monto.', 'BENEFICIO: Aporte municipal para pagar parte del arancel. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior, de primer año o de un curso superior; No tener gratuidad; Tener el Registro Social de Hogares vigente en Puente Alto.
LÍMITES: La municipalidad la llamó Aporte Municipal de Educación Superior 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'https://www.portalpuentealto.cl/puente-alto-abre-postulaciones-para-apoyo-en-el-pago-de-arancel/', 'Último proceso conocido: del 26 al 30 de enero de 2026, en línea en mpuentealto.cl. Las fechas del próximo proceso no están publicadas.', 'c1656b2a6cf603a7c3effa8cd3e187b4'),
  ('2d68ba2f-e660-4f8f-8816-95a725271b2b', 'Aporte económico para gastos de educación superior. La fuente de 2026 no publica el monto por estudiante.', 'BENEFICIO: Aporte económico para gastos de educación superior. La fuente de 2026 no publica el monto por estudiante.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de Santa Cruz.
LÍMITES: La municipalidad la llama Beca Concejo Municipal. En 2026 la recibieron 420 estudiantes. La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'https://portal.maniafm.cl/actualidad/santa-cruz-entrega-becas-municipales-a-420-estudiantes-universitarios/', 'Se entregó en 2026. Las fechas de postulación no están publicadas; consulta en la DIDECO de Santa Cruz.', '1f78ea661f205eb8f9513d78eb49a28d'),
  ('d4bfeb79-7b05-45ad-9915-f0bfd75940bc', 'Aporte para gastos como transporte y alimentación. La fuente no publica el monto.', 'BENEFICIO: Aporte para gastos como transporte y alimentación. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de Olivar.
LÍMITES: En mayo de 2026 la recibieron 105 estudiantes. La fuente no publica promedio, tramo ni documentos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'https://www.elrancaguino.cl/2026/05/28/olivar-entrego-105-becas-de-educacion-superior/', 'Las becas de 2026 se entregaron en mayo. Las fechas de postulación no están publicadas; consulta en la municipalidad.', '7cfda8abcb78bc24d4d0a069ae20ee5a'),
  ('2f5f3383-e3df-42ea-9705-757b0c56a15f', 'Incentivo económico. La fuente de 2026 no publica el monto.', 'BENEFICIO: Incentivo económico. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de Paredones; Tener dificultades socioeconómicas.
LÍMITES: El decreto 4070 de agosto de 2026 aprobó el reglamento de la Beca Municipal Enseñanza Superior 2026. El promedio, el tramo y los documentos están en ese reglamento y en el formulario, enlazados en la página de la municipalidad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'https://www.comunaparedones.cl/index.php/noticias/457-beca-municipal-educacion-superior-2026', 'El proceso de 2026 se publicó el 19 de agosto. Las fechas de postulación no están en la página; consulta en la DIDECO de Paredones.', '4a557834e4a29fc9229a73b4e33373cb');
CREATE TEMP TABLE xd35 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO xd35 VALUES
  ('e825b39c-c393-4952-aaa0-4c36120da38d', 'Certificado anual de notas del año anterior', true),
  ('e825b39c-c393-4952-aaa0-4c36120da38d', 'Certificado de alumno regular del año, emitido en el segundo semestre', true),
  ('e825b39c-c393-4952-aaa0-4c36120da38d', 'Registro Social de Hogares', true),
  ('e825b39c-c393-4952-aaa0-4c36120da38d', 'Fotocopia de la cédula de identidad vigente del postulante y del apoderado', true),
  ('141e3bc2-0962-4b38-8346-f90376d92bef', 'Certificado de matrícula o contrato de la institución para el año', true);
CREATE TEMP TABLE xr35 (public_id uuid, rsh integer) ON COMMIT DROP;
INSERT INTO xr35 VALUES
  ('e825b39c-c393-4952-aaa0-4c36120da38d', 70);
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: sin la nota interna «TRAZABILIDAD EDITORIAL:», que la base conserva.
  SELECT count(*) INTO n FROM becas b JOIN x35 x USING (public_id) WHERE NOT b.estado_activa AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga,''),'(?i)\s*TRAZABILIDAD EDITORIAL:.*$','')) = x.md5_antes;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de reactivadas: % de 7. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) JOIN x35 USING (public_id);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: % ya existen. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM requisitos_perfil r JOIN becas b USING (id_beca) JOIN xr35 USING (public_id) WHERE r.rsh_maximo_porcentaje IS NULL;
  IF n <> 1 THEN RAISE EXCEPTION 'Guardia de RSH: % de 1. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote35_20261223 AS SELECT x.nombre FROM i35 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i35 x JOIN instituciones_agregadas_lote35_20261223 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n35 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 24 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 24. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r35 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 25 THEN RAISE EXCEPTION 'Guardia de regiones: % de 25. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n35 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n35 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n35 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d35 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r35 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_reactivadas_lote35_20261223 AS SELECT b.public_id, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial, b.periodo_postulacion, b.fecha_inicio_postulacion, b.fecha_cierre_postulacion, b.estado_activa, b.convocatoria_anual FROM becas b JOIN x35 USING (public_id);
CREATE TABLE requisitos_respaldo_lote35_20261223 AS SELECT r.id_requisito, r.rsh_maximo_porcentaje FROM requisitos_perfil r JOIN becas b USING (id_beca) JOIN xr35 USING (public_id);
UPDATE becas b SET version = b.version + 1, descripcion_corta = x.monto, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url, periodo_postulacion = x.periodo, estado_activa = true, convocatoria_anual = true, fecha_inicio_postulacion = NULL, fecha_cierre_postulacion = NULL FROM x35 x WHERE b.public_id = x.public_id;
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh FROM becas b JOIN xr35 x USING (public_id) WHERE r.id_beca = b.id_beca;
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM xd35 d JOIN becas b USING (public_id);
CREATE TABLE becas_agregadas_lote35_20261223 AS SELECT public_id FROM n35;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote35_20261223 USING (public_id);
  IF n <> 24 THEN RAISE EXCEPTION 'Guardia final: % de 24. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote35_20261223) AS agregadas, (SELECT count(*) FROM becas_reactivadas_lote35_20261223) AS reactivadas, (SELECT count(*) FROM instituciones_agregadas_lote35_20261223) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
