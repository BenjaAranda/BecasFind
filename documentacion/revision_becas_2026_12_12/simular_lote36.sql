-- SIMULACRO (termina en ROLLBACK).
-- Lote 36 · Agrega 19 becas nuevas (empresas, cajas de compensación, fundaciones y municipios) y corrige 2 activas. No borra fichas.
-- Pedido por Benja el 23/12/2026 («publica el PR 64 en producción, API y web y continua»). Comparadas con las 816 fichas para no repetir.
-- Requiere el lote 35 y un pg_dump previo. Detalle: agregadas_lote36.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote35_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 35. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote36_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 36 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i36 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i36 VALUES
  ('Minera El Abra', 'IMP-7acda18c', 'Empresa Privada'),
  ('SCM Carola', 'IMP-70ce8d9a', 'Empresa Privada'),
  ('Kinross Chile', 'IMP-b8a88272', 'Empresa Privada'),
  ('ENGIE Chile', 'IMP-59ff56ae', 'Empresa Privada'),
  ('OTIC de la Construcción', 'IMP-f181ea07', 'Empresa Privada'),
  ('Caja La Araucana', 'IMP-61751dee', 'Empresa Privada'),
  ('Caja Los Héroes', 'IMP-2b420f3b', 'Empresa Privada'),
  ('Caja 18', 'IMP-6d424d6d', 'Empresa Privada'),
  ('Caja Los Andes', 'IMP-775b3c47', 'Empresa Privada'),
  ('Fundación Cámara Chilena de la Construcción', 'IMP-9f8b2afb', 'Fundación'),
  ('Fundación Metas', 'IMP-b2d6931a', 'Fundación'),
  ('Fundación Las Araucarias de Linderos', 'IMP-e9621b3c', 'Fundación'),
  ('Municipalidad de Quellon', 'IMP-e32a0fd6', 'Municipal'),
  ('Municipalidad de Ollagüe', 'IMP-8c774956', 'Municipal');
