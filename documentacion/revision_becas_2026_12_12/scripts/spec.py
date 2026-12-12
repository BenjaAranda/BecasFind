# -*- coding: utf-8 -*-
# Cambios verificados contra fuentes oficiales el 12/12/2026.
# Cada entrada: public_id, nombre_actual (para control), fechas, url, monto, periodo,
# estado (estado_activa, convocatoria_anual), requisitos (rsh, nem, paes), docs, texto largo, fuente.

FECHA_REV = "12/12/2026"

CHANGES = [
 {
  "public_id": "3e8215fc-2554-465f-bedd-5d8dcf7a5f6a",
  "nombre_actual": "Beca Socioeconomica UNAB",
  "fecha_inicio": "2026-12-01", "fecha_cierre": "2026-12-15",
  "url": "https://www.unab.cl/servicioestudiante/beca-cursos-superiores/",
  "monto": "Aporte excepcional y único para el pago del arancel (Santiago y Viña del Mar) o de la matrícula (Concepción) del año 2027; importe según presupuesto, sin devolución de dinero al estudiante.",
  "periodo": "Se postula cada año en diciembre con el Formulario Único de Postulación de UNAB. Proceso 2027: del 1 al 15 de diciembre de 2026; resultados el 25 de diciembre de 2026. No se renueva automáticamente: para volver a obtenerla hay que postular otra vez.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": 70, "nem": None, "paes": None,
  "docs": [["Cartola del Registro Social de Hogares en PDF (es el único documento aceptado)", True]],
  "texto": """BENEFICIO: Aporte excepcional y único para el pago del arancel (Campus Santiago y Viña del Mar) o de la matrícula (Sede Concepción) del año académico 2027. Reduce parcial o totalmente las cuotas pendientes; no es un abono a una cuota específica.
REQUISITOS PRINCIPALES: Ser estudiante de segundo año o superior (admisión 2026 o anterior) en una carrera de pregrado tradicional (diurna o vespertina) de al menos 8 semestres o 12 trimestres, o estar matriculado en el Bachillerato en Ciencias de la Salud; estar dentro de la duración formal de la carrera, con un máximo de dos semestres adicionales; acreditar una situación socioeconómica deficiente; pertenecer a los deciles 1 al 7 del Registro Social de Hogares (hasta el 70% de menores ingresos); tener copago vigente de arancel o matrícula al momento de la selección; ser alumno regular durante todo el proceso; no tener sanción disciplinaria; estudiar en los campus de Santiago, Viña del Mar o Concepción.
LÍMITES: Postular no garantiza adjudicación. La selección prioriza el decil más bajo, el uso de beneficios externos (CAE y becas del Mineduc), el copago pendiente y la menor ayuda interna recibida. Quienes se adjudiquen deben matricularse con el beneficio dentro de los plazos formales.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Cartola del Registro Social de Hogares en PDF. No se acepta otro documento.
FUENTE OFICIAL: https://www.unab.cl/servicioestudiante/beca-cursos-superiores/ (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.unab.cl/servicioestudiante/beca-cursos-superiores/",
  "nota": "Mismo programa oficial que Beca Copago UNAB (posible duplicado, ver decisiones)."
 },
 {
  "public_id": "c40dabd6-af08-4c3d-a6e3-3c320a4c3717",
  "nombre_actual": "Beca Copago UNAB",
  "fecha_inicio": "2026-12-01", "fecha_cierre": "2026-12-15",
  "url": "https://www.unab.cl/servicioestudiante/beca-cursos-superiores/",
  "monto": "Aporte excepcional y único para el pago del arancel (Santiago y Viña del Mar) o de la matrícula (Concepción) del año 2027; importe según presupuesto, sin devolución de dinero al estudiante.",
  "periodo": "Se postula cada año en diciembre con el Formulario Único de Postulación de UNAB. Proceso 2027: del 1 al 15 de diciembre de 2026; resultados el 25 de diciembre de 2026. No se renueva automáticamente: para volver a obtenerla hay que postular otra vez.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": 70, "nem": None, "paes": None,
  "docs": [["Cartola del Registro Social de Hogares en PDF (es el único documento aceptado)", True]],
  "texto": """BENEFICIO: Aporte excepcional y único para el pago del arancel (Campus Santiago y Viña del Mar) o de la matrícula (Sede Concepción) del año académico 2027. Corresponde al programa oficial Beca Cursos Superiores de UNAB, que apoya necesidad socioeconómica y copago.
REQUISITOS PRINCIPALES: Ser estudiante de segundo año o superior (admisión 2026 o anterior) en una carrera de pregrado tradicional de al menos 8 semestres o 12 trimestres, o estar matriculado en el Bachillerato en Ciencias de la Salud; estar dentro de la duración formal más un máximo de dos semestres; acreditar situación socioeconómica deficiente; pertenecer a los deciles 1 al 7 del Registro Social de Hogares (hasta el 70%); tener copago vigente; ser alumno regular durante todo el proceso; no tener sanción disciplinaria.
LÍMITES: Postular no garantiza adjudicación. La selección prioriza el decil más bajo, el uso de beneficios externos, el copago pendiente y la menor ayuda interna recibida. No se devuelve dinero si el estudiante ya pagó el arancel o la matrícula.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Cartola del Registro Social de Hogares en PDF. No se acepta otro documento.
FUENTE OFICIAL: https://www.unab.cl/servicioestudiante/beca-cursos-superiores/ (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.unab.cl/servicioestudiante/beca-cursos-superiores/",
  "nota": "Mismo programa oficial que Beca Socioeconomica UNAB (posible duplicado, ver decisiones)."
 },
 {
  "public_id": "5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a",
  "nombre_actual": "Beca de Atencion Económica (UChile)",
  "fecha_inicio": None, "fecha_cierre": "2026-12-15",
  "url": "https://uchile.cl/noticias/246596/u-de-chile-abre-postulaciones-a-becas-y-beneficios-para-2027",
  "monto": None,
  "periodo": "Se postula o renueva cada año en el FOCES (foces.uchile.cl). Proceso 2027: FOCES abierto hasta el 15 de diciembre de 2026. Cada facultad o programa fija su propio plazo de acreditación socioeconómica.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Formulario FOCES completado con comprobante de postulación y de datos personales o censal", True],
           ["Cartola del Registro Social de Hogares (si no la tienes, marca «No la tengo» y tramítala)", True],
           ["Afiliación vigente al sistema de salud, informada en el formulario", True],
           ["Documentos de acreditación socioeconómica que indique el o la asistente social de tu facultad", True],
           ["Formulario de Datos Bancarios con una cuenta de la que seas titular (si la beca contempla transferencias)", False]],
  "texto": """BENEFICIO: Ocho cuotas mensuales de abril a noviembre. Según modalidad y evaluación, complemento de $30.000, básica de $57.000, media de $70.000 o completa de $82.000 (montos de la ficha registrada; no re-verificados en esta revisión).
REQUISITOS PRINCIPALES: Ser estudiante de pregrado con carga regular; completar el FOCES y acreditar la situación socioeconómica con el o la asistente social de la facultad; tener afiliación vigente al sistema de salud; cartola del Registro Social de Hogares actualizada; cuenta bancaria propia. Quienes tienen gratuidad no necesitan acreditación socioeconómica para la BAE, pero sí completar el FOCES y registrar cuenta bancaria.
LÍMITES: La fecha de cierre corresponde al FOCES general. Cada facultad o programa tiene un plazo interno de acreditación, así que conviene consultar a la unidad de Bienestar Estudiantil. Revisar el reglamento del Programa de Atención Económica para condiciones de egreso reciente, títulos previos, duración de la carrera e incompatibilidades.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario FOCES completado (cuatro pestañas) con su comprobante. [OBLIGATORIO] Cartola del Registro Social de Hogares; si aún no la tienes, marca «No la tengo» y tramítala. [OBLIGATORIO] Afiliación vigente al sistema de salud. [OBLIGATORIO] Documentos de acreditación socioeconómica que indique tu asistente social. [OPCIONAL] Formulario de Datos Bancarios con una cuenta de la que seas titular, si la beca contempla transferencias.
FUENTE OFICIAL: https://uchile.cl/noticias/246596/u-de-chile-abre-postulaciones-a-becas-y-beneficios-para-2027 (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://uchile.cl/noticias/246596/u-de-chile-abre-postulaciones-a-becas-y-beneficios-para-2027",
  "nota": "Fuente: noticia oficial UChile de 2 de noviembre de 2026. Montos de cuotas no re-verificados (vienen del reglamento)."
 },
 {
  "public_id": "dc6f8e70-8943-43f6-a9c1-2d78896987f1",
  "nombre_actual": "Beca Hijos de Funcionarios (UChile)",
  "fecha_inicio": "2026-01-13", "fecha_cierre": "2026-12-31",
  "url": "https://uchile.cl/convocatorias/7790/descuento-de-arancel-para-hijos-de-funcionarios-o-academicos",
  "monto": "Rebaja de arancel: 100% en primer año de la primera carrera. Desde segundo año: 100% si la renta bruta mensual del funcionario o académico es de hasta $2.585.000 (jornada completa) o 50% si es mayor; con jornada parcial de 22 a 43 horas, 50% o 25%. Jubilado de jornada completa: 25%.",
  "periodo": "Convocatoria 2026 de la Universidad de Chile: del 13 de enero al 31 de diciembre de 2026. La rebaja se asigna automáticamente en la matrícula al ingresar el RUN del funcionario o académico. Si no se registra, se solicita revisión a postulacionbhf@uchile.cl.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Solo para hijos de jubilados: certificado de AFP o resolución de pensión del IPS (ex INP)", True],
           ["Formulario de postulación de la beca (solo si no se aplica automáticamente en la matrícula)", False]],
  "texto": """BENEFICIO: Rebaja del arancel de pregrado para hijos e hijas de funcionarios o académicos de la Universidad de Chile. Primer año de la primera carrera: 100%, sin tope de renta. Desde segundo año, o primer año de una segunda carrera: 100% con renta de hasta $2.585.000 en jornada completa (50% si la supera); en jornada parcial de 22 a 43 horas, 50% (25% si supera ese tope). Hijos de jubilados de jornada completa: 25%. Existe además el beneficio Margarita Ancacoy para casos de fallecimiento, con informe favorable de la Vicerrectoría.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario o académico vigente (jornada completa o parcial de 22 horas o más) o de jubilado de jornada completa; estar matriculado en pregrado de la Universidad de Chile; registrar el RUN del progenitor durante la matrícula.
