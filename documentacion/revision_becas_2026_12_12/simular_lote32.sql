-- SIMULACRO (termina en ROLLBACK).
-- Lote 32 · Agrega 105 documentos a 22 becas activas de universidades e IACC que no mostraban la lista, y corrige el monto de 2 becas de la U. de Chile. No agrega ni quita fichas.
-- Pedido por Benja el 23/12/2026 («publica el PR 58 en producción y continua»).
-- Fuente de cada ficha: documentos_lote32.csv. Requiere el lote 31 y un pg_dump previo.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_corregidas_lote31_20261223') IS NULL THEN RAISE EXCEPTION 'Falta el lote 31. No se cambia nada.'; END IF;
  IF to_regclass('public.becas_corregidas_lote32_20261223') IS NOT NULL THEN RAISE EXCEPTION 'El lote 32 ya fue aplicado.'; END IF;
END $g$;
CREATE TEMP TABLE f32 (public_id uuid PRIMARY KEY, nombre text, corta text, larga text, monto text, url text, md5_antes text) ON COMMIT DROP;
INSERT INTO f32 VALUES
  ('223844c4-9dcc-4e50-b350-a4f5d0a757cf', 'Beca Deportiva UCSH', 'Hasta 100% del arancel anual o proporción evaluada.', 'BENEFICIO: Hasta 100% del arancel anual o proporción evaluada.
REQUISITOS PRINCIPALES: Ingreso o regular de pregrado; Destacado en disciplina con selección DAE UCSH.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Hasta 100% del arancel anual o proporción evaluada.', 'https://admisionucsh.cl/becas-y-beneficios/', 'bb77c6dcdb4d8dc3476d95ec13fb52d7'),
  ('f34f34e9-bb29-47a7-8dfb-6c1c470da438', 'Beca Excelencia Académica ULagos', 'Exención total o parcial del arancel anual; cubre titulación para egreso de carrera con promedio mínimo 6,0.', 'BENEFICIO: Exención total o parcial del arancel anual; cubre titulación para egreso de carrera con promedio mínimo 6,0.
REQUISITOS PRINCIPALES: Mérito académico y vulnerabilidad; RSH hasta 90% dentro de becas de pertinencia social; Primer año: egreso de media dentro de los dos años anteriores; También contempla cursos superiores.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Exención total o parcial del arancel anual; cubre titulación para egreso de carrera con promedio mínimo 6,0.', 'https://acceso.mineduc.cl/wp-content/uploads/2025/11/SERV-Y-BENEF-2026-181125.pdf', '479acabadf2dc235f299695d151d05a2'),
  ('f761a86e-2e8e-4a5f-80b2-0212c05522d6', 'Beca Convenios UVM', 'Descuento de 15% o 20% del arancel anual según el convenio.', 'BENEFICIO: 15% del arancel anual para cajas de compensación, FACh, Aviación, Ejército, liceos y municipalidades en convenio; 20% para Armada y PDI.
REQUISITOS PRINCIPALES: Pertenecer a una institución en convenio con la universidad. En las cajas de compensación también sirve si el afiliado es el padre, la madre o el tutor económico.
LÍMITES: El descuento por cajas no se aplica en Obstetricia, Enfermería, Tecnología Médica ni Entrenador Deportivo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', '15% del arancel anual para cajas de compensación, FACh, Aviación, Ejército, liceos y municipalidades en convenio; 20% para Armada y PDI.', 'https://acceso.mineduc.cl/wp-content/uploads/2025/11/SERV-Y-BENEF-2026-181125.pdf', '5459c8385ce905c1e2569a0f7d0eaf8a'),
  ('67d2f98e-63b9-55de-af94-ecda5b6028d2', 'Beca de Residencia Puerto Montt UACh', 'Aporte para el arriendo en la sede Puerto Montt; la fuente no publica el monto.', 'BENEFICIO: Aporte para el arriendo en la sede Puerto Montt; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estar hasta el 40% del Registro Social de Hogares; Residir en una comuna distinta de Puerto Montt.
LÍMITES: Cupos limitados. No se combina con becas de mantención de Junaeb.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Aporte para el arriendo en la sede Puerto Montt; la fuente no publica el monto.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', 'c57dbd9288b55bcc4f1e14082dfa102b'),
  ('f3d44811-6f10-5901-89a6-bfd381707b17', 'Beca Trabajador Vespertino UCSH', '20% del arancel anual.', 'BENEFICIO: 20% del arancel anual.
REQUISITOS PRINCIPALES: Postular a un pregrado vespertino; Acreditar que trabajas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '20% del arancel anual.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '3d55d10496b79f9899f4b20f4624f239'),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Beca de Alimentación USM', 'Almuerzo, cena o ambos, gratis en los casinos de la universidad.', 'BENEFICIO: Almuerzo, cena o ambos, gratis en los casinos de la universidad.
REQUISITOS PRINCIPALES: Pertenecer a los primeros deciles socioeconómicos; No tener la Beca BAES de Junaeb.
LÍMITES: También se entrega por mérito académico, deportivo, cultural o de participación a quienes representan a la universidad.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Almuerzo, cena o ambos, gratis en los casinos de la universidad.', 'https://rree.usm.cl/atencion-social-beneficios/beneficios-usm/', '6e6cede108f35588b7924291e9985ecc'),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Beca de Mantención Federico Santa María', 'Aporte mensual en dinero, de abril a diciembre; la fuente no publica el monto.', 'BENEFICIO: Aporte mensual en dinero, de abril a diciembre; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiar un pregrado diurno con gratuidad vigente; Tener alto rendimiento académico.
LÍMITES: Se postula cada año.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Aporte mensual en dinero, de abril a diciembre; la fuente no publica el monto.', 'https://rree.usm.cl/atencion-social-beneficios/beneficios-usm/', '3d4e7468e5c6b70980eccecb716e7d3d'),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Beca de Residencia USM', 'Aporte mensual para hospedaje o para traslado, según la distancia; la fuente no publica el monto.', 'BENEFICIO: Aporte mensual para hospedaje o para traslado, según la distancia; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Hospedaje: venir de una zona muy distante y necesitar cambiar de domicilio para estudiar; Traslado: venir de una zona relativamente distante y viajar todos los días.
LÍMITES: No se pueden recibir las dos modalidades a la vez.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Aporte mensual para hospedaje o para traslado, según la distancia; la fuente no publica el monto.', 'https://rree.usm.cl/atencion-social-beneficios/beneficios-usm/', 'ef5a0dae54222498eb24b3ddfb1afc1e'),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Beca para Estudiantes Padres y Madres USM', 'Aporte mensual en dinero; la fuente no publica el monto.', 'BENEFICIO: Aporte mensual en dinero; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Pertenecer a los primeros deciles socioeconómicos; Tener hijas o hijos en edad preescolar.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Aporte mensual en dinero; la fuente no publica el monto.', 'https://rree.usm.cl/atencion-social-beneficios/beneficios-usm/', 'f8c4d7063c93d560cdf5ddad5b9761b0'),
  ('f0bbb11c-dd95-5ffd-9565-6a47ff97e52e', 'Beca Alumni UVM', '25% del arancel anual.', 'BENEFICIO: 25% del arancel anual.
REQUISITOS PRINCIPALES: Ser titulado de una carrera técnica o profesional de la Universidad Viña del Mar; Ingresar a una nueva carrera.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '25% del arancel anual.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', 'f069637a227d4e97ca6e28f6f861eba1'),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Beca de Apoyo Parental UChile', '$80.000 al mes en 10 cuotas, de marzo a diciembre.', 'BENEFICIO: $80.000 al mes en 10 cuotas, de marzo a diciembre.
REQUISITOS PRINCIPALES: Ser madre o padre con situación económica deficitaria; Tener hijas o hijos de 6 a 12 años con una enfermedad crónica o permanente, o en situación de discapacidad, que genere gastos mensuales que la familia no puede cubrir.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', '$80.000 al mes en 10 cuotas, de marzo a diciembre.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', 'bd49a93d89e4cda84bc3f18d981118a2'),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Beca de Apoyo Preescolar UChile', 'Al mes, en 10 cuotas de marzo a diciembre: $80.000 por niños de hasta 2 años 11 meses y $70.000 de 3 a 5 años 11 meses.', 'BENEFICIO: Al mes, en 10 cuotas de marzo a diciembre: $80.000 por niños de hasta 2 años 11 meses y $70.000 de 3 a 5 años 11 meses.
REQUISITOS PRINCIPALES: Ser madre o padre con hijas o hijos en edad preescolar; Necesitar apoyo para solventar su cuidado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Al mes, en 10 cuotas de marzo a diciembre: $80.000 por niños de hasta 2 años 11 meses y $70.000 de 3 a 5 años 11 meses.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', 'f67396d9e7cd430588c38b6c271ffe8e'),
  ('e5cf8e4e-1fda-5bdc-96d7-644dba5bb7ed', 'Beca Deportiva UdeC', 'Exención total o parcial del arancel y de la matrícula. Puede incluir residencia si vienes de otra ciudad y alimentación si tu situación lo amerita.', 'BENEFICIO: Exención total o parcial del arancel y de la matrícula. Puede incluir residencia si vienes de otra ciudad y alimentación si tu situación lo amerita.
REQUISITOS PRINCIPALES: Ser postulante o estudiante de la universidad; Aprobar la evaluación de méritos y condiciones deportivas; Haber sido seleccionado regional o equivalente (Concepción), o haber participado en instancias regionales (Chillán y Los Ángeles), en los últimos 2 años; Tener salud compatible con la práctica de tu deporte.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Exención total o parcial del arancel y de la matrícula. Puede incluir residencia si vienes de otra ciudad y alimentación si tu situación lo amerita.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '74d2eb914c2c06d6dc2d1978ab769943'),
  ('60d1e3a8-e353-5f48-834d-e164d7bb23b8', 'Beca de Alimentación DISE UdeC', 'Almuerzo de lunes a viernes en el casino universitario.', 'BENEFICIO: Almuerzo de lunes a viernes en el casino universitario.
REQUISITOS PRINCIPALES: Acreditar una situación socioeconómica que amerite el beneficio; En primer año, promedio de enseñanza media de 5,5 o más; En cursos superiores, haber aprobado el 60% de las asignaturas del año anterior.
LÍMITES: Los cupos dependen de la disponibilidad de cada mes.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Almuerzo de lunes a viernes en el casino universitario.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', 'ea29c1ee6059da1615d0ddc333c15ddb'),
  ('c9bacebd-17c3-5576-a3fe-05c33f53f7a5', 'Beca Arte y Cultura Osvaldo Thiers ULagos', 'Exención total o parcial del arancel anual.', 'BENEFICIO: Exención total o parcial del arancel anual.
REQUISITOS PRINCIPALES: Tener talento artístico y participación destacada a nivel regional, nacional o internacional; Ingresar a primer año dentro de los dos años siguientes al egreso de enseñanza media, o cursar un año superior; Estar hasta el 90% del Registro Social de Hogares.
LÍMITES: Dura lo que dura la carrera, con una extensión máxima de un año en carreras profesionales y un semestre en técnicas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Exención total o parcial del arancel anual.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '307f7ff4c78e5b16b52bd3950e3d186a'),
  ('7db81556-9006-5daf-9f53-7187320447f9', 'Beca Deportiva Héctor Neira ULagos', 'Exención total o parcial del arancel anual.', 'BENEFICIO: Exención total o parcial del arancel anual.
REQUISITOS PRINCIPALES: Tener una participación deportiva destacada a nivel regional, nacional o internacional; Ingresar a primer año dentro de los dos años siguientes al egreso de enseñanza media, o cursar un año superior; Estar hasta el 90% del Registro Social de Hogares.
LÍMITES: Dura lo que dura la carrera, con una extensión máxima de un año en carreras profesionales y un semestre en técnicas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Exención total o parcial del arancel anual.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '297530cdcd8cd20f71af9736e70e1c4f'),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Beca Padres y Madres ULagos', 'Aporte en dinero que no se devuelve; la fuente no publica el monto.', 'BENEFICIO: Aporte en dinero que no se devuelve; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Tener hijas o hijos; Estar en una situación socioeconómica deficitaria.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Aporte en dinero que no se devuelve; la fuente no publica el monto.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '97a19d8dc02958b49d4c9909242b0476'),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Beca de Hospedaje ULagos', 'Dinero para gastos de hospedaje; la fuente no publica el monto.', 'BENEFICIO: Dinero para gastos de hospedaje; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Venir de una zona distinta de tu campus o sede; Tener mérito académico y vulnerabilidad económica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Dinero para gastos de hospedaje; la fuente no publica el monto.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', 'f72858e07c04b4eb33e941c6088bf0c2'),
  ('96537ad5-8c13-524a-8a48-dcad8183395e', 'Beca Estudiantes en Situación de Discapacidad USACH', 'Cobertura total o parcial del arancel.', 'BENEFICIO: Cobertura total o parcial del arancel.
REQUISITOS PRINCIPALES: Tener una discapacidad; Cumplir las condiciones académicas y socioeconómicas de las bases.
LÍMITES: La asignación y la continuidad dependen de las bases de cada proceso.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf (sección de la universidad, revisada el 22/12/2026).', 'Cobertura total o parcial del arancel.', 'https://demre.cl/publicaciones/pdf/2027-26-11-19-servicios-y-beneficios-universitarios.pdf', '814433ec58276c8f27b5b8cd20de6b56'),
  ('4ade0b25-5efc-5763-b951-7d540fe335f9', 'Beca Cuidadores IACC', '30% del arancel.', 'BENEFICIO: 30% del arancel.
REQUISITOS PRINCIPALES: Matricularte por primera vez en el instituto; Tener hijas o hijos de hasta 7 años, o ser cuidador principal con la credencial del Registro Social de Hogares.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '30% del arancel.', 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', '4cbd2431ce7a22394a6238c0302911f6'),
  ('8eb66cf8-fa05-5861-917d-82a96836273c', 'Beca Mujer en la Minería IACC', '25% del arancel.', 'BENEFICIO: 25% del arancel.
REQUISITOS PRINCIPALES: Ser mujer; Trabajar en minería, o estudiar Ingeniería en Minas o Técnico en Procesos Mineros.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel.', 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', '9153ed99ab069bdd10e580cb4585313d'),
  ('c7933e56-fe59-5cd7-90ef-876189d373bc', 'Beca Mujeres de Excelencia IACC', '25% del arancel con promedio de 5,95 a 6,35, y 30% con 6,45 a 7,0.', 'BENEFICIO: 25% del arancel con promedio de 5,95 a 6,35, y 30% con 6,45 a 7,0.
REQUISITOS PRINCIPALES: Ser mujer; Tener ese promedio en la enseñanza media o en un título de educación superior.
LÍMITES: Para renovar el beneficio completo hay que aprobar 70% o más de las asignaturas; con 50% a 69% se renueva la mitad y con menos se pierde. Se aplica una sola beca por contrato, la de mayor beneficio, y se suma al descuento por forma de pago. Consultas en financiamientoestudiantil@iacc.cl.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.
FUENTE OFICIAL: https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/ (revisada el 23/12/2026).', '25% del arancel con promedio de 5,95 a 6,35, y 30% con 6,45 a 7,0.', 'https://www.iacc.cl/becas-y-financiamiento/becas-y-beneficios/', '2bc4dbd76555af287023557657db44bc');
CREATE TEMP TABLE d32 (public_id uuid, documento text, obligatorio boolean) ON COMMIT DROP;
INSERT INTO d32 VALUES
  ('223844c4-9dcc-4e50-b350-a4f5d0a757cf', 'Formulario de postulación de la Dirección de Asuntos Estudiantiles', true),
  ('223844c4-9dcc-4e50-b350-a4f5d0a757cf', 'Certificado o carta con firma y timbre de la federación o asociación de tu deporte', true),
  ('223844c4-9dcc-4e50-b350-a4f5d0a757cf', 'Certificado médico de salud compatible con la actividad física', true),
  ('223844c4-9dcc-4e50-b350-a4f5d0a757cf', 'Carta de compromiso UCSH firmada', true),
  ('f34f34e9-bb29-47a7-8dfb-6c1c470da438', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('f34f34e9-bb29-47a7-8dfb-6c1c470da438', 'Certificado del Registro Social de Hogares del mes en que postulas', true),
  ('f34f34e9-bb29-47a7-8dfb-6c1c470da438', 'Cédula de identidad vigente por ambos lados', true),
  ('f761a86e-2e8e-4a5f-80b2-0212c05522d6', 'Certificado emitido por la institución en convenio', true),
  ('f761a86e-2e8e-4a5f-80b2-0212c05522d6', 'Licencia de enseñanza media, si egresaste de un liceo en convenio', false),
  ('f761a86e-2e8e-4a5f-80b2-0212c05522d6', 'Certificado de título, si vienes de un instituto o CFT en convenio', false),
  ('67d2f98e-63b9-55de-af94-ecda5b6028d2', 'Contrato de arriendo, o declaración simple en formato UACh con cédula del arrendador y boleta de servicio básico', true),
  ('67d2f98e-63b9-55de-af94-ecda5b6028d2', 'Comprobante de pago del arriendo o pensión de febrero o marzo', true),
  ('67d2f98e-63b9-55de-af94-ecda5b6028d2', 'Cartola del Registro Social de Hogares actualizada', true),
  ('f3d44811-6f10-5901-89a6-bfd381707b17', 'Certificado histórico de AFP que acredite 2 años o más de experiencia laboral', false),
  ('f3d44811-6f10-5901-89a6-bfd381707b17', 'Certificado anual de honorarios del SII de los 2 últimos años, si trabajas a honorarios', false),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Cartola del Registro Social de Hogares, de no más de 3 meses', true),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Certificado de residencia en formato USM', true),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Declaración de gastos mensuales en formato USM, con 3 boletas del último mes', true),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Liquidaciones de sueldo de los últimos 3 meses y cotizaciones de AFP de los últimos 12, si hay trabajadores dependientes', false),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Última colilla de pago de pensión, si hay pensionados', false),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Carpeta tributaria para solicitar créditos (SII), si hay ingresos formales o independientes', false),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Declaración jurada simple de ingresos en formato USM, si hay ingresos informales o adultos sin trabajo', false),
  ('ec0a7f9c-8fb1-529e-a051-b206ebe56284', 'Respaldo de la pensión de alimentos, si el padre o la madre no vive en el hogar', false),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Cartola del Registro Social de Hogares, de no más de 3 meses', true),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Certificado de residencia en formato USM', true),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Declaración de gastos mensuales en formato USM, con 3 boletas del último mes', true),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Liquidaciones de sueldo de los últimos 3 meses y cotizaciones de AFP de los últimos 12, si hay trabajadores dependientes', false),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Última colilla de pago de pensión, si hay pensionados', false),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Carpeta tributaria para solicitar créditos (SII), si hay ingresos formales o independientes', false),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Declaración jurada simple de ingresos en formato USM, si hay ingresos informales o adultos sin trabajo', false),
  ('b0efc5de-11a9-5530-bb78-21972eec9147', 'Respaldo de la pensión de alimentos, si el padre o la madre no vive en el hogar', false),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Cartola del Registro Social de Hogares, de no más de 3 meses', true),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Certificado de residencia en formato USM', true),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Declaración de gastos mensuales en formato USM, con 3 boletas del último mes', true),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Liquidaciones de sueldo de los últimos 3 meses y cotizaciones de AFP de los últimos 12, si hay trabajadores dependientes', false),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Última colilla de pago de pensión, si hay pensionados', false),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Carpeta tributaria para solicitar créditos (SII), si hay ingresos formales o independientes', false),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Declaración jurada simple de ingresos en formato USM, si hay ingresos informales o adultos sin trabajo', false),
  ('63ac1019-9009-5434-96dd-14553aaf5a14', 'Respaldo de la pensión de alimentos, si el padre o la madre no vive en el hogar', false),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Cartola del Registro Social de Hogares, de no más de 3 meses', true),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Certificado de residencia en formato USM', true),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Declaración de gastos mensuales en formato USM, con 3 boletas del último mes', true),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Certificado de nacimiento de tu hija o hijo con filiación', true),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Liquidaciones de sueldo de los últimos 3 meses y cotizaciones de AFP de los últimos 12, si hay trabajadores dependientes', false),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Última colilla de pago de pensión, si hay pensionados', false),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Carpeta tributaria para solicitar créditos (SII), si hay ingresos formales o independientes', false),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Declaración jurada simple de ingresos en formato USM, si hay ingresos informales o adultos sin trabajo', false),
  ('f06539f6-682f-53fe-9a25-9541cef01278', 'Respaldo de la pensión de alimentos, si el padre o la madre no vive en el hogar', false),
  ('f0bbb11c-dd95-5ffd-9565-6a47ff97e52e', 'Certificado de título de la Universidad Viña del Mar', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Comprobante de postulación a beneficios (FOCES)', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Documentos de la acreditación socioeconómica que pide la universidad', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Certificado de nacimiento de tu hija o hijo', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Formulario de datos bancarios con una cuenta a tu nombre', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Certificado o informe médico de tu hija o hijo', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Certificado de gastos médicos', true),
  ('66569010-5b58-573c-a28b-4300c0d6ada1', 'Antecedentes médicos que certifiquen la discapacidad, si corresponde', false),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Comprobante de postulación a beneficios (FOCES)', true),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Documentos de la acreditación socioeconómica que pide la universidad', true),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Certificado de nacimiento de tu hija o hijo', true),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Formulario de datos bancarios con una cuenta a tu nombre', true),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Comprobante de matrícula o mensualidad de marzo, si pagas sala cuna, jardín o colegio', false),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Declaración simple de cuidado infantil o contrato, si pagas a una persona cuidadora', false),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Cédula de identidad y comprobante de domicilio de la persona cuidadora', false),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Comprobante de pago del furgón escolar, si lo usas', false),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Minuta indicada por el médico y diagnóstico, si hay gastos de alimentación especial', false),
  ('142f8731-1fc4-5f91-99e6-94e610652b28', 'Certificado médico y de gastos médicos, si hay gastos permanentes en salud', false),
  ('e5cf8e4e-1fda-5bdc-96d7-644dba5bb7ed', 'Formulario de postulación a Beca Deportiva', true),
  ('e5cf8e4e-1fda-5bdc-96d7-644dba5bb7ed', 'Currículum deportivo', true),
  ('e5cf8e4e-1fda-5bdc-96d7-644dba5bb7ed', 'Certificado médico', true),
  ('60d1e3a8-e353-5f48-834d-e164d7bb23b8', 'Formulario de postulación, que se pide a bienestar@udec.cl', true),
  ('c9bacebd-17c3-5576-a3fe-05c33f53f7a5', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('c9bacebd-17c3-5576-a3fe-05c33f53f7a5', 'Certificado del Registro Social de Hogares del mes en que postulas', true),
  ('c9bacebd-17c3-5576-a3fe-05c33f53f7a5', 'Cédula de identidad vigente por ambos lados', true),
  ('c9bacebd-17c3-5576-a3fe-05c33f53f7a5', 'Currículum y certificado de tus habilidades artísticas', true),
  ('7db81556-9006-5daf-9f53-7187320447f9', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('7db81556-9006-5daf-9f53-7187320447f9', 'Certificado del Registro Social de Hogares del mes en que postulas', true),
  ('7db81556-9006-5daf-9f53-7187320447f9', 'Cédula de identidad vigente por ambos lados', true),
  ('7db81556-9006-5daf-9f53-7187320447f9', 'Currículum deportivo y certificado de tus habilidades deportivas', true),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Certificado del Registro Social de Hogares vigente donde figure la niña o el niño a tu cuidado', true),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Cédula de identidad vigente por ambos lados', true),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Certificado de nacimiento de tu hija o hijo, de hasta 6 años, con el nombre de los padres', true),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Boletín de notas del primer y segundo semestre, si eres de curso superior', false),
  ('c841c1df-3b78-5129-94a6-2181f57aee47', 'Boletín de notas del primer semestre, si cursas primer año de una carrera técnica', false),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Certificado del Registro Social de Hogares del mes en que postulas', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Cédula de identidad vigente por ambos lados', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Solicitud de postulación en línea a las becas de mantención', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Certificado de residencia en formato ULagos o de junta de vecinos', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Declaración de uso del beneficio en formato ULagos', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Cédula de identidad del arrendador por ambos lados', true),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Boletín de notas del último semestre, si eres de curso superior', false),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Concentración de notas de enseñanza media, si eres de primer año', false),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Concentración de notas históricas, si vienes de otra institución', false),
  ('4d3322fb-42b2-5ce1-a3f7-fac0a51757da', 'Certificado de la institución con la estadía y el valor mensual, si vives en una fundación', false),
  ('96537ad5-8c13-524a-8a48-dcad8183395e', 'Formulario de postulación en becas.usachatiende.cl', true),
  ('96537ad5-8c13-524a-8a48-dcad8183395e', 'Certificado de discapacidad vigente del Registro Civil, o certificado de la COMPIN', true),
  ('96537ad5-8c13-524a-8a48-dcad8183395e', 'Respaldo de la situación socioeconómica del grupo familiar y de los gastos asociados a la discapacidad', true),
  ('96537ad5-8c13-524a-8a48-dcad8183395e', 'Comprobante de pago, si tienes pensión de discapacidad', false),
  ('4ade0b25-5efc-5763-b951-7d540fe335f9', 'Certificado de nacimiento de tu hija o hijo de hasta 7 años', false),
  ('4ade0b25-5efc-5763-b951-7d540fe335f9', 'Credencial del Registro Social de Hogares, si eres cuidador principal', false),
  ('8eb66cf8-fa05-5861-917d-82a96836273c', 'Certificado laboral de una empresa minera', false),
  ('8eb66cf8-fa05-5861-917d-82a96836273c', 'Contrato de trabajo o liquidación de sueldo, con cotizaciones de AFP de máximo 10 días', false),
  ('c7933e56-fe59-5cd7-90ef-876189d373bc', 'Concentración de notas de enseñanza media, original o fotocopia legalizada', false),
  ('c7933e56-fe59-5cd7-90ef-876189d373bc', 'Certificado de título, si postulas con tu nota de estudios superiores', false);