CREATE TEMP TABLE n36 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n36 VALUES
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Minera El Abra', 'Beca de Arancel', 'Beca Indígena El Abra', 'Hasta $2.400.000 al año para carreras universitarias y hasta $1.600.000 para carreras técnicas (valores 2026).', 'BENEFICIO: Hasta $2.400.000 al año para carreras universitarias y hasta $1.600.000 para carreras técnicas (valores 2026).
REQUISITOS PRINCIPALES: Ser socio, o hijo de un socio, de una comunidad indígena de Alto El Loa, o de una comunidad o asociación indígena de Calama vigente en CONADI; Estar matriculado en una institución de educación superior reconocida, presencial o virtual; No tener una licenciatura o un título profesional.
LÍMITES: Cubre el arancel, no la matrícula. Hasta un 25% se puede usar en gastos complementarios; si tienes gratuidad, solo cubre esos gastos. Con un ramo reprobado se paga como máximo el 90%, y con dos o más no puedes postular. Pide un compromiso comunitario.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.elabra.cl/wp-content/uploads/2026/04/BASES-BECA-INDIGENA-EL-ABRA-2026.pdf (revisada el 23/12/2026).', 'Hasta $2.400.000 al año para carreras universitarias y hasta $1.600.000 para carreras técnicas (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.elabra.cl/wp-content/uploads/2026/04/BASES-BECA-INDIGENA-EL-ABRA-2026.pdf', 'Último proceso conocido: del 3 al 27 de abril de 2026. Consultas en becaselabra@insus.cl. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'SCM Carola', 'Beca de Excelencia Académica', 'Beca Jóvenes Talentos SCM Carola', '$1.000.000 al año (valor 2026).', 'BENEFICIO: $1.000.000 al año (valor 2026).
REQUISITOS PRINCIPALES: Vivir en Tierra Amarilla; Estudiar una carrera técnica o profesional relacionada con la minería; No tener otra beca similar de una empresa minera.
LÍMITES: En 2026 entregó 20 becas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://scmcarola.cl/becas/ (revisada el 23/12/2026).', '$1.000.000 al año (valor 2026).', 'MONETARIA', 1000000, 'ANUAL', NULL, NULL, 'https://scmcarola.cl/becas/', 'Último proceso conocido: del 9 al 31 de marzo de 2026, en línea. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'SCM Carola', 'Beca de Mantención', 'Beca Jóvenes de Pueblos Originarios SCM Carola', '$1.000.000 al año (valor 2026).', 'BENEFICIO: $1.000.000 al año (valor 2026).
REQUISITOS PRINCIPALES: Tener calidad indígena acreditada por CONADI; Pertenecer a una comunidad indígena de Tierra Amarilla; Estudiar cualquier carrera de educación superior.
LÍMITES: En 2026 entregó 20 becas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://scmcarola.cl/becas-indigenas/ (revisada el 23/12/2026).', '$1.000.000 al año (valor 2026).', 'MONETARIA', 1000000, 'ANUAL', NULL, NULL, 'https://scmcarola.cl/becas-indigenas/', 'Último proceso conocido: del 18 de mayo al 5 de junio de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('e969d05d-ee53-5b5b-90b5-419858fa42d3', 'Kinross Chile', 'Beca de Mantención', 'Beca Kinross de Educación Superior', 'US$2.000 al año, en dos cuotas semestrales pagadas en pesos, hasta por 12 semestres.', 'BENEFICIO: US$2.000 al año, en dos cuotas semestrales pagadas en pesos, hasta por 12 semestres.
REQUISITOS PRINCIPALES: Haber egresado de un colegio o liceo de Copiapó o Tierra Amarilla hace tres años o menos; Estar matriculado en primer año en una universidad reconocida por el Estado; Cursar una carrera de ocho semestres o más; Haber rendido la PAES.
LÍMITES: Se mantiene durante la carrera si conservas tu rendimiento y tu calidad de alumno regular. La documentación completa está en las bases, en kinrosschile.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://infomineria.cl/kinross-abre-postulaciones-a-su-beca-de-educacion-superior-2026-con-financiamiento-de-us-2-000-anuales/ y https://www.reporteminero.cl/noticia/noticias/2026/03/beca-kinross-2026-postulaciones-copiapo-tierra-amarilla (revisada el 23/12/2026).', 'US$2.000 al año, en dos cuotas semestrales pagadas en pesos, hasta por 12 semestres.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://infomineria.cl/kinross-abre-postulaciones-a-su-beca-de-educacion-superior-2026-con-financiamiento-de-us-2-000-anuales/', 'Último proceso conocido: del 27 de febrero al 18 de marzo de 2026, en línea en kinrosschile.cl. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, false),
  ('01303b3d-9384-5519-9634-9dd1171a4652', 'ENGIE Chile', 'Beca de Excelencia Académica', 'Beca de Excelencia Académica ENGIE Pemuco', 'Aporte económico para gastos de estudio. La fuente no publica el monto.', 'BENEFICIO: Aporte económico para gastos de estudio. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Vivir en Pemuco; Ser estudiante de pregrado de un CFT, instituto profesional o universidad.
LÍMITES: La selección considera el desempeño académico, la carrera y la situación socioeconómica. En 2026 la recibieron 20 estudiantes.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.engie.cl/impulsamos-los-suenos-de-20-estudiantes-de-pemuco-con-nueva-entrega-de-becas/ y https://www.engie.cl/becas-engie/ (revisada el 23/12/2026).', 'Aporte económico para gastos de estudio. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.engie.cl/impulsamos-los-suenos-de-20-estudiantes-de-pemuco-con-nueva-entrega-de-becas/', 'Se entregó en 2026, en su novena versión. Las fechas del próximo proceso no están publicadas. Consulta en becas@engie.com.', NULL, NULL, NULL, true, true),
  ('3ff4c173-4bed-56a9-91df-996b2ff1991e', 'OTIC de la Construcción', 'Beca de Mantención', 'Beca de Educación Superior Acuerdo Marco Codelco', '$1.078.626 brutos (valor 2026).', 'BENEFICIO: $1.078.626 brutos (valor 2026).
REQUISITOS PRINCIPALES: Ser trabajador contratista o subcontratista de Codelco, o su hijo, cónyuge o conviviente civil; Iniciar o cursar educación superior en una institución reconocida por el Ministerio de Educación, o en las Fuerzas Armadas y de Orden.
LÍMITES: En 2026 hubo 4.500 becas en todo el país. Los demás requisitos y los documentos están en el reglamento, que se consulta en el sitio de postulación.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.maray.cl/atacama/16/04/2026/codelco-salvador-inicio-proceso-de-postulacion-a-becas-de-estudios-superiores-para-contratistas/ y https://www.confederaciondelcobre.cl/index.php/2026/03/31/justicia-social-en-marcha-abren-postulaciones-a-las-becas-de-educacion-superior-del-acuerdo-marco-ctc/ (revisada el 23/12/2026).', '$1.078.626 brutos (valor 2026).', 'MONETARIA', 1078626, 'ANUAL', NULL, NULL, 'https://www.oticdelaconstruccion.cl/fondos2026/', 'Último proceso conocido: del 3 de abril al 4 de mayo de 2026, en oticdelaconstruccion.cl. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('3fb27577-2aa3-5d14-9de9-e8929ff44d32', 'Caja La Araucana', 'Beca de Excelencia Académica', 'Beca de Educación Superior La Araucana', 'Entre $40.000 y $160.000 una vez al año, según el tipo de institución y la categoría (valores 2026).', 'BENEFICIO: Entre $40.000 y $160.000 una vez al año, según el tipo de institución y la categoría (valores 2026).
REQUISITOS PRINCIPALES: Ser afiliado activo (trabajador o pensionado) de La Araucana, o su hijo o carga acreditada; Nota final de 6,0 o más en el último período académico; Cursar una carrera de pregrado en una universidad, instituto profesional o CFT reconocido por el Ministerio de Educación.
LÍMITES: Categorías Excelencia y Distinción: universidad $160.000 o $60.000, instituto profesional $140.000 o $50.000, y CFT $120.000 o $40.000. Los cupos son limitados y se premian las mejores notas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://storage.googleapis.com/ara-pco-storage/2026/03/Bases_becas_y_estimulos.pdf (revisada el 23/12/2026).', 'Entre $40.000 y $160.000 una vez al año, según el tipo de institución y la categoría (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://storage.googleapis.com/ara-pco-storage/2026/03/Bases_becas_y_estimulos.pdf', 'Último proceso conocido: del 9 de marzo al 8 de mayo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('ad5f16be-95d2-55cf-9ecd-0a071b0c1d45', 'Caja La Araucana', 'Beca de Excelencia Académica', 'Beca Mujeres STEM-STEAM La Araucana', '$170.000 en la categoría Excelencia u $80.000 en Distinción, una vez al año (valores 2026).', 'BENEFICIO: $170.000 en la categoría Excelencia u $80.000 en Distinción, una vez al año (valores 2026).
REQUISITOS PRINCIPALES: Ser mujer; Ser afiliada activa (trabajadora o pensionada) de La Araucana, o hija o carga acreditada de un afiliado activo; Promedio de 6,0 o más en el año anterior; Cursar en una universidad una carrera de ciencias, tecnología, ingeniería, artes o matemáticas.
LÍMITES: Si también postulas a la beca de universidad, recibes solo la de mayor valor.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://storage.googleapis.com/ara-pco-storage/2026/03/Bases_becas_y_estimulos.pdf (revisada el 23/12/2026).', '$170.000 en la categoría Excelencia u $80.000 en Distinción, una vez al año (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://storage.googleapis.com/ara-pco-storage/2026/03/Bases_becas_y_estimulos.pdf', 'Último proceso conocido: del 9 de marzo al 8 de mayo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('6c0ecb44-367c-5477-8780-606aec248fe0', 'Caja La Araucana', 'Beca de Excelencia Académica', 'Beca PAES La Araucana', '$160.000 para los mejores puntajes o $50.000 para los segundos (valores 2026).', 'BENEFICIO: $160.000 para los mejores puntajes o $50.000 para los segundos (valores 2026).
REQUISITOS PRINCIPALES: Ser afiliado activo (trabajador o pensionado) de La Araucana, o su hijo o carga acreditada; Promedio de 650 puntos o más entre Competencia Lectora y Matemática en la PAES del año anterior.
LÍMITES: Los cupos son limitados. No se suma con la beca de enseñanza media: se paga la de mayor valor.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://storage.googleapis.com/ara-pco-storage/2026/03/Bases_becas_y_estimulos.pdf (revisada el 23/12/2026).', '$160.000 para los mejores puntajes o $50.000 para los segundos (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://storage.googleapis.com/ara-pco-storage/2026/03/Bases_becas_y_estimulos.pdf', 'Último proceso conocido: del 9 de marzo al 8 de mayo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, 650, true, false),
  ('a059a04f-dea8-541f-a0eb-28b298cdcacd', 'Caja Los Héroes', 'Beca de Excelencia Académica', 'Estímulo de Educación Superior Los Héroes', '$55.000 una vez al año por buenas notas, o $60.000 si eres el mejor egresado de tu promoción (valores 2026).', 'BENEFICIO: $55.000 una vez al año por buenas notas, o $60.000 si eres el mejor egresado de tu promoción (valores 2026).
REQUISITOS PRINCIPALES: Ser trabajador afiliado a Los Héroes, o su carga acreditada; Nota de 6,0 o más en el año anterior, en un CFT, instituto profesional o universidad; Para el estímulo de mejor egresado: primer lugar en el ranking de tu promoción.
LÍMITES: Los cupos se asignan por sorteo entre quienes cumplen: 300 por notas y 50 para mejores egresados en 2026. Cada persona recibe un solo estímulo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://sitio-publico-front-v2.losheroes.cl/trabajadores/educacion/estimulo-educacion y redimin.cl (montos) (revisada el 23/12/2026).', '$55.000 una vez al año por buenas notas, o $60.000 si eres el mejor egresado de tu promoción (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://sitio-publico-front-v2.losheroes.cl/trabajadores/educacion/estimulo-educacion', 'Último proceso conocido: del 2 al 31 de marzo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('8ceaacd6-2003-55b1-a38c-0df0658cab64', 'Caja 18', 'Beca de Excelencia Académica', 'Bono Excelencia Académica Educación Superior Caja 18', '$45.000 una vez al año (valor 2026).', 'BENEFICIO: $45.000 una vez al año (valor 2026).
REQUISITOS PRINCIPALES: Ser trabajador o pensionado afiliado a Caja 18, o su carga inscrita; Promedio de 5,7 o más en el año anterior; Estudiar en un CFT, instituto profesional o universidad.
LÍMITES: No incluye posgrados, diplomados ni escuelas de las Fuerzas Armadas y de Orden. En 2026 hubo 970 cupos para universidad, 820 para instituto profesional y 200 para CFT.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.caja18.cl/trabajadores/educacion/bonos-excelencia-academica-educacion-superior/ (revisada el 23/12/2026).', '$45.000 una vez al año (valor 2026).', 'MONETARIA', 45000, 'ANUAL', NULL, NULL, 'https://www.caja18.cl/trabajadores/educacion/bonos-excelencia-academica-educacion-superior/', 'Último proceso conocido: del 25 de marzo al 12 de abril de 2026, en la sucursal virtual. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('3ba21d9a-7c5f-5e2d-ade2-0e02b6f07429', 'Caja Los Andes', 'Beca de Movilidad', 'Apoyo de Movilidad en Educación Superior Los Andes', '$140.000 en un aporte único para transporte (valor 2026).', 'BENEFICIO: $140.000 en un aporte único para transporte (valor 2026).
REQUISITOS PRINCIPALES: Ser carga acreditada de un afiliado a Caja Los Andes; Tener entre 19 y 24 años; Cursar pregrado en una universidad, instituto profesional o CFT; Promedio de 5,5 o más en el semestre anterior.
LÍMITES: Se usa con la Tarjeta Nacional Estudiantil o en buses regionales habilitados. En 2026 se informaron 4.900 beneficios para la tarjeta.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://intranetlareina.cl/premios-de-excelencia-academica-2026-caja-los-andes/ (revisada el 23/12/2026).', '$140.000 en un aporte único para transporte (valor 2026).', 'MONETARIA', 140000, 'UNICA', NULL, NULL, 'https://intranetlareina.cl/premios-de-excelencia-academica-2026-caja-los-andes/', 'Último proceso conocido: hasta el 20 de octubre de 2026. Postula el afiliado titular en su sucursal virtual. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Fundación Cámara Chilena de la Construcción', 'Beca de Arancel', 'Beca Educación Superior Hijos de Trabajadores CChC', 'Hasta 30 UF al año para arancel y matrícula, o 15 UF para locomoción y materiales si tienes gratuidad.', 'BENEFICIO: Hasta 30 UF al año para arancel y matrícula, o 15 UF para locomoción y materiales si tienes gratuidad.
REQUISITOS PRINCIPALES: Ser hijo y carga familiar de un trabajador activo de una empresa constructora socia de la CChC con acceso a cofinanciamiento; No tener ingresos propios; Que el trabajador tenga tres años o más en la construcción y una renta imponible de hasta $2.000.000; Tener el Registro Social de Hogares, o haberlo solicitado; Estar matriculado en primer o segundo año, de preferencia en una carrera relacionada con la construcción.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://fundacioncchc.cl/noticias/fundacion-c-ch-c-inicia-postulaciones-2026-a-becas-de-educacion-superior-para-hijos-as-y-trabajadores-as/ y https://fundacioncchc.cl/noticias/fundacion-c-ch-c-extiende-plazo-de-becas-de-educacion-superior-2026-hasta-el-15-de-abril/ (revisada el 23/12/2026).', 'Hasta 30 UF al año para arancel y matrícula, o 15 UF para locomoción y materiales si tienes gratuidad.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://fundacioncchc.cl/noticias/fundacion-c-ch-c-inicia-postulaciones-2026-a-becas-de-educacion-superior-para-hijos-as-y-trabajadores-as/', 'Último proceso conocido: del 2 de enero al 15 de abril de 2026, a través de la empresa socia. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, true, true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Fundación Cámara Chilena de la Construcción', 'Beca de Arancel', 'Beca Educación Superior Trabajadores CChC', '70% del valor de la carrera, con un tope de 40 UF al año, para arancel y matrícula.', 'BENEFICIO: 70% del valor de la carrera, con un tope de 40 UF al año, para arancel y matrícula.
REQUISITOS PRINCIPALES: Trabajar en una empresa socia de la CChC con acceso a cofinanciamiento; Tener tres años o más en la construcción y una renta imponible de hasta $2.000.000; Tener el Registro Social de Hogares, o haberlo solicitado; Cursar el tercer semestre o uno superior de una carrera directamente relacionada con la construcción.
LÍMITES: El trabajador paga el 30% restante.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://fundacioncchc.cl/noticias/fundacion-c-ch-c-inicia-postulaciones-2026-a-becas-de-educacion-superior-para-hijos-as-y-trabajadores-as/ y https://fundacioncchc.cl/noticias/fundacion-c-ch-c-extiende-plazo-de-becas-de-educacion-superior-2026-hasta-el-15-de-abril/ (revisada el 23/12/2026).', '70% del valor de la carrera, con un tope de 40 UF al año, para arancel y matrícula.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://fundacioncchc.cl/noticias/fundacion-c-ch-c-inicia-postulaciones-2026-a-becas-de-educacion-superior-para-hijos-as-y-trabajadores-as/', 'Último proceso conocido: del 2 de enero al 15 de abril de 2026, a través de la empresa socia. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL, false, true),
  ('374d63dd-5bd3-5613-8d1d-4d453a9d5361', 'Fundación Metas', 'Beca de Arancel', 'Beca Metas', 'Cubre el 90% del costo anual de la carrera e incluye acompañamiento.', 'BENEFICIO: Cubre el 90% del costo anual de la carrera e incluye acompañamiento.
REQUISITOS PRINCIPALES: Ser mayor de 17 años; Vivir y estudiar en Biobío o Ñuble; Registro Social de Hogares de hasta 60%; Estar matriculado en una institución y una carrera acreditadas por la CNA; Primer año: promedio de enseñanza media de 4,5 o más; Cursos superiores: promedio de 4,5 o más, sin ramos reprobados; Hacer trabajo voluntario; Poder pagar el 10% restante cada semestre.
LÍMITES: Prefiere carreras universitarias. Quien ya estudia debe haber cursado al menos un semestre.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://fundacionmetas.cl/becas/ (revisada el 23/12/2026).', 'Cubre el 90% del costo anual de la carrera e incluye acompañamiento.', 'DESCONOCIDA', NULL, NULL, '2026-11-01', '2026-12-31', 'https://fundacionmetas.cl/becas/', 'Postulación para el primer semestre de 2027: del 1 de noviembre al 31 de diciembre de 2026, en línea en fundacionmetas.cl.', 60, 4.5, NULL, true, true),
  ('74c064ec-16f7-5745-9f23-d614a27af19a', 'Fundación Las Araucarias de Linderos', 'Beca de Arancel', 'Beca Fundación Las Araucarias', 'Cubre parte importante de los costos de la carrera. La fuente no publica el monto.', 'BENEFICIO: Cubre parte importante de los costos de la carrera. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de Buin o sus alrededores; Necesitar apoyo económico para iniciar o continuar estudios en una universidad, instituto profesional o CFT.
LÍMITES: La fuente no publica promedio, tramo ni documentos. Hay becas entregadas en 2026.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.fundacionlasaraucariasdelinderos.cl/becas-de-estudio (revisada el 23/12/2026).', 'Cubre parte importante de los costos de la carrera. La fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.fundacionlasaraucariasdelinderos.cl/becas-de-estudio', 'La postulación se hace en línea en el sitio de la fundación. Las fechas no están publicadas; consulta en fundacionlasaraucarias@gmail.com.', NULL, NULL, NULL, true, true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Municipalidad de Quellon', 'Beca de Mantención', 'Beca Mujer Trabajadora Quellón', '$400.000 al año en dos cuotas de $200.000 (valor 2026).', 'BENEFICIO: $400.000 al año en dos cuotas de $200.000 (valor 2026).
REQUISITOS PRINCIPALES: Ser mujer trabajadora o madre jefa de hogar y cursar estudios superiores; Vivir en Quellón; Registro Social de Hogares de hasta 80%; Promedio de 6,0 o más; si renuevas, 5,0 o más.
LÍMITES: No es compatible con otras becas municipales de educación superior de Quellón. No cubre una segunda carrera. Acepta todas las modalidades de estudio.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://muniquellon.cl/wp-content/uploads/2026/04/Bases-Beca-MT-2026.pdf (revisada el 23/12/2026).', '$400.000 al año en dos cuotas de $200.000 (valor 2026).', 'MONETARIA', 400000, 'ANUAL', NULL, NULL, 'https://muniquellon.cl/wp-content/uploads/2026/04/Bases-Beca-MT-2026.pdf', 'Último proceso conocido: del 10 de abril al 11 de mayo de 2026, en la Oficina de Partes. Las fechas del próximo proceso no están publicadas.', 80, NULL, NULL, true, true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Municipalidad de Quellon', 'Beca de Mantención', 'Beca Hijos de Pescadores Artesanales Quellón', '$400.000 al año en dos cuotas de $200.000 (valor 2026).', 'BENEFICIO: $400.000 al año en dos cuotas de $200.000 (valor 2026).
REQUISITOS PRINCIPALES: Que tu padre, madre o tutor esté en el Registro Pesquero Artesanal; Registro Social de Hogares de hasta 80%; Si egresas de cuarto medio: promedio de 6,0 o más; Desde segundo año: promedio de 5,0 o más; Cursar pregrado 100% presencial o una escuela matriz de las Fuerzas Armadas.
LÍMITES: No es compatible con otras becas municipales de educación superior de Quellón.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://muniquellon.cl/wp-content/uploads/2026/04/Bases-Beca-HP-2026.pdf (revisada el 23/12/2026).', '$400.000 al año en dos cuotas de $200.000 (valor 2026).', 'MONETARIA', 400000, 'ANUAL', NULL, NULL, 'https://muniquellon.cl/wp-content/uploads/2026/04/Bases-Beca-HP-2026.pdf', 'Último proceso conocido: del 10 de abril al 11 de mayo de 2026, en la Oficina de Partes. Las fechas del próximo proceso no están publicadas.', 80, 6.0, NULL, true, true),
  ('8d6a1552-0fc0-5019-827b-a66bafe5337c', 'Municipalidad de Ollagüe', 'Beca de Mantención', 'Beca de Manutención Estudiantil Ollagüe', '$1.000.000, $500.000 o $300.000 al año en educación superior, según la evaluación (valores 2026).', 'BENEFICIO: $1.000.000, $500.000 o $300.000 al año en educación superior, según la evaluación (valores 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior vinculado a la comuna de Ollagüe.
LÍMITES: La municipalidad evalúa el Registro Social de Hogares, el rendimiento, la residencia y la situación familiar. En 2026 la recibieron 133 estudiantes de educación superior. La fuente no publica documentos.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://elamerica.cl/2026/07/27/ollague-entrega-mas-de-300-becas-y-consolida-la-mayor-ayuda-municipal-por-estudiante-de-la-region/ (revisada el 23/12/2026).', '$1.000.000, $500.000 o $300.000 al año en educación superior, según la evaluación (valores 2026).', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://elamerica.cl/2026/07/27/ollague-entrega-mas-de-300-becas-y-consolida-la-mayor-ayuda-municipal-por-estudiante-de-la-region/', 'Las becas de 2026 se entregaron el 24 de julio. Las fechas de postulación no están publicadas; consulta en la DIDECO de Ollagüe.', NULL, NULL, NULL, true, true);
CREATE TEMP TABLE d36 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d36 VALUES
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Formulario de postulación', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Copia de la cédula de identidad', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Certificado de nacimiento', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Acreditación indígena de CONADI', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Certificado de alumno regular del año', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Certificado de acreditación de la institución (CNA)', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Cartola del Registro Social de Hogares', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Anexo 1 firmado', true),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Notas de enseñanza media y puntaje PAES, si entras a primer año', false),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Certificado de notas del año anterior, si estás en segundo año o más', false),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Cédula de identidad del tutor, si eres menor de edad', false),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Contrato de trabajo y cotizaciones, si trabajas', false),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Certificado médico o de discapacidad, si corresponde', false),
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'Anexo 2, si renuevas la beca', false),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'Copia de la cédula de identidad', true),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'Certificado de residencia', true),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'Certificado de alumno regular o comprobante de matrícula', true),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'Declaración jurada', true),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'Notas de enseñanza media de un liceo de Tierra Amarilla y puntaje PAES, si entras a primer año', false),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'Notas de educación superior, si estás en segundo año o más', false),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'Copia de la cédula de identidad', true),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'Certificado de calidad indígena de CONADI', true),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'Certificado de CONADI que acredite que perteneces a una comunidad indígena de Tierra Amarilla', true),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'Certificado de alumno regular o comprobante de matrícula', true),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'Notas de educación superior', true),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'Declaración jurada', true),
  ('e969d05d-ee53-5b5b-90b5-419858fa42d3', 'Resultados de la PAES', true),
  ('e969d05d-ee53-5b5b-90b5-419858fa42d3', 'Carta de motivación', true),
  ('3fb27577-2aa3-5d14-9de9-e8929ff44d32', 'Certificado de notas original del último período académico', true),
  ('3fb27577-2aa3-5d14-9de9-e8929ff44d32', 'Certificado de nacimiento para todo trámite, si postula un hijo del afiliado', false),
  ('ad5f16be-95d2-55cf-9ecd-0a071b0c1d45', 'Certificado de notas original del año anterior', true),
  ('ad5f16be-95d2-55cf-9ecd-0a071b0c1d45', 'Certificado de nacimiento para todo trámite, si postula un hijo del afiliado', false),
  ('6c0ecb44-367c-5477-8780-606aec248fe0', 'Certificado de puntajes PAES del DEMRE', true),
  ('6c0ecb44-367c-5477-8780-606aec248fe0', 'Certificado de nacimiento para todo trámite, si postula un hijo del afiliado', false),
  ('a059a04f-dea8-541f-a0eb-28b298cdcacd', 'Certificado de notas anual del año anterior', true),
  ('a059a04f-dea8-541f-a0eb-28b298cdcacd', 'Certificado de ranking de egreso, si postulas como mejor egresado', false),
  ('8ceaacd6-2003-55b1-a38c-0df0658cab64', 'Certificado de notas del año anterior', true),
  ('3ba21d9a-7c5f-5e2d-ade2-0e02b6f07429', 'Certificado de notas del semestre anterior, con firma y timbre o código QR', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Certificado de nacimiento para asignación familiar', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Comprobante de matrícula y certificado de alumno regular', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Certificado de afiliación a AFP del postulante', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Concentración de notas de enseñanza media', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Liquidación de sueldo del trabajador de los últimos 30 días', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Ficha de postulación firmada y timbrada por la empresa socia', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Certificado histórico de cotizaciones del trabajador, con RUT y razón social de la empresa', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Documento con el valor del arancel y la matrícula', true),
  ('9154e4d2-d34b-5719-8356-dc54116f251b', 'Malla curricular de la carrera', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Certificado de alumno regular o comprobante de matrícula', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Concentración de notas de los semestres cursados', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Liquidación de sueldo del trabajador de los últimos 30 días', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Ficha de postulación firmada y timbrada por la empresa socia', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Certificado histórico de cotizaciones del trabajador, con RUT y razón social de la empresa', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Documento con el valor del arancel y la matrícula', true),
  ('dd48ac16-1a8c-56ed-ae77-c08a453aeabd', 'Malla curricular de la carrera', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Formulario de postulación', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Cédula de identidad', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Certificado de notas', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Certificado de alumno regular del año', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Cartola del Registro Social de Hogares', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Cédulas de identidad del grupo familiar', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Cotizaciones o documentos de ingresos del grupo familiar', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Comprobantes de vivienda: cuentas de luz y agua, arriendo o dominio', true),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'Certificados médicos, si corresponde', false),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Formulario de postulación', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Cédula de identidad', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Certificado de notas', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Certificado de alumno regular del año', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Cartola del Registro Social de Hogares', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Cédulas de identidad del grupo familiar', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Cotizaciones o documentos de ingresos del grupo familiar', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Comprobantes de vivienda: cuentas de luz y agua, arriendo o dominio', true),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Certificados médicos, si corresponde', false),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'Certificado del Registro Pesquero Artesanal de Sernapesca', true);