LÍMITES: La asignación es automática en la matrícula. Las solicitudes posteriores al proceso no son retroactivas. La renovación es automática si se mantienen las condiciones y el estudiante está al día en sus pagos. Revisar en la fuente oficial las condiciones de fallecimiento y el caso Margarita Ancacoy.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Solo para hijos de jubilados: certificado de AFP o resolución de pensión del IPS (ex INP). [OPCIONAL] Formulario de postulación de la beca, solo si el beneficio no se registra automáticamente en la matrícula.
FUENTE OFICIAL: https://uchile.cl/convocatorias/7790/descuento-de-arancel-para-hijos-de-funcionarios-o-academicos (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://uchile.cl/convocatorias/7790/descuento-de-arancel-para-hijos-de-funcionarios-o-academicos",
  "nota": "La ficha oficial solo muestra la convocatoria 2026 (13/01 al 31/12/2026). No hay calendario 2027 publicado en la fuente."
 },
 {
  "public_id": "d12d90d3-2fdc-4d6b-b0f3-d9d776686d8f",
  "nombre_actual": "Beca Ejercito UANDES",
  "fecha_inicio": "2026-12-04", "fecha_cierre": "2027-01-07",
  "url": "https://admision.uandes.cl/becas/beca-ejercito",
  "monto": "Rebaja de 50% del arancel anual de la carrera; no incluye matrícula.",
  "periodo": "Admisión 2027: formulario de postulación del 4 de diciembre de 2026 al 7 de enero de 2027. Requiere ingresar a la Universidad de los Andes por PAES y quedar convocado en la carrera.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Certificado de la Dirección de Bienestar del Ejército de Chile o del Hospital Militar de Santiago, emitido, timbrado y firmado, que acredite que el padre o la madre es miembro activo o en retiro", True],
           ["Formulario de postulación disponible en admision.uandes.cl", True]],
  "texto": """BENEFICIO: Rebaja de 50% del arancel anual de la carrera en la que el estudiante queda convocado. No incluye matrícula.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario en servicio activo o en retiro del Ejército de Chile o del Hospital Militar de Santiago; haber egresado de enseñanza media en el año en curso o el anterior; postular a la Universidad de los Andes por el sistema centralizado (PAES) y quedar convocado; ingresar por primera vez a la Universidad. Mantención: ser alumno regular todo el año de evaluación, estar en el 50% superior del promedio ponderado de su carrera y generación, tener la malla al día y no haber reprobado asignaturas en el último año.
LÍMITES: No se otorga a estudiantes que ingresen a mitad de año ni a programas de Bachillerato. No es acumulable con otras becas de la Universidad; sí es compatible con becas y créditos del Estado. Si hay más postulantes que cupos en una carrera, se asigna por puntaje ponderado.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Certificado de la Dirección de Bienestar del Ejército o del Hospital Militar, emitido, timbrado y firmado, que acredite que el padre o la madre es miembro activo o en retiro. [OBLIGATORIO] Formulario de postulación disponible en admision.uandes.cl.
FUENTE OFICIAL: https://admision.uandes.cl/becas/beca-ejercito (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://admision.uandes.cl/becas/beca-ejercito",
  "nota": "La ficha oficial cita dos números de ley distintos (18.475 y 18.476); no se publica en el texto. Cupos por carrera de Admisión 2026 en la página."
 },
 {
  "public_id": "929f4d5c-231e-4443-92c9-6ca2cb1cde87",
  "nombre_actual": "Beca de Alimentación UANDES",
  "fecha_inicio": "2026-10-19", "fecha_cierre": "2027-01-28",
  "url": "https://admision.uandes.cl/becas/beca-alimentacion-uandes",
  "monto": "Subsidio mensual de alimentación para usar de marzo a diciembre en el campus: $88.000 sin Beca JUNAEB; $44.000 con Beca JUNAEB. Se carga en la app MiUandes y se canjea con código QR; no es una transferencia bancaria.",
  "periodo": "Se postula junto con la Beca Uandes Económica, con el mismo formulario de acreditación económica. Proceso 2027: del 19 de octubre de 2026 al 28 de enero de 2027. La asignación se informa en marzo de 2027.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Formulario de acreditación económica completo (el mismo de la Beca Uandes Económica)", True],
           ["Documentos de acreditación socioeconómica requeridos en el formulario, máximo 10 archivos PDF", True]],
  "texto": """BENEFICIO: Subsidio mensual de alimentación, de marzo a diciembre, para usar en los establecimientos de alimentación del campus: $88.000 sin Beca JUNAEB y $44.000 con Beca JUNAEB.
