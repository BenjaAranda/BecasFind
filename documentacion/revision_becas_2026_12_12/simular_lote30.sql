-- SIMULACRO (termina en ROLLBACK).
-- Lote 30 · Agrega 71 becas propias de 9 instituciones: 8 que no estaban en el catálogo o no tenían fichas activas, y CFT ENAC.
-- Pedido por Benja el 23/12/2026 («publica el PR 56 en producción y continua»). Fuentes: sitio oficial de cada institución, leído el 23/12/2026.
-- Requiere el lote 29 y un pg_dump previo. Detalle: agregadas_lote30.csv. Hay que publicar la API después.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.instituciones_unidas_lote29_20261222') IS NULL THEN RAISE EXCEPTION 'Falta el lote 29. No se agrega nada.'; END IF;
  IF to_regclass('public.becas_agregadas_lote30_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 30 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE i30 (nombre text PRIMARY KEY, rut text, tipo_inst text) ON COMMIT DROP;
INSERT INTO i30 VALUES
  ('Universidad UNIACC', 'IMP-dcb3b563', 'Universidad'),
  ('Instituto Profesional San Sebastián', 'IMP-6cc6f60e', 'Instituto Profesional'),
  ('Instituto Profesional IACC', 'IMP-faa80de9', 'Instituto Profesional'),
  ('IPLACEX', 'IMP-73521d54', 'Instituto Profesional'),
  ('CFT San Agustín', 'IMP-36b2f61a', 'Centro de Formación Técnica'),
  ('CFT Estatal de Tarapacá', 'IMP-6c621997', 'Centro de Formación Técnica'),
  ('Instituto Profesional Virginio Gómez', 'IMP-0bfe22e8', 'Instituto Profesional'),
  ('Instituto Profesional Escuela Moderna de Música', 'IMP-53157de9', 'Instituto Profesional'),
  ('CFT ENAC', 'IMP-9f413612', 'Centro de Formación Técnica');
CREATE TEMP TABLE n30 (public_id uuid PRIMARY KEY, institucion text, tipo text, nombre text, corta text, larga text, monto text, cob text, importe numeric,
  periodicidad text, inicio date, cierre date, url text, periodo text, rsh integer, nem numeric, paes integer, primer boolean, superior boolean) ON COMMIT DROP;
INSERT INTO n30 VALUES
  ('37e1d1e0-acf6-50ed-87cc-69b2e6354750', 'Universidad UNIACC', 'Beca Cultural', 'Beca Talento UNIACC', 'Hasta 40% del arancel anual.', 'BENEFICIO: Hasta 40% del arancel anual.
REQUISITOS PRINCIPALES: Postular a una carrera de pregrado; Rendir la evaluación, prueba o audición que corresponda a la carrera; Ser seleccionado por la Comisión Evaluadora.
LÍMITES: Cupos limitados. No aplica a estudiantes antiguos ni en reincorporación. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', 'Hasta 40% del arancel anual.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, true, false),
  ('5495be3a-9e17-55e5-b312-7f42b5c62625', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Copago Cero UNIACC', 'Cubre la diferencia entre el arancel de la carrera y el arancel de referencia que financia el CAE.', 'BENEFICIO: Cubre la diferencia entre el arancel de la carrera y el arancel de referencia que financia el CAE.
REQUISITOS PRINCIPALES: Tener el Crédito con Aval del Estado (CAE); Ingresar en marzo de 2027 a una de las carreras seleccionadas: Teatro y Comunicación Escénica, Comunicación Audiovisual, Comunicación Digital, Arquitectura, Periodismo, Psicología o Publicidad.
LÍMITES: Cupos limitados y solo en carreras presenciales. Se mantiene mientras conserves el CAE y tus beneficios estatales. El CAE es un crédito y se debe pagar. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.uniacc.cl/copago-cero/ (revisada el 23/12/2026).', 'Cubre la diferencia entre el arancel de la carrera y el arancel de referencia que financia el CAE.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/copago-cero/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, true, false),
  ('334d7905-0263-5cf8-8794-db0133539de5', 'Universidad UNIACC', 'Beca de Alimentación', 'Beca de Alimentación UNIACC', 'Una colación diaria en el casino de la Casa Central. En 2026 tuvo 40 cupos.', 'BENEFICIO: Una colación diaria en el casino de la Casa Central. En 2026 tuvo 40 cupos.
REQUISITOS PRINCIPALES: Ser estudiante regular de una carrera presencial de pregrado, diurna o vespertina; Promedio de 5,5 o más: de enseñanza media si estás en primer año, o de los dos últimos semestres si eres estudiante antiguo; Tener el Registro Social de Hogares actualizado y una situación socioeconómica que justifique la ayuda.
LÍMITES: No es compatible con la BAES de JUNAEB ni aplica a estudiantes en proceso de titulación. Requisitos según las bases 2026. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.uniacc.cl/wp-content/uploads/2026/06/Beca-de-alimentacion-UNIACC-BAU-2026.pdf (revisada el 23/12/2026).', 'Una colación diaria en el casino de la Casa Central. En 2026 tuvo 40 cupos.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'En 2026 se postuló del 9 al 11 de marzo. La universidad aún no publica las fechas de 2027.', NULL, NULL, NULL, true, true),
  ('4d090c4d-1118-59e3-a2b1-5fb1569a55a0', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Familiares UNIACC', 'Descuento en el arancel que aumenta con la cantidad de familiares matriculados; la fuente no publica los porcentajes.', 'BENEFICIO: Descuento en el arancel que aumenta con la cantidad de familiares matriculados; la fuente no publica los porcentajes.
REQUISITOS PRINCIPALES: Tener dos o más integrantes de la familia estudiando al mismo tiempo en la universidad; Acreditar el vínculo familiar.
LÍMITES: Aplica a pregrado en todas las modalidades. Se renueva mientras los familiares sigan matriculados. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', 'Descuento en el arancel que aumenta con la cantidad de familiares matriculados; la fuente no publica los porcentajes.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, false, false),
  ('845a4a4d-84a4-52e3-8ffa-ce11e32cfb61', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Apoyo Regional UNIACC', '20% del arancel.', 'BENEFICIO: 20% del arancel.
REQUISITOS PRINCIPALES: Tener residencia fuera de la Región Metropolitana; Estudiar una carrera de pregrado presencial.
LÍMITES: Se renueva mientras mantengas la residencia fuera de la Región Metropolitana. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', '20% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, false, false),
  ('86c9e40b-a9a3-5908-af52-0e5d6674e9ba', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Experiencia UNIACC', 'Descuento en el arancel; el porcentaje depende del programa y la modalidad.', 'BENEFICIO: Descuento en el arancel; el porcentaje depende del programa y la modalidad.
REQUISITOS PRINCIPALES: Tener más de 60 años.
LÍMITES: Se renueva cada año con la matrícula vigente. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', 'Descuento en el arancel; el porcentaje depende del programa y la modalidad.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, false, false),
  ('ce0393f4-a3ff-5847-958f-6b0e001e364c', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Estudio y Familia UNIACC', 'Entre 5% y 20% del arancel, según tu antigüedad laboral y el ingreso por persona de tu familia.', 'BENEFICIO: Entre 5% y 20% del arancel, según tu antigüedad laboral y el ingreso por persona de tu familia.
REQUISITOS PRINCIPALES: Compatibilizar estudios, trabajo y responsabilidades familiares; Acreditar tus cargas familiares y tu situación socioeconómica.
LÍMITES: Da prioridad a las modalidades online y semipresencial. Se evalúa de nuevo cada año. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', 'Entre 5% y 20% del arancel, según tu antigüedad laboral y el ingreso por persona de tu familia.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, false, false),
  ('12d61cbd-3cea-5775-8dbf-7201f0d02d72', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Estudiante Extranjero UNIACC', '25% del arancel de la carrera.', 'BENEFICIO: 25% del arancel de la carrera.
REQUISITOS PRINCIPALES: Ser una persona extranjera que egresó de enseñanza media en Chile; Promedio de enseñanza media de 5,5 o más.
LÍMITES: No es compatible con beneficios del Mineduc ni otras ayudas del Estado. No aplica a programas especiales de titulación. Se renueva cada año. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', '25% del arancel de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, 5.5, NULL, false, false),
  ('e388daae-b772-52ea-b2eb-30f1dba6e9c1', 'Universidad UNIACC', 'Beca de Arancel', 'Beca Juntos UNIACC', '50% del arancel de la carrera de menor valor.', 'BENEFICIO: 50% del arancel de la carrera de menor valor.
REQUISITOS PRINCIPALES: Estudiar en pareja en la universidad, con uno de los dos ya matriculado; Acreditar el vínculo.
LÍMITES: Se renueva mientras ambos sigan matriculados. Consultas en beneficios.estudiantiles@uniacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.uniacc.cl/inicio/becas-y-financiamiento/ (revisada el 23/12/2026).', '50% del arancel de la carrera de menor valor.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.uniacc.cl/inicio/becas-y-financiamiento/', 'Se entrega solo durante la admisión, para estudiantes nuevos, y durante la rematrícula, para estudiantes antiguos. La universidad no publica días exactos.', NULL, NULL, NULL, false, false),
  ('2feb1440-b6a1-5cba-8a16-b1760d556729', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Matrícula IPSS', '100% de la matrícula, solo en primer año.', 'BENEFICIO: 100% de la matrícula, solo en primer año.
REQUISITOS PRINCIPALES: Ser estudiante nuevo.
LÍMITES: Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '100% de la matrícula, solo en primer año.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Se entrega al momento de matricularse.', NULL, NULL, NULL, true, false),
  ('102aa78c-2918-5da5-b665-9f241925d702', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca IP San Sebastián', 'Beca de arancel durante la duración formal de la carrera; la fuente no publica el porcentaje.', 'BENEFICIO: Beca de arancel durante la duración formal de la carrera; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Ser estudiante nuevo y matricularte en un programa de pregrado.
LÍMITES: Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', 'Beca de arancel durante la duración formal de la carrera; la fuente no publica el porcentaje.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Se entrega al momento de matricularse.', NULL, NULL, NULL, true, false),
  ('6b9d0057-3709-5214-88f8-afab518f195b', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Mujeres STEM IPSS', '25% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 25% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Ser mujer y postular por primera vez al instituto; Elegir una carrera del área Tecnología.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '25% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, NULL, NULL, true, false),
  ('f6d35aa1-9bc8-5ea6-9c6d-048a3b5ab448', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Colegios Técnico Profesionales IPSS', '15% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 15% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Haber egresado de un liceo o colegio técnico profesional este año o el anterior.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '15% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Se postula entre noviembre y diciembre de cada año.', NULL, NULL, NULL, true, false),
  ('16bb32ef-6b25-5206-afd3-c0f16a00cf1c', 'Instituto Profesional San Sebastián', 'Beca Deportiva', 'Beca Deportista Destacado IPSS', 'Hasta 100% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: Hasta 100% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Ser seleccionado nacional o deportista de alta competencia; Ser aprobado por la Rectoría, que evalúa cada caso.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', 'Hasta 100% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Se postula entre octubre y enero de cada año.', NULL, NULL, NULL, true, false),
  ('41da6029-c374-5a65-b261-b385ff9cc592', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Chile Extremo IPSS', '10% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 10% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Residir en Arica y Parinacota, Tarapacá, Aysén o Magallanes.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '10% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, NULL, NULL, true, false),
  ('35e59158-9668-524b-86d3-cb3d2712f496', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Pueblos Originarios IPSS', '10% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 10% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Pertenecer a un pueblo originario y acreditarlo.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '10% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, NULL, NULL, true, false),
  ('fe0d7456-414a-541f-867a-4c83ddbfa458', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Inclusión IPSS', '25% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 25% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Estar en el Registro Nacional de la Discapacidad; Postular por primera vez al instituto.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '25% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, NULL, NULL, true, false),
  ('6dd2dedf-ded9-50e5-9de9-4aa2d7ef8d67', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Extranjeros IPSS', '10% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 10% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Haber cursado la enseñanza media en el extranjero.
LÍMITES: Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '10% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Se postula entre noviembre y diciembre de cada año.', NULL, NULL, NULL, true, false),
  ('80fe8389-ec93-597d-a70e-93e66adff767', 'Instituto Profesional San Sebastián', 'Beca de Excelencia Académica', 'Beca Notas de Enseñanza Media IPSS', '10% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 10% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Promedio de enseñanza media de 6,0 o más.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '10% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, 6.0, NULL, true, false),
  ('a2400355-7344-50c6-8a91-484f93cfde50', 'Instituto Profesional San Sebastián', 'Beca de Arancel', 'Beca Líderes del Futuro IPSS', '10% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 10% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Haber liderado acciones de voluntariado o de emprendimiento.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '10% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, NULL, NULL, true, false),
  ('23b7522a-ef5e-5e5d-8cef-b112478bf594', 'Instituto Profesional San Sebastián', 'Beca Cultural', 'Beca Talentos Artísticos o Científicos IPSS', '10% del arancel anual durante la duración formal de la carrera.', 'BENEFICIO: 10% del arancel anual durante la duración formal de la carrera.
REQUISITOS PRINCIPALES: Destacar en el ámbito artístico o científico, con certificado de una entidad reconocida.
LÍMITES: Cupos limitados. Las becas internas no se suman entre sí: se aplica la de mayor porcentaje. Consultas en financiamiento@ipss.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://ipss.cl/financiamiento-estudiantil/ (revisada el 23/12/2026).', '10% del arancel anual durante la duración formal de la carrera.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://ipss.cl/financiamiento-estudiantil/', 'Disponible para el primer trimestre del año. Se pide al ejecutivo de matrícula.', NULL, NULL, NULL, true, false),
  ('89264f3b-b5b4-57ad-a4a0-1799cf945055', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Talento Senior IACC', '30% del arancel desde los 50 años y 40% desde los 60.', 'BENEFICIO: 30% del arancel desde los 50 años y 40% desde los 60.
REQUISITOS PRINCIPALES: Tener 50 años o más.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '30% del arancel desde los 50 años y 40% desde los 60.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('9642c66f-586d-5ce3-8519-2a8ee19eb8c3', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Inclusión IACC', '40% del arancel.', 'BENEFICIO: 40% del arancel.
REQUISITOS PRINCIPALES: Tener una discapacidad acreditada en el Registro Nacional de la Discapacidad.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '40% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('d3124615-b5ca-532f-87c3-c75305fba90e', 'Instituto Profesional IACC', 'Beca de Excelencia Académica', 'Beca PAES IACC', '20% del arancel con 580 a 640 puntos, 30% con 641 a 690, 35% con 691 a 750 y 40% desde 751.', 'BENEFICIO: 20% del arancel con 580 a 640 puntos, 30% con 641 a 690, 35% con 691 a 750 y 40% desde 751.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Promedio de 580 puntos o más entre las pruebas de lenguaje y matemática; Haber rendido ambas pruebas en la misma fecha, en el año actual o el anterior.
LÍMITES: La renovación exige más o menos según el puntaje con que ingresaste. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '20% del arancel con 580 a 640 puntos, 30% con 641 a 690, 35% con 691 a 750 y 40% desde 751.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, 580, true, false),
  ('96b7c602-e5b9-5847-bf80-cebf047b3969', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Complementaria CAE IACC', 'Hasta 35% del arancel: entre 20% y 35% en Ciencias Sociales y Educación, y entre 20% y 25% en Tecnologías e Ingeniería.', 'BENEFICIO: Hasta 35% del arancel: entre 20% y 35% en Ciencias Sociales y Educación, y entre 20% y 25% en Tecnologías e Ingeniería.
REQUISITOS PRINCIPALES: Financiar el 100% del arancel con el CAE; Promedio de enseñanza media de 5,29 o más en Ciencias Sociales y Educación, o de 5,45 o más en Tecnologías e Ingeniería; Haber egresado de enseñanza media este año o en los últimos cuatro.
LÍMITES: Para renovar hay que aprobar el 100% de las asignaturas. El CAE es un crédito y se debe pagar. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', 'Hasta 35% del arancel: entre 20% y 35% en Ciencias Sociales y Educación, y entre 20% y 25% en Tecnologías e Ingeniería.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('2fc4839b-13f9-54be-8afd-42d1776bb5da', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Trabajo y Familia IACC', '30% del arancel.', 'BENEFICIO: 30% del arancel.
REQUISITOS PRINCIPALES: Trabajar; Tener una o más hijas o hijos.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '30% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('41a291c3-be37-5a67-a5ee-70efbea6c8b7', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Grupo Familiar IACC', '30% del arancel.', 'BENEFICIO: 30% del arancel.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Tener un familiar directo que estudie en el instituto.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '30% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('3867e483-34c1-5d7a-bbeb-9e344533c389', 'Instituto Profesional IACC', 'Beca Deportiva', 'Beca Deportiva IACC', '30% del arancel.', 'BENEFICIO: 30% del arancel.
REQUISITOS PRINCIPALES: Ser deportista federado o profesional.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '30% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('4ade0b25-5efc-5763-b951-7d540fe335f9', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Cuidadores IACC', '30% del arancel.', 'BENEFICIO: 30% del arancel.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Tener hijas o hijos de hasta 7 años, o ser cuidador principal con la credencial del Registro Social de Hogares.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '30% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('c7933e56-fe59-5cd7-90ef-876189d373bc', 'Instituto Profesional IACC', 'Beca de Excelencia Académica', 'Beca Mujeres de Excelencia IACC', '25% del arancel con promedio de 5,95 a 6,35, y 30% con 6,45 a 7,0.', 'BENEFICIO: 25% del arancel con promedio de 5,95 a 6,35, y 30% con 6,45 a 7,0.
REQUISITOS PRINCIPALES: Ser mujer; Tener ese promedio en la enseñanza media o en un título de educación superior.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel con promedio de 5,95 a 6,35, y 30% con 6,45 a 7,0.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('989071b0-431e-5481-9ef1-693338dd68ee', 'Instituto Profesional IACC', 'Beca de Excelencia Académica', 'Beca Notas de Enseñanza Media IACC', '20% del arancel con promedio de 5,95 a 6,35, y 25% con 6,45 a 7,0.', 'BENEFICIO: 20% del arancel con promedio de 5,95 a 6,35, y 25% con 6,45 a 7,0.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Tener un promedio de enseñanza media dentro de uno de esos tramos.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '20% del arancel con promedio de 5,95 a 6,35, y 25% con 6,45 a 7,0.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('ea17867d-44da-5843-a363-c8d412ef1de8', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Mujer en Tecnologías de la Información IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Ser mujer; Matricularte por primera vez en el instituto; Elegir una carrera de la Escuela de Tecnologías Aplicadas.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('9b66209d-becd-5dcb-824c-11547c7544e8', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Apoyo Indígena IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Pertenecer a un pueblo indígena y acreditarlo.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('f2caed1f-ce8d-5eff-b6b9-4ce33f01bf66', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Tu Segunda Carrera IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Tener un título de otra institución de educación superior.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('8eb66cf8-fa05-5861-917d-82a96836273c', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Mujer en la Minería IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Ser mujer; Trabajar en minería, o estudiar Ingeniería en Minas o Técnico en Procesos Mineros.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('7646316c-5b18-557b-ac2e-245420004ddd', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Trabajador Público IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Trabajar en el sector público.
LÍMITES: No aplica a las Fuerzas Armadas ni a las Fuerzas de Orden. Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('5e4821f2-2d2a-5bbc-b6d3-c946eedf9559', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Articulación Técnico Profesional IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Tener un título técnico de nivel medio en una especialidad afín a la carrera; Haber egresado este año o en los últimos cuatro; Tener al menos un módulo aprobado con nota sobre 5,0 para reconocer aprendizajes previos.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('ccc95d9c-6eeb-5169-b301-72e20e4c6958', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Zonas Extremas IACC', '20% del arancel.', 'BENEFICIO: 20% del arancel.
REQUISITOS PRINCIPALES: Vivir en una localidad a más de 50 kilómetros de un centro urbano.
LÍMITES: No aplica a islas. Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '20% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('905d0e4b-12aa-53b1-8e31-f0a2cc69153a', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Desarrollo Técnico Profesional IACC', '15% del arancel.', 'BENEFICIO: 15% del arancel.
REQUISITOS PRINCIPALES: Matricularte por primera vez en una carrera técnica o profesional del instituto.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '15% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('c713f245-feb7-5c23-abf4-eabd5b51aaa5', 'Instituto Profesional IACC', 'Beca de Excelencia Académica', 'Beca Rendimiento Académico IACC', '5% adicional con 85 a 93 puntos y 10% adicional con 94 a 100. Se acumula hasta un tope de 50%.', 'BENEFICIO: 5% adicional con 85 a 93 puntos y 10% adicional con 94 a 100. Se acumula hasta un tope de 50%.
REQUISITOS PRINCIPALES: Ser estudiante antiguo; No tener una suspensión de estudios.
LÍMITES: Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '5% adicional con 85 a 93 puntos y 10% adicional con 94 a 100. Se acumula hasta un tope de 50%.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'Se postula durante el plazo de rematrícula. El instituto no publica días exactos.', NULL, NULL, NULL, false, true),
  ('923575f0-3c79-548e-a533-260ad2c0998d', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Emprendedor IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Cursar desde segundo año; Tener un emprendimiento propio.
LÍMITES: Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, true),
  ('d4f9a6f3-0601-516a-a944-93b3a0c525d9', 'Instituto Profesional IACC', 'Beca de Arancel', 'Beca Egresados IACC', '40% del arancel.', 'BENEFICIO: 40% del arancel.
REQUISITOS PRINCIPALES: Haber egresado de una carrera de pregrado del instituto y comenzar otra.
LÍMITES: No aplica a quienes tienen solo un título intermedio. Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '40% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', 'El instituto no publica fechas de postulación; se pide al matricularse.', NULL, NULL, NULL, false, false),
  ('5d38f0d9-5013-5106-b92a-013c8fdea326', 'IPLACEX', 'Beca de Excelencia Académica', 'Beca Excelencia Académica IPLACEX', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'BENEFICIO: Rebaja en las cuotas del arancel; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar desde segundo año; Promedio de 6,0 o más, sin asignaturas reprobadas.
LÍMITES: No es compatible con becas de arancel del Mineduc ni con el CAE. Hay que tener la matrícula vigente y no deber más de dos meses. Cupos según presupuesto. Requisitos de la convocatoria del segundo semestre de 2026.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.iplacex.cl/blobwebiplacex02d7ad64d7/wp-content/uploads/2026/10/Becas-internas-1S-2026-Iplacex.pdf (revisada el 23/12/2026).', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iplacex.cl/beca-beneficios/', 'Las fechas dependen del calendario de IPLACEX, que no publica días exactos. La beca no se renueva sola: hay que volver a postular.', NULL, NULL, NULL, false, true),
  ('4117111b-6266-560d-85d6-7a2e3ac4f142', 'IPLACEX', 'Beca de Arancel', 'Beca Ser+ IPLACEX', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'BENEFICIO: Rebaja en las cuotas del arancel; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Cursar desde segundo año; Estar hasta el 60% del Registro Social de Hogares; Promedio de 5,5 o más.
LÍMITES: No es compatible con becas de arancel del Mineduc ni con el CAE. Hay que tener la matrícula vigente y no deber más de dos meses. Cupos según presupuesto. Requisitos de la convocatoria del segundo semestre de 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iplacex.cl/blobwebiplacex02d7ad64d7/wp-content/uploads/2026/10/Becas-internas-1S-2026-Iplacex.pdf (revisada el 23/12/2026).', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iplacex.cl/beca-beneficios/', 'Las fechas dependen del calendario de IPLACEX, que no publica días exactos. La beca no se renueva sola: hay que volver a postular.', 60, NULL, NULL, false, true),
  ('9e3a7cb8-9a8e-53fe-b1f7-44c92cccd7cc', 'IPLACEX', 'Beca de Arancel', 'Beca Trabajador IPLACEX', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'BENEFICIO: Rebaja en las cuotas del arancel; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Trabajar hace un año o más; Estar hasta el 80% del Registro Social de Hogares; Promedio de 5,0 o más si eres estudiante antiguo.
LÍMITES: No es compatible con becas de arancel del Mineduc ni con el CAE. Hay que tener la matrícula vigente y no deber más de dos meses. Cupos según presupuesto. Requisitos de la convocatoria del segundo semestre de 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iplacex.cl/blobwebiplacex02d7ad64d7/wp-content/uploads/2026/10/Becas-internas-1S-2026-Iplacex.pdf (revisada el 23/12/2026).', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iplacex.cl/beca-beneficios/', 'Las fechas dependen del calendario de IPLACEX, que no publica días exactos. La beca no se renueva sola: hay que volver a postular.', 80, NULL, NULL, true, true),
  ('5feff413-6bab-55c5-883a-835794b6e6e2', 'IPLACEX', 'Beca de Arancel', 'Beca Alumnos Extranjeros IPLACEX', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'BENEFICIO: Rebaja en las cuotas del arancel; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser una persona extranjera con visa temporaria aprobada o permanencia definitiva en trámite; Si eres estudiante antiguo, promedio de 5,0 o más sin asignaturas reprobadas.
LÍMITES: No es compatible con becas de arancel del Mineduc ni con el CAE. Hay que tener la matrícula vigente y no deber más de dos meses. Cupos según presupuesto. Requisitos de la convocatoria del segundo semestre de 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iplacex.cl/blobwebiplacex02d7ad64d7/wp-content/uploads/2026/10/Becas-internas-1S-2026-Iplacex.pdf (revisada el 23/12/2026).', 'Rebaja en las cuotas del arancel; la fuente no publica el monto.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.iplacex.cl/beca-beneficios/', 'Las fechas dependen del calendario de IPLACEX, que no publica días exactos. La beca no se renueva sola: hay que volver a postular.', NULL, NULL, NULL, true, true),
  ('79b38157-d4b5-5a20-b03c-fb36797fa57c', 'CFT San Agustín', 'Beca de Arancel', 'Beca Migrante CFT San Agustín', '100% de la matrícula y del arancel durante la duración nominal de la carrera. Hay 12 cupos: 3 en Talca, 3 en Linares, 2 en Curicó, 2 en Cauquenes y 2 en Constitución.', 'BENEFICIO: 100% de la matrícula y del arancel durante la duración nominal de la carrera. Hay 12 cupos: 3 en Talca, 3 en Linares, 2 en Curicó, 2 en Cauquenes y 2 en Constitución.
REQUISITOS PRINCIPALES: Ser migrante con cédula de identidad chilena vigente y residencia temporal o definitiva; Tener la licencia de enseñanza media legalizada o apostillada; Dominar el español; No estar matriculado antes en el CFT; Postular también en el FUAS; Participar en una entrevista.
LÍMITES: Es para ingresar a primer año en 2027.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.cftsanagustin.cl/wp-content/uploads/Bases-Beca-Migrante-2027.pdf (revisada el 23/12/2026).', '100% de la matrícula y del arancel durante la duración nominal de la carrera (12 cupos).', 'DESCONOCIDA', NULL, NULL, '2026-11-17', '2027-01-04', 'https://www.cftsanagustin.cl/estudia-con-nosotros/financiamiento/', 'Postulación del 17 de noviembre de 2026 al 4 de enero de 2027 en matricula.cftsa.cl/migrantes.', NULL, NULL, NULL, true, false),
  ('c92c382c-1ee3-52ec-91a5-e0d926ee95d4', 'CFT Estatal de Tarapacá', 'Beca de Excelencia Académica', 'Beca Excelencia Académica CFT Estatal de Tarapacá', '100% de la matrícula y 50% del arancel del semestre.', 'BENEFICIO: 100% de la matrícula y 50% del arancel del semestre.
REQUISITOS PRINCIPALES: Tener el mejor promedio de tu cohorte; en primer año se usan las notas de enseñanza media.
LÍMITES: Se entrega a un estudiante por cohorte cada semestre. Hay que tener la matrícula vigente y haber postulado al FUAS. No es compatible con la gratuidad y depende del presupuesto.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.cftestataltarapaca.cl/inicio/wp-content/uploads/2026/04/D.E-46-Aprueba-manual-de-becas.pdf (revisada el 23/12/2026).', '100% de la matrícula y 50% del arancel del semestre.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.cftestataltarapaca.cl/', 'No requiere postulación: se asigna cada semestre.', NULL, NULL, NULL, true, true),
  ('63a1e7de-c849-5c8d-9586-b363ff7ca175', 'CFT Estatal de Tarapacá', 'Beca de Arancel', 'Descuento Colegios Técnico Profesionales CFT Estatal de Tarapacá', '20% del arancel anual, solo en primer año.', 'BENEFICIO: 20% del arancel anual, solo en primer año.
REQUISITOS PRINCIPALES: Haber egresado el semestre anterior de un colegio técnico profesional en convenio con el CFT.
LÍMITES: Hay que tener la matrícula vigente y haber postulado al FUAS. No es compatible con la gratuidad y depende del presupuesto.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.cftestataltarapaca.cl/inicio/wp-content/uploads/2026/04/D.E-46-Aprueba-manual-de-becas.pdf (revisada el 23/12/2026).', '20% del arancel anual, solo en primer año.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.cftestataltarapaca.cl/', 'El manual de becas 2026 no fija días exactos de postulación.', NULL, NULL, NULL, true, false),
  ('6aa6b49a-042e-57e2-9d7f-2d5659401b3c', 'CFT Estatal de Tarapacá', 'Beca de Arancel', 'Descuento CFT Estatal de Tarapacá', '20% del arancel del semestre.', 'BENEFICIO: 20% del arancel del semestre.
REQUISITOS PRINCIPALES: Ser estudiante antiguo; Estar entre el 61% y el 100% del Registro Social de Hogares; Promedio de 5,5 o más, sin asignaturas reprobadas.
LÍMITES: Hay que tener la matrícula vigente y haber postulado al FUAS. No es compatible con la gratuidad y depende del presupuesto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.cftestataltarapaca.cl/inicio/wp-content/uploads/2026/04/D.E-46-Aprueba-manual-de-becas.pdf (revisada el 23/12/2026).', '20% del arancel del semestre.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.cftestataltarapaca.cl/', 'Hay que entregar el Registro Social de Hogares dentro de los 20 días hábiles desde el inicio de clases.', NULL, NULL, NULL, false, true),
  ('80fc3c23-c12f-537c-99e7-6e5f7ee3315b', 'CFT Estatal de Tarapacá', 'Beca Deportiva', 'Beca Deportiva CFT Estatal de Tarapacá', '100% de la matrícula y 50% del arancel del semestre.', 'BENEFICIO: 100% de la matrícula y 50% del arancel del semestre.
REQUISITOS PRINCIPALES: Ser seleccionado regional o nacional en un deporte; Promedio de enseñanza media de 5,5 en primer año, o de 5,0 en el CFT si eres estudiante antiguo.
LÍMITES: Se entregan dos por semestre como máximo. Hay que tener la matrícula vigente y haber postulado al FUAS. No es compatible con la gratuidad y depende del presupuesto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.cftestataltarapaca.cl/inicio/wp-content/uploads/2026/04/D.E-46-Aprueba-manual-de-becas.pdf (revisada el 23/12/2026).', '100% de la matrícula y 50% del arancel del semestre.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.cftestataltarapaca.cl/', 'El manual de becas 2026 no fija días exactos de postulación.', NULL, NULL, NULL, true, true),
  ('912ff6c7-a0a0-57ee-bcbc-9cd9f60a9d3e', 'CFT Estatal de Tarapacá', 'Beca de Arancel', 'Descuento Matrícula Estudiantes Nuevos CFT Estatal de Tarapacá', '100% de la matrícula.', 'BENEFICIO: 100% de la matrícula.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el CFT durante el periodo regular.
LÍMITES: Hay que tener la matrícula vigente y haber postulado al FUAS. No es compatible con la gratuidad y depende del presupuesto.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.cftestataltarapaca.cl/inicio/wp-content/uploads/2026/04/D.E-46-Aprueba-manual-de-becas.pdf (revisada el 23/12/2026).', '100% de la matrícula.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.cftestataltarapaca.cl/', 'El manual de becas 2026 no fija días exactos de postulación.', NULL, NULL, NULL, true, false),
  ('a3b8111a-b455-5741-bb7d-0072e14cfc5b', 'CFT Estatal de Tarapacá', 'Beca de Arancel', 'Beca Copago Cero CFT Estatal de Tarapacá', 'Cubre la parte que la gratuidad no alcance a pagar.', 'BENEFICIO: Cubre la parte que la gratuidad no alcance a pagar.
REQUISITOS PRINCIPALES: Tener gratuidad; Tener la matrícula vigente.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://www.cftestataltarapaca.cl/inicio/wp-content/uploads/2026/04/D.E-46-Aprueba-manual-de-becas.pdf (revisada el 23/12/2026).', 'Cubre la parte que la gratuidad no alcance a pagar.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://www.cftestataltarapaca.cl/', 'No requiere postulación: se asigna a quienes tienen gratuidad.', NULL, NULL, NULL, false, false),
  ('e837c4ae-1672-548e-8d53-4558be4980e8', 'Instituto Profesional Virginio Gómez', 'Beca de Excelencia Académica', 'Descuento por Promedio de Notas Virginio Gómez', '15% del arancel.', 'BENEFICIO: 15% del arancel.
REQUISITOS PRINCIPALES: Haber egresado de enseñanza media el año anterior; Promedio de enseñanza media de 6,0 o más.
LÍMITES: Tiene 8 cupos en Concepción, 4 en Los Ángeles y 4 en Chillán. Para mantenerlo hay que aprobar el 70% de las asignaturas. No se puede usar junto con la gratuidad, el CAE ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', '15% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'No requiere postulación: se asigna de forma automática.', NULL, 6.0, NULL, true, false),
  ('07335e10-de85-5857-a8bd-c06feef79546', 'Instituto Profesional Virginio Gómez', 'Beca de Excelencia Académica', 'Descuento por Puntaje PAES Virginio Gómez', 'Descuento en el arancel según el puntaje; la fuente no publica los porcentajes.', 'BENEFICIO: Descuento en el arancel según el puntaje; la fuente no publica los porcentajes.
REQUISITOS PRINCIPALES: Haber egresado de enseñanza media el año anterior; Haber rendido la PAES.
LÍMITES: Para mantenerlo hay que aprobar el 70% de las asignaturas. No se puede usar junto con la gratuidad, el CAE ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', 'Descuento en el arancel según el puntaje; la fuente no publica los porcentajes.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'Beneficio publicado para la admisión 2027. El instituto no publica fechas de postulación.', NULL, NULL, NULL, true, false),
  ('83ea6b99-8322-55d1-b907-fb8c32856b2e', 'Instituto Profesional Virginio Gómez', 'Beca de Arancel', 'Descuento por Hermano Virginio Gómez', '10% del arancel.', 'BENEFICIO: 10% del arancel.
REQUISITOS PRINCIPALES: Tener una hermana o un hermano estudiando en el instituto.
LÍMITES: No se puede usar junto con la gratuidad, el CAE ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', '10% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'Beneficio publicado para la admisión 2027. El instituto no publica fechas de postulación.', NULL, NULL, NULL, false, false),
  ('e8bac133-cf9e-53fe-821d-cd42b0939f1d', 'Instituto Profesional Virginio Gómez', 'Beca de Excelencia Académica', 'Beca de Excelencia Académica Virginio Gómez', '50% del arancel.', 'BENEFICIO: 50% del arancel.
REQUISITOS PRINCIPALES: Haber cursado todo el primer año; Ser el mejor estudiante, con promedio de 6,5 o más.
LÍMITES: Tiene cupos por sede. Para mantenerla hay que aprobar todo con promedio de 6,0 o más. No se puede usar junto con la gratuidad anual ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', '50% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'No requiere postulación: se asigna de forma automática.', NULL, NULL, NULL, false, true),
  ('8cfa389a-0ef5-5bf7-ab04-1a5c51454d72', 'Instituto Profesional Virginio Gómez', 'Beca de Arancel', 'Descuento Continuidad de Estudios para Titulados Virginio Gómez', '20% del arancel.', 'BENEFICIO: 20% del arancel.
REQUISITOS PRINCIPALES: Tener un título y continuar estudios en una segunda carrera del instituto.
LÍMITES: No se puede usar junto con la gratuidad, el CAE ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', '20% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'Beneficio publicado para la admisión 2027. El instituto no publica fechas de postulación.', NULL, NULL, NULL, false, false),
  ('efe1136e-54f0-5513-80a0-7477759c7ae0', 'Instituto Profesional Virginio Gómez', 'Beca de Arancel', 'Beca Social Virginio Gómez', 'Hasta 50% del saldo de arancel, por un año.', 'BENEFICIO: Hasta 50% del saldo de arancel, por un año.
REQUISITOS PRINCIPALES: Tener una beca del Ministerio de Educación; Haber tenido un cambio en tu situación socioeconómica.
LÍMITES: Depende del presupuesto. No se puede usar junto con la gratuidad anual ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', 'Hasta 50% del saldo de arancel, por un año.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'Beneficio publicado para la admisión 2027. El instituto no publica fechas de postulación.', NULL, NULL, NULL, false, false),
  ('e6da0a3b-b785-5567-b9af-6dcae97fdda8', 'Instituto Profesional Virginio Gómez', 'Beca de Arancel', 'Beca Mujeres en STEM Virginio Gómez', 'Beca de arancel; la fuente no publica la cobertura.', 'BENEFICIO: Beca de arancel; la fuente no publica la cobertura.
REQUISITOS PRINCIPALES: Ser mujer; Ingresar a primer año de una ingeniería presencial.
LÍMITES: Tiene 2 cupos por carrera. La renovación es automática. No se puede usar junto con la gratuidad anual ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', 'Beca de arancel; la fuente no publica la cobertura.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'Beneficio publicado para la admisión 2027. El instituto no publica fechas de postulación.', NULL, NULL, NULL, true, false),
  ('6da65b39-ff58-517b-b333-150a85af552a', 'Instituto Profesional Virginio Gómez', 'Beca Deportiva', 'Beca Talento Virginio Gómez', 'Hasta 50% del arancel que quede después de tus beneficios del Estado.', 'BENEFICIO: Hasta 50% del arancel que quede después de tus beneficios del Estado.
REQUISITOS PRINCIPALES: Destacar en un deporte o en el arte, con representación nacional.
LÍMITES: Se entregan 4 becas al año: 2 en Concepción, 1 en Chillán y 1 en Los Ángeles. No se puede usar junto con la gratuidad anual ni otro descuento interno.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.virginiogomez.cl/beneficios_internos_y_externos/ (revisada el 23/12/2026).', 'Hasta 50% del arancel que quede después de tus beneficios del Estado.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://admision.virginiogomez.cl/beneficios_internos_y_externos/', 'Beneficio publicado para la admisión 2027. El instituto no publica fechas de postulación.', NULL, NULL, NULL, false, false),
  ('7a1882c2-13f3-57ec-8606-2a66085ced82', 'Instituto Profesional Escuela Moderna de Música', 'Beca de Excelencia Académica', 'Beca Instituto Escuela Moderna', 'Beca de arancel; la fuente no publica el porcentaje.', 'BENEFICIO: Beca de arancel; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Cursar desde segundo año; Tener alto rendimiento académico y necesidad económica.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://emoderna.cl/estudiantes/becas-internas/ (revisada el 23/12/2026).', 'Beca de arancel; la fuente no publica el porcentaje.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://emoderna.cl/estudiantes/becas-internas/', 'La Comisión de Becas evalúa las postulaciones en enero de cada año. La fuente no publica días exactos.', NULL, NULL, NULL, false, true),
  ('d20869f5-c3da-5f2a-bdb9-7f07b3642063', 'Instituto Profesional Escuela Moderna de Música', 'Beca Cultural', 'Beca Ensamble Escuela Moderna', '15% del arancel.', 'BENEFICIO: 15% del arancel.
REQUISITOS PRINCIPALES: Estudiar una carrera de música; Participar en el Ensamble de la institución.
LÍMITES: Se puede obtener desde primer año.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://emoderna.cl/estudiantes/becas-internas/ (revisada el 23/12/2026).', '15% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://emoderna.cl/estudiantes/becas-internas/', 'La Comisión de Becas evalúa las postulaciones en enero de cada año. La fuente no publica días exactos.', NULL, NULL, NULL, true, true),
  ('52beaf28-2df9-5753-8fda-1837da1c30a3', 'Instituto Profesional Escuela Moderna de Música', 'Beca Cultural', 'Beca Banda Moderna Escuela Moderna', '15% del arancel.', 'BENEFICIO: 15% del arancel.
REQUISITOS PRINCIPALES: Estudiar en el Área de Música Popular; Participar en la Banda Moderna.
LÍMITES: Se puede obtener desde primer año.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://emoderna.cl/estudiantes/becas-internas/ (revisada el 23/12/2026).', '15% del arancel.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://emoderna.cl/estudiantes/becas-internas/', 'La Comisión de Becas evalúa las postulaciones en enero de cada año. La fuente no publica días exactos.', NULL, NULL, NULL, true, true),
  ('faed6dea-8def-5b2b-8872-60765565c0be', 'Instituto Profesional Escuela Moderna de Música', 'Beca Cultural', 'Beca Moderna Danza', '100% del arancel anual en la carrera de danza.', 'BENEFICIO: 100% del arancel anual en la carrera de danza.
REQUISITOS PRINCIPALES: Postular desde la Corporación Cultural Balmaceda Arte Joven; Ser la persona seleccionada.
LÍMITES: Hay un solo cupo.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://emoderna.cl/estudiantes/becas-internas/ (revisada el 23/12/2026).', '100% del arancel anual en la carrera de danza.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://emoderna.cl/estudiantes/becas-internas/', 'La Comisión de Becas evalúa las postulaciones en enero de cada año. La fuente no publica días exactos.', NULL, NULL, NULL, false, false),
  ('5d3ed352-dbd0-5c98-bbd1-bb2d4959db93', 'CFT ENAC', 'Beca de Arancel', 'Beca TENS Masculino ENAC', '30% del arancel total.', 'BENEFICIO: 30% del arancel total.
REQUISITOS PRINCIPALES: Ser hombre; Estudiar Técnico en Enfermería, presencial o semipresencial.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://enac.cl/admision/ (revisada el 23/12/2026).', '30% del arancel total.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://enac.cl/admision/', 'Beneficio publicado para la admisión 2027. ENAC no publica fechas de postulación; consultas por WhatsApp al +56 9 3950 1780.', NULL, NULL, NULL, false, false),
  ('b396af35-86e3-5c4b-aaeb-013d86c19e65', 'CFT ENAC', 'Beca de Arancel', 'Beca Futuro ENAC', '10% del arancel total.', 'BENEFICIO: 10% del arancel total.
REQUISITOS PRINCIPALES: Estudiar una carrera online o semipresencial.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://enac.cl/admision/ (revisada el 23/12/2026).', '10% del arancel total.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://enac.cl/admision/', 'Beneficio publicado para la admisión 2027. ENAC no publica fechas de postulación; consultas por WhatsApp al +56 9 3950 1780.', NULL, NULL, NULL, false, false),
  ('a7655e2a-f783-514c-94a4-7f59e60660ab', 'CFT ENAC', 'Beca de Arancel', 'Beca STEM ENAC', '30% del arancel total.', 'BENEFICIO: 30% del arancel total.
REQUISITOS PRINCIPALES: Ser mujer; Estudiar una carrera del área Tecnología, incluida Logística, presencial u online.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://enac.cl/admision/ (revisada el 23/12/2026).', '30% del arancel total.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://enac.cl/admision/', 'Beneficio publicado para la admisión 2027. ENAC no publica fechas de postulación; consultas por WhatsApp al +56 9 3950 1780.', NULL, NULL, NULL, false, false),
  ('1669faa1-33e3-58a4-9926-07b9d307cdf9', 'CFT ENAC', 'Beca de Arancel', 'Beca Recursos Humanos Masculino ENAC', '30% del arancel total.', 'BENEFICIO: 30% del arancel total.
REQUISITOS PRINCIPALES: Ser hombre; Estudiar Gestión de Recursos Humanos, presencial u online.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://enac.cl/admision/ (revisada el 23/12/2026).', '30% del arancel total.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://enac.cl/admision/', 'Beneficio publicado para la admisión 2027. ENAC no publica fechas de postulación; consultas por WhatsApp al +56 9 3950 1780.', NULL, NULL, NULL, false, false),
  ('986966f5-4719-59af-ad75-bdc189fac682', 'CFT ENAC', 'Beca de Arancel', 'Beca Joven Tec ENAC', '35% del arancel total.', 'BENEFICIO: 35% del arancel total.
REQUISITOS PRINCIPALES: Tener hasta 20 años al matricularte; Estudiar un programa diurno presencial; Haber postulado al FUAS.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://enac.cl/admision/ (revisada el 23/12/2026).', '35% del arancel total.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://enac.cl/admision/', 'Beneficio publicado para la admisión 2027. ENAC no publica fechas de postulación; consultas por WhatsApp al +56 9 3950 1780.', NULL, NULL, NULL, false, false),
  ('b7f3bf11-6978-5bf2-8861-bab7700717ba', 'CFT ENAC', 'Beca de Arancel', 'Beca ENAC +50', '10% del arancel total.', 'BENEFICIO: 10% del arancel total.
REQUISITOS PRINCIPALES: Tener 50 años o más; Estudiar un programa presencial, diurno o vespertino.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://enac.cl/admision/ (revisada el 23/12/2026).', '10% del arancel total.', 'DESCONOCIDA', NULL, NULL, NULL, NULL, 'https://enac.cl/admision/', 'Beneficio publicado para la admisión 2027. ENAC no publica fechas de postulación; consultas por WhatsApp al +56 9 3950 1780.', NULL, NULL, NULL, false, false);
CREATE TEMP TABLE d30 (public_id uuid, documento text) ON COMMIT DROP;
INSERT INTO d30 VALUES
  ('334d7905-0263-5cf8-8794-db0133539de5', 'Certificados de ingresos del grupo familiar'),
  ('334d7905-0263-5cf8-8794-db0133539de5', 'Cartola del Registro Social de Hogares'),
  ('334d7905-0263-5cf8-8794-db0133539de5', 'Certificado de notas'),
  ('4d090c4d-1118-59e3-a2b1-5fb1569a55a0', 'Documento oficial que acredite el vínculo familiar'),
  ('845a4a4d-84a4-52e3-8ffa-ce11e32cfb61', 'Documento oficial que acredite tu residencia'),
  ('e388daae-b772-52ea-b2eb-30f1dba6e9c1', 'Documento oficial que acredite el vínculo'),
  ('6b9d0057-3709-5214-88f8-afab518f195b', 'Cédula de identidad o pasaporte'),
  ('f6d35aa1-9bc8-5ea6-9c6d-048a3b5ab448', 'Licencia de enseñanza media'),
  ('f6d35aa1-9bc8-5ea6-9c6d-048a3b5ab448', 'Cédula de identidad o pasaporte'),
  ('16bb32ef-6b25-5206-afd3-c0f16a00cf1c', 'Currículum deportivo'),
  ('16bb32ef-6b25-5206-afd3-c0f16a00cf1c', 'Certificado de la federación u organismo deportivo reconocido'),
  ('16bb32ef-6b25-5206-afd3-c0f16a00cf1c', 'Licencia de enseñanza media'),
  ('16bb32ef-6b25-5206-afd3-c0f16a00cf1c', 'Cédula de identidad o pasaporte'),
  ('41da6029-c374-5a65-b261-b385ff9cc592', 'Documento que acredite tu residencia en la zona'),
  ('35e59158-9668-524b-86d3-cb3d2712f496', 'Licencia de enseñanza media'),
  ('35e59158-9668-524b-86d3-cb3d2712f496', 'Certificado de la CONADI'),
  ('35e59158-9668-524b-86d3-cb3d2712f496', 'Cédula de identidad o pasaporte'),
  ('fe0d7456-414a-541f-867a-4c83ddbfa458', 'Cédula de identidad'),
  ('fe0d7456-414a-541f-867a-4c83ddbfa458', 'Licencia de enseñanza media'),
  ('fe0d7456-414a-541f-867a-4c83ddbfa458', 'Certificado de discapacidad del Registro Civil'),
  ('6dd2dedf-ded9-50e5-9de9-4aa2d7ef8d67', 'Licencia de enseñanza media validada por el Ministerio de Educación'),
  ('80fe8389-ec93-597d-a70e-93e66adff767', 'Licencia de enseñanza media'),
  ('80fe8389-ec93-597d-a70e-93e66adff767', 'Concentración de notas de enseñanza media'),
  ('80fe8389-ec93-597d-a70e-93e66adff767', 'Cédula de identidad o pasaporte'),
  ('a2400355-7344-50c6-8a91-484f93cfde50', 'Certificado que acredite tu cargo o funciones de liderazgo'),
  ('a2400355-7344-50c6-8a91-484f93cfde50', 'Currículum'),
  ('a2400355-7344-50c6-8a91-484f93cfde50', 'Carta de presentación'),
  ('a2400355-7344-50c6-8a91-484f93cfde50', 'Licencia de enseñanza media'),
  ('a2400355-7344-50c6-8a91-484f93cfde50', 'Cédula de identidad o pasaporte'),
  ('23b7522a-ef5e-5e5d-8cef-b112478bf594', 'Certificado de distinciones o premios'),
  ('23b7522a-ef5e-5e5d-8cef-b112478bf594', 'Licencia de enseñanza media'),
  ('23b7522a-ef5e-5e5d-8cef-b112478bf594', 'Cédula de identidad o pasaporte'),
  ('89264f3b-b5b4-57ad-a4a0-1799cf945055', 'Cédula de identidad'),
  ('9642c66f-586d-5ce3-8519-2a8ee19eb8c3', 'Certificado de discapacidad'),
  ('d3124615-b5ca-532f-87c3-c75305fba90e', 'Certificado de puntajes del DEMRE'),
  ('96b7c602-e5b9-5847-bf80-cebf047b3969', 'Concentración de notas de enseñanza media'),
  ('2fc4839b-13f9-54be-8afd-42d1776bb5da', 'Registro Social de Hogares vigente'),
  ('2fc4839b-13f9-54be-8afd-42d1776bb5da', 'Certificado de nacimiento o libreta de familia'),
  ('2fc4839b-13f9-54be-8afd-42d1776bb5da', 'Cotizaciones, declaraciones de IVA o boletas de los últimos 12 meses'),
  ('41a291c3-be37-5a67-a5ee-70efbea6c8b7', 'Documento que acredite el parentesco'),
  ('3867e483-34c1-5d7a-bbeb-9e344533c389', 'Certificado de la federación deportiva'),
  ('989071b0-431e-5481-9ef1-693338dd68ee', 'Concentración de notas de enseñanza media'),
  ('9b66209d-becd-5dcb-824c-11547c7544e8', 'Certificado de la CONADI'),
  ('f2caed1f-ce8d-5eff-b6b9-4ce33f01bf66', 'Certificado de título, de egreso o profesional'),
  ('7646316c-5b18-557b-ac2e-245420004ddd', 'Certificado laboral, o contrato o liquidación con cotizaciones, o un año de boletas de honorarios'),
  ('5e4821f2-2d2a-5bbc-b6d3-c946eedf9559', 'Concentración de notas de enseñanza media'),
  ('5e4821f2-2d2a-5bbc-b6d3-c946eedf9559', 'Título técnico de nivel medio'),
  ('ccc95d9c-6eeb-5169-b301-72e20e4c6958', 'Documento que acredite tu residencia'),
  ('4117111b-6266-560d-85d6-7a2e3ac4f142', 'Certificado con las 12 últimas cotizaciones de AFP'),
  ('4117111b-6266-560d-85d6-7a2e3ac4f142', 'Cartola del Registro Social de Hogares'),
  ('9e3a7cb8-9a8e-53fe-b1f7-44c92cccd7cc', 'Certificado con las 12 últimas cotizaciones de AFP'),
  ('9e3a7cb8-9a8e-53fe-b1f7-44c92cccd7cc', 'Cartola del Registro Social de Hogares'),
  ('9e3a7cb8-9a8e-53fe-b1f7-44c92cccd7cc', 'Concentración de notas de enseñanza media, si estás en primer año'),
  ('5feff413-6bab-55c5-883a-835794b6e6e2', 'Cédula de identidad por ambos lados'),
  ('5feff413-6bab-55c5-883a-835794b6e6e2', 'Comprobante de la visa o de la solicitud'),
  ('5feff413-6bab-55c5-883a-835794b6e6e2', 'Licencia de enseñanza media, si estás en primer año'),
  ('79b38157-d4b5-5a20-b03c-fb36797fa57c', 'Cédula de identidad chilena vigente'),
  ('79b38157-d4b5-5a20-b03c-fb36797fa57c', 'Documento de residencia temporal o definitiva'),
  ('79b38157-d4b5-5a20-b03c-fb36797fa57c', 'Licencia de enseñanza media legalizada o apostillada'),
  ('6aa6b49a-042e-57e2-9d7f-2d5659401b3c', 'Cartola del Registro Social de Hogares'),
  ('80fc3c23-c12f-537c-99e7-6e5f7ee3315b', 'Certificado del IND o de la federación deportiva'),
  ('986966f5-4719-59af-ad75-bdc189fac682', 'Comprobante de postulación al FUAS');
CREATE TEMP TABLE r30 (public_id uuid, abreviatura text) ON COMMIT DROP;
INSERT INTO r30 VALUES
  ('41da6029-c374-5a65-b261-b385ff9cc592', 'XV'),
  ('41da6029-c374-5a65-b261-b385ff9cc592', 'I'),
  ('41da6029-c374-5a65-b261-b385ff9cc592', 'XI'),
  ('41da6029-c374-5a65-b261-b385ff9cc592', 'XII');
-- Pone al día los contadores de id si van atrasados; nunca los retrocede. No se deshace con ROLLBACK y no afecta datos.
SELECT setval('becas_id_beca_seq', greatest((SELECT max(id_beca) FROM becas), nextval('becas_id_beca_seq'))),
  setval('requisitos_perfil_id_requisito_seq', greatest((SELECT max(id_requisito) FROM requisitos_perfil), nextval('requisitos_perfil_id_requisito_seq'))),
  setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq'))),
  setval('instituciones_id_institucion_seq', greatest((SELECT max(id_institucion) FROM instituciones), nextval('instituciones_id_institucion_seq')));
CREATE TABLE instituciones_agregadas_lote30_20261223 AS SELECT x.nombre FROM i30 x WHERE NOT EXISTS (SELECT 1 FROM instituciones i WHERE i.nombre = x.nombre);
INSERT INTO instituciones (id_institucion, nombre, rut, id_tipo_inst)
SELECT nextval('instituciones_id_institucion_seq'), x.nombre, x.rut, t.id_tipo_inst FROM i30 x JOIN instituciones_agregadas_lote30_20261223 USING (nombre) JOIN tipos_institucion t ON t.nombre = x.tipo_inst;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM n30 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo;
  IF n <> 71 THEN RAISE EXCEPTION 'Guardia de instituciones y tipos: % de 71. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM r30 x JOIN regiones r ON r.abreviatura = x.abreviatura;
  IF n <> 4 THEN RAISE EXCEPTION 'Guardia de regiones: % de 4. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN instituciones i USING (id_institucion) JOIN n30 x ON x.public_id = b.public_id OR (x.institucion = i.nombre AND lower(x.nombre) = lower(b.nombre));
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de repetidas: % ya existen. No se agrega nada.', n; END IF;
  SELECT count(*) INTO n FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9';
  IF n <> 1 THEN RAISE EXCEPTION 'Falta la Beca Indígena, de donde se toma el usuario creador. No se agrega nada.'; END IF;
END $g$;
INSERT INTO becas (id_beca, public_id, version, id_institucion, id_tipo_beca, id_usuario_creador, nombre, descripcion_corta, descripcion_larga, monto_cobertura,
  cobertura_tipo, cobertura_importe, cobertura_moneda, cobertura_periodicidad, fecha_inicio_postulacion, fecha_cierre_postulacion, url_oficial, estado_activa, convocatoria_anual, periodo_postulacion)
SELECT nextval('becas_id_beca_seq'), x.public_id, 0, i.id_institucion, t.id_tipo_beca, (SELECT id_usuario_creador FROM becas WHERE public_id = 'fa7513fd-4c90-456d-ba67-f81fedcc07d9'),
  x.nombre, x.corta, x.larga, x.monto, x.cob, x.importe, CASE WHEN x.importe IS NOT NULL THEN 'CLP' END, x.periodicidad, x.inicio, x.cierre, x.url, true, true, x.periodo
FROM n30 x JOIN instituciones i ON i.nombre = x.institucion JOIN tipos_beca t ON t.nombre = x.tipo ORDER BY x.institucion, x.nombre;
INSERT INTO requisitos_perfil (id_requisito, id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo, es_para_primer_anio, es_para_curso_superior)
SELECT nextval('requisitos_perfil_id_requisito_seq'), b.id_beca, x.rsh, x.nem, x.paes, x.primer, x.superior FROM n30 x JOIN becas b USING (public_id);
INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, true FROM d30 d JOIN becas b USING (public_id);
INSERT INTO becas_regiones (id_beca, id_region) SELECT b.id_beca, r.id_region FROM r30 x JOIN becas b USING (public_id) JOIN regiones r ON r.abreviatura = x.abreviatura;
CREATE TABLE becas_agregadas_lote30_20261223 AS SELECT public_id FROM n30;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN requisitos_perfil USING (id_beca) JOIN becas_agregadas_lote30_20261223 USING (public_id);
  IF n <> 71 THEN RAISE EXCEPTION 'Guardia final: % de 71. No se agrega nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_agregadas_lote30_20261223) AS agregadas, (SELECT count(*) FROM instituciones_agregadas_lote30_20261223) AS instituciones, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
