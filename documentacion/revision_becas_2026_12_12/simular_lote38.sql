-- SIMULACRO (termina en ROLLBACK).
-- Lote 38 · Agrega 7 becas nuevas (seis municipales y una del SENADIS) y reactiva 11 que una fuente de 2025 o 2026 muestra vigentes. No borra fichas.
-- Pedido por Benja el 23/12/2026 («publica el PR 65 en producción, API y web y continua»). Comparadas con las 841 fichas para no repetir.
-- Requiere el lote 37 y un pg_dump previo. Detalle: agregadas_lote38.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote37_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 37. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote38_20261224') IS NOT NULL THEN RAISE EXCEPTION 'El lote 38 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i38 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i38 VALUES
  ('Municipalidad de Lago Ranco', 'IMP-12d9f63b', 'Municipal'),
  ('Servicio Nacional de la Discapacidad (SENADIS)', 'IMP-cc143d56', 'Organismo Gubernamental'),
  ('Municipalidad de Queilen', 'IMP-8e3c0d3d', 'Municipal'),
  ('Municipalidad de Pica', 'IMP-976219b5', 'Municipal'),
  ('Municipalidad de Fresia', 'IMP-a07804df', 'Municipal'),
  ('Municipalidad de Chimbarongo', 'IMP-ee2f38e7', 'Municipal'),
  ('Municipalidad de Padre Hurtado', 'IMP-b4432da4', 'Municipal');