REQUISITOS PRINCIPALES: Ingresar por primera vez a la Universidad de los Andes (admisión directa o PAES) y completar el formulario de acreditación socioeconómica con todos sus documentos dentro del plazo. Los estudiantes vigentes postulan a través de Banner.
LÍMITES: No se otorga a estudiantes que ingresan a mitad de año; pueden postular para el año siguiente. No tiene requisitos de mantención: para obtenerla al año siguiente hay que postular otra vez y acreditar la situación socioeconómica. Estar en una situación económica que amerite el beneficio no asegura la asignación.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario de acreditación económica completo (el mismo de la Beca Uandes Económica). [OBLIGATORIO] Documentos de acreditación socioeconómica, máximo 10 archivos PDF.
FUENTE OFICIAL: https://admision.uandes.cl/becas/beca-alimentacion-uandes (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://admision.uandes.cl/becas/beca-alimentacion-uandes",
  "nota": "Postulación compartida con Beca Uandes Económica."
 },
 {
  "public_id": "330cbb6d-1567-4336-aaaf-07aa70523abb",
  "nombre_actual": "Beca Armada de Chile UANDES",
  "fecha_inicio": "2026-12-04", "fecha_cierre": "2027-01-07",
  "url": "https://admision.uandes.cl/becas/beca-armada-de-chile",
  "monto": "Rebaja de 50% del arancel anual de la carrera, sin matrícula, para hijos e hijas de personal activo o en retiro de la Armada de Chile.",
  "periodo": "Admisión 2027: formulario de postulación del 4 de diciembre de 2026 al 7 de enero de 2027. Requiere ingresar a la Universidad de los Andes por PAES y quedar convocado en la carrera.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Acreditación de que el padre o la madre es miembro activo o en retiro de la Armada de Chile", True],
           ["Formulario de postulación disponible en admision.uandes.cl", True]],
  "texto": """BENEFICIO: Rebaja de 50% del arancel anual de la carrera en la que el estudiante queda convocado. No incluye matrícula.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario en servicio activo o en retiro de la Armada de Chile; haber egresado de enseñanza media en el año en curso; postular a la Universidad de los Andes por el sistema centralizado (PAES) y quedar convocado; ingresar por primera vez a la Universidad. Mantención: ser alumno regular todo el año de evaluación, estar en el 50% superior del promedio ponderado de su carrera y generación, tener la malla al día y no haber reprobado asignaturas en el último año.
LÍMITES: No se otorga a estudiantes que ingresan a mitad de año ni a programas de Bachillerato. No es acumulable con otras becas de la Universidad; sí es compatible con becas y créditos del Estado. Si hay más postulantes que cupos en una carrera, se asigna por puntaje ponderado.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Acreditación de que el padre o la madre es miembro activo o en retiro de la Armada de Chile. [OBLIGATORIO] Formulario de postulación disponible en admision.uandes.cl.
FUENTE OFICIAL: https://admision.uandes.cl/becas/beca-armada-de-chile (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://admision.uandes.cl/becas/beca-armada-de-chile",
  "nota": "La ficha oficial ya indica postulación abierta (antes se registró como cerrada, ACLARACIÓN 02/11/2026)."
 },
 {
  "public_id": "d0ee5abe-9edb-4bef-86ea-6fc8d56440ab",
  "nombre_actual": "Beca Presidente de la Republica (JUNAEB)",
  "fecha_inicio": "2026-12-01", "fecha_cierre": "2027-01-29",
  "url": "https://www.junaeb.cl/beca-presidente-la-republica-bpr-educacion-superior/",
  "monto": "En educación superior: 12,4 UTM al año como valor referencial, pagado en hasta diez cuotas.",
  "periodo": "Solo renovación para quienes obtuvieron la beca en enseñanza media. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas, en el Portal de Becas Junaeb.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": 485,
  "docs": [],
  "texto": """BENEFICIO: En educación superior solo se renueva la beca obtenida en enseñanza media. Aporte de libre disposición de 12,4 UTM como valor referencial anual, pagado en hasta diez cuotas.
