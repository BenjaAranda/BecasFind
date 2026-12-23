-- SIMULACRO (termina en ROLLBACK).
-- Lote 31 · Agrega 164 documentos a 26 becas activas que no mostraban la lista, y separa 3 casos de becas repetidas (UDD, UDLA y ULagos). No agrega ni quita fichas.
-- Pedido por Benja el 23/12/2026 («publica el PR 57 en producción, API y web y continua» y «revisa bien que las becas que estas agregando no sean duplicados»).
-- Fuente de cada ficha: documentos_lote31.csv. Requiere el lote 30 y un pg_dump previo.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_agregadas_lote30_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 30. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_corregidas_lote31_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 31 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE f31 (public_id uuid PRIMARY KEY, nombre text, corta text, larga text, monto text, url text, md5_antes text) ON COMMIT DROP;
INSERT INTO f31 VALUES
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'Beca de Incentivo a la Educación Superior Melipilla', 'Aporte municipal único de $200.000 para estudiantes de educación superior de Melipilla (valor 2026).', 'BENEFICIO: $200.000 en un pago único del primer semestre (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de Melipilla; Registro Social de Hogares entre 40% y 80%; promedio 5,5 al salir de enseñanza media o 5,0 en educación superior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$200.000 en un pago único del primer semestre (valor 2026).', 'https://melipilla.cl//wp-content/archivos/2026/03/BASES-FINALES-BIES-MARZO-2026.pdf', '2f1a6370883107f1e895adf2dcc1a369'),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Beca Educación Superior Santo Domingo', 'Aporte de libre disposición; monto determinada por evaluación socioeconómica y académica.', 'BENEFICIO: Aporte de libre disposición; monto determinada por evaluación socioeconómica y académica.
REQUISITOS PRINCIPALES: Alumno regular en institución reconocida; Carrera de al menos cuatro semestres; RSH de Santo Domingo y entrevista social obligatoria; Un postulante por familia; No capacitación ni práctica profesional; Disposición al voluntariado requerido.
LÍMITES: No existe renovación automática.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte de libre disposición; el monto depende de la evaluación socioeconómica y académica.', 'https://tramites.santodomingo.cl/beca-educacion-superior', '45873dc33b17be47e77b116ff801cc32'),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Beca de Trayectoria Formativa ULagos', 'Aporte directo en dinero que no se devuelve; la fuente no publica el monto.', 'BENEFICIO: Aporte directo en dinero que no se devuelve; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante regular, chileno o extranjero que cumpla las condiciones de la universidad; Completar el Formulario de Actualización Socioeconómica (FAS) y acreditar la situación económica; Si eres nuevo: promedio de enseñanza media de 6,0 o más y haber egresado hasta dos años antes; Si eres de curso superior: haber aprobado todo lo inscrito en el período anterior, con promedio igual o superior al de tu carrera, e inscrito al menos el 70% de las asignaturas del plan.
LÍMITES: No se combina con la Beca Presidente de la República, Integración Territorial, Indígena, Patagonia Aysén, Residencia Indígena, Polimetales ni la mantención de Vocación de Profesor. Tampoco si tienes a la vez la BAES y la BMES. La Beca de Alimentación ULagos tiene su propia ficha.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte directo en dinero que no se devuelve; la fuente no publica el monto.', 'https://www.ulagos.cl/portal-del-estudiante/financiamiento-estudiantil/', '7814a854bea2cff631faff12d12a2390'),
  ('2df0d353-0c2f-433b-8ddf-a9397e2aff6b', 'Beca Deportiva UDD', 'Rebaja de 5% o 10% del arancel anual para deportistas de la UDD.', 'BENEFICIO: 5% o 10% del arancel anual, según la trayectoria deportiva.
REQUISITOS PRINCIPALES: Seleccionado nacional, regional o de alto rendimiento; Actividad de últimos cuatro años acreditada; Entrevista; PAES vigente, selección por DEMRE y matrícula UDD; Excluye Medicina y Bachillerato.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '5% o 10% del arancel anual, según la trayectoria deportiva.', 'https://lideres.udd.cl/postulacion-deportistas-destacados/', 'd1a4a2cd2b5fd2c46ff12a2c2c592158'),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Beca Municipal Educación Superior Quinchao', 'Aporte municipal en una cuota anual para estudiantes de educación superior de Quinchao.', 'BENEFICIO: Aporte en dinero en una cuota anual. El monto depende de la evaluación y del presupuesto.
REQUISITOS PRINCIPALES: Residir en Quinchao según el Registro Social de Hogares; haber cursado algún año de enseñanza básica o media en la comuna; ser alumno regular de una universidad, instituto profesional o CFT; promedio 5,0 en enseñanza media o 4,5 en educación superior.
LÍMITES: Se entrega a una persona por vivienda; no pueden postular quienes ya tienen un título profesional, salvo continuidad de estudios; es compatible con la gratuidad y otras becas; no hay un tope de Registro Social de Hogares.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte en dinero en una cuota anual. El monto depende de la evaluación y del presupuesto.', 'https://www.municipalidadquinchao.cl/cquinchao/reglamento-beca-municipal/', '71fac88addb27b4bb99f3a33b84d5578'),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Beca Municipal de Educación Superior Saavedra', 'Aporte municipal único de $150.000 para estudiantes de educación superior de Saavedra (valor 2026).', 'BENEFICIO: $150.000 en un pago único, o $180.000 con voluntariado comunal acreditado (valores 2026).
REQUISITOS PRINCIPALES: Residir en la comuna; cursar la primera carrera; Registro Social de Hogares entre 40% y 60%; promedio 5,0 en enseñanza media o 4,5 en el último periodo de educación superior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$150.000 en un pago único, o $180.000 con voluntariado comunal acreditado (valores 2026).', 'https://munisaavedra.cl/wp-content/uploads/2026/05/BASES-BECA-MUNICIPAL-2026.pdf', 'e3bd33f8f7f30da9b856a51ba78ccaf4'),
  ('55a8c454-252a-4cab-a93f-5237f5cd5b51', 'Beca Concejo Municipal de Ovalle', 'Aporte municipal de $500.000 al año en dos cuotas para estudiantes de Ovalle.', 'BENEFICIO: $500.000 al año en dos cuotas.
REQUISITOS PRINCIPALES: Residir en Ovalle, acreditar vulnerabilidad y mérito, y estar matriculado en una universidad y carrera acreditadas, un instituto profesional o un centro de formación técnica. Hay categorías académica, artística o literaria, deportiva y discapacidad.
LÍMITES: Los requisitos cambian según la categoría.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$500.000 al año en dos cuotas.', 'https://muniovalle.gob.cl/servicios/beca-concejo-municipal/', '9d55c9920efabdf983888eaebeac7cf7'),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Beca Municipalidad de Puchuncaví Año 2026', '$50.000 mensuales durante diez meses.', 'BENEFICIO: $50.000 mensuales durante diez meses.
REQUISITOS PRINCIPALES: Estudios técnicos o profesionales de educación superior y residencia permanente en la comuna.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$50.000 mensuales durante diez meses.', 'https://munipuchuncavi.cl/2.0/sitio10/news-estudiantes-de-puchuncav-2183.html', 'bec1cceadaa5cf7fbf8d55179480b141'),
  ('6294c915-cdf0-42fd-9108-f26391938851', 'Beca Copago Bicentenario UDLA', '100% de la diferencia entre el arancel lista y la Beca Bicentenario en carreras profesionales; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.', 'BENEFICIO: 100% de la diferencia entre el arancel lista y la Beca Bicentenario en carreras profesionales; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.
REQUISITOS PRINCIPALES: Ingresar por admisión regular o directa; Tener la Beca Bicentenario y el pagaré firmado en el banco definido.
LÍMITES: Para renovar: promedio acumulado de 5,5 o más, avance de 70% o más, compromisos financieros al día y matrícula en plazo. El copago para quienes tienen CAE está en la ficha Beca Copago CAE UDLA.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '100% de la diferencia entre el arancel lista y la Beca Bicentenario en carreras profesionales; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.', 'https://admision.udla.cl/diurno/becas/', '4d1c1da90d94c053bc9770c8b7290548'),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'Beca Municipal Anselmo «Profe Chemo» Osorio Cabildo', 'Aporte municipal para estudiantes de educación superior de Cabildo. Antes se llamaba Beca Centenario.', 'BENEFICIO: Aporte en dinero. El aviso de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Estar matriculado y ser alumno regular de educación superior; Registro Social de Hogares de hasta 60%; tener cuenta bancaria; informe social presencial después de enviar la solicitud.
LÍMITES: Antes se llamaba Beca Centenario.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte en dinero. El aviso de 2026 no publica el monto.', 'https://municipiocabildo.cl/cabildo/hasta-el-30-de-mayo-se-extendio-el-plazo-de-postulacion-a-la-beca-anselmo-profe-chemo-osorio/', '2829c871aafedefea902a04c224b224a'),
  ('6de0793f-f3f3-453e-a1db-7b79bd796c88', 'Beca Municipal de Educación Superior Teodoro Schmidt', 'Aporte municipal único de $150.000 o $200.000, según el promedio, para estudiantes de educación superior de Teodoro Schmidt (valores 2026).', 'BENEFICIO: $150.000 en un pago único, o $200.000 con promedio 6,5 o más (valores 2026).
REQUISITOS PRINCIPALES: Estar matriculado en educación superior; promedio 5,5 en enseñanza media o 5,0 en educación superior. Los requisitos de 2025 pedían además Registro Social de Hogares de la comuna de hasta 60%.
LÍMITES: Es distinta de la beca de residencia estudiantil, que se postula en agosto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$150.000 en un pago único, o $200.000 con promedio 6,5 o más (valores 2026).', 'https://muniteodoro.cl/portal/2026/05/12/%f0%9f%8e%93%f0%9f%93%a2-proceso-postulacion-beca-municipal-educacion-superior/', 'c00f987ae64b7c6179092d6ac8141fa6'),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Beca Municipal de Educación Superior Rengo', '$400.000 únicos para gastos académicos, pasajes y alojamiento.', 'BENEFICIO: $400.000 únicos para gastos académicos, pasajes y alojamiento.
REQUISITOS PRINCIPALES: Residencia y RSH comunal; Regular en superior reconocido; Ingreso NEM 6,0 o continuidad promedio 5,0; Sin título profesional ni posgrado; Cuenta bancaria propia.
LÍMITES: Solo envío digital; La matrícula puede ser anterior; no se aceptan gastos de combustible ni compras con crédito.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$400.000 únicos para gastos académicos, pasajes y alojamiento.', 'https://municipalidadrengo.cl/actualidad/boletin-municipal/beca-municipal-rengo/', 'e017c6ddb22f4afccd922d600d1ac877'),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'Beca Municipal de Educación Superior Petorca', 'Aporte municipal de mantención para estudiantes de educación superior de Petorca.', 'BENEFICIO: Aporte en dinero para mantención. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Residir en Petorca; Registro Social de Hogares entre 40% y 60%; ser alumno regular de una carrera técnica o profesional o de las Fuerzas Armadas; haber aprobado el 100% de las asignaturas.
LÍMITES: No es compatible con la Casa Hogar municipal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte en dinero para mantención. La fuente no publica el monto.', 'https://munipetorca.cl/docs/becamunicipaleducacionsuperior/', '69a6d8f9b11c52f36ea01d2d2081619e'),
  ('7dab4aa9-2da1-48f5-b984-e14ffcd7ece3', 'Beca Copago CAE UDLA', '100% de diferencia arancel lista–referencia; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.', 'BENEFICIO: 100% de diferencia arancel lista–referencia; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.
REQUISITOS PRINCIPALES: Beneficiario CAE con pagaré bancario suscrito; Para renovar: promedio acumulado mínimo 5,5, avance de 70%, obligaciones financieras al día y matrícula en plazo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '100% de la diferencia entre el arancel lista y el arancel de referencia en carreras profesionales; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.', 'https://admision.udla.cl/diurno/becas/', '9810e789d5d01b78a5004e11a2553ae9'),
  ('8bd0297f-36fe-4163-8f6b-1e715fd5179b', 'Beca Municipalidad de Punta Arenas en convenio con la USS', 'Descuento de 10% o 15% del arancel en la Universidad San Sebastián para egresados de ocho colegios de Punta Arenas.', 'BENEFICIO: Descuento sobre el arancel anual en la Universidad San Sebastián: 10% en Medicina, Odontología, Kinesiología, Tecnología Médica y Medicina Veterinaria, y 15% en las demás carreras.
REQUISITOS PRINCIPALES: Haber egresado el año anterior de uno de los ocho establecimientos de Punta Arenas que nombra la universidad.
LÍMITES: Solo sirve para estudiar en la Universidad San Sebastián.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Descuento sobre arancel anual USS: 10% en Medicina, Odontología, Kinesiología, Tecnología Médica y Medicina Veterinaria; 15% en las demás carreras USS.', 'https://admision.uss.cl/becas-y-financiamiento', '5301f7de3beb45b60dd4412a061f7f6d'),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Beneficio Estudiantil Municipal Lautaro', 'Aporte municipal único de $185.000 para estudiantes de educación superior de Lautaro, desde segundo año (valor 2026).', 'BENEFICIO: $185.000 en un pago único (valor 2026). En 2026 hubo 70 cupos.
REQUISITOS PRINCIPALES: Cursar desde segundo año de una carrera técnica o profesional; residir en Lautaro; Registro Social de Hogares de hasta 50%; promedio 5,5 en el año anterior de educación superior; tener cuenta bancaria propia.
LÍMITES: Se aceptan hasta dos beneficiarios por familia; si hay más postulantes que cupos, tienen prioridad quienes no reciben gratuidad ni una beca estatal completa.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$185.000 en un pago único (valor 2026).', 'https://sitio.munilautaro.cl/programa-de-beneficio-estudiantil-para-alumnos-de-educacion-superior-tecnico-universitarios-de-la-comuna-de-lautaro-2026/', 'e604a05e1fb0afc3698659eb55e29e89'),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Beca Estudiantil Municipal Yumbel', 'Residencia en hogar municipal para estudiantes de educación superior en Concepción. No se confirma aporte monetario libre.', 'BENEFICIO: Residencia en un hogar municipal para estudiantes de educación superior en Concepción.
REQUISITOS PRINCIPALES: Postulante nuevo o renovante; Acreditar residencia familiar, antecedentes académicos, matrícula/alumno regular y RSH conforme al formulario 2025; No pueden postular personas ya tituladas técnica o profesionalmente; Criterios específicos de nota dependen de situación académica y apelación.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Residencia en hogar municipal para estudiantes de educación superior en Concepción. No se confirma aporte monetario libre.', 'https://yumbel.cl/2024/12/18/postulaciones-beca-de-residencia-municipal-universitaria/', 'bbbf7981f3bfca8bd989b0f8f66dba27'),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Beca Municipal de Educación Superior 2026', '$200.000 anuales en dos cuotas de $100.000, mayo y octubre.', 'BENEFICIO: $200.000 anuales en dos cuotas de $100.000, mayo y octubre.
REQUISITOS PRINCIPALES: RSH comunal hasta 40%; Regular en universidad o instituto reconocido; Ingreso promedio 6,0; Segundo año o superiores promedio 5,0.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$200.000 anuales en dos cuotas de $100.000, mayo y octubre.', 'https://munirinconada.cl/alta-afluencia-marco-inicio-de-postulacion-a-beca-municipal-de-educacion-superior-2026/', '014b4d8cef07efe93054876a947f62c9'),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Beca Municipal de Educación Superior Carahue', 'Aporte municipal único de $200.000 para estudiantes de educación superior de Carahue (valor 2025).', 'BENEFICIO: $200.000 en una cuota (valor 2025). En 2025 hubo 210 cupos.
REQUISITOS PRINCIPALES: Residir en Carahue; Registro Social de Hogares de hasta 40%; estar matriculado y ser alumno regular; promedio 6,0 en enseñanza media o 5,5 en el año anterior de educación superior; entrevista en DIDECO.
LÍMITES: Se entrega una beca por familia; los montos y requisitos son de 2025.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$200.000 en una cuota (valor 2025).', 'https://carahue.cl/web/wp-content/uploads/2025/03/REQUISITOS-Y-REGLAMENTO.pdf', 'a973a7b73120256d4cfba006a728f2f2'),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Beca Municipal de Educación Superior Tomé', '$20.000 mensuales de marzo a diciembre; total anual $200.000.', 'BENEFICIO: $20.000 mensuales de marzo a diciembre; total anual $200.000.
REQUISITOS PRINCIPALES: Jóvenes de Tomé con dificultades económicas que cursan carreras técnicas o profesionales en universidad, IP o CFT.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$20.000 mensuales de marzo a diciembre; total anual $200.000.', 'https://www.tome.cl/noticias/municipalidad-entrego-becas-de-educacion-superior-a-400-estudiantes-', '80b34b4d2a5b4914352c0b7d30f367cd'),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Beca Municipal de Educación Superior Providencia', 'Aporte municipal mensual para estudiantes de educación superior de Providencia.', 'BENEFICIO: Aporte mensual en dinero. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Residir en Providencia; estar en situación económica vulnerable; no tener otra beca municipal; promedio 6,0 al salir de enseñanza media o 5,5 anual en educación superior; entrevista social.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte mensual en dinero. La fuente no publica el monto.', 'https://providencia.cl/provi/explora/noticias/municipalidad/becas-de-apoyo-a-la-educacion-2026', 'a3b5f26df0f7cee2b5396f7bf1347d33'),
  ('da9f9f5b-9006-466f-824c-08df80484463', 'Beca de Apoyo Socioeconómico USACH', '$35.000 mensuales.', 'BENEFICIO: $35.000 mensuales.
REQUISITOS PRINCIPALES: Pregrado regular matriculado en el semestre; Primer nivel aprobado; Permanencia dentro de la duración formal; Necesidad socioeconómica acreditada.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$35.000 mensuales.', 'https://vrae.usach.cl/comenzaron-las-postulaciones-de-becas-internas-para-este-primer-semestre-2026/', '5813a150ad1eb6efe574ac0829ccce32'),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Residencia Estudiantil de Educación Superior Catemu', 'Alojamiento gratuito en el Gran Valparaíso para estudiantes de educación superior de Catemu.', 'BENEFICIO: Alojamiento gratuito en una residencia del Gran Valparaíso, con espacios de descanso y estudio y servicios básicos.
REQUISITOS PRINCIPALES: Domicilio en Catemu; matrícula en una institución y carrera reconocidas del Gran Valparaíso; vulnerabilidad que dificulte pagar la estadía. En cursos superiores se pide aprobar el 80% de las asignaturas, salvo excepciones justificadas.
LÍMITES: Hasta 22 cupos. La selección es por puntaje.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Alojamiento gratuito en una residencia del Gran Valparaíso; no es un aporte en dinero.', 'https://municatemu.cl/detalle.php?id=57', '78bb9f53fa94f58be39f1275de99c508'),
  ('f7dd45a3-baf6-4868-a346-93841e1cfd76', 'Beca Hijos de Funcionarios', 'Descuento de arancel con topes máximos 40/45/50/75/100% según beneficiarios; proporcional a jornada y condiciones institucionales.', 'BENEFICIO: Descuento de arancel con topes máximos 40/45/50/75/100% según beneficiarios; proporcional a jornada y condiciones institucionales.
REQUISITOS PRINCIPALES: Hijo de funcionario administrativo elegible o académico con contrato/nombramiento vigentes; Alumno regular; Hasta 28 años en pregrado o 30 en postgrado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Descuento de arancel con topes máximos 40/45/50/75/100% según beneficiarios; proporcional a jornada y condiciones institucionales.', 'https://admision.uc.cl/financiamiento-y-matricula/financiamiento-y-matricula-futuros-estudiantes/becas-de-arancel/beca-funcionario/', '1dd220cc78eec072b8b5ffcb075e7545'),
  ('7e998610-40ca-50c1-afa5-d75785108e4f', 'Beca de Residencia UTA', 'Dinero para parte de los gastos de residencia; la fuente no publica el monto.', 'BENEFICIO: Dinero para parte de los gastos de residencia; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar un pregrado en la universidad.
LÍMITES: Depende del presupuesto de cada año. La fuente no detalla los demás requisitos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Dinero para parte de los gastos de residencia; la fuente no publica el monto.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '2f68702a7840acac2a655e61b4c3b9fe'),
  ('9a877e85-2b05-5505-8f4a-46f41cda948f', 'Beca Estudiantes Padres y Madres UBB', 'Subsidio de sala cuna o jardín infantil, o aporte mensual en dinero; la fuente no publica el monto.', 'BENEFICIO: Subsidio de sala cuna o jardín infantil, o aporte mensual en dinero; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser madre o padre en situación socioeconómica vulnerable; Beca completa: hija o hijo desde 84 días y hasta antes de los 4 años; Beca parcial: hija o hijo de hasta 5 años.
LÍMITES: La universidad evalúa tus antecedentes socioeconómicos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Subsidio de sala cuna o jardín infantil, o aporte mensual en dinero; la fuente no publica el monto.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '362d0c3831d77a9597670be6b1cab0f0'),
  ('ed92bdcb-2c98-5b2f-8b00-a16895028634', 'Beca Estudiantes en Situación de Discapacidad UBB', 'Alimentación, aporte mensual en dinero o ayuda para implementos técnicos; la fuente no publica el monto.', 'BENEFICIO: Alimentación, aporte mensual en dinero o ayuda para implementos técnicos; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Tener una necesidad educativa especial asociada a discapacidad; Cumplir el reglamento de becas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Alimentación, aporte mensual en dinero o ayuda para implementos técnicos; la fuente no publica el monto.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '4ef8aae2527e62fecf0730b1f495d1e9'),
  ('70fc9fca-74c4-5f0c-91e3-6739bddeb3cb', 'Beca Líderes y Emprendedores UDD', '5% o 10% del arancel anual, según el cargo o el emprendimiento.', 'BENEFICIO: 5% o 10% del arancel anual, según el cargo o el emprendimiento.
REQUISITOS PRINCIPALES: Haber sido líder o emprendedor destacado en los últimos cuatro años; Postular al programa y participar en una entrevista; Tener PAES vigente y quedar seleccionado por admisión regular.
LÍMITES: Cupos limitados. No aplica en Medicina ni en los bachilleratos. Se puede sumar a la Beca Puntaje Ponderado. Los deportistas destacados postulan a la Beca Deportiva UDD, que tiene su propia ficha.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://lideres.udd.cl/ (revisada el 23/12/2026).', '5% o 10% del arancel anual, según el cargo o el emprendimiento.', 'https://lideres.udd.cl/', '9615e3af5a39961e78a71b2ebfb215b1');
CREATE TEMP TABLE d31 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d31 VALUES
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'Cédula de identidad vigente por ambos lados', true),
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'Cartola del Registro Social de Hogares con domicilio en Melipilla, emitida hasta 5 días antes', true),
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'Certificado de notas del último año o semestre, o concentración de notas si egresas de cuarto medio', true),
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'Certificado de alumno regular 2026 (no sirve el comprobante de matrícula)', true),
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'Declaración jurada simple firmada', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Certificado de alumno regular o de matrícula', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Informe anual de notas', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Malla curricular', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Cartola del Registro Social de Hogares', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Tres últimas liquidaciones de sueldo u otro respaldo de ingresos', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Declaración de gastos (anexo 1)', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Cédula de identidad', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Tarjeta CuentaRUT', true),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Certificado de alumno regular de los hermanos que estudian', false),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'Certificado médico', false),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Cédula de identidad vigente por ambos lados', true),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Certificado del Registro Social de Hogares vigente', true),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Formulario de acreditación de una cuenta bancaria a tu nombre', true),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Boletín de notas histórico, si eres de curso superior', false),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Concentración de notas de enseñanza media, si eres de primer año', false),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'Concentración de notas de la carrera técnica, si ingresas a una carrera profesional sin licenciatura', false),
  ('2df0d353-0c2f-433b-8ddf-a9397e2aff6b', 'Certificado deportivo del colegio, club, asociación o federación, con firma, timbre y año de ingreso', true),
  ('2df0d353-0c2f-433b-8ddf-a9397e2aff6b', 'Fotocopia de la cédula de identidad', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Formulario de postulación', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Certificado de haber cursado algún año de estudios en la comuna', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Certificado de alumno regular del año', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Informe de pago del arancel o documento que acredite la gratuidad', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Cédula de identidad vigente', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Cartola del Registro Social de Hogares', true),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Certificado de notas del año anterior, si ya cursas educación superior', false),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Contrato de trabajo', false),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Credencial de discapacidad', false),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Certificado de hermanos que estudian', false),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'Documento del padre o la madre que no aparece en el Registro Social de Hogares', false),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Formulario de postulación', true),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Cédula de identidad vigente por ambos lados', true),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Cartola del Registro Social de Hogares', true),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Certificado de notas del último semestre o año', true),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Certificado de alumno regular o de matrícula 2026', true),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Declaración de ingresos y gastos del grupo familiar', true),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Antecedentes de situaciones especiales', false),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'Certificado de voluntariado', false),
  ('55a8c454-252a-4cab-a93f-5237f5cd5b51', 'Registro Social de Hogares', true),
  ('55a8c454-252a-4cab-a93f-5237f5cd5b51', 'Declaración de gastos mensuales', true),
  ('55a8c454-252a-4cab-a93f-5237f5cd5b51', 'Declaración de pensión de alimentos', false),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Cédula de identidad', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Cartola del Registro Social de Hogares', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Cédula de cada integrante del grupo familiar, o certificado de nacimiento de los menores', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Certificado anual de notas 2025', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Certificado de alumno regular 2026', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Comprobante de matrícula 2026', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Respaldo de ingresos del grupo familiar', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Certificado de cotizaciones del postulante', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Formulario de declaración de gastos mensuales', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Formulario de acreditación socioeconómica', true),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Formulario 29 o certificado de contador, si hay trabajo independiente', false),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Respaldo de pensión de alimentos', false),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Contrato de arriendo', false),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'Certificado médico', false),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'Fotocopia de la cédula de identidad', true),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'Documento que acredite la matrícula', true),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'Certificado de alumno regular', true),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'Cartola del Registro Social de Hogares', true),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'Fotocopia de la tarjeta o cartola de la CuentaRUT', true),
  ('6de0793f-f3f3-453e-a1db-7b79bd796c88', 'Certificado de alumno regular 2026', true),
  ('6de0793f-f3f3-453e-a1db-7b79bd796c88', 'Certificado de notas de 2025 o del último año cursado', true),
  ('6de0793f-f3f3-453e-a1db-7b79bd796c88', 'Cartola del Registro Social de Hogares', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Formulario de postulación', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Cédula de identidad', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Certificado de alumno regular', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Concentración de notas de enseñanza media (primer año) o certificado de notas (segundo año en adelante)', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Registro Social de Hogares actualizado en la comuna', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Certificado de residencia de la junta de vecinos', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Declaración jurada simple en formato municipal', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Datos de una cuenta bancaria propia o del tutor', true),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Credencial de discapacidad', false),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Registro o credencial de cuidador', false),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Ficha del programa Familias, Seguridades y Oportunidades', false),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'Cédula del padre, la madre o el tutor y su autorización, si eres menor de 18 años', false),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'Formulario de postulación en línea', true),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'Certificado de matrícula o de alumno regular', true),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'Malla curricular', true),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'Cédula de identidad', true),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'Concentración de notas de todos los semestres, si no eres de primer semestre', false),
  ('8bd0297f-36fe-4163-8f6b-1e715fd5179b', 'Licencia de enseñanza media de uno de los liceos en convenio', true),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Cédula de identidad vigente por ambos lados', true),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Certificado de alumno regular 2026', true),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Certificado de notas del último año', true),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Cartola del Registro Social de Hogares con domicilio en Lautaro', true),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Certificado de nacimiento', true),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'Comprobante de pago de la matrícula', false),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Cédula de identidad vigente por ambos lados', true),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Certificado de residencia de la junta de vecinos', true),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Certificado anual de notas', true),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Certificado de matrícula o de alumno regular', true),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Cartola del Registro Social de Hogares', true),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Licencia de enseñanza media, si postulas por primera vez', false),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Malla curricular de los semestres I y II, en educación superior', false),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'Informe breve de conducta, en enseñanza media', false),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Ficha de identificación (anexo 1)', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Cédula de identidad vigente', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Registro Social de Hogares actualizado', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Certificado de residencia', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Certificado de alumno regular o comprobante de matrícula', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Concentración de notas del año anterior', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Declaración simple de ingresos y gastos (anexo 2)', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Últimas 12 cotizaciones o liquidaciones del jefe de hogar y de quienes trabajan', true),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Formulario 22, si hay trabajo independiente', false),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Colillas de pensión', false),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'Tarjeta CuentaRUT o datos de una cuenta bancaria, para el pago', false),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Cédula de identidad', true),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Concentración de notas original del último período', true),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Certificado de alumno regular original', true),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Registro Social de Hogares actualizado en Carahue', true),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Documento que acredite maternidad, paternidad o embarazo', false),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Certificado de escolaridad de hermanos o hijos', false),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Certificado de enfermedad crónica', false),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'Credencial de discapacidad', false),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Cédula de identidad vigente por ambos lados', true),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Certificado de alumno regular', true),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Tres últimas liquidaciones de sueldo o boletas de honorarios del grupo familiar', true),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Últimas 12 cotizaciones de los integrantes, o comprobante de no afiliación', true),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Cartola del Registro Social de Hogares', true),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Declaración mensual de gastos y boletas de servicios básicos, si hay trabajos esporádicos o solo pensión de alimentos', false),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Colillas del Subsidio Único Familiar o del bono Familia', false),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Certificado de cesantía, o finiquito y colilla del seguro', false),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'Certificados médicos de integrantes con enfermedades crónicas, mentales o catastróficas', false),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Cédula de identidad vigente por ambos lados', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Certificado de notas de 2025 (enseñanza media o notas anuales)', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Certificado de matrícula o de alumno regular 2026', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Respaldo de ingresos del grupo familiar y comprobante de imposiciones', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Documento que acredite la tenencia de la vivienda', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Boletas de gastos básicos del último mes', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Cartola del Registro Social de Hogares en Providencia', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Documento que acredite seis meses de antigüedad en la comuna', true),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Certificado médico o de discapacidad', false),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Certificado de alumno regular de los hermanos', false),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Certificado de morosidades', false),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'Respaldo de cesantía', false),
  ('da9f9f5b-9006-466f-824c-08df80484463', 'Informe social de hogares del municipio de origen, solo para la Beca de Residencia', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Cédula de identidad vigente por ambos lados', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Cartola del Registro Social de Hogares', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Informe de un profesional sobre factores socioeconómicos y de vulnerabilidad', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Licencia de cuarto medio', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Certificado de alumno regular o de matrícula de cada integrante que estudia', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Certificado de notas del último año', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Tres últimas liquidaciones de sueldo o boletas de honorarios del grupo familiar', true),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Cédula del representante, si eres menor de edad', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Declaración notarial de ingresos', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Colillas de pensión', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Finiquito o seguro de cesantía', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Credencial de discapacidad', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Certificado médico, de embarazo o de nacimiento de hijos', false),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'Documento que acredite calidad indígena o Valech', false),
  ('f7dd45a3-baf6-4868-a346-93841e1cfd76', 'Certificado de nacimiento o de matrimonio, para inscribir a un nuevo beneficiario', false),
  ('7e998610-40ca-50c1-afa5-d75785108e4f', 'Informe social de la municipalidad de origen (Casa Central, Arica)', true),
  ('7e998610-40ca-50c1-afa5-d75785108e4f', 'Datos de una cuenta bancaria para el pago', true),
  ('9a877e85-2b05-5505-8f4a-46f41cda948f', 'Certificado de nacimiento de la hija o el hijo', true),
  ('ed92bdcb-2c98-5b2f-8b00-a16895028634', 'Registro Nacional de la Discapacidad o informe de salud emitido por un médico', true),
  ('70fc9fca-74c4-5f0c-91e3-6739bddeb3cb', 'Fotocopia de la cédula de identidad', true),
  ('70fc9fca-74c4-5f0c-91e3-6739bddeb3cb', 'Líderes: certificado del colegio o comunidad con el cargo, las responsabilidades y el período', false),
  ('70fc9fca-74c4-5f0c-91e3-6739bddeb3cb', 'Emprendedores: documento que describa el emprendimiento y su estado actual', false),
  ('70fc9fca-74c4-5f0c-91e3-6739bddeb3cb', 'Emprendedores: currículum', false);
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN f31 x USING (public_id) WHERE b.estado_activa AND md5(b.nombre || '|' || coalesce(b.descripcion_larga, '')) = x.md5_antes;
  IF n <> 28 THEN RAISE EXCEPTION 'Guardia de textos: % de 28. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) WHERE b.public_id IN (SELECT public_id FROM d31);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % en estas fichas. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día el contador de id si va atrasado; nunca lo retrocede.
SELECT setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq')));
CREATE TABLE becas_corregidas_lote31_20261223 AS SELECT b.public_id, b.version, b.nombre, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial FROM becas b JOIN f31 USING (public_id);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url FROM f31 x WHERE b.public_id = x.public_id;
CREATE TABLE documentos_agregados_lote31_20261223 (id_documento bigint PRIMARY KEY);
WITH nuevos AS (
  INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
  SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d31 d JOIN becas b USING (public_id) RETURNING id_documento)
INSERT INTO documentos_agregados_lote31_20261223 SELECT id_documento FROM nuevos;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM documentos_agregados_lote31_20261223;
  IF n <> 164 THEN RAISE EXCEPTION 'Guardia final: % de 164 documentos. No se cambia nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_corregidas_lote31_20261223) AS fichas, (SELECT count(*) FROM documentos_agregados_lote31_20261223) AS documentos, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