CREATE TEMP TABLE n38 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n38 VALUES
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Municipalidad de Lago Ranco', 'Beca de Mantención', 'Beca Municipal de Educación Superior Lago Ranco', '$40.250 al mes durante 10 meses, de marzo a diciembre (valor 2026).', 'BENEFICIO: $40.250 al mes durante 10 meses, de marzo a diciembre (valor 2026).
REQUISITOS PRINCIPALES: Registro Social de Hogares de hasta 70%; Si entras a primer año, promedio de 4.º medio de 6,0 o más; Si ya estudias, promedio de 4,5 o más en el último año; Estar matriculado en educación superior.
LÍMITES: El 6,0 es la nota de 4.º medio, no el promedio de toda la enseñanza media. Quien perdió el beneficio no puede volver a postular.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.municipalidadlagoranco.cl/web/becas-municipales/ (revisada el 24/12/2026).', '$40.250 al mes durante 10 meses, de marzo a diciembre (valor 2026).', 'MONETARIA', 40250, 'MENSUAL', NULL, NULL, 'https://www.municipalidadlagoranco.cl/web/becas-municipales/', 'Último proceso conocido: del 15 de enero al 15 de marzo de 2026, en línea. La renovación del segundo semestre fue del 1 al 31 de agosto. Las fechas del próximo proceso no están publicadas. Consultas en beca@municipalidadlagoranco.cl.', 70, NULL, NULL, true, true),
  ('754965c0-2900-5703-942a-c840cf82df4d', 'Servicio Nacional de la Discapacidad (SENADIS)', 'Beca de Mantención', 'Programa de Apoyo para Estudiantes con Discapacidad de Educación Superior', 'Hasta $3.135.000 al año para un asistente personal o intérprete de lengua de señas, y hasta $1.000.000 para materiales de apoyo (valores 2026).', 'BENEFICIO: Hasta $3.135.000 al año para un asistente personal o intérprete de lengua de señas, y hasta $1.000.000 para materiales de apoyo (valores 2026).
REQUISITOS PRINCIPALES: Ser estudiante con discapacidad; Si postulas por primera vez, entrar por primera vez a la educación superior; Si renuevas, hacerlo solo por servicios de apoyo.
LÍMITES: Puedes pedir servicios de apoyo, hasta tres materiales de apoyo o una combinación de ambos. No cubre pasajes, alimentación ni arancel. Es distinta de la beca del Ministerio de Educación para estudiantes en situación de discapacidad.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.senadis.gob.cl/region/tarapaca/d/noticias/9716/revisa-las-bases-de-la-beca-senadis-para-estudiantes-con-discapacidad-de-educacion-superior (revisada el 24/12/2026).', 'Hasta $3.135.000 al año para un asistente personal o intérprete de lengua de señas, y hasta $1.000.000 para materiales de apoyo (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.senadis.gob.cl/region/tarapaca/d/noticias/9716/revisa-las-bases-de-la-beca-senadis-para-estudiantes-con-discapacidad-de-educacion-superior', 'Último proceso conocido: del 20 de enero al 6 de febrero de 2026, en fondos.gob.cl. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('d807b168-e462-5764-82ae-bd0fa57223b2', 'Municipalidad de Queilen', 'Beca de Mantención', 'Beca Municipal de Educación Superior Queilen', '$150.000 al año, en un solo pago (valor 2026).', 'BENEFICIO: $150.000 al año, en un solo pago (valor 2026).
REQUISITOS PRINCIPALES: Vivir de forma permanente en Queilen, según el Registro Social de Hogares; Registro Social de Hogares de hasta 70%; Estar matriculado en una universidad, instituto profesional o CFT.
LÍMITES: Es de libre disposición. Las bases y los formularios se descargan desde el aviso municipal o se retiran en la DIDECO; ahí está la lista completa de antecedentes.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://muniqueilen.cl/2026/09/10/apertura-del-proceso-de-postulacion-a-la-beca-municipal-de-educacion-superior-2026/ (revisada el 24/12/2026).', '$150.000 al año, en un solo pago (valor 2026).', 'MONETARIA', 150000, 'ANUAL', NULL, NULL, 'https://muniqueilen.cl/2026/09/10/apertura-del-proceso-de-postulacion-a-la-beca-municipal-de-educacion-superior-2026/', 'Último proceso conocido: del 1 al 30 de septiembre de 2026, en sobre cerrado en la Oficina de Partes de la municipalidad. Las fechas del próximo proceso no están publicadas.', 70, NULL, NULL, true, true),
  ('ec9a33d5-56c6-515e-82f2-3cb4bf9d01f9', 'Municipalidad de Pica', 'Beca de Excelencia Académica', 'Beca Municipal de Educación Superior Pica', '$200.000 por estudiante de educación superior (valor 2026).', 'BENEFICIO: $200.000 por estudiante de educación superior (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Pica; Tener buen rendimiento académico; la fuente no publica la nota mínima.
LÍMITES: En 2026 la recibieron 36 estudiantes de educación superior. También hay montos menores para enseñanza básica, media y especial.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://radiolagar.cl/2026/07/29/%F0%9D%98%BD%F0%9D%99%9A%F0%9D%99%98%F0%9D%99%96%F0%9D%99%A8-%F0%9D%99%88%F0%9D%99%AA%F0%9D%99%A3%F0%9D%99%9E%F0%9D%99%98%F0%9D%99%9E%F0%9D%99%A5%F0%9D%99%96%F0%9D%99%A1%F0%9D%99%9A%F0%9D%99%A8/ (revisada el 24/12/2026).', '$200.000 por estudiante de educación superior (valor 2026).', 'MONETARIA', 200000, 'ANUAL', NULL, NULL, 'https://radiolagar.cl/2026/07/29/%F0%9D%98%BD%F0%9D%99%9A%F0%9D%99%98%F0%9D%99%96%F0%9D%99%A8-%F0%9D%99%88%F0%9D%99%AA%F0%9D%99%A3%F0%9D%99%9E%F0%9D%99%98%F0%9D%99%9E%F0%9D%99%A5%F0%9D%99%96%F0%9D%99%A1%F0%9D%99%9A%F0%9D%99%A8/', 'Último proceso conocido: las becas de 2026 se entregaron en julio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true),
  ('86c39727-eeba-50a5-9d60-d703f271f1eb', 'Municipalidad de Fresia', 'Beca de Mantención', 'Beca Municipal de Enseñanza Superior Fresia', '$750.000 al año en carreras profesionales y $500.000 en carreras técnicas (valores 2026 para quienes renuevan).', 'BENEFICIO: $750.000 al año en carreras profesionales y $500.000 en carreras técnicas (valores 2026 para quienes renuevan).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Fresia.
LÍMITES: La fuente de 2026 solo informa los montos de quienes renuevan; confirma el de los nuevos becados y los demás requisitos en la municipalidad. Es distinta de la Beca de Movilización.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.fresiaahora.cl/municipalidad-de-fresia-entrega-17-millones-en-becas-renovantes-para-apoyar-a-estudiantes-de-educacion-superior/ y https://radioacogida.cl/municipalidad-de-fresia-beneficia-a-79-estudiantes-con-becas-de-educacion-superior-y-movilizacion-2025/ (revisada el 24/12/2026).', '$750.000 al año en carreras profesionales y $500.000 en carreras técnicas (valores 2026 para quienes renuevan).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.fresiaahora.cl/municipalidad-de-fresia-entrega-17-millones-en-becas-renovantes-para-apoyar-a-estudiantes-de-educacion-superior/', 'Último proceso conocido: las becas de renovantes de 2026 se entregaron en junio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true),
  ('10f77875-88a3-5408-a222-21d56e95dc8f', 'Municipalidad de Chimbarongo', 'Beca de Mantención', 'Beca Hijo de Artesano Chimbarongo', 'Aporte económico para tus estudios. La fuente no publica el monto.', 'BENEFICIO: Aporte económico para tus estudios. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser hijo o hija de un artesano o artesana de Chimbarongo; Cursar una carrera técnica o profesional.
LÍMITES: En 2026 la recibieron 19 jóvenes. Es distinta de la Beca Capital del Mimbre. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://eltipografo.cl/2026/10/chimbarongo-entrega-beca-hijo-artesano-a-19-jovenes-de-la-comuna (revisada el 24/12/2026).', 'Aporte económico para tus estudios. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://eltipografo.cl/2026/10/chimbarongo-entrega-beca-hijo-artesano-a-19-jovenes-de-la-comuna', 'Último proceso conocido: las becas de 2026 se entregaron en octubre de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Municipalidad de Padre Hurtado', 'Beca Deportiva', 'Beca Deportiva Municipal Padre Hurtado', 'Hasta $300.000 para alto rendimiento y hasta $150.000 para deporte paralímpico o adaptado (proceso 2027).', 'BENEFICIO: Hasta $300.000 para alto rendimiento y hasta $150.000 para deporte paralímpico o adaptado (proceso 2027).
REQUISITOS PRINCIPALES: Vivir en Padre Hurtado; Llevar más de un año en una organización deportiva o federación; No ser deportista profesional; No tener deudas con la municipalidad ni con la Corporación de Deportes.
LÍMITES: No es solo para educación superior: pueden postular deportistas desde los 8 años, y a los universitarios se les piden sus notas. La categoría de proyección es solo para menores de 18 años.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://portal.mph.cl/wp-content/uploads/2026/12/Reglamento-Beca-Deportiva-2027.pdf y https://portal.mph.cl/?p=35423 (revisada el 24/12/2026).', 'Hasta $300.000 para alto rendimiento y hasta $150.000 para deporte paralímpico o adaptado (proceso 2027).', 'DESCONOCIDA', NULL, NULL, '2026-12-17', '2027-01-25', 'https://portal.mph.cl/?p=35423', 'Abierta del 17 de diciembre de 2026 al 25 de enero de 2027. Se entrega en sobre sellado en la Corporación de Deportes, Camino San Alberto Hurtado 908.', NULL, NULL, NULL, true, true);
CREATE TEMP TABLE d38 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d38 VALUES
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Cédula de identidad por ambos lados', true),
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Cuenta RUT por ambos lados', true),
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Cartola del Registro Social de Hogares', true),
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Certificado de matrícula', true),
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Comprobante de ingresos: tres últimas liquidaciones, pensiones o declaración de gastos', true),
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'Certificado de notas', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Formulario de postulación', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Cédula de identidad', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Certificado de afiliación a la organización deportiva o federación', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Currículo deportivo con sus respaldos', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Concentración de notas', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Certificado de no tener deuda', true),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Tres cotizaciones, si vas a comprar equipamiento', false),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'Invitación al torneo, si vas a competir', false);
CREATE TEMP TABLE r38 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r38 VALUES
  ('949d3559-af57-512a-9bad-d93a02a2a064', 'XIV'),
  ('d807b168-e462-5764-82ae-bd0fa57223b2', 'X'),
  ('ec9a33d5-56c6-515e-82f2-3cb4bf9d01f9', 'I'),
  ('86c39727-eeba-50a5-9d60-d703f271f1eb', 'X'),
  ('10f77875-88a3-5408-a222-21d56e95dc8f', 'VI'),
  ('16dffcda-3294-53c4-b54c-47288bf2b2ef', 'RM');
CREATE TEMP TABLE x38 (public_id uuid PRIMARY KEY, nombre text, corta text, monto text, larga text, url text, periodo text, reactivar boolean, md5_antes text) ON COMMIT DROP;
INSERT INTO x38 VALUES
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Beca Municipal de Educación Superior Traiguén', '$200.000 en una cuota (valor 2026).', '$200.000 en una cuota (valor 2026).', 'BENEFICIO: $200.000 en una cuota (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Traiguén y tener ahí el Registro Social de Hogares; Estar matriculado en el segundo semestre en una universidad, instituto profesional o CFT; Promedio de 5,0 o más en el primer semestre de 2026; Ingreso familiar de hasta $234.477 por persona.
LÍMITES: El promedio que se pide es el de tu primer semestre de educación superior, no el de enseñanza media.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://traiguencity.cl/municipalidad-de-traiguen-abre-postulaciones-a-la-beca-municipal-de-educacion-superior-2026/ (revisada el 24/12/2026).', 'https://traiguencity.cl/municipalidad-de-traiguen-abre-postulaciones-a-la-beca-municipal-de-educacion-superior-2026/', 'Último proceso conocido: del 3 al 31 de agosto de 2026, en la DIDECO (ex Regimiento Miraflores). Las fechas del próximo proceso no están publicadas.', true, '61b5b75736fac9edf98e48c67f3b649e'),
  ('cf40e337-861f-4713-b9e4-188d200340ed', 'Beca Municipal Educación Superior Negrete', '$300.000 al año, en dos cuotas de $150.000.', '$300.000 al año, en dos cuotas de $150.000.', 'BENEFICIO: $300.000 al año, en dos cuotas de $150.000.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Negrete; Cursar una carrera técnica, profesional o universitaria, o estar en una escuela matriz de Carabineros o las Fuerzas Armadas; Acreditar que sigues estudiando para recibir la cuota del segundo semestre.
LÍMITES: En 2026 la recibieron más de 300 estudiantes. La municipalidad también ofrece transporte vespertino gratuito desde Los Ángeles, de abril a diciembre.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.muninegrete.cl/becas-municipales/ y https://www.latribuna.cl/educacion/2026/05/20/mas-de-300-jovenes-de-negrete-recibieron-beca-municipal-para-continuar-sus-estudios-superiores.html (revisada el 24/12/2026).', 'https://www.muninegrete.cl/becas-municipales/', 'Último proceso conocido: las becas de 2026 se entregaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO, en el 43 263 8210 o dideco@muninegrete.cl.', true, 'ebb87d616bb2cdc3e86a9fe207fb0cf6'),
  ('dadba91f-f202-44bb-b81a-d20c8ffc224d', 'Beca Municipal Estudiantil Los Muermos', 'Aporte anual para tus estudios. En 2026 se repartieron $70 millones entre 200 estudiantes; la fuente no publica el monto por persona.', 'Aporte anual para tus estudios. En 2026 se repartieron $70 millones entre 200 estudiantes; la fuente no publica el monto por persona.', 'BENEFICIO: Aporte anual para tus estudios. En 2026 se repartieron $70 millones entre 200 estudiantes; la fuente no publica el monto por persona.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Los Muermos.
LÍMITES: El reglamento de 2022 fijaba $350.000 al año en dos cuotas, un promedio de enseñanza media de 5,5 para postular por primera vez y postulación en marzo. Confirma si siguen iguales.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://radioacogida.cl/municipalidad-de-los-muermos-destina-100-millones-para-apoyar-el-desarrollo-de-jovenes-estudiantes-y-deportistas-de-la-comuna/ (revisada el 24/12/2026).', 'https://radioacogida.cl/municipalidad-de-los-muermos-destina-100-millones-para-apoyar-el-desarrollo-de-jovenes-estudiantes-y-deportistas-de-la-comuna/', 'Último proceso conocido: los becados de 2026 se informaron en junio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, 'ee179eb62f5372770d759d60064653c2'),
  ('78771074-0289-4b91-8623-07a7640c145a', 'Viviendas para Estudiantes de Educación Superior Santa Bárbara', 'Alojamiento a bajo costo en viviendas de la municipalidad en Concepción, Los Ángeles y Temuco.', 'Alojamiento a bajo costo en viviendas de la municipalidad en Concepción, Los Ángeles y Temuco.', 'BENEFICIO: Alojamiento a bajo costo en viviendas de la municipalidad en Concepción, Los Ángeles y Temuco.
REQUISITOS PRINCIPALES: Vivir en Santa Bárbara (Biobío); Acreditar tu situación en el Registro Social de Hogares; Ser estudiante regular de una institución de educación superior acreditada; Cumplir las normas de convivencia y cuidado de la casa.
LÍMITES: En 2025 había 13 viviendas, cada una con un coordinador.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html (revisada el 24/12/2026).', 'https://www.diarioconcepcion.cl/ciudad/2025/02/18/nuevo-ano-academico-municipios-inician-entrega-de-cupos-en-residencias-universitarias-y-becas.html', 'Último proceso conocido: el de 2025, informado en febrero de ese año. Las fechas del próximo proceso no están publicadas. El cupo se pide con una carta al alcalde; consulta en la DIDECO.', true, '7950cfa026392b0bdd6cfcae832cd50c'),
  ('75e41376-08d6-4002-8ca2-605a95225b2c', 'Beca Municipal para Estudiantes de Educación Superior Angol', 'Entre $95.000 y $130.000 en un pago al año (valores 2025): $130.000 por excelencia, $100.000 si postulas por primera vez y $95.000 si ya tuviste el aporte.', 'Entre $95.000 y $130.000 en un pago al año (valores 2025): $130.000 por excelencia, $100.000 si postulas por primera vez y $95.000 si ya tuviste el aporte.', 'BENEFICIO: Entre $95.000 y $130.000 en un pago al año (valores 2025): $130.000 por excelencia, $100.000 si postulas por primera vez y $95.000 si ya tuviste el aporte.
REQUISITOS PRINCIPALES: Ser estudiante de Angol y cursar tu primera carrera; Estar matriculado en una institución reconocida por el Ministerio de Educación, en una carrera de cuatro semestres o más; Para el aporte de excelencia, promedio de enseñanza media sobre 6,0 y 900 puntos ponderados o más; Para el aporte de primer año, haber egresado el año anterior y tener 550 puntos ponderados o más; Desde segundo año, haber aprobado el 80% del año anterior.
LÍMITES: Las condiciones son las de 2025, cuando la recibieron 605 estudiantes de 800 que postularon. Antes se llamaba Beca del Concejo Municipal.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://lasnoticiasdemalleco.cl/educacion/concejo-municipal-de-angol-aprobo-bases-para-beca-destinada-a-estudiantes-universitarios/ y https://elespejodemalleco.cl/angol-mas-de-58-millones-entregara-concejo-municipal-en-aportes-a-estudiantes-de-educacion-superior/ (revisada el 24/12/2026).', 'https://lasnoticiasdemalleco.cl/educacion/concejo-municipal-de-angol-aprobo-bases-para-beca-destinada-a-estudiantes-universitarios/', 'Último proceso conocido: del 21 de abril al 14 de mayo de 2025, en la DIDECO, calle Andrés Bello. Las fechas del próximo proceso no están publicadas. Las bases se publican en angol.cl.', true, 'a80d0850d5fb90316df88abba191f3b3'),
  ('cb393d0a-2749-4839-85ad-ff617b2ac5f1', 'Beca Municipal Capital del Mimbre', 'Aporte económico para tus estudios. La fuente de 2026 no publica el monto por estudiante.', 'Aporte económico para tus estudios. La fuente de 2026 no publica el monto por estudiante.', 'BENEFICIO: Aporte económico para tus estudios. La fuente de 2026 no publica el monto por estudiante.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Chimbarongo; Cursar una carrera técnica o profesional.
LÍMITES: En 2026 se entregaron 781 becas: 470 de educación superior y 311 de enseñanza media. Los demás requisitos de 2026 no están publicados en la fuente revisada.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://eltipografo.cl/2026/08/en-chimbarongo-entregaron-781-becas-capital-del-mimbre-version-2026 (revisada el 24/12/2026).', 'https://eltipografo.cl/2026/08/en-chimbarongo-entregaron-781-becas-capital-del-mimbre-version-2026', 'Último proceso conocido: las becas de 2026 se entregaron en agosto de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, '0d381583cd8487c94fab57779667e967'),
  ('384afa53-cbcf-4992-a20c-44fc5a01ed44', 'Beca Municipal de Educación Superior Limache', '$300.000 al año, en dos pagos de $150.000, uno por semestre (valor 2026).', '$300.000 al año, en dos pagos de $150.000, uno por semestre (valor 2026).', 'BENEFICIO: $300.000 al año, en dos pagos de $150.000, uno por semestre (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Limache; Cumplir los requisitos económicos y académicos que pide la municipalidad.
LÍMITES: En 2026 la recibieron 180 estudiantes. Ya no es solo para egresados de colegios municipales: también incluye a los de colegios subvencionados y particulares.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://g5noticias.cl/2026/06/15/municipalidad-de-limache-entrega-becas-a-180-jovenes-que-cursan-educacion-superior/ (revisada el 24/12/2026).', 'https://g5noticias.cl/2026/06/15/municipalidad-de-limache-entrega-becas-a-180-jovenes-que-cursan-educacion-superior/', 'Último proceso conocido: las becas de 2026 se entregaron en junio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO de Limache.', true, '5c9ed40c062c45fca898f636db841305'),
  ('748ab45c-3386-4eaa-ae98-d9a2d9d89efb', 'Beca Municipal Educación Superior Llanquihue', 'Aporte para transporte, materiales y otros gastos de estudio. La fuente de 2025 no publica el monto por estudiante.', 'Aporte para transporte, materiales y otros gastos de estudio. La fuente de 2025 no publica el monto por estudiante.', 'BENEFICIO: Aporte para transporte, materiales y otros gastos de estudio. La fuente de 2025 no publica el monto por estudiante.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Llanquihue; Estudiar en una universidad, instituto profesional o CFT.
LÍMITES: En 2025 la recibieron 137 estudiantes. El manual de 2023 pedía Registro Social de Hogares de hasta 60% y promedio de 5,5 para entrar o 4,5 para continuar. Confirma si siguen iguales.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://kabimasradio.cl/2025/05/09/estudiantes-de-llanquihue-reciben-la-beca-municipal-2025/ (revisada el 24/12/2026).', 'https://kabimasradio.cl/2025/05/09/estudiantes-de-llanquihue-reciben-la-beca-municipal-2025/', 'Último proceso conocido: las becas de 2025 se entregaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, 'cb08b42200876c5928735f06871066e0'),
  ('78861a79-69c6-4e9f-9045-fcdfc4f40039', 'Aporte Municipal Estudiantil Cochamó', 'Aporte en dos cuotas al año; la primera de 2026 fue de $200.000.', 'Aporte en dos cuotas al año; la primera de 2026 fue de $200.000.', 'BENEFICIO: Aporte en dos cuotas al año; la primera de 2026 fue de $200.000.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Cochamó; Cursar educación superior presencial fuera de la comuna; Acreditar buen rendimiento académico y necesidad económica; Presentar certificado de alumno regular para recibir la segunda cuota.
LÍMITES: Cada solicitud se evalúa caso a caso. También hay cupos para enseñanza básica y media. En 2026 la recibieron 34 estudiantes en total.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://elhuemul.cl/2026/07/21/municipalidad-de-cochamo-entrega-los-primeros-aportes-municipales-estudiantiles-a-34-estudiantes-de-la-comuna/ (revisada el 24/12/2026).', 'https://elhuemul.cl/2026/07/21/municipalidad-de-cochamo-entrega-los-primeros-aportes-municipales-estudiantiles-a-34-estudiantes-de-la-comuna/', 'Se postula cada año en marzo, de forma presencial en la municipalidad o en sus oficinas de coordinación. La segunda cuota se paga en septiembre.', true, '17f42332f244355cd77cb08169b3509c'),
  ('7f94eb9a-3add-4d6e-b7c9-69eb9fe1cdc8', 'Beca de Movilización del Concejo Municipal de Fresia', 'Aporte para pagar parte de los viajes diarios a tu lugar de estudio. La fuente de 2025 no publica el monto por estudiante.', 'Aporte para pagar parte de los viajes diarios a tu lugar de estudio. La fuente de 2025 no publica el monto por estudiante.', 'BENEFICIO: Aporte para pagar parte de los viajes diarios a tu lugar de estudio. La fuente de 2025 no publica el monto por estudiante.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Fresia; Viajar todos los días a estudiar fuera de la comuna.
LÍMITES: En 2025 la recibieron 46 jóvenes. La fuente no publica los demás requisitos. Es distinta de la Beca Municipal de Enseñanza Superior.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://radioacogida.cl/municipalidad-de-fresia-beneficia-a-79-estudiantes-con-becas-de-educacion-superior-y-movilizacion-2025/ (revisada el 24/12/2026).', 'https://radioacogida.cl/municipalidad-de-fresia-beneficia-a-79-estudiantes-con-becas-de-educacion-superior-y-movilizacion-2025/', 'Último proceso conocido: las becas de 2025 se entregaron en junio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, 'e0ae22770a3e8758d38b7c16da4423f2'),
  ('f19f3256-cee1-40d0-a193-cda4201cdd59', 'Beca de Educación Superior Ilustre Municipalidad de Zapallar', 'Apoyos para estudios, transporte, alimentación, materiales o alojamiento. La fuente de 2026 no publica los montos.', 'Apoyos para estudios, transporte, alimentación, materiales o alojamiento. La fuente de 2026 no publica los montos.', 'BENEFICIO: Apoyos para estudios, transporte, alimentación, materiales o alojamiento. La fuente de 2026 no publica los montos.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Zapallar; Pasar la evaluación social de la DIDECO.
LÍMITES: En el primer semestre de 2026 se aprobaron más de 300 becas para distintos niveles educativos. Debes rendir los gastos según lo que pediste. El reglamento de 2021 fijaba un máximo de $125.000 y pedía seis meses de residencia.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.radiofestival.cl/zapallar-aprueba-mas-de-300-becas-estudiantiles-para-apoyar-a-alumnos-de-la-comuna/ (revisada el 24/12/2026).', 'https://www.radiofestival.cl/zapallar-aprueba-mas-de-300-becas-estudiantiles-para-apoyar-a-alumnos-de-la-comuna/', 'Último proceso conocido: las becas del primer semestre de 2026 se informaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO.', true, '36973b4337d9f5c1b1842043cde4f788');
CREATE TEMP TABLE xd38 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO xd38 VALUES
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Ficha de postulación firmada', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Cédula de identidad por ambos lados', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Certificado de notas del primer semestre con código de verificación', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Certificado de alumno regular del segundo semestre', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Cartola del Registro Social de Hogares, con máximo 30 días', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Liquidaciones de sueldo o comprobantes de ingresos', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Cotizaciones de AFP de los mayores de 18 años o certificado de no afiliación', true),
  ('14e5b9a9-abfb-41c0-99ac-2f8f83aa3ace', 'Credencial de discapacidad, si corresponde', false),
  ('78771074-0289-4b91-8623-07a7640c145a', 'Carta de solicitud al alcalde', true),
  ('78771074-0289-4b91-8623-07a7640c145a', 'Documentos que pida la DIDECO', true);
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: sin la nota interna «TRAZABILIDAD EDITORIAL:».
  SELECT count(*) INTO n FROM becas b JOIN x38 x USING (public_id) WHERE b.estado_activa = NOT x.reactivar AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga,''),'(?i)\s*TRAZABILIDAD EDITORIAL:.*$','')) = x.md5_antes;
  IF n <> 11 THEN RAISE EXCEPTION 'Guardia de fichas existentes: % de 11. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) JOIN x38 USING (public_id);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: % ya existen. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote38_20261224 AS SELECT x.nombre FROM i38 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i38 x JOIN instituciones_agregadas_lote38_20261224 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n38 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 7. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r38 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 6 THEN RAISE EXCEPTION 'Guardia de regiones: % de 6. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n38 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n38 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n38 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d38 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r38 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_corregidas_lote38_20261224 AS SELECT b.public_id, b.nombre, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial, b.periodo_postulacion, b.estado_activa, b.convocatoria_anual, b.fecha_inicio_postulacion, b.fecha_cierre_postulacion FROM becas b JOIN x38 USING (public_id);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url, periodo_postulacion = x.periodo, estado_activa = true, convocatoria_anual = true,
  fecha_inicio_postulacion = CASE WHEN x.reactivar THEN NULL ELSE b.fecha_inicio_postulacion END, fecha_cierre_postulacion = CASE WHEN x.reactivar THEN NULL ELSE b.fecha_cierre_postulacion END FROM x38 x WHERE b.public_id = x.public_id;
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM xd38 d JOIN becas b USING (public_id);
CREATE TABLE becas_agregadas_lote38_20261224 AS SELECT public_id FROM n38;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote38_20261224 USING (public_id);
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia final: % de 7. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote38_20261224) AS agregadas, (SELECT count(*) FROM becas_corregidas_lote38_20261224) AS corregidas, (SELECT count(*) FROM instituciones_agregadas_lote38_20261224) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