REQUISITOS PRINCIPALES: Ingresar o estar en una carrera en una institución de educación superior reconocida por el Estado. Para carreras profesionales en universidades, puntaje PAES promedio de 485 en las pruebas obligatorias (Competencia Lectora y Matemática); quienes rindieron pruebas anteriores (PDT o PSU) tienen un mínimo de 475 según la ficha. Promedio de 5,0 en el último semestre cursado (para becados desde 2011). Ser alumno regular. Registro Social de Hogares: tramo de hasta 70% para quienes fueron becados hasta 2022, o de hasta 40% para quienes fueron becados desde 2023.
LÍMITES: Excepciones para los becados en 2008, 2009 y 2010, que solo deben ser alumnos regulares. Los institutos profesionales y los centros de formación técnica no requieren puntaje PAES. No convertir UTM a pesos ni confundir con BAES o BMES.
DOCUMENTOS REQUERIDOS: No especificado en la fuente oficial revisada. La postulación y renovación se hacen en el Portal de Becas Junaeb.
FUENTE OFICIAL: https://www.junaeb.cl/becas-junaeb/beca-presidente-la-republica-bpr-educacion-superior/ (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.junaeb.cl/becas-junaeb/beca-presidente-la-republica-bpr-educacion-superior/",
  "nota": "RSH no cargado: el tope depende de la cohorte (70% hasta 2022; 40% desde 2023). Decisión pendiente. NEM vacío a propósito: el promedio 5,0 de la ficha es de educación superior, no de enseñanza media."
 },
 {
  "public_id": "fa7513fd-4c90-456d-ba67-f81fedcc07d9",
  "nombre_actual": "Beca Indigena (JUNAEB)",
  "fecha_inicio": "2026-12-01", "fecha_cierre": "2027-01-29",
  "url": "https://www.junaeb.cl/becas-junaeb/beca-indigena-bi-educacion-superior/",
  "monto": "$654.600 al año como valor referencial, pagados en hasta diez cuotas.",
  "periodo": "Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": 60, "nem": 5.0, "paes": None,
  "docs": [["Certificado o registro de calidad indígena emitido por Conadi", True],
           ["Registro Social de Hogares actualizado (cartola)", True]],
  "texto": """BENEFICIO: Aporte económico de libre disposición de $654.600 como valor referencial anual, pagado en hasta diez cuotas para educación superior.
REQUISITOS PRINCIPALES: Ascendencia indígena acreditada por Conadi; estar matriculado o ser alumno regular en una institución de educación superior reconocida por el Estado. Postulación: pertenecer al 60% más vulnerable del Registro Social de Hogares (hasta 80% en la comuna de Isla de Pascua); si eres egresado de cuarto medio que ingresa a primer año, promedio mínimo de 5,0. Renovación: pertenecer al 70% más vulnerable del RSH y promedio mínimo de 4,5 en educación superior.
LÍMITES: No pueden postular estudiantes extranjeros, de postgrado, ni quienes ya tienen un título técnico o profesional. Si no cumples el requisito de nota para renovar, puedes apelar de forma excepcional con el anexo de Junaeb. Si obtienes la beca y dejas de estudiar, debes informar la suspensión.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Certificado o registro de calidad indígena emitido por Conadi (si no lo tienes, se solicita en Conadi). [OBLIGATORIO] Registro Social de Hogares actualizado.
FUENTE OFICIAL: https://www.junaeb.cl/becas-junaeb/beca-indigena-bi-educacion-superior/ (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.junaeb.cl/becas-junaeb/beca-indigena-bi-educacion-superior/",
  "nota": "RSH 60% es el tope de postulación; la renovación es 70%. Se cargó 60% por ser el caso de nuevos postulantes."
 },
 {
  "public_id": "d3f2c97f-4976-42ea-873e-e02075222ed1",
  "nombre_actual": "Beca de Integración Territorial (BIT) — Juan Fernández",
  "fecha_inicio": "2026-12-01", "fecha_cierre": "2027-01-29",
  "url": "https://www.junaeb.cl/becas-junaeb/beca-integracion-territorial-bit-educacion-superior/",
  "monto": "Equivale a 18,7 UTM al año, pagado en 10 cuotas, más una asignación de traslado en 2 cuotas según la zona de residencia (tabla oficial: Isla de Pascua 18,65 UTM; Juan Fernández 3,73 UTM; Los Lagos, Aysén y Magallanes 5,79 UTM). No convertir UTM a pesos.",
  "periodo": "Se postula o renueva cada año en el Portal de Becas Junaeb. Proceso 2027: del 1 de diciembre de 2026 al 29 de enero de 2027, a las 12:00 horas.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": 80, "nem": 5.0, "paes": None,
  "docs": [["Registro Social de Hogares actualizado (cartola)", True]],
  "texto": """BENEFICIO: Aporte de libre disposición para la mantención de estudiantes con residencia familiar en zonas extremas. Equivale a 18,7 UTM al año en 10 cuotas, más asignación de traslado en 2 cuotas. Los montos varían según la zona (ver monto). No convertir UTM a pesos.
REQUISITOS PRINCIPALES: Tener domicilio familiar en una de las zonas indicadas (Juan Fernández, Palena, Chiloé, Coyhaique, Aysén, General Carrera, Capitán Prat, Isla de Pascua, Última Esperanza, Magallanes, Tierra del Fuego o Antártica Chilena); residir fuera de esa localidad para estudiar en una institución de educación superior reconocida por el Estado, en un programa que no tiene oferta en la localidad; pertenecer hasta el 80% más vulnerable del Registro Social de Hogares; haber aprobado el 50% de las asignaturas del último año académico; si eres egresado de cuarto medio, nota mínima de 5,0 (exentos los estudiantes de Educación Especial).
LÍMITES: No aplica a quienes ya tienen título técnico o profesional, ni a carreras a distancia, semipresenciales o de postgrado. Para suspender la beca hay que informar las fechas en el formulario de Junaeb.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Registro Social de Hogares actualizado. La fuente oficial no publica otra lista de documentos.
FUENTE OFICIAL: https://www.junaeb.cl/becas-junaeb/beca-integracion-territorial-bit-educacion-superior/ (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.junaeb.cl/becas-junaeb/beca-integracion-territorial-bit-educacion-superior/",
  "nota": "El nombre dice «Juan Fernández», pero la beca cubre varias zonas. Cambiar el nombre es decisión pendiente."
 },
 {
  "public_id": "a721fbc7-5b58-46db-ac88-5999638e9c38",
  "nombre_actual": "Beca Deportiva UNAB",
  "verificacion_solo": True,
  "fuente": "https://explora.unab.cl/deportes-unab-formacion-apoyo-y-oportunidades-para-compatibilizar-los-estudios-con-el-alto-rendimiento/",
  "nota": "Fechas confirmadas (1/09/2026 al 31/01/2027) en la noticia oficial de UNAB del 8/09/2026. Es una noticia, no el reglamento; sin cambios."
 },
 {
  "public_id": "bc2eb567-a143-4bf6-9fdb-ef1e722e9df1",
  "nombre_actual": "Beca UANDES Económica",
  "verificacion_solo": True,
  "fuente": "https://admision.uandes.cl/becas/beca-uandes-economica",
  "nota": "Fechas (19/10/2026 al 28/01/2027), monto 15% a 70% y postulación anual confirmadas en la ficha oficial. Sin cambios."
 },
 {
  "public_id": "d4b5e1f3-91b1-4091-834a-2a9f9f05bfed",
  "nombre_actual": "Beca Juan Gómez Millas",
  "verificacion_solo": True,
  "fuente": "https://www.ventanillaunicasocial.gob.cl/ficha/255/beca-juan-gomez-millas",
  "nota": "Ficha de Ventanilla Única: inicio 1/10/2026 12:00 y cierre 6/11/2026 14:00 (última actualización 5/11). El dato de la app dice 5/11. Confirmar en fuas.cl. Hay dos procesos al año (octubre y febrero)."
 },
 {
  "public_id": "eaaeaf30-b43e-4562-b9db-e5c6facb46e5",
  "nombre_actual": "Beca de Mantención Educación Superior (JUNAEB, ficha 111)",
  "estado_activa": False, "convocatoria_anual": False,
  "fecha_inicio": None, "fecha_cierre": None,
  "url": "https://www.ventanillaunicasocial.gob.cl/ficha/111/beca-mantencion-educacion-superior",
  "monto": "Aporte total de $207.950, pagado en 10 cuotas mensuales iguales entre marzo y diciembre.",
  "periodo": "Solo para renovantes de la última resolución de Junaeb. Ya no es postulable y no existen nuevos cupos (ficha oficial actualizada el 1/12/2026).",
  "rsh": None, "nem": None, "paes": None,
  "docs": [],
  "texto": """BENEFICIO: Aporte total de $207.950, pagado en 10 cuotas mensuales iguales entre marzo y diciembre.
REQUISITOS PRINCIPALES: Solo renovantes incluidos en la última resolución de asignación de Junaeb; estar matriculado en una institución de educación superior reconocida por el Estado; tener un beneficio de arancel del Mineduc o de Comisión Ingresa.
LÍMITES: Ya no es postulable y no existen nuevos cupos. No se asigna con postulación aparte.
DOCUMENTOS REQUERIDOS: No especificado en la fuente oficial revisada.
FUENTE OFICIAL: https://www.ventanillaunicasocial.gob.cl/ficha/111/beca-mantencion-educacion-superior (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.ventanillaunicasocial.gob.cl/ficha/111/beca-mantencion-educacion-superior",
  "nota": "Duplicado probable de «Beca de Mantención para la Educación Superior (BMES)» (a45dd673). Ambos se dejan sin convocatoria anual."
 },
 {
  "public_id": "a45dd673-3a60-4ab7-ad2f-7776047c5211",
  "nombre_actual": "Beca de Mantención para la Educación Superior (BMES)",
  "estado_activa": False, "convocatoria_anual": False,
  "fecha_inicio": None, "fecha_cierre": None,
  "url": "https://www.ventanillaunicasocial.gob.cl/ficha/111/beca-mantencion-educacion-superior",
  "monto": "Aporte total de $207.950, pagado en 10 cuotas mensuales iguales entre marzo y diciembre.",
  "periodo": "Solo para renovantes de la última resolución de Junaeb. Ya no es postulable y no existen nuevos cupos (ficha oficial actualizada el 1/12/2026).",
  "rsh": None, "nem": None, "paes": None,
  "docs": [],
  "texto": """BENEFICIO: Aporte total de $207.950, pagado en 10 cuotas mensuales iguales entre marzo y diciembre.
REQUISITOS PRINCIPALES: Solo renovantes incluidos en la última resolución de asignación de Junaeb; estar matriculado en una institución de educación superior reconocida por el Estado; tener un beneficio de arancel del Mineduc o de Comisión Ingresa.
LÍMITES: Ya no es postulable y no existen nuevos cupos. No se asigna con postulación aparte.
DOCUMENTOS REQUERIDOS: No especificado en la fuente oficial revisada.
FUENTE OFICIAL: https://www.ventanillaunicasocial.gob.cl/ficha/111/beca-mantencion-educacion-superior (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.ventanillaunicasocial.gob.cl/ficha/111/beca-mantencion-educacion-superior",
  "nota": "Duplicado probable de la ficha 111 (eaaeaf30). Se apunta al mismo enlace oficial."
 },
 {
  "public_id": "98c9d555-3d2d-4934-b772-de3c7829fc89",
  "nombre_actual": "Beca Deportistas Destacados UMAG",
  "fecha_inicio": None, "fecha_cierre": None,
  "url": "https://admision.umag.cl/?page_id=3911",
  "monto": None,
  "periodo": "Se postula en el proceso de matrícula del calendario académico, en la Dirección de Bienestar y Desarrollo Estudiantil, con el formulario FUAS.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Formulario FUAS (haber postulado a los beneficios estatales)", True]],
  "texto": """BENEFICIO: Beca de arancel para deportistas destacados que representan a la Universidad de Magallanes. La vigencia es de 1,5 veces la duración de la carrera. Cupos sujetos al presupuesto anual.
REQUISITOS PRINCIPALES: Ser alumno regular de carrera profesional o técnica de la Universidad de Magallanes; haber postulado a los beneficios estudiantiles del Estado mediante el FUAS; ser patrocinado por el o los entrenadores de la especialidad deportiva de la Universidad; ser destacado en su especialidad deportiva.
LÍMITES: Es complementaria a los beneficios estatales y no es compatible con otros beneficios, descuentos o rebajas de la Universidad. Para renovar: aprobar el 50% de las asignaturas inscritas en primer año y el 60% en cursos superiores. Permite continuidad de estudios con la beca.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario FUAS (postulación a beneficios estatales).
FUENTE OFICIAL: https://admision.umag.cl/?page_id=3911 (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://admision.umag.cl/?page_id=3911",
  "nota": "Enlace oficial de la UMAG encontrado y leído. El texto no fija fechas: el proceso es el de matrícula."
 },
 {
  "public_id": "3112dffa-bfb6-4917-884b-1bc63e2fe7c6",
  "nombre_actual": "Beca Mayor Puntaje PAES UMAG",
  "fecha_inicio": None, "fecha_cierre": None,
  "url": "https://admision.umag.cl/?page_id=4099",
  "monto": None,
  "periodo": "Se postula en el proceso de matrícula del calendario académico, en la Dirección de Bienestar y Desarrollo Estudiantil, con el formulario FUAS.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": 810,
  "docs": [["Formulario FUAS (haber postulado a los beneficios estatales)", True]],
  "texto": """BENEFICIO: Beca de estudios para estudiantes con mayor puntaje PAES de ingreso a la Universidad de Magallanes. Cupos sujetos al presupuesto anual.
