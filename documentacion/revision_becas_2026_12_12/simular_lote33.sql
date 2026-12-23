-- SIMULACRO (termina en ROLLBACK).
-- Lote 33 · Agrega 114 documentos a 18 becas activas (UCSC y municipios) y corrige los requisitos de otras según su fuente oficial. No agrega ni quita fichas.
-- Pedido por Benja el 23/12/2026 (adelantar la lectura de UCSC, UNAP y las bases escaneadas).
-- Fuente de cada ficha: documentos_lote33.csv. Requiere el lote 32 y un pg_dump previo.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_corregidas_lote32_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 32. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_corregidas_lote33_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 33 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE f33 (public_id uuid PRIMARY KEY, nombre text, corta text, larga text, monto text, url text, md5_antes text) ON COMMIT DROP;
INSERT INTO f33 VALUES
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Beca de Alimentación UCSC', 'Cupones mensuales de colación para días de clases en casino universitario o convenio.', 'BENEFICIO: Cupones mensuales de colación para días de clases en casino universitario o convenio.
REQUISITOS PRINCIPALES: Según reglamento: alumno regular desde segundo semestre; Aprobación de al menos 50% de asignaturas o créditos del año previo; Necesidad socioeconómica; Sin otra ayuda de alimentación.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Cupones mensuales de colación para días de clases en casino universitario o convenio.', 'https://direcciones.ucsc.cl/content/uploads/sites/17/2023/08/REGLAMENTO-BECA-DE-ALIMENTACION-UCSC.pdf', '25261ed8ccccfbf962e1cc93748df9d6'),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Beca Municipal de Apoyo a la Educación Superior Quilleco', '$600.000 anuales en diez cuotas mensuales de $60.000.', 'BENEFICIO: $600.000 anuales en diez cuotas mensuales de $60.000.
REQUISITOS PRINCIPALES: 18–28 años; Residencia y RSH Quilleco hasta 70%; Regular en institución reconocida; Sin título técnico o profesional superior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$600.000 anuales en diez cuotas mensuales de $60.000.', 'https://municipalidadquilleco.cl/municipalidad-de-quilleco-aprueba-nueva-ordenanza-de-beca-municipal-para-educacion-superior/', '3b77020ebdfede037b7ead7eefd78e09'),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Beca Profesionales del Futuro de Tucapel', 'Aporte municipal en dos cuotas para egresados de liceos de Tucapel que ingresan a la universidad o a un instituto profesional.', 'BENEFICIO: Aporte en dinero en dos cuotas semestrales. El monto se fija cada año.
REQUISITOS PRINCIPALES: Haber egresado el año anterior del Liceo de Huépil, el Liceo Andrés Alcázar o el Colegio San Diego de Alcalá; promedio 6,0 en enseñanza media y promedio PAES de 700 puntos en Lenguaje y Matemáticas; cursar una carrera de ocho semestres o más; Registro Social de Hogares de hasta 70%, con evaluación especial hasta 80%.
LÍMITES: Para renovar se pide promedio 5,0 y menos de dos ramos reprobados; no es compatible con el Bono de Movilización ni con la Beca Deportiva.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte en dinero en dos cuotas semestrales. El monto se fija cada año.', 'https://www.municipalidadtucapel.cl/becas', '7b963803eaff399e82fee261176f78a1'),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Aporte Económico Educación Superior 2026', 'Un pago al año (2026): $110.000 o $100.000 en carreras universitarias y $100.000 o $90.000 en carreras técnicas, según el puntaje.', 'BENEFICIO: Un pago al año (2026): $110.000 o $100.000 en carreras universitarias y $100.000 o $90.000 en carreras técnicas, según el puntaje.
REQUISITOS PRINCIPALES: Tener Registro Social de Hogares en Collipulli; cursar una carrera profesional o técnica en Chile, desde primer año; hasta 29 años; estar en situación de vulnerabilidad social.
LÍMITES: No pueden postular funcionarios municipales ni sus familiares. En 2026 hubo 190 cupos universitarios y 94 técnicos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Un pago al año (2026): $110.000 o $100.000 en carreras universitarias y $100.000 o $90.000 en carreras técnicas, según el puntaje.', 'https://municipalidadcollipulli.cl/becas-educacion-superior/', '2393feee76e35b5ff9333f092211f31c'),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Beca Municipal de Educación Superior Los Lagos', 'Aporte monetario de libre disposición, no reembolsable, de 1,5 UTM por beneficiario; una cuota y una entrega por año. Artículos 5 y 18.', 'BENEFICIO: Aporte monetario de libre disposición, no reembolsable, de 1,5 UTM por beneficiario; una cuota y una entrega por año. Artículos 5 y 18.
REQUISITOS PRINCIPALES: Domicilio en Los Lagos acreditado por RSH; Pertenecer hasta al 60% de mayor vulnerabilidad; Matrícula en educación superior; Egresados de enseñanza media: promedio mínimo 6,0, o 4,5 con credencial de discapacidad; Estudiantes antiguos: promedio mínimo 4,5; Excluye preuniversitarios, capacitación y segundas carreras; Admite práctica profesional y tesis; Selección socioeconómica y académica según pauta y presupuesto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte monetario de libre disposición, no reembolsable, de 1,5 UTM por beneficiario; una cuota y una entrega por año. Artículos 5 y 18.', 'https://muniloslagos.cl/beca-municipal-2026/', '0aa049fdefea5ad17fca37896104c905'),
  ('c16d155f-4014-4769-b4cc-2a9f1a1052f8', 'Beca Excelencia Puntaje Trayectoria Educativa 2 UCSC', '50% del arancel a pagar después de becas ministeriales; sin becas ministeriales, 50% de arancel.', 'BENEFICIO: 50% del arancel a pagar después de becas ministeriales; sin becas ministeriales, 50% de arancel.
REQUISITOS PRINCIPALES: Promedio de 950 puntos en Competencia Lectora y Matemática 1 o 1000 puntos en alguna prueba obligatoria exigible para la carrera de matrícula.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.', '50% del arancel a pagar.', 'https://acceso.mineduc.cl/wp-content/uploads/2025/11/SERV-Y-BENEF-2026-181125.pdf', '970ebd2e309612dd1eca5c7f947b376a'),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Beca Municipal para Estudios Superiores Amanda Labarca', 'Aporte anual en una cuota: $1.200.000 para carreras técnicas, IP, CFT y formación policial o militar; $1.400.000 para carreras profesionales universitarias.', 'BENEFICIO: Aporte anual en una cuota: $1.200.000 para carreras técnicas, IP, CFT y formación policial o militar; $1.400.000 para carreras profesionales universitarias.
REQUISITOS PRINCIPALES: Alumno regular reconocido; Residencia local acreditada por RSH de al menos seis meses; Primer ingreso con cuarto medio 5,5; Continuidad con promedio 5,0 y sin ramos reprobados; Situación económica deficitaria; Sin gratuidad ni Beca Vocación de Profesor; Exclusiones por título previo, continuidad de estudios y vínculo laboral municipal según bases.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Aporte anual en una cuota: $1.200.000 para carreras técnicas, IP, CFT y formación policial o militar; $1.400.000 para carreras profesionales universitarias.', 'https://becasmunicipales.quilicura.cl/Doc/BASES_3.pdf', 'af8ec63850e610e9b26cb00971d27586'),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Beca de Apoyo al Estudiante Técnico y Superior Mulchén', 'Aporte municipal único de $100.000 para estudiantes de educación superior de Mulchén (valor 2026).', 'BENEFICIO: $100.000 en un aporte único (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna en universidad o educación técnica superior; Registro Social de Hogares de hasta 60%; promedio 5,5 en enseñanza media o 5,0 en educación superior; si entras a primer año, haber egresado de un establecimiento municipal de Mulchén.
LÍMITES: Es distinta de la Beca Fray Alejandro Manera.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$100.000 en un aporte único (valor 2026).', 'https://www.munimulchen.cl/becas-estudiantiles-2026/', 'fb5507e5e062729f5246e804560656b8'),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Beca Municipal de Educación Superior Puerto Cisnes', 'Aporte municipal de $78.000 mensuales, hasta por diez meses, para estudiantes de educación superior de Cisnes (valor 2026).', 'BENEFICIO: $78.000 mensuales, hasta por diez meses (valor 2026).
REQUISITOS PRINCIPALES: Ser alumno regular de educación superior, en modalidad presencial y dentro de Chile; haber estudiado enseñanza básica o media en la comuna de Cisnes; promedio 4,0 o más en enseñanza media o en el último año de educación superior; hasta 26 años; no tener título técnico o profesional; tener Registro Social de Hogares en Cisnes.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '$78.000 mensuales, hasta por diez meses (valor 2026).', 'https://sites.google.com/municipalidadcisnes.cl/becasmunicipales/inicio', 'fff98e0b5ca94256b0eb001e3b1342c9'),
  ('3126eeb8-2974-534d-98f3-7dec0218bb91', 'Beca Arancel Familiar UCSC', 'Hasta 20% del arancel para el segundo hermano, 40% para el tercero y 60% para el cuarto.', 'BENEFICIO: Hasta 20% del arancel para el segundo hermano, 40% para el tercero y 60% para el cuarto.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año en una carrera diurna; Tener hermanas o hermanos que estudien en la UCSC.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE. No aplica en Medicina.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% del arancel para el segundo hermano, 40% para el tercero y 60% para el cuarto.', 'https://sube.ucsc.cl/', '0b64c07da838b5db1bd4f641d361f16f'),
  ('10bea66c-7db9-5e2f-9941-4f43c48ee22b', 'Beca Especial de Arancel UCSC', 'Hasta 20% para egresados de ciertos colegios católicos, hasta 15% para los de ciertas regiones, o hasta 50% en Licenciatura en Ciencias Religiosas y Estudios Teológicos.', 'BENEFICIO: Hasta 20% para egresados de ciertos colegios católicos, hasta 15% para los de ciertas regiones, o hasta 50% en Licenciatura en Ciencias Religiosas y Estudios Teológicos.
REQUISITOS PRINCIPALES: Matricularte en una de las carreras que la universidad define cada año; En las dos primeras modalidades, promedio de enseñanza media de 5,5 o más y no tener becas de arancel del Mineduc.
LÍMITES: Solo se combina con el CAE. No aplica en Medicina.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% para egresados de ciertos colegios católicos, hasta 15% para los de ciertas regiones, o hasta 50% en Licenciatura en Ciencias Religiosas y Estudios Teológicos.', 'https://sube.ucsc.cl/', '7a4d66afb4ffefc2aeb2a1304f8a0fe9'),
  ('eca5a9f8-6093-50f6-b47a-5c9a6a382cab', 'Beca Excelencia Puntaje Trayectoria Educativa 1 UCSC', '90% del arancel que queda después de las becas ministeriales.', 'BENEFICIO: 90% del arancel que queda después de las becas ministeriales.
REQUISITOS PRINCIPALES: Tener una Distinción a las Trayectorias Educativas del Mineduc; Haber egresado de enseñanza media el año anterior; Ingresar por admisión regular a una carrera diurna con licenciatura.
LÍMITES: No aplica con gratuidad ni en Medicina, y no se combina con otros beneficios.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '90% del arancel que queda después de las becas ministeriales.', 'https://sube.ucsc.cl/', 'a1de5bd57d0f2300613a9a94a6603476'),
  ('bbe1f014-7f56-5f24-b872-b38e1d5d933d', 'Beca Familia Exalumno UCSC', 'Hasta 20% del arancel a pagar.', 'BENEFICIO: Hasta 20% del arancel a pagar.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año en una carrera diurna; Ser hija, hijo, cónyuge o conviviente civil de un exalumno de la UCSC sin deudas con la universidad; Promedio de enseñanza media de 6,0 o más.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE. No aplica en Medicina.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% del arancel a pagar.', 'https://sube.ucsc.cl/', '08943dda4c9d26c2dbb959739a4f3031'),
  ('9ffca78e-444d-52a1-b0dc-63ae061c37a5', 'Beca Migrantes UCSC', 'Hasta 25% del arancel a pagar.', 'BENEFICIO: Hasta 25% del arancel a pagar.
REQUISITOS PRINCIPALES: Ser extranjero con residencia en Chile e ingresar a primer año; Tener licencia de enseñanza media reconocida por el Mineduc; Promedio de enseñanza media de 6,0 o más.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE. No aplica en Medicina.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 25% del arancel a pagar.', 'https://sube.ucsc.cl/', '01d6551214bff138025c0fc04555ab11'),
  ('3614c8e7-ba21-5fa1-88fc-669dab4b8d2c', 'Beca Solidaria Instituto Tecnológico UCSC', '20% del arancel a pagar.', 'BENEFICIO: 20% del arancel a pagar.
REQUISITOS PRINCIPALES: Cursar segundo año en el Instituto Tecnológico; Promedio ponderado acumulado de 5,0 o más; No tener beneficios del Mineduc.
LÍMITES: No se combina con otros beneficios de la universidad.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '20% del arancel a pagar.', 'https://sube.ucsc.cl/', 'fce626151c090a2364ae5449d1c814d7'),
  ('d86d3ce4-73e1-574d-88e1-02bb57a254d5', 'Beca Trabajador-Estudiante UCSC', '20% del saldo del arancel que te corresponde pagar.', 'BENEFICIO: 20% del saldo del arancel que te corresponde pagar.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de una carrera técnica o de un programa de continuidad de estudios; Trabajar y estudiar a la vez.
LÍMITES: No aplica si tienes beneficios del Mineduc, CAE u otros de la UCSC.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '20% del saldo del arancel que te corresponde pagar.', 'https://sube.ucsc.cl/', 'b58aca89e324cda78193284cb0a7e4eb'),
  ('6a853602-9147-56ed-98fb-bd38c6df2f94', 'Beca Zona Sur UCSC', 'Hasta 20% del arancel a pagar.', 'BENEFICIO: Hasta 20% del arancel a pagar.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año en una carrera diurna; Venir de Ñuble, La Araucanía, Los Ríos, Los Lagos, Aysén, Magallanes o de las provincias de Biobío y Arauco; Promedio de enseñanza media de 6,0 o más.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% del arancel a pagar.', 'https://sube.ucsc.cl/', '8c76e445c4ecb50dc2392be21f694df1'),
  ('638a4c98-7054-5374-9d69-87b263efee02', 'Beca al Talento Comunicacional UCSC', 'Hasta 20% del arancel a pagar.', 'BENEFICIO: Hasta 20% del arancel a pagar.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de Periodismo o de Dirección Audiovisual y Multimedia; Acreditar una participación destacada en comunicaciones.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% del arancel a pagar.', 'https://sube.ucsc.cl/', '933e0f1715fca71036962c5a6e26b45e'),
  ('45c238ef-4b0d-553f-9751-e151257f1a0b', 'Beca de Arancel Mujeres UCSC', 'Hasta 20% del arancel a pagar.', 'BENEFICIO: Hasta 20% del arancel a pagar.
REQUISITOS PRINCIPALES: Ser estudiante nueva de primer año en una carrera diurna; Haberte destacado en ciencia, tecnología, emprendimiento, temas sociales o ambientales durante la enseñanza media.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% del arancel a pagar.', 'https://sube.ucsc.cl/', '0faf43d9e5cf7597569f5841afefa6f3'),
  ('08bf9806-aa69-56f9-a545-07cbc0b680b7', 'Beca de Excelencia Psicología y Arquitectura UCSC', '35% del arancel a pagar durante la duración oficial de la carrera.', 'BENEFICIO: 35% del arancel a pagar durante la duración oficial de la carrera.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año en Psicología o Arquitectura, por admisión regular; Promedio de 750 puntos o más en las pruebas obligatorias de la PAES.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '35% del arancel a pagar durante la duración oficial de la carrera.', 'https://sube.ucsc.cl/', 'dfa9ffed4ba8cb0c8d9abf97593ced63'),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Beca de Residencia UCSC', 'Cupo en el hogar universitario de damas o dinero mensual; la fuente no publica el monto.', 'BENEFICIO: Cupo en el hogar universitario de damas o dinero mensual; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Situación socioeconómica deficiente; Rendimiento académico; Procedencia geográfica.
LÍMITES: Se asigna cada año.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Cupo en el hogar universitario de damas o dinero mensual; la fuente no publica el monto.', 'https://sube.ucsc.cl/', '25e70511133d4cc833445bd35e36515e'),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Beca de Transporte UCSC', 'Dinero mensual por un máximo de 10 meses, de marzo a diciembre; la fuente no publica el monto.', 'BENEFICIO: Dinero mensual por un máximo de 10 meses, de marzo a diciembre; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Acreditar vulnerabilidad socioeconómica; Venir de una de las comunas definidas en el reglamento.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Dinero mensual por un máximo de 10 meses, de marzo a diciembre; la fuente no publica el monto.', 'https://sube.ucsc.cl/', '338463c96a9ff7741f0791faa2d4a56b'),
  ('6da51d36-8daa-5bd4-85f0-c9e1a12619a6', 'Beca por Rendimiento Escolar Instituto Tecnológico UCSC', '20% del arancel a pagar con promedio de enseñanza media de 5,5 o más, o 30% con 6,0 o más.', 'BENEFICIO: 20% del arancel a pagar con promedio de enseñanza media de 5,5 o más, o 30% con 6,0 o más.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año en una carrera técnica o ingeniería de ejecución del Instituto Tecnológico.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '20% del arancel a pagar con promedio de enseñanza media de 5,5 o más, o 30% con 6,0 o más.', 'https://sube.ucsc.cl/', 'c33b656371f6d74fd655313f46247138'),
  ('a351e613-ee15-52f9-8345-546bc1e7759e', 'Beca por Rendimiento Escolar UCSC', 'Hasta 25% del arancel a pagar durante la duración oficial de la carrera.', 'BENEFICIO: Hasta 25% del arancel a pagar durante la duración oficial de la carrera.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año en una carrera diurna con licenciatura; Promedio de enseñanza media de 6,5 o más.
LÍMITES: No puedes tener becas de arancel del Mineduc; solo se combina con el CAE.
DOCUMENTOS REQUERIDOS: No se piden documentos, según el manual de becas 2026 de la universidad.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 25% del arancel a pagar durante la duración oficial de la carrera.', 'https://sube.ucsc.cl/', 'ba26251e878e8cc4d420742ef1096415'),
  ('567a0de9-a06e-5eb3-a542-9053faabea73', 'Becas por Convenio UCSC', 'Hasta 20% del arancel a pagar; hasta 12% para socios de Coopeuch en el Instituto Tecnológico.', 'BENEFICIO: Hasta 20% del arancel a pagar; hasta 12% para socios de Coopeuch en el Instituto Tecnológico.
REQUISITOS PRINCIPALES: Ser estudiante nuevo de primer año; Ser hija, hijo, cónyuge o conviviente civil de funcionarios de Gendarmería, Carabineros, Registro Civil, Fuerzas Armadas o PDI, de trabajadores de grandes empresas de Biobío y Ñuble o de socios de colegios profesionales en convenio.
LÍMITES: En la mayoría de los convenios se pide promedio de enseñanza media de 6,0 o más y no tener becas de arancel del Mineduc. El detalle de cada convenio está en sube.ucsc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Hasta 20% del arancel a pagar; hasta 12% para socios de Coopeuch en el Instituto Tecnológico.', 'https://sube.ucsc.cl/', 'cd05d56a9b9f50bce64508a23947337c'),
  ('b4a6bce8-437c-5831-9f97-5703bd7e46ed', 'Beca Primer Puntaje de Selección de la Carrera UTalca', '100% del arancel de primer año, o 22 UTM en dinero.', 'BENEFICIO: 100% del arancel de primer año, o 22 UTM en dinero.
REQUISITOS PRINCIPALES: Matricularte con el primer puntaje de selección de la carrera; Haber egresado de enseñanza media hasta 2 años antes.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', '100% del arancel de primer año, o 22 UTM en dinero.', 'https://admision.utalca.cl/becas/', '24682585e34e1923fdfc790ea7ddde07'),
  ('d58abc37-824d-564b-bbd0-a0f738a955a8', 'Beca Vocación de Profesor Institucional UTalca', 'Diferencia entre la Beca Vocación de Profesor del Estado y el arancel real.', 'BENEFICIO: Diferencia entre la Beca Vocación de Profesor del Estado y el arancel real.
REQUISITOS PRINCIPALES: Ser alumno regular; Tener la Beca Vocación de Profesor para pedagogías o licenciaturas del Mineduc; Puedes postular en cualquier año de la carrera.
LÍMITES: La asignación y la renovación dependen de otros requisitos de la universidad.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Diferencia entre la Beca Vocación de Profesor del Estado y el arancel real.', 'https://admision.utalca.cl/becas/', '005e476a7ff580b2a175384cf2d002b7'),
  ('2f6ea70e-c093-5aac-94cb-44df0b8d3208', 'Beca al Mérito Deportivo UTalca', 'Dinero, diploma y reconocimiento público; la fuente no publica el monto.', 'BENEFICIO: Dinero, diploma y reconocimiento público; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estar entre los tres mejores deportistas de la universidad, elegidos por el Programa de Vida Saludable.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Dinero, diploma y reconocimiento público; la fuente no publica el monto.', 'https://admision.utalca.cl/becas/', 'd660be0f9655f176c13f4106439ba5e0'),
  ('9c0e460d-5d78-5ecf-96c6-39e2caccda84', 'Beca al Mérito Estudiantil UTalca', 'Dinero, diploma y reconocimiento público; la fuente no publica el monto.', 'BENEFICIO: Dinero, diploma y reconocimiento público; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser el mejor estudiante de pregrado de tu escuela en el campus; Ser alumno regular desde el quinto semestre y sin retraso; Estar en el 10% superior de rendimiento; Participar en actividades de la universidad; No tener sanciones de conducta estudiantil.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Dinero, diploma y reconocimiento público; la fuente no publica el monto.', 'https://admision.utalca.cl/becas/', '24d2299290bc832ccd55ba2b29c588de'),
  ('aa897633-ea1d-59d6-aa79-daa8537396bc', 'Beca de Alimentación UTalca', 'Alimentación mensual, que se canjea en los lugares definidos por la universidad.', 'BENEFICIO: Alimentación mensual, que se canjea en los lugares definidos por la universidad.
REQUISITOS PRINCIPALES: Ser alumno regular; Tener una acreditación socioeconómica vigente de Bienestar Estudiantil; No tener otra beca de alimentación, como la BAES; No tener sanciones de conducta estudiantil el año anterior.
LÍMITES: Se postula cada año, en el primer semestre. Cubre la duración formal de la carrera más 4 semestres.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Alimentación mensual, que se canjea en los lugares definidos por la universidad.', 'https://admision.utalca.cl/becas/', '766521e14b6b40f51832d7f2244d8bb9'),
  ('5a0d25ec-f96e-56a2-8b2d-d43e414bc80d', 'Beca de Apoyo Estudiantil UTalca', 'Dinero mensual de libre disposición; la fuente no publica el monto.', 'BENEFICIO: Dinero mensual de libre disposición; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser alumno regular; Tener una acreditación socioeconómica vigente de Bienestar Estudiantil; No tener otra beca de mantención; No tener sanciones de conducta estudiantil el año anterior.
LÍMITES: Se postula cada año, en el primer semestre. Cubre la duración formal de la carrera más 4 semestres.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Dinero mensual de libre disposición; la fuente no publica el monto.', 'https://admision.utalca.cl/becas/', 'f62703e414aebb12b68762b9ffaaa27c'),
  ('3cb14430-2039-5a49-9c43-41c130c94439', 'Beca de Apoyo Tecnológico UTalca', 'Préstamo de un computador portátil o una tablet.', 'BENEFICIO: Préstamo de un computador portátil o una tablet.
REQUISITOS PRINCIPALES: Ser alumno regular; Tener 120 créditos SCT aprobados; Tener una acreditación socioeconómica vigente de Bienestar Estudiantil; No haber recibido antes un equipo de la institución; No tener sanciones de conducta estudiantil.
LÍMITES: El equipo se entrega en comodato, es decir, se devuelve.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Préstamo de un computador portátil o una tablet.', 'https://admision.utalca.cl/becas/', 'db66775efb60f00d6624dedb38aceada'),
  ('e9478b10-b6a2-570d-980f-499b8cab02c5', 'Beca de Apoyo para Estudiantes de Pedagogías UTalca', 'Dinero mensual de libre disposición; la fuente no publica el monto.', 'BENEFICIO: Dinero mensual de libre disposición; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ingresar a primer año de una pedagogía; Estar en el 30% superior del ranking de egreso de tu colegio; Tener una acreditación socioeconómica vigente de Bienestar Estudiantil; No tener otra beca de mantención.
LÍMITES: Se postula en primer año y se puede renovar.
DOCUMENTOS REQUERIDOS: La fuente oficial no publica una lista de documentos.
FUENTE OFICIAL: https://admision.utalca.cl/becas/ (revisada el 23/12/2026).', 'Dinero mensual de libre disposición; la fuente no publica el monto.', 'https://admision.utalca.cl/becas/', 'd905d4617b4ca6e471c4077fcfb45d56');
CREATE TEMP TABLE d33 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d33 VALUES
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Comprobante de postulación del portal', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Cartola del Registro Social de Hogares', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Documento de identificación de todos los integrantes del grupo familiar', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Certificado de residencia: junta de vecinos, contrato de arriendo o comunidad indígena', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Certificado de cotizaciones de AFP del año de cada mayor de 18 años', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Carpeta tributaria de cada mayor de 18 años', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Documentos de ingresos del grupo familiar', true),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Informe socioeconómico, si corresponde', false),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Liquidaciones de sueldo del año, si hay trabajadores dependientes', false),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Colilla de pago de pensión, si hay pensionados', false),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Respaldo de la pensión de alimentos, si corresponde', false),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Declaración de gastos del Mineduc, si corresponde', false),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Certificado de alumno regular de otros integrantes que estudian', false),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'Certificado de defunción, médico o de discapacidad, si corresponde', false),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Formulario de postulación en la web municipal', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Fotocopia de la cédula de identidad por ambos lados, en PDF', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Certificado de alumno regular con semestre, código de validación, firma y timbre', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Malla curricular completa de la carrera', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Cartola del Registro Social de Hogares de Quilleco, de hasta un mes', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Liquidaciones de sueldo de quienes reciben ingresos, o declaración de gastos mensuales', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Certificado de residencia de la junta de vecinos', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Certificado de enseñanza media o del establecimiento donde la cursaste', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Declaración jurada simple de no tener título técnico o profesional', true),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'Certificado médico, si un integrante del grupo familiar tiene una enfermedad grave', false),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Formulario de postulación Beca Profesionales del Futuro', true),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Fotocopia de la cédula de identidad vigente', true),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Certificado de alumno regular emitido en marzo, con código de verificación', true),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Cartola del Registro Social de Hogares', true),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Concentración de notas de enseñanza media, si postulas por primera vez', false),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Certificado del DEMRE con el puntaje PAES, si postulas por primera vez', false),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'Certificado o concentración de notas del año anterior, si renuevas', false),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Formulario de postulación (anexo 1)', true),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Declaración jurada simple (anexo 2)', true),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Fotocopia de la cédula de identidad vigente por ambos lados', true),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Cartola vigente del Registro Social de Hogares', true),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Certificado de alumno regular del año', true),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Certificado de notas del semestre anterior, o de cuarto medio si entras a primer año', true),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Certificado de calidad indígena de la Conadi, si corresponde', false),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Credencial de discapacidad, si corresponde', false),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'Certificado de nacionalización o de extranjería, si corresponde', false),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Fotocopia de la cédula de identidad', true),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Certificado de notas de cuarto medio o del último año cursado', true),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Certificado de alumno regular (no sirve el de matrícula)', true),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Certificado de estudios de hijos o hermanos del mismo domicilio', false),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Certificados médicos o credencial de discapacidad, si corresponde', false),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'Acta de tribunal, si corresponde', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Cédula de identidad vigente por ambos lados', true),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Registro Social de Hogares de Quilicura, con al menos 6 meses de antigüedad', true),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Certificado o concentración de notas del año anterior o último año cursado', true),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Certificado de alumno regular del año', true),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Certificado de cotizaciones de los últimos 12 meses, o de no afiliación, de cada mayor de 18 años que no sea pensionado', true),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Comprobante del DEMRE, si obtuviste 1.000 puntos en una prueba de acceso', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Últimas 12 cotizaciones de Fonasa o colilla de pensión, si hay jubilados o pensionados', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Carpeta tributaria del SII, si hay trabajadores independientes', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Declaración jurada simple de ingresos, si no hay registros en AFP o SII', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Certificado médico de hasta 6 meses, si alguien tiene una enfermedad catastrófica', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Credencial de discapacidad o resolución del COMPIN, si corresponde', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Certificado de alumno regular de otros integrantes que estudian', false),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'Declaración jurada simple de parentesco, si tienes familiares en la municipalidad', false),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Ficha de postulación firmada', true),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Certificado de alumno regular del año', true),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Informe de notas', true),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Certificado del Registro Social de Hogares', true),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'Fotocopia de la CuentaRUT del beneficiario', true),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Fotocopia de la cédula de identidad', true),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Comprobante de matrícula o certificado de alumno regular', true),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Certificados de notas o licenciatura que acrediten estudios en la comuna de Cisnes', true),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Declaración de cuenta bancaria, idealmente CuentaRUT', true),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Concentración de notas de 1.º a 4.º medio, si egresaste de enseñanza media', false),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Certificado de notas del año anterior, si ya cursas educación superior', false),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'Certificado de práctica con su duración, si estás en práctica', false),
  ('3126eeb8-2974-534d-98f3-7dec0218bb91', 'Certificado de nacimiento, libreta de matrimonio o acuerdo de unión civil que acredite el parentesco con tus hermanos matriculados en la UCSC', true),
  ('bbe1f014-7f56-5f24-b872-b38e1d5d933d', 'Certificado de nacimiento, libreta de matrimonio o acuerdo de unión civil que acredite el parentesco con el exalumno', true),
  ('9ffca78e-444d-52a1-b0dc-63ae061c37a5', 'Cédula de identidad, si tu carrera entrega licenciatura', false),
  ('9ffca78e-444d-52a1-b0dc-63ae061c37a5', 'Certificado de residencia definitiva, si tu carrera entrega licenciatura', false),
  ('9ffca78e-444d-52a1-b0dc-63ae061c37a5', 'Licencia de enseñanza media reconocida por el Mineduc, si tu carrera entrega licenciatura', false),
  ('d86d3ce4-73e1-574d-88e1-02bb57a254d5', 'Contrato de trabajo indefinido', true),
  ('6a853602-9147-56ed-98fb-bd38c6df2f94', 'Certificado de residencia, si tu carrera entrega licenciatura', false),
  ('638a4c98-7054-5374-9d69-87b263efee02', 'Currículum o carta de presentación con tu trayectoria', true),
  ('638a4c98-7054-5374-9d69-87b263efee02', 'Documentos que respalden tu participación en comunicaciones', true),
  ('45c238ef-4b0d-553f-9751-e151257f1a0b', 'Currículum o carta de presentación con tu trayectoria', true),
  ('45c238ef-4b0d-553f-9751-e151257f1a0b', 'Diploma, premio u otro documento que respalde tu trayectoria', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Comprobante de postulación del portal', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Cartola del Registro Social de Hogares', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Documento de identificación de todos los integrantes del grupo familiar', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Certificado de residencia: junta de vecinos, contrato de arriendo o comunidad indígena', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Certificado de cotizaciones de AFP del año de cada mayor de 18 años', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Carpeta tributaria de cada mayor de 18 años', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Documentos de ingresos del grupo familiar', true),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Informe socioeconómico, si corresponde', false),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Liquidaciones de sueldo del año, si hay trabajadores dependientes', false),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Colilla de pago de pensión, si hay pensionados', false),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Respaldo de la pensión de alimentos, si corresponde', false),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Declaración de gastos del Mineduc, si corresponde', false),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Certificado de alumno regular de otros integrantes que estudian', false),
  ('30c7abf9-fb29-5daf-81c6-05e54a74133a', 'Certificado de defunción, médico o de discapacidad, si corresponde', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Comprobante de postulación del portal', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Cartola del Registro Social de Hogares', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Documento de identificación de todos los integrantes del grupo familiar', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Certificado de residencia: junta de vecinos, contrato de arriendo o comunidad indígena', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Certificado de cotizaciones de AFP del año de cada mayor de 18 años', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Carpeta tributaria de cada mayor de 18 años', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Documentos de ingresos del grupo familiar', true),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Informe socioeconómico, si corresponde', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Liquidaciones de sueldo del año, si hay trabajadores dependientes', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Colilla de pago de pensión, si hay pensionados', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Respaldo de la pensión de alimentos, si corresponde', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Declaración de gastos del Mineduc, si corresponde', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Certificado de alumno regular de otros integrantes que estudian', false),
  ('8ac358a5-032b-5e92-93bc-318a01dbecd7', 'Certificado de defunción, médico o de discapacidad, si corresponde', false),
  ('567a0de9-a06e-5eb3-a542-9053faabea73', 'Certificado actualizado de la institución, empresa, colegio profesional o servicio de bienestar que indique la calidad de funcionario, trabajador o socio', true),
  ('567a0de9-a06e-5eb3-a542-9053faabea73', 'Certificado de nacimiento, libreta de matrimonio o acuerdo de unión civil que acredite el parentesco con el funcionario, trabajador o socio', true),
  ('567a0de9-a06e-5eb3-a542-9053faabea73', 'Comprobante de pensión o jubilación, si el funcionario está jubilado o pensionado', false);
UPDATE f33 SET larga = replace(larga, chr(13), '');
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN f33 x USING (public_id) WHERE b.estado_activa AND md5(b.nombre || '|' || coalesce(b.descripcion_larga, '')) = x.md5_antes;
  IF n <> 33 THEN RAISE EXCEPTION 'Guardia de textos: % de 33. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) WHERE b.public_id IN (SELECT public_id FROM d33);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % en estas fichas. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día el contador de id si va atrasado; nunca lo retrocede.
SELECT setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq')));
CREATE TABLE becas_corregidas_lote33_20261223 AS SELECT b.public_id, b.version, b.nombre, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial FROM becas b JOIN f33 USING (public_id);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url FROM f33 x WHERE b.public_id = x.public_id;
CREATE TABLE requisitos_respaldo_lote33_20261223 AS SELECT r.id_requisito, r.rsh_maximo_porcentaje FROM requisitos_perfil r JOIN becas b USING (id_beca) WHERE b.public_id = 'bc110abe-9d75-4a65-b6de-82eef4db4c12';
UPDATE requisitos_perfil SET rsh_maximo_porcentaje = 60 WHERE rsh_maximo_porcentaje IS NULL AND id_requisito IN (SELECT id_requisito FROM requisitos_respaldo_lote33_20261223);
CREATE TABLE documentos_agregados_lote33_20261223 (id_documento bigint PRIMARY KEY);
WITH nuevos AS (
  INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
  SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d33 d JOIN becas b USING (public_id) RETURNING id_documento)
INSERT INTO documentos_agregados_lote33_20261223 SELECT id_documento FROM nuevos;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM documentos_agregados_lote33_20261223;
  IF n <> 114 THEN RAISE EXCEPTION 'Guardia final: % de 114 documentos. No se cambia nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_corregidas_lote33_20261223) AS fichas, (SELECT count(*) FROM documentos_agregados_lote33_20261223) AS documentos, (SELECT count(*) FROM becas) AS total;
ROLLBACK;
