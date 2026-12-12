-- BORRADOR · Revisión de becas del 12/12/2026 · NO APLICAR A PRODUCCIÓN.
-- Requiere confirmación escrita de Benja en el hilo antes de cualquier ejecución contra Oracle.
-- Alcance: 13 fichas verificadas en fuentes oficiales (ver cambios_verificados.csv).
-- Excluidas por decisión pendiente: 4 (BMES x2, Hijos de Funcionarios UChile, Juan Gómez Millas).
-- Reglas: no inventa valores. Un NULL en fecha, monto, RSH, NEM o PAES conserva el valor actual (COALESCE).
-- Las fichas sin lista de documentos en la revisión conservan su lista actual.
-- El script termina en ROLLBACK: es un simulacro. Para aplicar, cambiar la última línea a COMMIT.
-- Requiere PostgreSQL con infra/ddl.sql y migraciones 001–007 aplicadas.
-- Tras revertir, para volver a aplicar hay que borrar antes las tablas *_respaldo_revision_20261212; si no, la guardia lo impide.
BEGIN;

-- Guardia: impide correrlo dos veces.
DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_revision_20261212') IS NOT NULL THEN
    RAISE EXCEPTION 'La revisión del 12/12/2026 ya fue aplicada (existe becas_respaldo_revision_20261212).';
  END IF;
END
$guardia$;

-- Respaldo completo de lo que se toca.
CREATE TABLE becas_respaldo_revision_20261212 AS
  SELECT b.* FROM becas b WHERE b.public_id IN (
  '3e8215fc-2554-465f-bedd-5d8dcf7a5f6a'::uuid,
  'c40dabd6-af08-4c3d-a6e3-3c320a4c3717'::uuid,
  '5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid,
  'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid,
  '929f4d5c-231e-4443-92c9-6ca2cb1cde87'::uuid,
  '330cbb6d-1567-4336-aaaf-07aa70523abb'::uuid,
  'd0ee5abe-9edb-4bef-86ea-6fc8d56440ab'::uuid,
  'fa7513fd-4c90-456d-ba67-f81fedcc07d9'::uuid,
  'd3f2c97f-4976-42ea-873e-e02075222ed1'::uuid,
  '98c9d555-3d2d-4934-b772-de3c7829fc89'::uuid,
  '3112dffa-bfb6-4917-884b-1bc63e2fe7c6'::uuid,
  'a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid,
  '917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid
  );
CREATE TABLE requisitos_respaldo_revision_20261212 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
  WHERE b.public_id IN (SELECT public_id FROM becas_respaldo_revision_20261212);
CREATE TABLE documentos_respaldo_revision_20261212 AS
  SELECT d.* FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id IN (SELECT public_id FROM becas_respaldo_revision_20261212);

CREATE TEMP TABLE revision (
  public_id uuid PRIMARY KEY,
  nombre_esperado text NOT NULL,
  fecha_inicio date,
  fecha_cierre date,
  url text,
  monto text,
  periodo text,
  estado_activa boolean NOT NULL,
  convocatoria_anual boolean NOT NULL,
  rsh int,
  nem numeric(3,1),
  paes int,
  texto text NOT NULL,
  n_docs int NOT NULL
) ON COMMIT DROP;