CREATE TEMP TABLE r36 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r36 VALUES
  ('bb974410-09d7-5211-948a-5d64c62636c4', 'II'),
  ('d2e0bd9c-372e-5e63-8c43-e0a82bdffb24', 'III'),
  ('28d47d85-bafd-5824-82b3-5c8bb6224afe', 'III'),
  ('e969d05d-ee53-5b5b-90b5-419858fa42d3', 'III'),
  ('01303b3d-9384-5519-9634-9dd1171a4652', 'XVI'),
  ('374d63dd-5bd3-5613-8d1d-4d453a9d5361', 'VIII'),
  ('374d63dd-5bd3-5613-8d1d-4d453a9d5361', 'XVI'),
  ('74c064ec-16f7-5745-9f23-d614a27af19a', 'RM'),
  ('91fbb793-7bca-50a6-9fa9-30720e9a14ed', 'X'),
  ('1b92502f-794b-5ebe-8d7f-fa8d36928b95', 'X'),
  ('8d6a1552-0fc0-5019-827b-a66bafe5337c', 'II');
CREATE TEMP TABLE x36 (public_id uuid PRIMARY KEY, corta text, monto text, larga text, url text, periodo text, md5_antes text) ON COMMIT DROP;
INSERT INTO x36 VALUES
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', '$800.000 al año, en dos cuotas de $400.000 (valor 2026).', '$800.000 al año, en dos cuotas de $400.000 (valor 2026).', 'BENEFICIO: $800.000 al año, en dos cuotas de $400.000 (valor 2026).
REQUISITOS PRINCIPALES: Habitantes de San Pedro de Atacama; Chilenos o extranjeros con residencia definitiva/temporaria; Institución reconocida; RSH comunal en tramos 40%–70%; NEM mínimo 5,5 o notas superiores mínimo 5,0; Sin dos o más asignaturas reprobadas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'https://sanpedrodeatacamatransparente.cl/Uploads/2022/07/09%20Subsidios%20y%20Beneficios%20propios/2026/Beca%20Municipal/BECA%20SOCIAL%20DE%20ESTUDIOS%20ENERO%202026.pdf', 'Último proceso conocido: del 2 de febrero de 2026 al 31 de marzo de 2026. Suele abrirse cada año en fechas parecidas.', '17dd74c3eb00cbe452ae489fa90d1dc0'),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', '$280.000 al mes durante el año académico. Tiene 4 cupos para 2027.', '$280.000 al mes durante el año académico.', 'BENEFICIO: $280.000 al mes durante el año académico. Tiene 4 cupos para 2027.
REQUISITOS PRINCIPALES: Cursar una carrera técnica o profesional de la universidad relacionada con la minería; Residir en la comuna de Tierra Amarilla, urbana o rural.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026) y https://uda.cl/direccion-de-actividades-estudiantiles/beca-caserones-2026/ (revisada el 23/12/2026).', 'https://uda.cl/direccion-de-actividades-estudiantiles/beca-caserones-2026/', 'Último proceso conocido: del 22 de abril al 8 de mayo de 2026, en línea en uda.cl. Las fechas del próximo proceso no están publicadas.', '0b08bce4f65b4bfa657733837946c46f');
CREATE TEMP TABLE xd36 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO xd36 VALUES
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Concentración de notas de enseñanza media, si estás en primer año', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Concentración de notas de la universidad, si ya estudias', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Fotocopia de la cédula de identidad o certificado de nacimiento', true),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Cartola del Registro Social de Hogares actualizada', true),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Certificados de trayectoria académica y contribución social, si corresponde', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Certificado de estudios en Tierra Amarilla, si corresponde', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Certificado de CONADI, si corresponde', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Certificado de discapacidad, si corresponde', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Contrato de trabajo, si trabajas', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Certificado de nacimiento de tu hijo o de cuidador, si corresponde', false),
  ('30c92468-04f1-5b06-8963-ab3b78719a17', 'Certificado médico y declaración de gastos por enfermedad de alto costo, si corresponde', false);