REQUISITOS PRINCIPALES: Matricularse en una carrera cuyo puntaje de corte PAES sea menor a 810 puntos; haber rendido la PAES por primera vez y matricularse en el mismo proceso de admisión; obtener un puntaje PAES promedio (Comprensión Lectora y Matemática 1) igual o superior a 810, o un puntaje ponderado superior a 810; ser alumno regular de carrera profesional o técnica de la Universidad de Magallanes; haber postulado a los beneficios estatales mediante el FUAS.
LÍMITES: Es complementaria a los beneficios estatales y no es compatible con otros beneficios, descuentos o rebajas de la Universidad. Para renovar, aprobar el 50% de las asignaturas inscritas en primer año y el 60% en cursos superiores.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Formulario FUAS (postulación a beneficios estatales).
FUENTE OFICIAL: https://admision.umag.cl/?page_id=4099 (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://admision.umag.cl/?page_id=4099",
  "nota": "Enlace oficial de la UMAG encontrado y leído. Se cargó PAES 810 como mínimo estructurado."
 },
 {
  "public_id": "a0830043-203b-4bbf-8c1d-c3cdeaa28293",
  "nombre_actual": "Beca Pueblos Originarios Magallanes UMAG",
  "fecha_inicio": None, "fecha_cierre": None,
  "url": "https://admision.umag.cl/?page_id=4083",
  "monto": None,
  "periodo": "Se postula en el proceso de matrícula del calendario académico, en la Dirección de Bienestar y Desarrollo Estudiantil, con el formulario FUAS.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Acreditación CONADI de pueblo Kawésqar o Yagán", True],
           ["Acreditación en el Registro Social de Hogares", True],
           ["Formulario FUAS (haber postulado a los beneficios estatales)", True]],
  "texto": """BENEFICIO: Beca para estudiantes de pueblos originarios de la Región de Magallanes y Antártica Chilena. Son tres becas anuales. La vigencia es de 1,5 veces la duración de la carrera.
REQUISITOS PRINCIPALES: Ser alumno regular de carrera profesional o técnica de la Universidad de Magallanes; haber postulado a los beneficios estudiantiles del Estado mediante el FUAS; estar acreditado en el Registro Social de Hogares; presentar la acreditación CONADI de pueblo Kawésqar o Yagán.
LÍMITES: Es complementaria a los beneficios estatales y no es compatible con otros beneficios, descuentos o rebajas de la Universidad. Para renovar, aprobar el 60% de las asignaturas inscritas en primer año y el 70% en cursos superiores. Cupos sujetos al presupuesto anual.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Acreditación CONADI de pueblo Kawésqar o Yagán. [OBLIGATORIO] Acreditación en el Registro Social de Hogares. [OBLIGATORIO] Formulario FUAS.
FUENTE OFICIAL: https://admision.umag.cl/?page_id=4083 (revisada el {FECHA}).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://admision.umag.cl/?page_id=4083",
  "nota": "Enlace oficial de la UMAG encontrado y leído. La ficha pide CONADI Kawésqar o Yagán; el nombre general no lo dice."
 },
 {
  "public_id": "917f5bbf-97ca-47ab-9992-3148b8a88f4e",
  "nombre_actual": "Beca Municipal para Estudiantes de Educación Superior Los Vilos",
  "fecha_inicio": None, "fecha_cierre": None,
  "url": "https://www.munilosvilos.cl/?p=58415",
  "monto": None,
  "periodo": "Postulación presencial en el Departamento Social de la Dirección de Desarrollo Comunitario. La última publicación encontrada es de febrero de 2025; el calendario 2026 no está confirmado.",
  "estado_activa": True, "convocatoria_anual": True,
  "rsh": None, "nem": None, "paes": None,
  "docs": [["Fotocopia de cédula de identidad por ambos lados (si es menor de edad, también la del adulto responsable)", True],
           ["Cartola del Registro Social de Hogares", True],
           ["Certificado de alumno regular o matrícula del año en curso de todos los integrantes del grupo familiar que estudian", True],
           ["Certificados de notas del último año cursado", True],
           ["Documentación socioeconómica de respaldo según la composición familiar (liquidaciones, boletas de honorarios, colillas de pensión, finiquito, entre otros)", True]],
  "texto": """BENEFICIO: Apoyo económico municipal para estudiantes de educación superior de la comuna de Los Vilos.
