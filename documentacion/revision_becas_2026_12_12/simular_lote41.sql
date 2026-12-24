-- SIMULACRO (termina en ROLLBACK).
-- Lote 41 · Agrega 5 becas nuevas, reactiva 6 que una fuente de 2025 o 2026 muestra vigentes, corrige el monto de Teno y pone la tilde a la Municipalidad de Hualañé. No borra fichas.
-- Pedido por Benja el 24/12/2026 («publica y continua»). Comparadas con las 869 fichas para no repetir.
-- Requiere el lote 40 y un pg_dump previo. Detalle: agregadas_lote41.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote40_20261224') IS NULL THEN RAISE EXCEPTION 'Falta el lote 40. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote41_20261224') IS NOT NULL THEN RAISE EXCEPTION 'El lote 41 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i41 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i41 VALUES
  ('Minera Spence (BHP)', 'IMP-fdbbf3d4', 'Empresa Privada'),
  ('Municipalidad de Osorno', 'IMP-e8b2de26', 'Municipal'),
  ('Fundación AES Chile', 'IMP-56099252', 'Fundación'),
  ('Municipalidad de Guaitecas', 'IMP-a727ca18', 'Municipal'),
  ('Municipalidad de Empedrado', 'IMP-f27d80b1', 'Municipal');
