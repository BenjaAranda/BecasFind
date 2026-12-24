-- SIMULACRO (termina en ROLLBACK).
-- Lote 39 · Agrega 17 becas municipales de 12 comunas y corrige la descripción corta de 1. No borra fichas.
-- Pedido por Benja el 24/12/2026 («publica el PR 66 en producción, API y web y continua»). Comparadas con las 848 fichas para no repetir.
-- Requiere el lote 38 y un pg_dump previo. Detalle: agregadas_lote39.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote38_20261224') IS NULL THEN RAISE EXCEPTION 'Falta el lote 38. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote39_20261224') IS NOT NULL THEN RAISE EXCEPTION 'El lote 39 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i39 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i39 VALUES
  ('Municipalidad de San Felipe', 'IMP-aef92a58', 'Municipal'),
  ('Municipalidad de Pozo Almonte', 'IMP-3f94460f', 'Municipal'),
  ('Municipalidad de Litueche', 'IMP-e3e28a76', 'Municipal'),
  ('Municipalidad de Pichidegua', 'IMP-2aedb5d6', 'Municipal'),
  ('Municipalidad de Palmilla', 'IMP-c187c30b', 'Municipal'),
  ('Municipalidad de Malloa', 'IMP-d60f6920', 'Municipal'),
  ('Municipalidad de Punitaqui', 'IMP-39218d8d', 'Municipal'),
  ('Municipalidad de Paihuano', 'IMP-ecbf7916', 'Municipal'),
  ('Municipalidad de Freire', 'IMP-c2bae915', 'Municipal'),
  ('Municipalidad de Teodoro Schmidt', 'IMP-11a9b4c0', 'Municipal'),
  ('Municipalidad de Chile Chico', 'IMP-540047d5', 'Municipal'),
  ('Municipalidad de Yerbas Buenas', 'IMP-87c58c4d', 'Municipal');