DO $g$ DECLARE n integer; BEGIN
  -- md5_antes es la huella del texto público: sin la nota interna «TRAZABILIDAD EDITORIAL:».
  SELECT count(*) INTO n FROM becas b JOIN x36 x USING (public_id) WHERE b.estado_activa AND md5(b.nombre || '|' || regexp_replace(coalesce(b.descripcion_larga,''),'(?i)\s*TRAZABILIDAD EDITORIAL:.*$','')) = x.md5_antes;
  IF n <> 2 THEN RAISE EXCEPTION 'Guardia de corregidas: % de 2. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) WHERE b.public_id IN (SELECT public_id FROM xd36);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: % ya existen. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote36_20261223 AS SELECT x.nombre FROM i36 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i36 x JOIN instituciones_agregadas_lote36_20261223 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n36 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 19 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 19. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r36 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 11 THEN RAISE EXCEPTION 'Guardia de regiones: % de 11. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n36 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n36 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n36 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d36 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r36 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_corregidas_lote36_20261223 AS SELECT b.public_id, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial, b.periodo_postulacion, EXISTS (SELECT 1 FROM xd36 d WHERE d.public_id = b.public_id) AS docs_nuevos FROM becas b JOIN x36 USING (public_id);
UPDATE becas b SET version = b.version + 1, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url, periodo_postulacion = x.periodo FROM x36 x WHERE b.public_id = x.public_id;
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM xd36 d JOIN becas b USING (public_id);
CREATE TABLE becas_agregadas_lote36_20261223 AS SELECT public_id FROM n36;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote36_20261223 USING (public_id);
  IF n <> 19 THEN RAISE EXCEPTION 'Guardia final: % de 19. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote36_20261223) AS agregadas, (SELECT count(*) FROM becas_corregidas_lote36_20261223) AS corregidas, (SELECT count(*) FROM instituciones_agregadas_lote36_20261223) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