CREATE TEMP TABLE n41 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n41 VALUES
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Minera Spence (BHP)', 'Beca de Mantención', 'Beca de Apoyo a la Educación Mejillones', '$2.000.000 al año para educación superior, en tres cuotas (valor 2025).', 'BENEFICIO: $2.000.000 al año para educación superior, en tres cuotas (valor 2025).
REQUISITOS PRINCIPALES: Tener menos de 29 años; Tu familia debe llevar 5 años o más viviendo en Mejillones; Registro Social de Hogares de hasta 70%; Cursar una carrera de pregrado presencial en una institución acreditada o reconocida; Desde segundo año, promedio de 5,7 o más y todos los ramos aprobados el año anterior; Si entras a primer año, promedio de enseñanza media de 6,0 o más y 85% de asistencia; No tener otra carrera ni cursar un posgrado.
LÍMITES: Las condiciones son las de las bases de 2025, con hasta 130 cupos de educación superior; en 2026 la recibieron 104. También hay cupos para enseñanza media. Se elige según el Registro Social de Hogares, la participación en actividades municipales y el orden de llegada. La administra Educación 2020. Es distinta de la beca de la Municipalidad de Mejillones.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: bases de mayo de 2025 enlazadas en https://www.educacion2020.cl/becasmejillones/, y notas de reporteminero.cl (27/5/2026) y timeline.cl (31/5/2026) (revisada el 24/12/2026).', '$2.000.000 al año para educación superior, en tres cuotas (valor 2025).', 'MONETARIA', 2000000, 'ANUAL', NULL, NULL, 'https://www.educacion2020.cl/becasmejillones/', 'Último plazo conocido: del 29 de mayo al 7 de junio de 2025. En 2026 hubo una segunda edición, informada en mayo. Las fechas del próximo proceso no están publicadas. Consultas en consultasbecasmejillones@educacion2020.cl.', 70, NULL, NULL, true, true),
  ('6262e8a2-cc4d-5c6f-a45c-19b0f8aa3dd1', 'Municipalidad de Osorno', 'Beca Cultural', 'Beca Municipal de las Artes Osorno', '$1.500.000 para cada uno de los cuatro ganadores (versión 2027).', 'BENEFICIO: $1.500.000 para cada uno de los cuatro ganadores (versión 2027).
REQUISITOS PRINCIPALES: Tener entre 7 y 25 años; Haber nacido y vivir en Osorno, o vivir en Osorno y haber iniciado ahí tus estudios artísticos; Estar en estudio, perfeccionamiento o titulación en música clásica, canto lírico, artes visuales, danza o teatro; Tener una situación socioeconómica que te impida pagar esos estudios; No tener otra beca para lo mismo.
LÍMITES: No es solo para educación superior: también pueden postular niños y escolares.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.quintadimension.cl/2026/10/13/jovenes-talentos-de-la-ciudad-ya-pueden-postular-a-la-beca-municipal-de-las-artes-2027/ (revisada el 24/12/2026).', '$1.500.000 para cada uno de los cuatro ganadores (versión 2027).', 'MONETARIA', 1500000, 'ANUAL', NULL, NULL, 'https://www.quintadimension.cl/2026/10/13/jovenes-talentos-de-la-ciudad-ya-pueden-postular-a-la-beca-municipal-de-las-artes-2027/', 'Último proceso conocido: el de 2027 cerró el 30 de noviembre de 2026, en la Oficina de Partes, Mackenna 851. Las fechas del próximo proceso no están publicadas. Consultas en museosyarchivos@imo.cl.', NULL, NULL, NULL, true, true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Fundación AES Chile', 'Beca de Mantención', 'Beca Aporte Alto Maipo Educación Superior', '$1.000.000 en dos cuotas iguales (valor 2026).', 'BENEFICIO: $1.000.000 en dos cuotas iguales (valor 2026).
REQUISITOS PRINCIPALES: Vivir en San José de Maipo; Estar matriculado en una universidad, instituto profesional o CFT acreditado; Si estás en primer año, promedio de enseñanza media de 5,0 o más; Desde segundo año, promedio de 5,0 con 75% de los ramos aprobados, o de 4,5 con todos aprobados.
LÍMITES: Se puede renovar hasta por cinco años. La segunda cuota se paga con el certificado de alumno regular del segundo semestre. El mismo programa tiene becas de talento artístico (escolares) y de deportista destacado, y solo puedes postular a una. Es distinta de la beca de la Municipalidad de San José de Maipo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: reglamento de la XIV versión, https://www.fundacionaesgener.cl/wp-content/uploads/2026/05/Reglamento-Beca-Aporte-Alto-Maipo-XIV-version.pdf (revisada el 24/12/2026).', '$1.000.000 en dos cuotas iguales (valor 2026).', 'MONETARIA', 1000000, 'ANUAL', NULL, NULL, 'https://www.altomaipo.com/consejo-local-san-jose-de-maipo-sesiona-para-dar-inicio-al-programa-beca-aporte-alto-maipo-xiv-version/', 'Último proceso conocido: del 8 de mayo al 5 de junio de 2026, en Comercio 19.762, San José de Maipo, o al correo fondo.concursable@aes.com. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Municipalidad de Guaitecas', 'Beca de Excelencia Académica', 'Beca de Excelencia AquaChile Guaitecas', '$1.000.000 al año, de libre disposición (valor 2026).', 'BENEFICIO: $1.000.000 al año, de libre disposición (valor 2026).
REQUISITOS PRINCIPALES: Que tú, tus padres o tus tutores vivan en la comuna de Guaitecas; Ser alumno regular de una institución de educación superior reconocida por el Estado, con clases presenciales; Si estás en primer año, promedio de enseñanza media sobre 6,0; Desde segundo año, promedio sobre 5,5 el año anterior; No haber suspendido la carrera ni tener ya una profesión.
LÍMITES: La entregan AquaChile y la Municipalidad de Guaitecas. Solo un beneficiario por grupo familiar y no acepta cambios de carrera ni posgrados. Suma puntos que la carrera sirva al desarrollo de la comuna. Es distinta de la Beca de Incentivo Escolar.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://muniguaitecas.cl/wp-content/uploads/2026/04/Becas-Excelencia-2026-1.pdf (revisada el 24/12/2026).', '$1.000.000 al año, de libre disposición (valor 2026).', 'MONETARIA', 1000000, 'ANUAL', NULL, NULL, 'https://muniguaitecas.cl/2026/04/07/bases-beca-de-excelencia-y-ficha-de-postulacion-guaitecas-2026/', 'Último proceso conocido: del 6 de abril al 1 de mayo de 2026, al correo becasguaitecas@aquachile.com. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('96999245-cf63-526b-b36f-65e885296d0b', 'Municipalidad de Empedrado', 'Beca de Mantención', 'Beca de Residencia Estudiantil Empedrado en Talca', 'Alojamiento gratuito en Talca durante el año académico.', 'BENEFICIO: Alojamiento gratuito en Talca durante el año académico.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Empedrado; Cursar educación superior en Talca.
LÍMITES: En 2025 vivían 30 estudiantes en cinco departamentos y dos casas de Bienes Nacionales, a cargo de la municipalidad. La fuente no publica los demás requisitos. Es distinta de la beca mensual en dinero.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://redaraucania.com/regional/estudiantes-de-empedrado-inician-ano-academico-en-talca-gracias-a-beca (revisada el 24/12/2026).', 'Alojamiento gratuito en Talca durante el año académico.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://redaraucania.com/regional/estudiantes-de-empedrado-inician-ano-academico-en-talca-gracias-a-beca', 'Último proceso conocido: los becados de 2025 entraron en marzo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', NULL, NULL, NULL, true, true);
CREATE TEMP TABLE d41 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d41 VALUES
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Cédula de identidad por ambos lados', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Cartola del Registro Social de Hogares', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Certificado de residencia', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Un respaldo de domicilio: contrato o dominio, boletas de servicios o certificado de atención de salud', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Certificado de alumno regular', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Notas del año anterior con el detalle de ramos', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Carta de recomendación de un docente', true),
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'Declaración jurada simple, si tienes 25 años o más', false),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Cédula de identidad por ambos lados', true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Certificado de notas de enseñanza media y de ranking, si estás en primer año', true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Concentración de notas y avance curricular del año anterior, desde segundo año', true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Certificado de alumno regular del primer semestre', true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Certificado del Registro Social de Hogares en la comuna', true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Comprobantes de los dos ingresos principales del hogar', true),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Certificado de nacimiento de tu hijo, si tiene 3 años o menos', false),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'Registro de discapacidad del SENADIS o de la COMPIN, si corresponde', false),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Ficha de postulación', true),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Certificado de alumno regular', true),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Certificado de notas de enseñanza media, si estás en primer año', true),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Certificado de notas del año anterior, desde segundo año', true),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Cartola del Registro Social de Hogares que acredite residencia', true),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'Carta de presentación de hasta una página', true);
CREATE TEMP TABLE r41 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r41 VALUES
  ('0e8682fa-5f4e-5c58-9d66-3c9c2d83f225', 'II'),
  ('6262e8a2-cc4d-5c6f-a45c-19b0f8aa3dd1', 'X'),
  ('04e6da2b-e89e-5419-8278-1d13a19db8ae', 'RM'),
  ('fc0fc028-400d-5bda-8d04-a1b691a5198d', 'XI'),
  ('96999245-cf63-526b-b36f-65e885296d0b', 'VII');