CREATE TEMP TABLE n39 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n39 VALUES
  ('e926806c-178f-5246-ae5c-a195680bd361', 'Municipalidad de San Felipe', 'Beca de Mantención', 'Beca Aporte Municipal San Felipe', '$500.000 al año, en dos aportes de $250.000, uno por semestre (valor 2026).', 'BENEFICIO: $500.000 al año, en dos aportes de $250.000, uno por semestre (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de San Felipe; Pasar la evaluación socioeconómica en una entrevista con la asistente social.
LÍMITES: En 2026 la recibieron 150 estudiantes de educación superior. También hay un aporte de $300.000 para educación especial. Es distinta de la Beca de Pasajes.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://eltrabajo.cl/web/mantienen-abierto-plazo-de-postulacion-para-beca-de-aporte-municipal-para-estudiantes/ y https://www.preludioradio.cl/municipalidad-de-san-felipe-entrega-mas-de-85-millones-en-becas-municipales-a-184-estudiantes/ (revisada el 24/12/2026).', '$500.000 al año, en dos aportes de $250.000, uno por semestre (valor 2026).', 'MONETARIA', 250000, 'SEMESTRAL', NULL, NULL, 'https://eltrabajo.cl/web/mantienen-abierto-plazo-de-postulacion-para-beca-de-aporte-municipal-para-estudiantes/', 'Último proceso conocido: del 25 de febrero al 17 de marzo de 2026, solo presencial en la DIDECO, avenida Maipú 376. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('c4b8e825-0cef-50c9-b038-a95aabc6315e', 'Municipalidad de San Felipe', 'Beca de Movilidad', 'Beca de Pasajes para Estudiantes Universitarios San Felipe', '10 pasajes por semestre para viajar a tu lugar de estudio (2026).', 'BENEFICIO: 10 pasajes por semestre para viajar a tu lugar de estudio (2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de San Felipe; Tener Registro Social de Hogares; Estar matriculado en el año.
LÍMITES: Está pensada para quienes viajan a Santiago o Valparaíso. Es distinta de la Beca Aporte Municipal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://eltrabajo.cl/web/comenzo-postulacion-a-becas-pasajes-para-estudiantes-universitarios/ (revisada el 24/12/2026).', '10 pasajes por semestre para viajar a tu lugar de estudio (2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://eltrabajo.cl/web/comenzo-postulacion-a-becas-pasajes-para-estudiantes-universitarios/', 'Último proceso conocido: del 9 de febrero al 13 de marzo de 2026, en la página web de la municipalidad. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('e72af450-15ab-50fa-b25a-490367063454', 'Municipalidad de Pozo Almonte', 'Beca de Mantención', 'Beca Municipal de Educación Pozo Almonte', '$100.000 al mes, hasta por 10 meses (valor 2026 para educación superior).', 'BENEFICIO: $100.000 al mes, hasta por 10 meses (valor 2026 para educación superior).
REQUISITOS PRINCIPALES: Vivir en Pozo Almonte desde hace al menos 5 años; Promedio de 5,0 o más en educación superior; Pasar la evaluación social de la DIDECO.
LÍMITES: El reglamento informado en enero de 2026 daba dos cupos para educación superior. También hay montos menores para enseñanza básica y media. No puedes recibir esta beca y la Beca PAES en el mismo año.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://elcalichero.cl/2026/02/12/tu-esfuerzo-tambien-se-premia/ y https://vilasradio.cl/pozo-almonte-premia-el-talento-concejo-municipal-lanza-inedita-beca-paes-de-1-millon-para-estudiantes-destacados/ (revisada el 24/12/2026).', '$100.000 al mes, hasta por 10 meses (valor 2026 para educación superior).', 'MONETARIA', 100000, 'MENSUAL', NULL, NULL, 'https://elcalichero.cl/2026/02/12/tu-esfuerzo-tambien-se-premia/', 'Último proceso conocido: del 16 al 20 de febrero de 2026, en la DIDECO, Libertad 827. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('3c042a4e-9dcb-5e6d-8ba2-3182f452804e', 'Municipalidad de Pozo Almonte', 'Beca de Excelencia Académica', 'Beca Estudiantil PAES Pozo Almonte', '$1.000.000 en una sola cuota (valor 2026).', 'BENEFICIO: $1.000.000 en una sola cuota (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Pozo Almonte; Haber egresado de enseñanza media en Pozo Almonte; Estar entre los mejores puntajes PAES de la comuna.
LÍMITES: La municipalidad informó 20 cupos por año desde 2026. No hay un puntaje mínimo publicado. Se usa solo en gastos de educación superior, como matrícula, materiales o manutención. No puedes recibirla junto con la Beca Municipal de Educación en el mismo año.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://elcalichero.cl/2026/02/12/tu-esfuerzo-tambien-se-premia/ y https://vilasradio.cl/pozo-almonte-premia-el-talento-concejo-municipal-lanza-inedita-beca-paes-de-1-millon-para-estudiantes-destacados/ (revisada el 24/12/2026).', '$1.000.000 en una sola cuota (valor 2026).', 'MONETARIA', 1000000, 'ANUAL', NULL, NULL, 'https://elcalichero.cl/2026/02/12/tu-esfuerzo-tambien-se-premia/', 'Último proceso conocido: del 16 al 20 de febrero de 2026, en la DIDECO, Libertad 827. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, false),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Municipalidad de Litueche', 'Beca de Excelencia Académica', 'Beca de Excelencia Académica Litueche', '$800.000 al año, en dos aportes de $400.000, uno por semestre (valor 2026).', 'BENEFICIO: $800.000 al año, en dos aportes de $400.000, uno por semestre (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Litueche y tener Registro Social de Hogares; Promedio de enseñanza media de 6,0 o más; Estar matriculado en educación superior; Si ya llevas un año o más, haber aprobado todos los ramos del semestre anterior.
LÍMITES: En 2026 se entregaron 30 becas. El documento municipal escribe la nota mínima como «60».
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://litueche.cl/wp-content/uploads/2026/01/INFORMACION-DE-BECAS-MUNICIPALES.pdf y https://fmmass.wordpress.com/2026/05/23/mas-de-117-millones-litueche-fortalece-apoyo-a-estudiantes-de-educacion-superior-con-becas-municipales/ (revisada el 24/12/2026).', '$800.000 al año, en dos aportes de $400.000, uno por semestre (valor 2026).', 'MONETARIA', 400000, 'SEMESTRAL', NULL, NULL, 'https://litueche.cl/becas-estudiantiles-municipales-litueche-2026-conozca-los-requisitos-plazos-de-postulacion-y-documentos-a-presentar/', 'Último proceso conocido: de la tercera semana de febrero a la cuarta semana de marzo de 2026, en la DIDECO, Cardenal Caro 796. Las fechas del próximo proceso no están publicadas. Consultas en el 72 220 9834.', NULL, 6.0, NULL, true, true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Municipalidad de Litueche', 'Beca de Movilidad', 'Beca de Transporte Litueche', '$600.000 al año, en dos aportes de $300.000, uno por semestre (valor 2026).', 'BENEFICIO: $600.000 al año, en dos aportes de $300.000, uno por semestre (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Litueche; Registro Social de Hogares de hasta 70%; Estar matriculado en una carrera de educación superior.
LÍMITES: En 2026 se entregaron 140 becas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://litueche.cl/wp-content/uploads/2026/01/INFORMACION-DE-BECAS-MUNICIPALES.pdf y https://fmmass.wordpress.com/2026/05/23/mas-de-117-millones-litueche-fortalece-apoyo-a-estudiantes-de-educacion-superior-con-becas-municipales/ (revisada el 24/12/2026).', '$600.000 al año, en dos aportes de $300.000, uno por semestre (valor 2026).', 'MONETARIA', 300000, 'SEMESTRAL', NULL, NULL, 'https://litueche.cl/becas-estudiantiles-municipales-litueche-2026-conozca-los-requisitos-plazos-de-postulacion-y-documentos-a-presentar/', 'Último proceso conocido: de la tercera semana de febrero a la cuarta semana de marzo de 2026, en la DIDECO, Cardenal Caro 796. Las fechas del próximo proceso no están publicadas. Consultas en el 72 220 9834.', 70, NULL, NULL, true, true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Municipalidad de Litueche', 'Beca de Mantención', 'Beca de Residencia Litueche', '$600.000 al año, en dos aportes de $300.000, uno por semestre (valor 2026).', 'BENEFICIO: $600.000 al año, en dos aportes de $300.000, uno por semestre (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Litueche y tener Registro Social de Hogares; Estar matriculado en una carrera de educación superior; Acreditar el arriendo y la dirección en la comuna donde estudias.
LÍMITES: En 2026 se entregaron 15 becas. Si compartes el arriendo con otros estudiantes, deben presentar una declaración jurada de convivencia.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://litueche.cl/wp-content/uploads/2026/01/INFORMACION-DE-BECAS-MUNICIPALES.pdf y https://fmmass.wordpress.com/2026/05/23/mas-de-117-millones-litueche-fortalece-apoyo-a-estudiantes-de-educacion-superior-con-becas-municipales/ (revisada el 24/12/2026).', '$600.000 al año, en dos aportes de $300.000, uno por semestre (valor 2026).', 'MONETARIA', 300000, 'SEMESTRAL', NULL, NULL, 'https://litueche.cl/becas-estudiantiles-municipales-litueche-2026-conozca-los-requisitos-plazos-de-postulacion-y-documentos-a-presentar/', 'Último proceso conocido: de la tercera semana de febrero a la cuarta semana de marzo de 2026, en la DIDECO, Cardenal Caro 796. Las fechas del próximo proceso no están publicadas. Consultas en el 72 220 9834.', NULL, NULL, NULL, true, true),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'Municipalidad de Litueche', 'Beca de Excelencia Académica', 'Beca de Reconocimiento PAES Litueche', 'Aporte a dos jóvenes de la comuna que destaquen en la PAES. La fuente no publica el monto.', 'BENEFICIO: Aporte a dos jóvenes de la comuna que destaquen en la PAES. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Tener Registro Social de Hogares vigente en Litueche; Ponderación mínima de 750 puntos en las pruebas de lenguaje y matemática; Estar matriculado en educación superior.
LÍMITES: Un cupo es para egresados del Liceo El Rosario y el otro para residentes de la comuna que egresaron de cualquier colegio.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://litueche.cl/wp-content/uploads/2026/01/INFORMACION-DE-BECAS-MUNICIPALES.pdf (revisada el 24/12/2026).', 'Aporte a dos jóvenes de la comuna que destaquen en la PAES. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://litueche.cl/becas-estudiantiles-municipales-litueche-2026-conozca-los-requisitos-plazos-de-postulacion-y-documentos-a-presentar/', 'Se postula cada año en la primera y segunda semana de febrero, en la DIDECO, Cardenal Caro 796. Consultas en el 72 220 9834.', NULL, NULL, 750, true, false),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Municipalidad de Pichidegua', 'Beca de Mantención', 'Beca Municipal de Educación Superior Pichidegua', '$250.000 una vez al año, de libre disposición (valor 2026).', 'BENEFICIO: $250.000 una vez al año, de libre disposición (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Pichidegua; Estar matriculado en una institución acreditada o en una escuela de las Fuerzas Armadas o de Orden; Si entras a primer año, nota de 4.º medio de 6,0 o más; Si ya estudias, promedio anual de 5,0 o más; Acreditar vulnerabilidad social.
LÍMITES: En 2026 había 240 becas. El 6,0 es la nota de 4.º medio, no el promedio de toda la enseñanza media. Si faltan documentos obligatorios, la postulación no se evalúa.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://recursos.pichideguadigital.cl/beca/bases2026.pdf (revisada el 24/12/2026).', '$250.000 una vez al año, de libre disposición (valor 2026).', 'MONETARIA', 250000, 'ANUAL', NULL, NULL, 'https://recursos.pichideguadigital.cl/beca/bases2026.pdf', 'Último proceso conocido: del 23 de febrero al 18 de marzo de 2026, en línea; la entrega presencial cerraba el 16 de marzo. Las fechas del próximo proceso no están publicadas. Consultas en becamunicipal@pichidegua.cl.', NULL, NULL, NULL, true, true),
  ('bfadbbf5-0f03-572f-b4a3-5b335a61c805', 'Municipalidad de Palmilla', 'Beca de Mantención', 'Beca Alcalde de Palmilla', 'Aporte por transferencia para tus estudios. En 2026 se repartieron $59 millones en 492 becas; la fuente no publica el monto por persona.', 'BENEFICIO: Aporte por transferencia para tus estudios. En 2026 se repartieron $59 millones en 492 becas; la fuente no publica el monto por persona.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Palmilla; Estudiar en una universidad, instituto profesional o CFT reconocido por el Estado; Acreditar mérito académico y situación socioeconómica vulnerable.
LÍMITES: El total de 492 incluye 8 becas del Concejo Municipal. Los requisitos detallados están en el reglamento municipal.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.munipalmilla.cl/2026/04/28/hasta-este-jueves-30-de-abril-hay-plazo-para-postular-a-la-beca-alcalde-de-palmilla-2026/ y https://horadenoticias.cl/ciudad/palmilla-otorgara-492-becas-a-estudiantes-de-educacion-superior-durante-2026 (revisada el 24/12/2026).', 'Aporte por transferencia para tus estudios. En 2026 se repartieron $59 millones en 492 becas; la fuente no publica el monto por persona.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.munipalmilla.cl/2026/04/28/hasta-este-jueves-30-de-abril-hay-plazo-para-postular-a-la-beca-alcalde-de-palmilla-2026/', 'Último proceso conocido: hasta el 30 de abril de 2026, en la web de la municipalidad o en el Departamento Social. Las fechas del próximo proceso no están publicadas. Consultas en becas@munipalmilla.cl.', NULL, NULL, NULL, true, true),
  ('aa5b6bba-fbdc-5b0f-8dca-0e90a385b416', 'Municipalidad de Malloa', 'Beca de Mantención', 'Beca Municipal Malloa', 'Aporte económico para tus estudios. La fuente no publica el monto.', 'BENEFICIO: Aporte económico para tus estudios. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Malloa.
LÍMITES: En 2025 hubo 35 becados nuevos y 97 que renovaron, entre enseñanza media, educación superior y estudiantes con discapacidad. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.munimalloa.cl/portal/entregan-becas-municipales-a-35-nuevos-estudiantes-beneficiados/ (revisada el 24/12/2026).', 'Aporte económico para tus estudios. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.munimalloa.cl/portal/entregan-becas-municipales-a-35-nuevos-estudiantes-beneficiados/', 'Último proceso conocido: las becas nuevas de 2025 se informaron el 1 de agosto de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO.', NULL, NULL, NULL, true, true),
  ('cbc612d1-da05-505b-b80b-c111b974a931', 'Municipalidad de Punitaqui', 'Beca de Mantención', 'Beca Municipal Punitaqui', 'Aporte municipal para tus estudios. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte municipal para tus estudios. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Punitaqui; Para renovar, presentar un certificado de alumno regular de agosto.
LÍMITES: La fuente solo explica la renovación; pregunta en la municipalidad por los requisitos y las fechas para postular por primera vez.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.munipunitaqui.cl/renovacion-beca-municipal-de-punitaqui-2026/ (revisada el 24/12/2026).', 'Aporte municipal para tus estudios. La fuente de 2026 no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.munipunitaqui.cl/renovacion-beca-municipal-de-punitaqui-2026/', 'Último proceso conocido: la renovación de 2026 fue del 3 al 31 de agosto, con un formulario en línea. Las fechas del próximo proceso no están publicadas. Consulta en el Departamento Social, en el 53 339 0600.', NULL, NULL, NULL, true, true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Municipalidad de Paihuano', 'Beca de Mantención', 'Beca Municipal de Enseñanza Superior Paihuano', 'Ayuda en dinero para continuar tus estudios. La fuente no publica el monto.', 'BENEFICIO: Ayuda en dinero para continuar tus estudios. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de Paihuano; Tener buen rendimiento académico; la fuente no publica la nota mínima; Tener Registro Social de Hogares.
LÍMITES: También hay becas para enseñanza media, con otras fechas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.elpaihuanino.cl/2025/01/06/en-vigencia-proceso-de-postulacion-para-becas-municipales-de-educacion/ (revisada el 24/12/2026).', 'Ayuda en dinero para continuar tus estudios. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.elpaihuanino.cl/2025/01/06/en-vigencia-proceso-de-postulacion-para-becas-municipales-de-educacion/', 'Último proceso conocido: del 20 de enero al 21 de febrero de 2025, en el Departamento Social. Las fechas del próximo proceso no están publicadas. Consultas en social@munipaihuano.cl.', NULL, NULL, NULL, true, true),
  ('44391684-ab81-567e-8759-a42b3d8f8fa1', 'Municipalidad de Freire', 'Beca de Mantención', 'Beca Municipal de Educación Superior Freire', 'Cerca de $318.000 por estudiante (valor 2025).', 'BENEFICIO: Cerca de $318.000 por estudiante (valor 2025).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Freire; Cursar una carrera técnica o profesional.
LÍMITES: En 2025 la recibieron 126 estudiantes. La comisión considera el promedio de notas, el Registro Social de Hogares y el ingreso por persona del hogar; la fuente no publica mínimos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://araucanianoticias.cl/2025/municipalidad-de-freire-entreg-aporte-por-ms-de-65-millones-de-pesos-a-estudiantes-y-organizaciones-sociales-de-la-comuna/0813287509 y https://noticiasdelsur.cl/estudiantes-y-organizaciones-comunitarias-de-freire-reciben-becas-y-fondos-para-impulsar-sus-suenos-y-proyectos/ (revisada el 24/12/2026).', 'Cerca de $318.000 por estudiante (valor 2025).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://araucanianoticias.cl/2025/municipalidad-de-freire-entreg-aporte-por-ms-de-65-millones-de-pesos-a-estudiantes-y-organizaciones-sociales-de-la-comuna/0813287509', 'Último proceso conocido: las becas de 2025 se entregaron en el segundo semestre de ese año. Las fechas del próximo proceso no están publicadas. Consulta en el departamento de asistencia social.', NULL, NULL, NULL, true, true),
  ('b9dd757e-e7dd-5a3f-9799-b9e03aa559ad', 'Municipalidad de Teodoro Schmidt', 'Beca de Mantención', 'Beca de Residencia Estudiantil Teodoro Schmidt', '$200.000 en un pago único (valor 2026).', 'BENEFICIO: $200.000 en un pago único (valor 2026).
REQUISITOS PRINCIPALES: Tener Registro Social de Hogares; Ser alumno regular de una institución reconocida por el Estado y estudiar fuera de la comuna; Promedio de 5,0 o más en el primer semestre del año; Acreditar arriendo o alojamiento; No tener otra beca municipal o similar, como la Beca Residencia Indígena.
LÍMITES: El promedio que se pide es el de tu primer semestre de educación superior. Los requisitos son los de 2025. En 2026 la recibieron 81 estudiantes. Es distinta de la Beca Municipal de Educación Superior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://muniteodoro.cl/portal/2025/08/19/%F0%9F%93%A2-proceso-postulacion-beca-residencia-estudiantil-educacion-superior-2025/ y https://araucanianoticias.cl/2026/81-estudiantes-de-teodoro-schmidt-reciben-becas-de-residencia-para-estudios-superiores/1020317387 (revisada el 24/12/2026).', '$200.000 en un pago único (valor 2026).', 'MONETARIA', 200000, 'ANUAL', NULL, NULL, 'https://muniteodoro.cl/portal/2025/08/19/%F0%9F%93%A2-proceso-postulacion-beca-residencia-estudiantil-educacion-superior-2025/', 'Último plazo publicado: hasta el 31 de agosto de 2025. En 2026 también se entregó. Las fechas del próximo proceso no están publicadas. Consultas en becasteodoro@gmail.com o en el 45 292 2747.', NULL, NULL, NULL, true, true),
  ('3010afbf-5955-5afe-b156-01f583ec8c2a', 'Municipalidad de Chile Chico', 'Beca de Mantención', 'Beca Municipal de Educación Superior Chile Chico', '$60.000 al mes durante 10 meses al año (valor 2025).', 'BENEFICIO: $60.000 al mes durante 10 meses al año (valor 2025).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Chile Chico; Estudiar educación superior fuera de la localidad.
LÍMITES: En 2025 había cupo para 50 estudiantes. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.diarioregionalaysen.cl/noticia/actualidad/2025/04/municipalidad-de-chile-chico-duplica-becas-estudiantiles-para-este-2025 (revisada el 24/12/2026).', '$60.000 al mes durante 10 meses al año (valor 2025).', 'MONETARIA', 60000, 'MENSUAL', NULL, NULL, 'https://www.diarioregionalaysen.cl/noticia/actualidad/2025/04/municipalidad-de-chile-chico-duplica-becas-estudiantiles-para-este-2025', 'Último proceso conocido: se postuló y renovó en marzo de 2025. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true),
  ('c9a24369-f7ac-5517-bdf7-adee841deeac', 'Municipalidad de Yerbas Buenas', 'Beca de Mantención', 'Beca Municipal de Educación Superior Yerbas Buenas', 'Aporte para gastos de estudio. En 2026 se repartieron cerca de $83 millones en 416 becas; la fuente no publica el monto por persona.', 'BENEFICIO: Aporte para gastos de estudio. En 2026 se repartieron cerca de $83 millones en 416 becas; la fuente no publica el monto por persona.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Yerbas Buenas.
LÍMITES: Las 416 becas incluyen también a deportistas destacados. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.linaresenlinea.cl/2026/05/11/municipio-de-yerbas-buenas-entrega-416-becas-a-estudiantes-y-deportistas-con-inversion-en-83-millones/ (revisada el 24/12/2026).', 'Aporte para gastos de estudio. En 2026 se repartieron cerca de $83 millones en 416 becas; la fuente no publica el monto por persona.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.linaresenlinea.cl/2026/05/11/municipio-de-yerbas-buenas-entrega-416-becas-a-estudiantes-y-deportistas-con-inversion-en-83-millones/', 'Último proceso conocido: las becas de 2026 se entregaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO.', NULL, NULL, NULL, true, true);
CREATE TEMP TABLE d39 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d39 VALUES
  ('c4b8e825-0cef-50c9-b038-a95aabc6315e', 'Cartola del Registro Social de Hogares', true),
  ('c4b8e825-0cef-50c9-b038-a95aabc6315e', 'Certificado de matrícula actualizado a marzo', true),
  ('c4b8e825-0cef-50c9-b038-a95aabc6315e', 'Cédula de identidad', true),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Formulario de postulación', true),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Cédula de identidad', true),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Certificado de alumno regular', true),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Concentración de notas de enseñanza media', true),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Certificado de notas del semestre anterior con todos los ramos aprobados, si ya llevas un año o más', false),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Cartola del Registro Social de Hogares', true),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'Documentos de ingresos del hogar: liquidaciones, boletas, certificado de contador o declaración de gastos', true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Formulario de postulación con las obligaciones del becado', true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Cédula de identidad', true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Certificado de alumno regular', true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Documentos de ingresos del hogar: liquidaciones, boletas, certificado de contador o declaración de gastos', true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Cartola del Registro Social de Hogares', true),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'Certificado médico, si hay una enfermedad crónica o catastrófica en el hogar', false),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Formulario de postulación', true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Cédula de identidad', true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Cartola del Registro Social de Hogares', true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Certificado de matrícula o de alumno regular', true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Documentos de ingresos del hogar: liquidaciones, boletas, certificado de contador o declaración de gastos', true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Documento que acredite el arriendo y la dirección donde estudias', true),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Declaración jurada de convivencia, si compartes el arriendo', false),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'Certificado médico, si hay una enfermedad crónica o catastrófica en el hogar', false),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'Formulario de postulación', true),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'Cédula de identidad', true),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'Puntaje PAES emitido por el DEMRE', true),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'Certificado de alumno regular', true),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'Cartola del Registro Social de Hogares', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Cédula de identidad de todo el grupo familiar', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Cartola del Registro Social de Hogares, con máximo 30 días', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Certificado o declaración jurada de residencia', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Comprobante de matrícula o certificado de alumno regular', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Licencia de enseñanza media, si egresaste el año anterior', false),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Certificado anual de notas del último año cursado', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Comprobantes de ingresos de los tres últimos meses del hogar', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Cotizaciones de AFP de los mayores de 18 años', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Declaración de gastos mensuales', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Documento de la vivienda: avalúo, arriendo, dividendo o declaración jurada', true),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'Certificados de salud, discapacidad, origen indígena o hermanos que estudian, si corresponde', false),
  ('cbc612d1-da05-505b-b80b-c111b974a931', 'Certificado de alumno regular de agosto, para renovar', true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Cédula de identidad', true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Certificado anual de notas del año anterior', true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Certificado de alumno regular', true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Tres últimas liquidaciones de sueldo del padre, madre o apoderado', true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Cartola del Registro Social de Hogares', true),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'Certificado de residencia', true),
  ('b9dd757e-e7dd-5a3f-9799-b9e03aa559ad', 'Certificado de alumno regular del año', true),
  ('b9dd757e-e7dd-5a3f-9799-b9e03aa559ad', 'Certificado de notas del primer semestre', true),
  ('b9dd757e-e7dd-5a3f-9799-b9e03aa559ad', 'Cartola del Registro Social de Hogares', true),
  ('b9dd757e-e7dd-5a3f-9799-b9e03aa559ad', 'Contrato de arriendo, declaración jurada o comprobante de pago', true);
CREATE TEMP TABLE r39 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r39 VALUES
  ('e926806c-178f-5246-ae5c-a195680bd361', 'V'),
  ('c4b8e825-0cef-50c9-b038-a95aabc6315e', 'V'),
  ('e72af450-15ab-50fa-b25a-490367063454', 'I'),
  ('3c042a4e-9dcb-5e6d-8ba2-3182f452804e', 'I'),
  ('df0e6117-64e0-5fd2-9f52-5e22193ed43b', 'VI'),
  ('c8688e46-bab1-5267-bc3b-4e088d8792e3', 'VI'),
  ('ca7da584-4414-55f7-a2cc-1e8057fd7626', 'VI'),
  ('7bdf9b86-1453-584a-98e9-af1bcaeef05d', 'VI'),
  ('b10ff632-6213-5eef-a919-4b923e1b6a17', 'VI'),
  ('bfadbbf5-0f03-572f-b4a3-5b335a61c805', 'VI'),
  ('aa5b6bba-fbdc-5b0f-8dca-0e90a385b416', 'VI'),
  ('cbc612d1-da05-505b-b80b-c111b974a931', 'IV'),
  ('6a440149-1e42-589e-b5bc-34abc81e0300', 'IV'),
  ('44391684-ab81-567e-8759-a42b3d8f8fa1', 'IX'),
  ('b9dd757e-e7dd-5a3f-9799-b9e03aa559ad', 'IX'),
  ('3010afbf-5955-5afe-b156-01f583ec8c2a', 'XI'),
  ('c9a24369-f7ac-5517-bdf7-adee841deeac', 'VII');
CREATE TEMP TABLE x39 (public_id uuid PRIMARY KEY, corta text, md5_antes text) ON COMMIT DROP;
INSERT INTO x39 VALUES
  ('92ec6d68-1446-5a46-9567-56ff16868f69', 'Alojamiento en Penco, con once, cena y servicios básicos de lunes a viernes, para estudiantes de Coelemu, Ninhue, Portezuelo, Quillón, Quirihue, Ránquil, San Nicolás y Trehuaco.', '34aa661fa0fa328365849049ae29b031');
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: sin la nota interna «TRAZABILIDAD EDITORIAL:».
  SELECT count(*) INTO n FROM becas b JOIN x39 x USING (public_id) WHERE b.estado_activa AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga,''),'(?i)\s*TRAZABILIDAD EDITORIAL:.*$','')) = x.md5_antes;
  IF n <> 1 THEN RAISE EXCEPTION 'Guardia de fichas existentes: % de 1. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote39_20261224 AS SELECT x.nombre FROM i39 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i39 x JOIN instituciones_agregadas_lote39_20261224 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n39 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 17 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 17. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r39 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 17 THEN RAISE EXCEPTION 'Guardia de regiones: % de 17. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n39 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n39 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n39 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d39 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r39 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_corregidas_lote39_20261224 AS SELECT b.public_id, b.descripcion_corta FROM becas b JOIN x39 USING (public_id);
UPDATE becas b SET version = b.version + 1, descripcion_corta = x.corta FROM x39 x WHERE b.public_id = x.public_id;
CREATE TABLE becas_agregadas_lote39_20261224 AS SELECT public_id FROM n39;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote39_20261224 USING (public_id);
  IF n <> 17 THEN RAISE EXCEPTION 'Guardia final: % de 17. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote39_20261224) AS agregadas, (SELECT count(*) FROM becas_corregidas_lote39_20261224) AS corregidas, (SELECT count(*) FROM instituciones_agregadas_lote39_20261224) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