-- Los lotes 30 y 31 entraron con saltos de línea de Windows (CRLF). Se dejan todos en LF antes de la guardia; el texto visible no cambia.
UPDATE f32 SET larga = replace(larga, chr(13), '');
CREATE TABLE becas_saltos_lote32_20261223 AS SELECT public_id, descripcion_larga FROM becas WHERE strpos(descripcion_larga, chr(13)) > 0;
UPDATE becas SET version = version + 1, descripcion_larga = replace(descripcion_larga, chr(13), '') WHERE strpos(descripcion_larga, chr(13)) > 0;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM becas b JOIN f32 x USING (public_id) WHERE b.estado_activa AND md5(b.nombre || '|' || coalesce(b.descripcion_larga, '')) = x.md5_antes;
  IF n <> 22 THEN RAISE EXCEPTION 'Guardia de textos: % de 22. No se cambia nada.', n; END IF;
  SELECT count(*) INTO n FROM documentos_requeridos JOIN becas b USING (id_beca) WHERE b.public_id IN (SELECT public_id FROM d32);
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % en estas fichas. No se cambia nada.', n; END IF;
END $g$;
-- Pone al día el contador de id si va atrasado; nunca lo retrocede.
SELECT setval('documentos_requeridos_id_documento_seq', greatest((SELECT max(id_documento) FROM documentos_requeridos), nextval('documentos_requeridos_id_documento_seq')));
CREATE TABLE becas_corregidas_lote32_20261223 AS SELECT b.public_id, b.version, b.nombre, b.descripcion_corta, b.descripcion_larga, b.monto_cobertura, b.url_oficial FROM becas b JOIN f32 USING (public_id);
UPDATE becas b SET version = b.version + 1, nombre = x.nombre, descripcion_corta = x.corta, descripcion_larga = x.larga, monto_cobertura = x.monto, url_oficial = x.url FROM f32 x WHERE b.public_id = x.public_id;
CREATE TABLE documentos_agregados_lote32_20261223 (id_documento bigint PRIMARY KEY);
WITH nuevos AS (
  INSERT INTO documentos_requeridos (id_documento, id_beca, nombre_documento, es_obligatorio)
  SELECT nextval('documentos_requeridos_id_documento_seq'), b.id_beca, d.documento, d.obligatorio FROM d32 d JOIN becas b USING (public_id) RETURNING id_documento)
INSERT INTO documentos_agregados_lote32_20261223 SELECT id_documento FROM nuevos;
DO $g$ DECLARE n integer; BEGIN
  SELECT count(*) INTO n FROM documentos_agregados_lote32_20261223;
  IF n <> 105 THEN RAISE EXCEPTION 'Guardia final: % de 105 documentos. No se cambia nada.', n; END IF;
END $g$;
SELECT (SELECT count(*) FROM becas_corregidas_lote32_20261223) AS fichas, (SELECT count(*) FROM documentos_agregados_lote32_20261223) AS documentos, (SELECT count(*) FROM becas) AS total, (SELECT count(*) FROM becas_saltos_lote32_20261223) AS saltos;
ROLLBACK;