CREATE TEMP TABLE x41 (public_id uuid PRIMARY KEY, nombre text, corta text, monto text, larga text, url text, periodo text, reactivar boolean, rsh integer, md5_antes text) ON COMMIT DROP;
INSERT INTO x41 VALUES
  ('eda4c362-f3a8-41df-a241-254c9746293f', 'Beca Municipal Dr. Joaquín Contreras Silva', 'Aporte económico para tus estudios. La fuente de 2026 no publica el monto.', 'Aporte económico para tus estudios. La fuente de 2026 no publica el monto.', 'BENEFICIO: Aporte económico para tus estudios. La fuente de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Requínoa; Cursar educación superior; también la reciben alumnos de básica y media.
LÍMITES: En 2026 la recibieron 155 estudiantes de todos los niveles. El reglamento de 2014 pedía ser alumno regular, vivir en Requínoa y acreditar la situación socioeconómica. Confirma si sigue igual.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://eltipografo.cl/2026/05/mas-de-150-estudiantes-de-requinoa-recibieron-beca-municipal-dr-joaquin-contreras-silva (revisada el 24/12/2026).', 'https://eltipografo.cl/2026/05/mas-de-150-estudiantes-de-requinoa-recibieron-beca-municipal-dr-joaquin-contreras-silva', 'Último proceso conocido: las becas de 2026 se entregaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, NULL, 'eb8b94b81993c3d31097faa0154659f6'),
  ('7197d2ad-6e5a-410a-b2d4-80df47863d32', 'Beca Municipal de Apoyo a la Educación Superior Panquehue', '$200.000 en un solo aporte al año (valor 2025).', '$200.000 en un solo aporte al año (valor 2025).', 'BENEFICIO: $200.000 en un solo aporte al año (valor 2025).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Panquehue; Haber egresado de enseñanza media y estudiar en una universidad, instituto profesional o CFT.
LÍMITES: Sirve para matrícula, arancel, materiales y pasajes, y hay que rendir los gastos; en 2025, antes del 15 de diciembre. En 2024 se pedía ser de primer ingreso, promedio de enseñanza media de 5,5 o más, Registro Social de Hogares en la comuna y una entrevista en la DIDECO. Confirma si siguen iguales.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://radioaconcagua.cl/panquehue-jovenes-reciben-becas-para-educacion-superior/ (revisada el 24/12/2026).', 'https://radioaconcagua.cl/panquehue-jovenes-reciben-becas-para-educacion-superior/', 'Último proceso conocido: las becas de 2025 se entregaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO.', true, NULL, '1b36a1473ff6f9e6295e1a437f54b9f0'),
  ('d451029f-468b-4e34-b758-aebe08749491', 'Beca Pedro Aguirre Cerda Calle Larga', 'Aporte económico para tus estudios. La fuente de 2025 no publica el monto por estudiante.', 'Aporte económico para tus estudios. La fuente de 2025 no publica el monto por estudiante.', 'BENEFICIO: Aporte económico para tus estudios. La fuente de 2025 no publica el monto por estudiante.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Calle Larga; Cursar enseñanza media, técnica o superior; Tener buen rendimiento académico; la fuente no publica la nota mínima.
LÍMITES: En 2025 la recibieron 205 estudiantes: 87 de educación superior, 23 de nivel técnico superior y 95 de enseñanza media, con $30.350.000 en total.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.elinformador.cl/comunas-de-aconcagua/calle-larga-premia-el-esfuerzo-mas-de-200-estudiantes-recibieron-la-beca-pedro-aguirre-cerda/ (revisada el 24/12/2026).', 'https://www.elinformador.cl/comunas-de-aconcagua/calle-larga-premia-el-esfuerzo-mas-de-200-estudiantes-recibieron-la-beca-pedro-aguirre-cerda/', 'Último proceso conocido: las becas de 2025 se entregaron en junio de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la DIDECO.', true, NULL, '184e5869acf468195d096b6fe0d9914f'),
  ('b57476f8-6347-4d22-bfb9-86691e11c7ef', 'Beca de Educación Superior Cholchol', 'Aporte económico para tus estudios. La fuente de 2025 no publica el monto.', 'Aporte económico para tus estudios. La fuente de 2025 no publica el monto.', 'BENEFICIO: Aporte económico para tus estudios. La fuente de 2025 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Cholchol; Cursar educación superior, técnica o universitaria.
LÍMITES: En 2025 la recibieron 100 estudiantes. La fuente no publica los demás requisitos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.eldiariodelaaraucania.cl/2025/05/28/becas-municipales-cholchol-jovenes-beneficiados/ (revisada el 24/12/2026).', 'https://www.eldiariodelaaraucania.cl/2025/05/28/becas-municipales-cholchol-jovenes-beneficiados/', 'Último proceso conocido: las becas de 2025 se entregaron en mayo de ese año. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, NULL, '5cab38ea80a0c54004bf432f676bf750'),
  ('1b5925f3-e30d-450b-a42a-6f368591fc2f', 'Beca de Incentivo Escolar Guaitecas', '$300.000 en una cuota para educación superior (valor 2026).', '$300.000 en una cuota para educación superior (valor 2026).', 'BENEFICIO: $300.000 en una cuota para educación superior (valor 2026).
REQUISITOS PRINCIPALES: Haber estudiado en la comuna de Guaitecas al menos 3 años desde 6.º básico; Registro Social de Hogares de hasta 60%; Haber aprobado al menos el 70% de los ramos del año anterior.
LÍMITES: En 2026 había hasta 50 cupos de educación superior. También hay cupos para enseñanza media, con otro monto. Es distinta de la Beca de Excelencia AquaChile.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://muniguaitecas.cl/category/noticias/social/ (aviso del 13/5/2026) (revisada el 24/12/2026).', 'https://muniguaitecas.cl/2026/05/13/postulaciones-beca-incentivo-escolar-2026/', 'Último proceso conocido: del 13 de mayo al 1 de junio de 2026. Las fechas del próximo proceso no están publicadas.', true, 60, 'edcc6755ffb3c3c4c011f63db949504f'),
  ('c5cfe29b-bcad-40cf-b296-28c1bcee2828', 'Beca Municipal de Educación Superior Empedrado', 'Beca mensual en dinero. La fuente de 2025 no publica el monto.', 'Beca mensual en dinero. La fuente de 2025 no publica el monto.', 'BENEFICIO: Beca mensual en dinero. La fuente de 2025 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Empedrado; Cursar educación superior.
LÍMITES: Una ficha municipal anterior, sin año, indicaba $30.000 al mes, Registro Social de Hogares en Empedrado y renovación cada semestre. Confirma si siguen iguales. Es distinta de la residencia en Talca.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://redaraucania.com/regional/estudiantes-de-empedrado-inician-ano-academico-en-talca-gracias-a-beca (revisada el 24/12/2026).', 'https://redaraucania.com/regional/estudiantes-de-empedrado-inician-ano-academico-en-talca-gracias-a-beca', 'Último dato conocido: en marzo de 2025 la municipalidad la seguía entregando. Las fechas del próximo proceso no están publicadas. Consulta en la municipalidad.', true, NULL, 'cd75c859a64e12648f151925aa52e486'),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db', 'Beca Municipal Teno', '$200.000 para quienes entran a la educación superior (valor 2026).', '$200.000 para quienes entran a la educación superior (valor 2026).', 'BENEFICIO: $200.000 para quienes entran a la educación superior (valor 2026).
REQUISITOS PRINCIPALES: Estudiante de familia de Teno, buen rendimiento académico acreditado con notas y condición de alumno regular; Primer ingreso superior presenta NEM.
LÍMITES: En 2026 la recibieron 122 jóvenes que entran a la educación superior. También hay $100.000 para quienes entran a enseñanza media.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.teno.cl/portal2/beca-municipal-2026/ y https://www.teninafm.cl/2026/12/la-municipalidad-de-teno-destaco-el-esfuerzo-y-la-dedicacion-de-228-alumnos-de-la-comuna-con-su-beca-municipal/ (revisada el 24/12/2026).', 'https://www.teno.cl/portal2/beca-municipal-2026/', 'Último proceso conocido: del 7 de septiembre de 2026 al 21 de septiembre de 2026. Suele abrirse cada año en fechas parecidas.', false, NULL, '92939a8a43c6c88b35ec264e95d6c0b3');
CREATE TEMP TABLE xd41 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO xd41 VALUES
  ('1b5925f3-e30d-450b-a42a-6f368591fc2f', 'Ficha de postulación', true),
  ('1b5925f3-e30d-450b-a42a-6f368591fc2f', 'Certificado de alumno regular', true),
  ('1b5925f3-e30d-450b-a42a-6f368591fc2f', 'Certificado de estudios en la comuna de Guaitecas por al menos 3 años', true),
  ('1b5925f3-e30d-450b-a42a-6f368591fc2f', 'Registro Social de Hogares', true),
  ('1b5925f3-e30d-450b-a42a-6f368591fc2f', 'Certificado de notas del año anterior', true);
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: sin la nota interna «TRAZABILIDAD EDITORIAL:».
  SELECT count(*) INTO n FROM becas b JOIN x41 x USING (public_id) WHERE b.estado_activa = NOT x.reactivar AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga,''),'(?i)\s*TRAZABILIDAD EDITORIAL:.*$','')) = x.md5_antes;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de fichas existentes: % de 7. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) JOIN x41 USING (public_id) WHERE reactivar;
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: % ya existen. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote41_20261224 AS SELECT x.nombre FROM i41 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i41 x JOIN instituciones_agregadas_lote41_20261224 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n41 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 5 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 5. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r41 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 5 THEN RAISE EXCEPTION 'Guardia de regiones: % de 5. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n41 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n41 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n41 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d41 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r41 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_corregidas_lote41_20261224 AS SELECT b.public_id, b.nombre, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial, b.periodo_postulacion, b.estado_activa, b.convocatoria_anual, b.fecha_inicio_postulacion, b.fecha_cierre_postulacion FROM becas b JOIN x41 USING (public_id);
CREATE TABLE requisitos_corregidos_lote41_20261224 AS SELECT r.id_requisito, r.rsh_maximo_porcentaje FROM requisitos_perfil r JOIN becas USING (id_beca) JOIN x41 USING (public_id) WHERE rsh IS NOT NULL;
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = x.rsh FROM becas b JOIN x41 x USING (public_id) WHERE r.id_beca = b.id_beca AND x.rsh IS NOT NULL;
-- Esta municipalidad existe solo en producción: en la copia local cambia 0 filas.
CREATE TABLE instituciones_corregidas_lote41_20261224 AS SELECT id_institucion, nombre FROM instituciones WHERE nombre = 'Municipalidad de Hualane' AND NOT EXISTS (SELECT 1 FROM instituciones WHERE nombre = 'Municipalidad de Hualañé');
UPDATE instituciones i SET nombre = 'Municipalidad de Hualañé' FROM instituciones_corregidas_lote41_20261224 x WHERE i.id_institucion = x.id_institucion;
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url, periodo_postulacion = x.periodo, estado_activa = true, convocatoria_anual = true,
  fecha_inicio_postulacion = CASE WHEN x.reactivar THEN NULL ELSE b.fecha_inicio_postulacion END, fecha_cierre_postulacion = CASE WHEN x.reactivar THEN NULL ELSE b.fecha_cierre_postulacion END FROM x41 x WHERE b.public_id = x.public_id;
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM xd41 d JOIN becas b USING (public_id);
CREATE TABLE becas_agregadas_lote41_20261224 AS SELECT public_id FROM n41;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote41_20261224 USING (public_id);
  IF n <> 5 THEN RAISE EXCEPTION 'Guardia final: % de 5. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM requisitos_corregidos_lote41_20261224;
  IF n <> 1 THEN RAISE EXCEPTION 'Guardia de RSH: % de 1. No se cambia nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote41_20261224) AS agregadas, (SELECT count(*) FROM becas_corregidas_lote41_20261224) AS corregidas, (SELECT count(*) FROM instituciones_corregidas_lote41_20261224) AS municipalidades, (SELECT count(*) FROM instituciones_agregadas_lote41_20261224) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
