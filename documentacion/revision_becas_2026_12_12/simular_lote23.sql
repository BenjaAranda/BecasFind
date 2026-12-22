-- SIMULACRO (termina en ROLLBACK). Lote 23 · Diez becas municipales inactivas con fuente oficial de 2025 o 2026, La Calera, La Granja, cuatro plazos de 2027 y el nombre de Maullín.
-- Fuentes leídas el 21 y 22/12/2026: ver revision_lote23.csv. Sigue en revisión Trehuaco.
-- Requiere el lote 22 aplicado. Para deshacer: revertir_lote23.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote22_20261222') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 22 (no existe becas_respaldo_lote22_20261222). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote23_20261222') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 23 ya fue aplicado (existe becas_respaldo_lote23_20261222).';
  END IF;
END $g$;

CREATE TEMP TABLE c23 (public_id uuid PRIMARY KEY, reactivar boolean, nombre text, url text, monto text, corta text, larga text, periodo text, inicio date, cierre date, rsh integer) ON COMMIT DROP;
INSERT INTO c23 VALUES
  ('519fa77e-9675-4302-b018-369fad80bd7f', true, 'Beca Municipal de Educación Superior Pirque', 'https://www.pirque.cl/municipalidad-de-pirque-entrega-28-becas-de-educacion-superior-a-estudiantes-de-la-comuna/', 'Aporte en dinero en dos cuotas. En 2026 se repartieron $16.800.000 entre 28 becas; el monto por estudiante no se publica.', 'Aporte municipal en dos cuotas para estudiantes de educación superior de Pirque. En 2026 se entregaron 28 becas.', 'ALCANCE VERIFICADO: Noticia de la Municipalidad de Pirque del 29 de mayo de 2026.
BENEFICIO: Aporte en dinero en dos cuotas. En 2026 se repartieron $16.800.000 entre 28 becas; el monto por estudiante no se publica.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Pirque.
LÍMITES: La noticia no publica fechas de postulación, puntaje de Registro Social de Hogares ni notas mínimas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', 'La municipalidad entregó las becas 2026 en mayo. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', true, NULL, 'https://www.recoleta.cl/2026/04/15/atencion-estudiantes-de-recoleta-ya-puedes-postular-a-la-beca-de-educacion-superior-2/', '$350.000 al año en dos cuotas de $175.000, más alimentación de $107.000 mensuales por siete meses, o $54.000 si ya hay apoyo JUNAEB (valores 2026).', 'Aporte municipal de $350.000 al año y apoyo de alimentación por siete meses para estudiantes de educación superior de Recoleta (valores 2026).', 'ALCANCE VERIFICADO: Convocatoria 2026 de la Municipalidad de Recoleta, publicada el 15 de abril de 2026.
BENEFICIO: $350.000 al año en dos cuotas de $175.000. Suma alimentación de $107.000 mensuales por siete meses, o $54.000 si el estudiante ya recibe apoyo de JUNAEB.
REQUISITOS PRINCIPALES: Vivir en Recoleta; cursar la primera carrera de pregrado; promedio de notas 5,0; no tener gratuidad.
LÍMITES: No pueden postular estudiantes con gratuidad. Las fechas de 2027 no están publicadas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Último proceso conocido: postulación hasta el 30 de abril de 2026. Las fechas del próximo proceso no están publicadas.', NULL, '2026-04-30', NULL),
  ('825e30aa-51eb-4d0a-aba5-7a25a3ea508e', true, NULL, 'https://munivicuna.cl/2026/04/27/vicuna-impulsa-el-futuro-municipio-entrega-160-becas-de-educacion-superior', 'Aporte en dinero para traslado, estadía, mensualidades o matrícula. El monto por estudiante no se publica.', 'Aporte municipal para traslado, estadía, mensualidades o matrícula de estudiantes de educación superior de Vicuña. En 2026 se entregaron 160 becas.', 'ALCANCE VERIFICADO: Noticia de la Municipalidad de Vicuña del 27 de abril de 2026.
BENEFICIO: Aporte en dinero para traslado, estadía, mensualidades o matrícula. En 2026 se entregaron 160 becas; el monto por estudiante no se publica.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Vicuña.
LÍMITES: La noticia no publica fechas de postulación, puntaje de Registro Social de Hogares ni notas mínimas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', 'La municipalidad entregó las becas 2026 en abril. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', true, 'Beca Municipal IMAC Alto del Carmen', 'https://www.munialtodelcarmen.cl/web/wp-content/uploads/BASES-BECA-IMAC-2026-5.docx', '$600.000 al año, en diez cuotas de $60.000 (valores 2026).', 'Beca municipal de $600.000 al año, en diez cuotas de $60.000, para estudiantes de educación superior de Alto del Carmen (valores 2026).', 'ALCANCE VERIFICADO: Bases de la Beca IMAC 2026 de la Municipalidad de Alto del Carmen.
BENEFICIO: $600.000 al año, en diez cuotas de $60.000. En 2026 hubo 87 cupos.
REQUISITOS PRINCIPALES: Residir en la comuna desde hace al menos tres meses; Registro Social de Hogares de hasta 70%; promedio 5,5 en enseñanza media o 4,5 en educación superior.
LÍMITES: No es compatible con la Beca Hogar Universitario Limarí ni con la beca PAES del mismo año. No pueden postular quienes ya tienen un título ni funcionarios municipales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 2 de febrero al 6 de marzo de 2026, con un proceso extraordinario en mayo. Las fechas del próximo proceso no están publicadas.', '2026-02-02', '2026-03-06', 70),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', true, 'Beca Municipal José Panichine Cayún', 'https://rioibanez.cl/2025/08/06/postulaciones-a-beca-municipale-2025-jose-panichine-cayun/', '$450.000 al año en una cuota, según el reglamento de 2023. La convocatoria 2025 no publica el monto.', 'Beca municipal de Río Ibáñez para estudiantes de pregrado presencial con al menos un año de residencia en la comuna.', 'ALCANCE VERIFICADO: Convocatoria 2025 de la Municipalidad de Río Ibáñez y reglamento municipal de 2023.
BENEFICIO: $450.000 al año en una cuota, según el reglamento de 2023. La convocatoria 2025 no publica el monto.
REQUISITOS PRINCIPALES: Un año de residencia en la comuna; Registro Social de Hogares de hasta 70%; cursar una carrera de pregrado presencial.
LÍMITES: No es compatible con la Beca Aysén ni con la Beca Patagonia Aysén.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Último proceso conocido: postulación hasta el 29 de agosto de 2025. Las fechas del próximo proceso no están publicadas.', NULL, '2025-08-29', 70),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', true, NULL, 'https://drive.google.com/file/d/1inlWDte29IiUmvQnk8TzgwWWfDm3F4Uo/view', 'Aporte mensual por un máximo de ocho meses al año, de abril a noviembre. El monto se fija cada año.', 'Aporte municipal mensual, por hasta ocho meses al año, para estudiantes de educación superior de Pelluhue. Se postula en marzo y en agosto.', 'ALCANCE VERIFICADO: Ordenanza municipal 1 de 2026 de la Municipalidad de Pelluhue.
BENEFICIO: Aporte mensual por un máximo de ocho meses al año, de abril a noviembre. El monto se fija cada año.
REQUISITOS PRINCIPALES: Tres años de residencia en Pelluhue según el Registro Social de Hogares; tramo de hasta 70%; estar matriculado en educación superior o en una escuela matriz de orden y seguridad. Desde 2027 se pide promedio 5,0 en enseñanza media o 4,5 en educación superior.
LÍMITES: No incluye carreras 100% e-learning. Se entrega a un integrante por familia y, como excepción, a dos. Si sobra presupuesto se puede aceptar un tramo de hasta 90%.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Se postula y renueva cada semestre, en marzo y en agosto, de forma presencial en el Departamento de Desarrollo Comunitario. Los días exactos de 2027 no están publicados.', NULL, NULL, 70),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', true, NULL, 'https://www.rioverde.cl/noticias/392-proceso-de-beca-municipalidad-de-rio-verde-2026-2', 'En educación superior, según el avance curricular: 0,7 UTM (60% a 79%), 0,8 UTM (80% a 99%) o 1,23 UTM (100%).', 'Aporte municipal en UTM, según el avance curricular, para estudiantes con familia residente en Río Verde.', 'ALCANCE VERIFICADO: Convocatoria 2026 y requisitos de la Municipalidad de Río Verde.
BENEFICIO: En educación superior, según el avance curricular: 0,7 UTM (60% a 79%), 0,8 UTM (80% a 99%) o 1,23 UTM (100%).
REQUISITOS PRINCIPALES: Pertenecer al grupo familiar de un habitante o residente de Río Verde con al menos seis meses de antigüedad; tener un avance curricular de 60% o más.
LÍMITES: No cubre prácticas profesionales. Para seguir en el segundo semestre hay que enviar el certificado de alumno regular en agosto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 1 al 31 de marzo. Los documentos se entregan en la municipalidad o por correo postal a la casilla 41-D de Punta Arenas. Las fechas de 2027 no están publicadas.', '2026-03-01', '2026-03-31', NULL),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', true, NULL, 'https://www.buin.cl/postulacion-beca-educacion-superior-ensenanza-media-2025/', '$150.000 en una sola entrega (valor de la convocatoria 2025).', 'Aporte municipal único de $150.000 para estudiantes de educación superior de Buin sin gratuidad (valor 2025).', 'ALCANCE VERIFICADO: Convocatoria 2025 y afiches 2026 de la Municipalidad de Buin.
BENEFICIO: $150.000 en una sola entrega. La convocatoria 2025 tuvo 266 cupos.
REQUISITOS PRINCIPALES: Residir en Buin; ser alumno regular; no tener gratuidad; Registro Social de Hogares entre 40% y 90%; promedio 5,0 o más en el último año cursado.
LÍMITES: El monto y los requisitos son de la convocatoria 2025. Los afiches de 2026 solo publican las fechas y los resultados.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 24 de marzo al 2 de abril, en el Centro Cultural de Buin. Las fechas de 2027 no están publicadas.', '2026-03-24', '2026-04-02', 90),
  ('76dd2495-a281-43f2-a696-aa0353e9501e', true, 'Beca Municipal de Educación Superior Codegua', 'https://www.municipalidaddecodegua.cl/asset/BANNER-BECA-EDUCACIÓN-SUPERIOR-2026.jpg', 'Aporte en dinero. El monto de 2026 no está publicado.', 'Aporte municipal para estudiantes de educación superior de Codegua. La municipalidad publicó los resultados del proceso 2026.', 'ALCANCE VERIFICADO: Aviso de resultados de la beca de educación superior 2026 de la Municipalidad de Codegua.
BENEFICIO: Aporte en dinero. El monto de 2026 no está publicado.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Codegua. La fuente de 2026 no detalla los demás requisitos.
LÍMITES: El aviso no publica fechas de postulación, puntaje de Registro Social de Hogares ni notas mínimas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', 'La municipalidad publicó los resultados de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL),
  ('e531d2dc-9bfb-4f55-890e-8da5c0362556', true, 'Beca Municipal de Educación Superior Paillaco', 'https://www.munipaillaco.cl/wp-content/uploads/2025/03/Acta-N%C2%B010.pdf', '2 UF mensuales de marzo a diciembre, mientras dure la carrera y se renueve el beneficio.', 'Aporte municipal de 2 UF mensuales, de marzo a diciembre, para estudiantes de educación superior de Paillaco.', 'ALCANCE VERIFICADO: Acta 10 del Concejo Municipal de Paillaco, del 5 de marzo de 2025.
BENEFICIO: 2 UF mensuales de marzo a diciembre, por los cuatro o cinco años de la carrera si se renueva cada año.
REQUISITOS PRINCIPALES: El acta considera el rendimiento y la situación de vulnerabilidad del estudiante. No detalla los demás requisitos.
LÍMITES: Tiene pocos cupos: ocho estudiantes la recibían en 2024. Es distinta de la beca municipal de apoyo a la matrícula. Las fechas de postulación no están publicadas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', 'Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', false, 'Beca Municipal Educación Superior La Calera', 'https://lacalera.cl/abierto-proceso-de-postulacion-a-la-beca-municipal-educacion-superior-2025/', 'Aporte en dinero para gastos de estudio. El monto por estudiante no está publicado para 2025 ni 2026.', 'Aporte municipal en dinero para estudiantes de educación superior de La Calera. Se renueva cada semestre.', 'ALCANCE VERIFICADO: Convocatoria 2025 y aviso de renovación 2026 de la Municipalidad de La Calera.
BENEFICIO: Aporte en dinero para gastos de estudio. El monto por estudiante no está publicado para 2025 ni 2026.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de La Calera, con Registro Social de Hogares. En 2025 se pidió promedio 6,0, 5,5 o 5,0 según el caso.
LÍMITES: Para renovar se aceptan como máximo dos ramos reprobados. La renovación de 2026 fue solo para quienes recibieron la beca en el primer semestre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Postulación 2025: del 3 al 31 de marzo, en lacalera.cl. La renovación del segundo semestre de 2026 cerró el 21 de agosto. Las fechas de 2027 no están publicadas.', NULL, NULL, NULL),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', false, 'Beca de Enseñanza Superior Maullín', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', false, NULL, 'https://www.municipalidadlagranja.cl/tramites/becas-estudiantiles/', NULL, NULL, NULL, 'Proceso 2026: del 2 de marzo al 10 de abril de 2026. Las fechas de 2027 no están publicadas.', '2026-03-02', '2026-04-10', NULL),
  ('2c40d3ea-34c8-4687-b02a-fdf3eb26418e', false, NULL, NULL, NULL, NULL, NULL, 'Estudiantes nuevos 2027: del 20 al 22 de enero de 2027, con matrícula vigente, en el sistema InfoAlumnos.', '2027-01-20', '2027-01-22', NULL),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a', false, NULL, NULL, NULL, NULL, NULL, 'Estudiantes nuevos 2027: del 19 al 28 de enero de 2027. Estudiantes antiguos: del 13 de octubre al 15 de diciembre de 2026. Se postula en el FOCES (foces.uchile.cl) y cada facultad fija su plazo de acreditación socioeconómica.', '2027-01-19', '2027-01-28', NULL),
  ('214dac55-77e8-440a-80db-37c3c18e15f5', false, NULL, NULL, NULL, NULL, NULL, 'Admisión 2027: postulación del 19 de noviembre de 2026 al 7 de enero de 2027.', NULL, '2027-01-07', NULL),
  ('bc2eb567-a143-4bf6-9fdb-ef1e722e9df1', false, NULL, NULL, NULL, NULL, NULL, 'Admisión 2027: postulación del 19 de octubre de 2026 al 28 de enero de 2027.', NULL, NULL, NULL);

CREATE TEMP TABLE d23 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d23 VALUES
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'Cédula de identidad por ambos lados', true),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'Cartola del Registro Social de Hogares 2026', true),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'Certificado de alumno regular', true),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'Certificado de notas o de asignaturas aprobadas, según el caso', true),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'Certificado de arancel anual', true),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'Documento que acredite la situación de gratuidad', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Formulario de postulación', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Cédula de identidad', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Certificado de notas', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Certificado de alumno regular', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Cartola del Registro Social de Hogares', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Acreditación de ingresos del grupo familiar', true),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'Certificados de salud, práctica o hijos, si corresponde', false),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'Certificado de alumno regular', true),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'Cédula de identidad', true),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'Cartola del Registro Social de Hogares', true),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'Certificado de residencia de la junta de vecinos', true),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'Certificado de notas, para quienes renuevan', false),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'Acreditación de una situación especial, si corresponde', false),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Cédula de identidad', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Comprobante de matrícula o certificado de alumno regular', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Malla curricular', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Certificado de notas', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Certificado de afiliación AFP del grupo familiar', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Cotizaciones previsionales de los últimos 12 meses del grupo familiar', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Liquidaciones de sueldo o pensiones del grupo familiar', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Contratos de trabajo, si los hubiera', false),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Ficha de postulación', true),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'Certificado médico, si corresponde', false),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Formulario de solicitud de la beca', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Certificado de alumno regular', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Malla y avance curricular con porcentaje', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Certificado de notas del semestre anterior', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Cédula de identidad del solicitante y del estudiante', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Datos de la cuenta bancaria del estudiante', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Documento que acredite residencia o trabajo en Río Verde por seis meses o más', true),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'Certificado de nacimiento, si corresponde', false),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'Cédula de identidad por ambos lados', true),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'Cartola del Registro Social de Hogares de la comuna', true),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'Certificado de alumno regular', true),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'Certificado de notas del último año cursado', true),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'Documentos de la situación económica de la familia', true),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'Credencial de discapacidad o certificado médico, si corresponde', false),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Cédula de identidad', true),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Cuenta RUT', true),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Concentración de notas de enseñanza media o certificado de notas del último semestre', true),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Certificado de alumno regular o de matrícula', true),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Tres últimas liquidaciones de sueldo del grupo familiar', true),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Cartola del Registro Social de Hogares', true),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Comprobantes de pensión, jubilación o alimentos, si corresponde', false),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Certificados médicos, si corresponde', false),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'Declaración de gastos, si no hay sueldo fijo', false);

DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c23 c ON c.public_id = b.public_id WHERE c.reactivar AND NOT b.estado_activa;
  IF n <> 10 THEN RAISE EXCEPTION 'Guardia de fichas: % de 10 inactivas por reactivar. No se aplica nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c23 c ON c.public_id = b.public_id WHERE NOT c.reactivar AND b.estado_activa AND b.convocatoria_anual;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de fichas: % de 7 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca JOIN c23 c ON c.public_id = b.public_id
    WHERE c.public_id IN (SELECT public_id FROM d23);
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c23 c ON c.public_id = b.public_id
    WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % fichas ya tienen RSH. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote23_20261222 AS SELECT b.* FROM becas b JOIN c23 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote23_20261222 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c23 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote23_20261222 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET
  estado_activa = b.estado_activa OR c.reactivar,
  convocatoria_anual = b.convocatoria_anual OR c.reactivar,
  nombre = COALESCE(c.nombre, b.nombre),
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  descripcion_corta = COALESCE(c.corta, b.descripcion_corta),
  descripcion_larga = COALESCE(c.larga, b.descripcion_larga),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  fecha_inicio_postulacion = COALESCE(c.inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.cierre, b.fecha_cierre_postulacion),
  version = b.version + 1
FROM c23 c WHERE c.public_id = b.public_id;

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, c.rsh FROM c23 c JOIN becas b ON b.public_id = c.public_id WHERE c.rsh IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d23 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote23_20261222 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote23_20261222 r ON r.public_id = b.public_id WHERE b.version = r.version + 1) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote23_20261222) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c23 c ON c.public_id = b.public_id
     WHERE r.rsh_maximo_porcentaje = c.rsh) AS rsh_cargados;

ROLLBACK;