INSERT INTO revision VALUES
  ('3e8215fc-2554-465f-bedd-5d8dcf7a5f6a'::uuid, $q$Beca Socioeconomica UNAB$q$, '2026-12-01'::date, '2026-12-15'::date, $q$https://www.unab.cl/servicioestudiante/beca-cursos-superiores/$q$, $q$Aporte excepcional y único para el pago del arancel (Santiago y Viña del Mar) o de la matrícula (Concepción) del año 2027; importe según presupuesto, sin devolución de dinero al estudiante.$q$, $q$Se postula cada año en diciembre con el Formulario Único de Postulación de UNAB. Proceso 2027: del 1 al 15 de diciembre de 2026; resultados el 25 de diciembre de 2026. No se renueva automáticamente: para volver a obtenerla hay que postular otra vez.$q$, TRUE, TRUE, 70, NULL, NULL, $q$BENEFICIO: Aporte excepcional y único para el pago del arancel (Campus Santiago y Viña del Mar) o de la matrícula (Sede Concepción) del año académico 2027. Reduce parcial o totalmente las cuotas pendientes; no es un abono a una cuota específica.
REQUISITOS PRINCIPALES: Ser estudiante de segundo año o superior (admisión 2026 o anterior) en una carrera de pregrado tradicional (diurna o vespertina) de al menos 8 semestres o 12 trimestres, o estar matriculado en el Bachillerato en Ciencias de la Salud; estar dentro de la duración formal de la carrera, con un máximo de dos semestres adicionales; acreditar una situación socioeconómica deficiente; pertenecer a los deciles 1 al 7 del Registro Social de Hogares (hasta el 70% de menores ingresos); tener copago vigente de arancel o matrícula al momento de la selección; ser alumno regular durante todo el proceso; no tener sanción disciplinaria; estudiar en los campus de Santiago, Viña del Mar o Concepción.
LÍMITES: Postular no garantiza adjudicación. La selección prioriza el decil más bajo, el uso de beneficios externos (CAE y becas del Mineduc), el copago pendiente y la menor ayuda interna recibida. Quienes se adjudiquen deben matricularse con el beneficio dentro de los plazos formales.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Cartola del Registro Social de Hogares en PDF. No se acepta otro documento.
FUENTE OFICIAL: https://www.unab.cl/servicioestudiante/beca-cursos-superiores/ (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 1),
  ('c40dabd6-af08-4c3d-a6e3-3c320a4c3717'::uuid, $q$Beca Copago UNAB$q$, '2026-12-01'::date, '2026-12-15'::date, $q$https://www.unab.cl/servicioestudiante/beca-cursos-superiores/$q$, $q$Aporte excepcional y único para el pago del arancel (Santiago y Viña del Mar) o de la matrícula (Concepción) del año 2027; importe según presupuesto, sin devolución de dinero al estudiante.$q$, $q$Se postula cada año en diciembre con el Formulario Único de Postulación de UNAB. Proceso 2027: del 1 al 15 de diciembre de 2026; resultados el 25 de diciembre de 2026. No se renueva automáticamente: para volver a obtenerla hay que postular otra vez.$q$, TRUE, TRUE, 70, NULL, NULL, $q$BENEFICIO: Aporte excepcional y único para el pago del arancel (Campus Santiago y Viña del Mar) o de la matrícula (Sede Concepción) del año académico 2027. Corresponde al programa oficial Beca Cursos Superiores de UNAB, que apoya necesidad socioeconómica y copago.
REQUISITOS PRINCIPALES: Ser estudiante de segundo año o superior (admisión 2026 o anterior) en una carrera de pregrado tradicional de al menos 8 semestres o 12 trimestres, o estar matriculado en el Bachillerato en Ciencias de la Salud; estar dentro de la duración formal más un máximo de dos semestres; acreditar situación socioeconómica deficiente; pertenecer a los deciles 1 al 7 del Registro Social de Hogares (hasta el 70%); tener copago vigente; ser alumno regular durante todo el proceso; no tener sanción disciplinaria.
LÍMITES: Postular no garantiza adjudicación. La selección prioriza el decil más bajo, el uso de beneficios externos, el copago pendiente y la menor ayuda interna recibida. No se devuelve dinero si el estudiante ya pagó el arancel o la matrícula.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Cartola del Registro Social de Hogares en PDF. No se acepta otro documento.
FUENTE OFICIAL: https://www.unab.cl/servicioestudiante/beca-cursos-superiores/ (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 1),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, $q$Beca de Atencion Económica$q$, NULL::date, '2026-12-15'::date, $q$https://uchile.cl/noticias/246596/u-de-chile-abre-postulaciones-a-becas-y-beneficios-para-2027$q$, NULL, $q$Se postula o renueva cada año en el FOCES (foces.uchile.cl). Proceso 2027: FOCES abierto hasta el 15 de diciembre de 2026. Cada facultad o programa fija su propio plazo de acreditación socioeconómica.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Ocho cuotas mensuales de abril a noviembre. Según modalidad y evaluación, complemento de $30.000, básica de $57.000, media de $70.000 o completa de $82.000 (montos de la ficha registrada; no re-verificados en esta revisión).
REQUISITOS PRINCIPALES: Ser estudiante de pregrado con carga regular; completar el FOCES y acreditar la situación socioeconómica con el o la asistente social de la facultad; tener afiliación vigente al sistema de salud; cartola del Registro Social de Hogares actualizada; cuenta bancaria propia. Quienes tienen gratuidad no necesitan acreditación socioeconómica para la BAE, pero sí completar el FOCES y registrar cuenta bancaria.
LÍMITES: La fecha de cierre corresponde al FOCES general. Cada facultad o programa tiene un plazo interno de acreditación, así que conviene consultar a la unidad de Bienestar Estudiantil. Revisar el reglamento del Programa de Atención Económica para condiciones de egreso reciente, títulos previos, duración de la carrera e incompatibilidades.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario FOCES completado (cuatro pestañas) con su comprobante. [OBLIGATORIO] Cartola del Registro Social de Hogares; si aún no la tienes, marca «No la tengo» y tramítala. [OBLIGATORIO] Afiliación vigente al sistema de salud. [OBLIGATORIO] Documentos de acreditación socioeconómica que indique tu asistente social. [OPCIONAL] Formulario de Datos Bancarios con una cuenta de la que seas titular, si la beca contempla transferencias.
FUENTE OFICIAL: https://uchile.cl/noticias/246596/u-de-chile-abre-postulaciones-a-becas-y-beneficios-para-2027 (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 5),
  ('d12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid, $q$Beca Ejercito UANDES$q$, '2026-12-04'::date, '2027-01-07'::date, $q$https://admision.uandes.cl/becas/beca-ejercito$q$, $q$Rebaja de 50% del arancel anual de la carrera; no incluye matrícula.$q$, $q$Admisión 2027: formulario de postulación del 4 de diciembre de 2026 al 7 de enero de 2027. Requiere ingresar a la Universidad de los Andes por PAES y quedar convocado en la carrera.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Rebaja de 50% del arancel anual de la carrera en la que el estudiante queda convocado. No incluye matrícula.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario en servicio activo o en retiro del Ejército de Chile o del Hospital Militar de Santiago; haber egresado de enseñanza media en el año en curso o el anterior; postular a la Universidad de los Andes por el sistema centralizado (PAES) y quedar convocado; ingresar por primera vez a la Universidad. Mantención: ser alumno regular todo el año de evaluación, estar en el 50% superior del promedio ponderado de su carrera y generación, tener la malla al día y no haber reprobado asignaturas en el último año.
LÍMITES: No se otorga a estudiantes que ingresen a mitad de año ni a programas de Bachillerato. No es acumulable con otras becas de la Universidad; sí es compatible con becas y créditos del Estado. Si hay más postulantes que cupos en una carrera, se asigna por puntaje ponderado.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Certificado de la Dirección de Bienestar del Ejército o del Hospital Militar, emitido, timbrado y firmado, que acredite que el padre o la madre es miembro activo o en retiro. [OBLIGATORIO] Formulario de postulación disponible en admision.uandes.cl.
FUENTE OFICIAL: https://admision.uandes.cl/becas/beca-ejercito (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 2),
  ('929f4d5c-231e-4443-92c9-6ca2cb1cde87'::uuid, $q$Beca de Alimentación UANDES$q$, '2026-10-19'::date, '2027-01-28'::date, $q$https://admision.uandes.cl/becas/beca-alimentacion-uandes$q$, $q$Subsidio mensual de alimentación para usar de marzo a diciembre en el campus: $88.000 sin Beca JUNAEB; $44.000 con Beca JUNAEB. Se carga en la app MiUandes y se canjea con código QR; no es una transferencia bancaria.$q$, $q$Se postula junto con la Beca Uandes Económica, con el mismo formulario de acreditación económica. Proceso 2027: del 19 de octubre de 2026 al 28 de enero de 2027. La asignación se informa en marzo de 2027.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Subsidio mensual de alimentación, de marzo a diciembre, para usar en los establecimientos de alimentación del campus: $88.000 sin Beca JUNAEB y $44.000 con Beca JUNAEB.
REQUISITOS PRINCIPALES: Ingresar por primera vez a la Universidad de los Andes (admisión directa o PAES) y completar el formulario de acreditación socioeconómica con todos sus documentos dentro del plazo. Los estudiantes vigentes postulan a través de Banner.
LÍMITES: No se otorga a estudiantes que ingresan a mitad de año; pueden postular para el año siguiente. No tiene requisitos de mantención: para obtenerla al año siguiente hay que postular otra vez y acreditar la situación socioeconómica. Estar en una situación económica que amerite el beneficio no asegura la asignación.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario de acreditación económica completo (el mismo de la Beca Uandes Económica). [OBLIGATORIO] Documentos de acreditación socioeconómica, máximo 10 archivos PDF.
FUENTE OFICIAL: https://admision.uandes.cl/becas/beca-alimentacion-uandes (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 2),
  ('330cbb6d-1567-4336-aaaf-07aa70523abb'::uuid, $q$Beca Armada de Chile UANDES$q$, '2026-12-04'::date, '2027-01-07'::date, $q$https://admision.uandes.cl/becas/beca-armada-de-chile$q$, $q$Rebaja de 50% del arancel anual de la carrera, sin matrícula, para hijos e hijas de personal activo o en retiro de la Armada de Chile.$q$, $q$Admisión 2027: formulario de postulación del 4 de diciembre de 2026 al 7 de enero de 2027. Requiere ingresar a la Universidad de los Andes por PAES y quedar convocado en la carrera.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Rebaja de 50% del arancel anual de la carrera en la que el estudiante queda convocado. No incluye matrícula.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario en servicio activo o en retiro de la Armada de Chile; haber egresado de enseñanza media en el año en curso; postular a la Universidad de los Andes por el sistema centralizado (PAES) y quedar convocado; ingresar por primera vez a la Universidad. Mantención: ser alumno regular todo el año de evaluación, estar en el 50% superior del promedio ponderado de su carrera y generación, tener la malla al día y no haber reprobado asignaturas en el último año.
LÍMITES: No se otorga a estudiantes que ingresan a mitad de año ni a programas de Bachillerato. No es acumulable con otras becas de la Universidad; sí es compatible con becas y créditos del Estado. Si hay más postulantes que cupos en una carrera, se asigna por puntaje ponderado.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Acreditación de que el padre o la madre es miembro activo o en retiro de la Armada de Chile. [OBLIGATORIO] Formulario de postulación disponible en admision.uandes.cl.
FUENTE OFICIAL: https://admision.uandes.cl/becas/beca-armada-de-chile (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 2),
  ('d0ee5abe-9edb-4bef-86ea-6fc8d56440ab'::uuid, $q$Beca Presidente de la Republica$q$, '2026-12-01'::date, '2027-01-29'::date, $q$https://www.junaeb.cl/beca-presidente-la-republica-bpr-educacion-superior/$q$, $q$En educación superior: 12,4 UTM al año como valor referencial, pagado en hasta diez cuotas.$q$, $q$Solo renovación para quienes obtuvieron la beca en enseñanza media. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas, en el Portal de Becas Junaeb.$q$, TRUE, TRUE, NULL, NULL, 485, $q$BENEFICIO: En educación superior solo se renueva la beca obtenida en enseñanza media. Aporte de libre disposición de 12,4 UTM como valor referencial anual, pagado en hasta diez cuotas.
REQUISITOS PRINCIPALES: Ingresar o estar en una carrera en una institución de educación superior reconocida por el Estado. Para carreras profesionales en universidades, puntaje PAES promedio de 485 en las pruebas obligatorias (Competencia Lectora y Matemática); quienes rindieron pruebas anteriores (PDT o PSU) tienen un mínimo de 475 según la ficha. Promedio de 5,0 en el último semestre cursado (para becados desde 2011). Ser alumno regular. Registro Social de Hogares: tramo de hasta 70% para quienes fueron becados hasta 2022, o de hasta 40% para quienes fueron becados desde 2023.
LÍMITES: Excepciones para los becados en 2008, 2009 y 2010, que solo deben ser alumnos regulares. Los institutos profesionales y los centros de formación técnica no requieren puntaje PAES. No convertir UTM a pesos ni confundir con BAES o BMES.
DOCUMENTOS REQUERIDOS: No especificado en la fuente oficial revisada. La postulación y renovación se hacen en el Portal de Becas Junaeb.
FUENTE OFICIAL: https://www.junaeb.cl/becas-junaeb/beca-presidente-la-republica-bpr-educacion-superior/ (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 0),
  ('fa7513fd-4c90-456d-ba67-f81fedcc07d9'::uuid, $q$Beca Indigena$q$, '2026-12-01'::date, '2027-01-29'::date, $q$https://www.junaeb.cl/becas-junaeb/beca-indigena-bi-educacion-superior/$q$, $q$$654.600 al año como valor referencial, pagados en hasta diez cuotas.$q$, $q$Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.$q$, TRUE, TRUE, 60, 5.0, NULL, $q$BENEFICIO: Aporte económico de libre disposición de $654.600 como valor referencial anual, pagado en hasta diez cuotas para educación superior.
REQUISITOS PRINCIPALES: Ascendencia indígena acreditada por Conadi; estar matriculado o ser alumno regular en una institución de educación superior reconocida por el Estado. Postulación: pertenecer al 60% más vulnerable del Registro Social de Hogares (hasta 80% en la comuna de Isla de Pascua); si eres egresado de cuarto medio que ingresa a primer año, promedio mínimo de 5,0. Renovación: pertenecer al 70% más vulnerable del RSH y promedio mínimo de 4,5 en educación superior.
LÍMITES: No pueden postular estudiantes extranjeros, de postgrado, ni quienes ya tienen un título técnico o profesional. Si no cumples el requisito de nota para renovar, puedes apelar de forma excepcional con el anexo de Junaeb. Si obtienes la beca y dejas de estudiar, debes informar la suspensión.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Certificado o registro de calidad indígena emitido por Conadi (si no lo tienes, se solicita en Conadi). [OBLIGATORIO] Registro Social de Hogares actualizado.
FUENTE OFICIAL: https://www.junaeb.cl/becas-junaeb/beca-indigena-bi-educacion-superior/ (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 2),
  ('d3f2c97f-4976-42ea-873e-e02075222ed1'::uuid, $q$Beca de Integración Territorial (BIT) — Juan Fernández$q$, '2026-12-01'::date, '2027-01-29'::date, $q$https://www.junaeb.cl/becas-junaeb/beca-integracion-territorial-bit-educacion-superior/$q$, $q$Equivale a 18,7 UTM al año, pagado en 10 cuotas, más una asignación de traslado en 2 cuotas según la zona de residencia (tabla oficial: Isla de Pascua 18,65 UTM; Juan Fernández 3,73 UTM; Los Lagos, Aysén y Magallanes 5,79 UTM). No convertir UTM a pesos.$q$, $q$Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.$q$, TRUE, TRUE, 80, 5.0, NULL, $q$BENEFICIO: Aporte de libre disposición para la mantención de estudiantes con residencia familiar en zonas extremas. Equivale a 18,7 UTM al año en 10 cuotas, más asignación de traslado en 2 cuotas. Los montos varían según la zona (ver monto). No convertir UTM a pesos.
REQUISITOS PRINCIPALES: Tener domicilio familiar en una de las zonas indicadas (Juan Fernández, Palena, Chiloé, Coyhaique, Aysén, General Carrera, Capitán Prat, Isla de Pascua, Última Esperanza, Magallanes, Tierra del Fuego o Antártica Chilena); residir fuera de esa localidad para estudiar en una institución de educación superior reconocida por el Estado, en un programa que no tiene oferta en la localidad; pertenecer hasta el 80% más vulnerable del Registro Social de Hogares; haber aprobado el 50% de las asignaturas del último año académico; si eres egresado de cuarto medio, nota mínima de 5,0 (exentos los estudiantes de Educación Especial).
LÍMITES: No aplica a quienes ya tienen título técnico o profesional, ni a carreras a distancia, semipresenciales o de postgrado. Para suspender la beca hay que informar las fechas en el formulario de Junaeb.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Registro Social de Hogares actualizado. La fuente oficial no publica otra lista de documentos.
FUENTE OFICIAL: https://www.junaeb.cl/becas-junaeb/beca-integracion-territorial-bit-educacion-superior/ (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 1),
  ('98c9d555-3d2d-4934-b772-de3c7829fc89'::uuid, $q$Beca Deportistas Destacados UMAG$q$, NULL::date, NULL::date, $q$https://admision.umag.cl/?page_id=3911$q$, NULL, $q$Se postula en el proceso de matrícula del calendario académico, en la Dirección de Bienestar y Desarrollo Estudiantil, con el formulario FUAS.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Beca de arancel para deportistas destacados que representan a la Universidad de Magallanes. La vigencia es de 1,5 veces la duración de la carrera. Cupos sujetos al presupuesto anual.
REQUISITOS PRINCIPALES: Ser alumno regular de carrera profesional o técnica de la Universidad de Magallanes; haber postulado a los beneficios estudiantiles del Estado mediante el FUAS; ser patrocinado por el o los entrenadores de la especialidad deportiva de la Universidad; ser destacado en su especialidad deportiva.
LÍMITES: Es complementaria a los beneficios estatales y no es compatible con otros beneficios, descuentos o rebajas de la Universidad. Para renovar: aprobar el 50% de las asignaturas inscritas en primer año y el 60% en cursos superiores. Permite continuidad de estudios con la beca.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario FUAS (postulación a beneficios estatales).
FUENTE OFICIAL: https://admision.umag.cl/?page_id=3911 (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 1),
  ('3112dffa-bfb6-4917-884b-1bc63e2fe7c6'::uuid, $q$Beca Mayor Puntaje PAES UMAG$q$, NULL::date, NULL::date, $q$https://admision.umag.cl/?page_id=4099$q$, NULL, $q$Se postula en el proceso de matrícula del calendario académico, en la Dirección de Bienestar y Desarrollo Estudiantil, con el formulario FUAS.$q$, TRUE, TRUE, NULL, NULL, 810, $q$BENEFICIO: Beca de estudios para estudiantes con mayor puntaje PAES de ingreso a la Universidad de Magallanes. Cupos sujetos al presupuesto anual.
REQUISITOS PRINCIPALES: Matricularse en una carrera cuyo puntaje de corte PAES sea menor a 810 puntos; haber rendido la PAES por primera vez y matricularse en el mismo proceso de admisión; obtener un puntaje PAES promedio (Comprensión Lectora y Matemática 1) igual o superior a 810, o un puntaje ponderado superior a 810; ser alumno regular de carrera profesional o técnica de la Universidad de Magallanes; haber postulado a los beneficios estatales mediante el FUAS.
LÍMITES: Es complementaria a los beneficios estatales y no es compatible con otros beneficios, descuentos o rebajas de la Universidad. Para renovar, aprobar el 50% de las asignaturas inscritas en primer año y el 60% en cursos superiores.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario FUAS (postulación a beneficios estatales).
FUENTE OFICIAL: https://admision.umag.cl/?page_id=4099 (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 1),
  ('a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid, $q$Beca Pueblos Originarios Magallanes UMAG$q$, NULL::date, NULL::date, $q$https://admision.umag.cl/?page_id=4083$q$, NULL, $q$Se postula en el proceso de matrícula del calendario académico, en la Dirección de Bienestar y Desarrollo Estudiantil, con el formulario FUAS.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Beca para estudiantes de pueblos originarios de la Región de Magallanes y Antártica Chilena. Son tres becas anuales. La vigencia es de 1,5 veces la duración de la carrera.
REQUISITOS PRINCIPALES: Ser alumno regular de carrera profesional o técnica de la Universidad de Magallanes; haber postulado a los beneficios estudiantiles del Estado mediante el FUAS; estar acreditado en el Registro Social de Hogares; presentar la acreditación CONADI de pueblo Kawésqar o Yagán.
LÍMITES: Es complementaria a los beneficios estatales y no es compatible con otros beneficios, descuentos o rebajas de la Universidad. Para renovar, aprobar el 60% de las asignaturas inscritas en primer año y el 70% en cursos superiores. Cupos sujetos al presupuesto anual.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Acreditación CONADI de pueblo Kawésqar o Yagán. [OBLIGATORIO] Acreditación en el Registro Social de Hogares. [OBLIGATORIO] Formulario FUAS.
FUENTE OFICIAL: https://admision.umag.cl/?page_id=4083 (revisada el 12/12/2026).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 3),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid, $q$Beca Municipal para Estudiantes de Educación Superior Los Vilos$q$, NULL::date, NULL::date, $q$https://www.munilosvilos.cl/?p=58415$q$, NULL, $q$Postulación presencial en el Departamento Social de la Dirección de Desarrollo Comunitario. La última publicación encontrada es de febrero de 2025; el calendario 2026 no está confirmado.$q$, TRUE, TRUE, NULL, NULL, NULL, $q$BENEFICIO: Apoyo económico municipal para estudiantes de educación superior de la comuna de Los Vilos.
REQUISITOS PRINCIPALES: Ser residente de la comuna de Los Vilos (tener Registro Social de Hogares en la comuna); estar matriculado en una institución de educación superior reconocida por el Estado; promedio mínimo de notas de 5,0 para recién egresados de enseñanza media y de 4,0 para quienes ya cursan estudios superiores; acreditar situación socioeconómica vulnerable.
LÍMITES: No puede exceder en más de un semestre la duración formal de la carrera, previa evaluación social.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Fotocopia de cédula de identidad por ambos lados. [OBLIGATORIO] Cartola del Registro Social de Hogares. [OBLIGATORIO] Certificado de alumno regular o matrícula del año en curso de quienes estudian en el grupo familiar. [OBLIGATORIO] Certificados de notas del último año cursado. [OBLIGATORIO] Documentación socioeconómica de respaldo según la composición familiar.
FUENTE OFICIAL: https://www.munilosvilos.cl/?p=58415 (revisada el 12/12/2026; publicación de febrero de 2025).
TRAZABILIDAD EDITORIAL: Revisada el 12/12/2026 contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_20261212.$q$, 5);

CREATE TEMP TABLE docs_nuevos (
  public_id uuid NOT NULL,
  nombre_documento varchar(255) NOT NULL,
  es_obligatorio boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO docs_nuevos VALUES
  ('3e8215fc-2554-465f-bedd-5d8dcf7a5f6a'::uuid, $q$Cartola del Registro Social de Hogares en PDF (es el único documento aceptado)$q$, TRUE),
  ('c40dabd6-af08-4c3d-a6e3-3c320a4c3717'::uuid, $q$Cartola del Registro Social de Hogares en PDF (es el único documento aceptado)$q$, TRUE),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, $q$Formulario FOCES completado con comprobante de postulación y de datos personales o censal$q$, TRUE),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, $q$Cartola del Registro Social de Hogares (si no la tienes, marca «No la tengo» y tramítala)$q$, TRUE),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, $q$Afiliación vigente al sistema de salud, informada en el formulario$q$, TRUE),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, $q$Documentos de acreditación socioeconómica que indique el o la asistente social de tu facultad$q$, TRUE),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a'::uuid, $q$Formulario de Datos Bancarios con una cuenta de la que seas titular (si la beca contempla transferencias)$q$, FALSE),
  ('d12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid, $q$Certificado de la Dirección de Bienestar del Ejército de Chile o del Hospital Militar de Santiago, emitido, timbrado y firmado, que acredite que el padre o la madre es miembro activo o en retiro$q$, TRUE),
  ('d12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid, $q$Formulario de postulación disponible en admision.uandes.cl$q$, TRUE),
  ('929f4d5c-231e-4443-92c9-6ca2cb1cde87'::uuid, $q$Formulario de acreditación económica completo (el mismo de la Beca Uandes Económica)$q$, TRUE),
  ('929f4d5c-231e-4443-92c9-6ca2cb1cde87'::uuid, $q$Documentos de acreditación socioeconómica requeridos en el formulario, máximo 10 archivos PDF$q$, TRUE),
  ('330cbb6d-1567-4336-aaaf-07aa70523abb'::uuid, $q$Acreditación de que el padre o la madre es miembro activo o en retiro de la Armada de Chile$q$, TRUE),
  ('330cbb6d-1567-4336-aaaf-07aa70523abb'::uuid, $q$Formulario de postulación disponible en admision.uandes.cl$q$, TRUE),
  ('fa7513fd-4c90-456d-ba67-f81fedcc07d9'::uuid, $q$Certificado o registro de calidad indígena emitido por Conadi$q$, TRUE),
  ('fa7513fd-4c90-456d-ba67-f81fedcc07d9'::uuid, $q$Registro Social de Hogares actualizado (cartola)$q$, TRUE),
  ('d3f2c97f-4976-42ea-873e-e02075222ed1'::uuid, $q$Registro Social de Hogares actualizado (cartola)$q$, TRUE),
  ('98c9d555-3d2d-4934-b772-de3c7829fc89'::uuid, $q$Formulario FUAS (haber postulado a los beneficios estatales)$q$, TRUE),
  ('3112dffa-bfb6-4917-884b-1bc63e2fe7c6'::uuid, $q$Formulario FUAS (haber postulado a los beneficios estatales)$q$, TRUE),
  ('a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid, $q$Acreditación CONADI de pueblo Kawésqar o Yagán$q$, TRUE),
  ('a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid, $q$Acreditación en el Registro Social de Hogares$q$, TRUE),
  ('a0830043-203b-4bbf-8c1d-c3cdeaa28293'::uuid, $q$Formulario FUAS (haber postulado a los beneficios estatales)$q$, TRUE),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid, $q$Fotocopia de cédula de identidad por ambos lados (si es menor de edad, también la del adulto responsable)$q$, TRUE),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid, $q$Cartola del Registro Social de Hogares$q$, TRUE),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid, $q$Certificado de alumno regular o matrícula del año en curso de todos los integrantes del grupo familiar que estudian$q$, TRUE),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid, $q$Certificados de notas del último año cursado$q$, TRUE),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e'::uuid, $q$Documentación socioeconómica de respaldo según la composición familiar (liquidaciones, boletas de honorarios, colillas de pensión, finiquito, entre otros)$q$, TRUE);

-- Guardia: cada ficha existe y tiene el nombre que se revisó.
DO $guardia2$
DECLARE
  esperadas int;
  encontradas int;
BEGIN
  SELECT count(*) INTO esperadas FROM revision;
  SELECT count(*) INTO encontradas
    FROM revision r JOIN becas b ON b.public_id = r.public_id AND b.nombre = r.nombre_esperado;
  IF encontradas <> esperadas THEN
    RAISE EXCEPTION 'Guardia: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

-- 1. Fichas: fechas, URL, monto, periodo, estado y texto revisado.
UPDATE becas b SET
  fecha_inicio_postulacion = COALESCE(r.fecha_inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(r.fecha_cierre, b.fecha_cierre_postulacion),
  url_oficial = COALESCE(r.url, b.url_oficial),
  monto_cobertura = COALESCE(r.monto, b.monto_cobertura),
  periodo_postulacion = COALESCE(r.periodo, b.periodo_postulacion),
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  descripcion_larga = r.texto,
  version = b.version + 1
FROM revision r
WHERE b.public_id = r.public_id;

-- 2. Requisitos RSH / NEM / PAES (solo los valores verificados; NULL conserva el actual).
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo)
SELECT b.id_beca, r.rsh, r.nem, r.paes
FROM revision r JOIN becas b ON b.public_id = r.public_id
WHERE r.rsh IS NOT NULL OR r.nem IS NOT NULL OR r.paes IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje),
  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo),
  paes_minimo = COALESCE(EXCLUDED.paes_minimo, requisitos_perfil.paes_minimo);

-- 3. Documentos: solo en fichas que traen lista verificada.
DELETE FROM documentos_requeridos dr
USING becas b
WHERE dr.id_beca = b.id_beca
  AND b.public_id IN (SELECT DISTINCT public_id FROM docs_nuevos);

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, n.nombre_documento, n.es_obligatorio
FROM docs_nuevos n JOIN becas b ON b.public_id = n.public_id;

-- Control: conteos tras aplicar.
SELECT
  count(*) FILTER (WHERE b.estado_activa) AS activas,
  count(*) FILTER (WHERE b.convocatoria_anual) AS anuales,
  count(*) AS fichas_tocadas
FROM becas b JOIN revision r ON r.public_id = b.public_id;

ROLLBACK;  -- simulacro. Cambiar a COMMIT solo con confirmación escrita de Benja.