REQUISITOS PRINCIPALES: Ser residente de la comuna de Los Vilos (tener Registro Social de Hogares en la comuna); estar matriculado en una institución de educación superior reconocida por el Estado; promedio mínimo de notas de 5,0 para recién egresados de enseñanza media y de 4,0 para quienes ya cursan estudios superiores; acreditar situación socioeconómica vulnerable.
LÍMITES: No puede exceder en más de un semestre la duración formal de la carrera, previa evaluación social.
DOCUMENTOS REQUERIDOS: [OBLIGATORIO] Fotocopia de cédula de identidad por ambos lados. [OBLIGATORIO] Cartola del Registro Social de Hogares. [OBLIGATORIO] Certificado de alumno regular o matrícula del año en curso de quienes estudian en el grupo familiar. [OBLIGATORIO] Certificados de notas del último año cursado. [OBLIGATORIO] Documentación socioeconómica de respaldo según la composición familiar.
FUENTE OFICIAL: https://www.munilosvilos.cl/?p=58415 (revisada el {FECHA}; publicación de febrero de 2025).""".replace("{FECHA}", FECHA_REV),
  "fuente": "https://www.munilosvilos.cl/?p=58415",
  "nota": "La fuente encontrada es de 2025. Sirve de respaldo de convocatoria anual, pero no confirma el calendario de 2026."
 },
]
