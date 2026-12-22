-- SIMULACRO (termina en ROLLBACK). Lote 24 · Revisión completa del catálogo: 19 becas reactivadas, 10 duplicadas o cerradas desactivadas, 331 fichas corregidas y 214 documentos nuevos.
-- Quita las notas internas de los textos visibles; el texto anterior queda en becas_respaldo_lote24_20261222.
-- Detalle por ficha: revision_lote24.csv. Requiere el lote 23. Para deshacer: revertir_lote24.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote23_20261222') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 23 (no existe becas_respaldo_lote23_20261222). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote24_20261222') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 24 ya fue aplicado (existe becas_respaldo_lote24_20261222).';
  END IF;
END $g$;

CREATE TEMP TABLE c24 (public_id uuid PRIMARY KEY, accion text, md5_previo text, quitar_fechas boolean, nombre text, url text, monto text, corta text, larga text, periodo text, inicio date, cierre date, rsh integer) ON COMMIT DROP;
INSERT INTO c24 VALUES
  ('01bfbc25-aaac-4c9b-b767-194e4508d3a8', 'reactivar', '0737fe87607c8dd144ca24631c64670a', false, 'Beca de Incentivo a la Enseñanza Superior San Joaquín', NULL, '$200.000 por beneficiario (valor 2026).', 'Aporte municipal de $200.000 para estudiantes de educación superior de San Joaquín (valor 2026).', 'BENEFICIO: $200.000 por beneficiario (valor 2026).
REQUISITOS PRINCIPALES: Tener Registro Social de Hogares en San Joaquín; cursar la primera carrera de educación superior, en jornada diurna, vespertina o en línea.
LÍMITES: No hay límite de edad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 16 al 22 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-16', '2026-03-22', NULL),
  ('042462f0-a8e9-4c40-80ea-1150b178668d', 'corregir', 'e931ce703e7cb17f6c641199e328315a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $250.000 anuales de libre disposición; dos cuotas semestrales o cuotas mensuales iguales.
REQUISITOS PRINCIPALES: Domicilio local; Matrícula reconocida por el Estado en pregrado o carrera conducente a título profesional; Vulnerabilidad familiar y promedio anual anterior 5,0; Preferencia por egresados de educación pública local.
LÍMITES: Incompatible con el Hogar Municipal Universitario; Beneficio para una carrera.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('0573fb91-8350-4e79-850c-322ffc876913', 'corregir', '19e29c0e9d37e3af5850c94e2c486bd2', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10%–50% del arancel anual; no matrícula; revisión académica semestral.
REQUISITOS PRINCIPALES: Pregrado regular desde nivel 200, dentro de duración formal, déficit socioeconómico, sin reprobadas en segundo semestre 2022 y primero 2023; Promedio mínimo de tabla por carrera; Sin título profesional previo salvo técnico.
LÍMITES: Incompatible con gratuidad, Vocación de Profesor y descuento por pérdida de gratuidad.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 5 al 19 de octubre. Las fechas del próximo proceso no están publicadas.', '2026-10-05', '2026-10-19', NULL),
  ('0714d240-79cc-4583-83cc-b5cff8246167', 'corregir', '92835d575210f0eecdff02fb459e842c', false, NULL, NULL, 'Total de $430.000 dentro de la Región Metropolitana o $560.000 fuera; dividido en dos cuotas semestrales.', 'Total de $430.000 dentro de la Región Metropolitana o $560.000 fuera; dividido en dos cuotas semestrales.', 'BENEFICIO: Total de $430.000 dentro de la Región Metropolitana o $560.000 fuera; dividido en dos cuotas semestrales.
REQUISITOS PRINCIPALES: Carrera técnica o profesional de al menos cuatro semestres; Promedio anual mínimo 5.5; RSH comunal entre 40 y 60; CuentaRUT.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('07ea6341-bf45-4a3d-b0dd-7335383d4ab0', 'corregir', '6efbb86386ff79d776552212953b38ad', false, NULL, NULL, 'Tarjeta para comprar alimentos, con crédito mensual. El monto se fija cada año.', 'Tarjeta precargada con apoyo económico para alimentación; la fuente no publica el monto.', 'BENEFICIO: Tarjeta precargada con apoyo económico para alimentación; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Pregrado profesional sin articulación y sin BAES; Postulación y evaluación socioeconómica institucional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'corregir', '5b9c351fd03a4dfdb395291f0c1a419f', false, NULL, NULL, 'Ayuda en dinero en dos cuotas; la fuente no publica el monto.', 'Ayuda en dinero en dos cuotas; la fuente no publica el monto.', 'BENEFICIO: Ayuda en dinero en dos cuotas; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Domicilio y RSH Mariquina; Carrera mínima cuatro semestres; Ingreso con cuarto medio 5,5; Superiores semestre II 2025 mínimo 4,5 y 75% de cátedras aprobadas.
LÍMITES: La segunda cuota exige ser alumno regular en septiembre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('089eced8-f950-45fa-bfeb-74c31952e6d4', 'corregir', '8194a7a573d3833bc3beaf05730954e5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Descuento porcentual por carrera, campus, dependencia escolar y puntaje; componente de matrícula para egresados subvencionados, municipales o SLE según tablas.
REQUISITOS PRINCIPALES: Egreso de media 2024 o 2025; Primera matrícula en primer semestre 2026, seleccionado por admisión centralizada y tramo de puntaje correspondiente.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('09536ef4-7a7c-4fcf-9ec6-7ac005f88353', 'corregir', 'b9e8884003137d3fa899b7f7821a64fe', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel completo de primer año.
REQUISITOS PRINCIPALES: Distinción MINEDUC a trayectoria; Egreso del año previo.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('0ae3b7e4-d5e4-463d-bc04-89aaa0f8fc4b', 'corregir', 'ead3f44f0f442871d9ebd308aef415f7', false, NULL, NULL, 'Aporte único de libre disposición de $200.000.', 'Aporte único de libre disposición de $200.000.', 'BENEFICIO: Aporte único de libre disposición de $200.000.
REQUISITOS PRINCIPALES: Primer ingreso a universidad, instituto o CFT; Residencia comunal y condiciones socioeconómicas acreditadas.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('0c372274-cdc0-498c-bf75-13bf07c0c9f2', 'corregir', 'd15c8db34ad0f682544cab3de981b574', false, NULL, NULL, 'Hasta 25% del saldo del arancel después de las ayudas del Estado, según carrera y puntaje PAES.', 'Hasta 25% del saldo del arancel después de las ayudas del Estado, según carrera y puntaje PAES.', 'BENEFICIO: Hasta 25% del saldo del arancel después de las ayudas del Estado, según carrera y puntaje PAES.
REQUISITOS PRINCIPALES: Primer año; Promedio Competencia Lectora y M1 de selección suficiente según tabla; FUAS correcto en primer proceso 2026; Sin gratuidad; Renovación exige aprobar todas las asignaturas del año anterior salvo intercambio.
LÍMITES: El saldo adicional queda a cargo del estudiante.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'corregir', '719fc616431df2ef5d8e63b4e32760e8', false, NULL, NULL, 'Beca anual para gastos de materiales; vestuario y otras necesidades académicas; la fuente no publica el monto.', 'Beca anual para gastos de materiales; vestuario y otras necesidades académicas; la fuente no publica el monto.', 'BENEFICIO: Beca anual para gastos de materiales; vestuario y otras necesidades académicas; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Vecinos que inician estudios superiores en universidades o institutos; Atención y evaluación mediante entrevista social.
LÍMITES: Para volver a postular hay que rendir el beneficio anterior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('0dfe63d5-b147-45b6-9849-0cf42d5b3232', 'desactivar', '3c9aeff8cc32a5247eba540434e76198', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('0e0b0cdf-3bde-4890-b04b-01ee6b71d3e6', 'corregir', '8dd72b5cc8340b278662ff19c0f4fe0f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 15% del arancel anual en ambas modalidades.
REQUISITOS PRINCIPALES: Ser hijo, padre o madre de estudiante de carrera técnica superior o profesional AIEP.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('0f07eea8-ea42-451b-8b49-cdf6e72e29f4', 'reactivar', '25e8f1c127b2275f3c86bc155cc1f345', false, 'Beca de Incentivo a la Educación Superior Melipilla', NULL, '$200.000 en un pago único del primer semestre (valor 2026).', 'Aporte municipal único de $200.000 para estudiantes de educación superior de Melipilla (valor 2026).', 'BENEFICIO: $200.000 en un pago único del primer semestre (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de Melipilla; Registro Social de Hogares entre 40% y 80%; promedio 5,5 al salir de enseñanza media o 5,0 en educación superior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 16 de marzo al 17 de abril. Las fechas del próximo proceso no están publicadas.', '2026-03-16', '2026-04-17', 80),
  ('0f7fa1b8-a97b-4d3a-bdcb-e5453dd75eb2', 'corregir', '766c030048a8f691132e89237fe56638', false, NULL, NULL, 'Aporte de libre disposición; el monto depende de la evaluación socioeconómica y académica.', 'Aporte de libre disposición; monto determinada por evaluación socioeconómica y académica.', 'BENEFICIO: Aporte de libre disposición; monto determinada por evaluación socioeconómica y académica.
REQUISITOS PRINCIPALES: Alumno regular en institución reconocida; Carrera de al menos cuatro semestres; RSH de Santo Domingo y entrevista social obligatoria; Un postulante por familia; No capacitación ni práctica profesional; Disposición al voluntariado requerido.
LÍMITES: No existe renovación automática.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('10cdc994-9b07-4f5f-994d-e269c935b2cf', 'corregir', 'ced5620c568106f2ff800ea65385621f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Ayuda parcial para gastos de residencia.
REQUISITOS PRINCIPALES: Necesidad socioeconómica evaluada institucionalmente; Residencia familiar distante que impide traslado diario.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 9 al 27 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-03-27', NULL),
  ('11561d59-e96a-41b2-ae65-1468a1288f39', 'corregir', 'f6c98a2a0a8551c7f2e182f2cb0c77d0', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte de libre disposición en dos cuotas anuales. La ficha diferencia $200.000 para egresados del Liceo Politécnico de Quintero y $150.000 para otros establecimientos.
REQUISITOS PRINCIPALES: Estudiantes de educación superior de la comuna que cumplen criterios académicos y socioeconómicos del reglamento.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('1178ad3c-4894-4f76-a060-e0d75cacfa1e', 'corregir', 'efe0ae8e24e7913b1f3023f2a7df9b60', false, NULL, NULL, 'Matrícula y arancel durante la duración formal de la carrera.', 'Cubre la matrícula y el arancel de una carrera de pregrado en una institución adscrita.', 'BENEFICIO: Matrícula y arancel durante la duración formal de la carrera, en una institución adscrita a la gratuidad.
REQUISITOS PRINCIPALES: Pertenecer al 60% de menores ingresos según la evaluación del Mineduc con el FUAS; cumplir la condición de nacionalidad o residencia; cursar una carrera presencial de pregrado.
LÍMITES: Hay restricciones por títulos previos y por la duración de la carrera; postular no asegura el beneficio; quienes renuevan y cumplen los requisitos no deben completar un nuevo FUAS.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, '2026-11-06', NULL),
  ('11c16ffe-0ef6-4e7c-a6c2-05a03404e9e9', 'corregir', 'a7fee37f3ef8d0be734326108b248361', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $59.700 mensuales durante diez meses.
REQUISITOS PRINCIPALES: Residencia local; Desde segundo año en universidad CRUCH; Evaluación académica y socioeconómica.
LÍMITES: Admite una renovación, máximo dos años.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('12162948-fc74-4e7a-bc0e-602f309da68a', 'corregir', 'c19046ea87a234365a092fea1ab9c895', false, NULL, NULL, 'Rebaja de arancel; la fuente no publica el monto.', 'Rebaja de arancel; la fuente no publica el monto.', 'BENEFICIO: Rebaja de arancel; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Egresado de colegio fuera de Región Metropolitana; Estudiar en Viña del Mar.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('14fac1a4-44e1-40c1-b927-2b071b584fab', 'corregir', 'cce5bae3a25ccaa65f7d6a234775114c', false, NULL, NULL, '20% del arancel en carreras de pregrado, según el reglamento de 2026.', '20% del arancel en carreras de pregrado, según el reglamento de 2026.', 'BENEFICIO: 20% del arancel en carreras de pregrado, según el reglamento de 2026.
REQUISITOS PRINCIPALES: Estudiantes nuevos provenientes de otra región donde no exista sede Universidad del Alba; Acreditar ciudad y región donde cursaron 4.º medio; El reglamento 2026 limita carreras/modalidades elegibles y exige condiciones académicas para renovar.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('158e87b5-89f3-4761-9a15-85abdec89e25', 'corregir', '198244146fad1f9f7df9d9d650fec3ef', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel anual: 15% para modalidad federada; 80% para alto rendimiento.
REQUISITOS PRINCIPALES: Participación destacada nacional/internacional federada; Para alto rendimiento, deporte reconocido por COCh y selección nacional al matricularse.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('15a3c480-52af-4a5b-b87d-54ec2d7225df', 'corregir', 'fa73117a83288d8f38ae7bdc04d44e59', false, NULL, NULL, 'Apoyo de alimentación durante el período académico; la fuente no publica el monto ni el número de raciones.', 'Apoyo de alimentación durante el período académico; la fuente no publica el monto ni el número de raciones.', 'BENEFICIO: Apoyo de alimentación durante el período académico; la fuente no publica el monto ni el número de raciones.
REQUISITOS PRINCIPALES: Sin BAES ni título profesional; Primeros seis deciles y asignaturas inscritas y ratificadas; Sujeto a presupuesto.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e', 'corregir', '3ca97fa04125beea30e75e1bff07dab2', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de matrícula y arancel de primer año.
REQUISITOS PRINCIPALES: Egreso reciente; PAES máxima o DTE MINEDUC; Pruebas de admisión 2026.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'corregir', 'f9fa1bbfe93957bdddf090649ea5c223', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Pago de arancel según puntuación: 45%, 75% o 100%; aporte indígena yagán separado hasta 15 UTM por una vez.
REQUISITOS PRINCIPALES: Residencia familiar en Cabo de Hornos, estudios superiores reconocidos y seis años de estudios en Liceo Donald Mc-Intyre Griffiths; Renovación con 70% de malla aprobada, promedio 5,0 universitario o 5,5 técnico; Sin cobertura externa de arancel al 100%; Retribución mediante charlas desde sexto semestre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('1a82484e-1c2b-4867-a6b9-1f84c46c42d6', 'corregir', 'f9cfebb290d4d18cacdf68ebb41d501d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 15% del arancel remanente después de becas Mineduc, para UST, IP o CFT.
REQUISITOS PRINCIPALES: Egresado o titulado de una carrera Santo Tomás; Certificado correspondiente e ingreso a segunda carrera presencial; Renovación por duración formal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('1a8ab1b1-7e39-4aa7-8330-1dcd511bd514', 'corregir', '02322c2d42425a4429026863aa82ecb1', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 30% del arancel para beca deportiva; alimentación deportiva es otro beneficio.
REQUISITOS PRINCIPALES: Deportista destacado o seleccionado nacional que participe representando a UPLA; Evaluación de especialistas coordinada por Deportes.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('1c16f749-45f2-4b85-8838-50d1928758bc', 'corregir', '26d1ef05e3e54f8afa15621dfdb83ac1', false, NULL, NULL, 'Aporte económico no renovable para mensualidades o proceso de titulación; la fuente no publica el monto.', 'Aporte económico no renovable para mensualidades o proceso de titulación; la fuente no publica el monto.', 'BENEFICIO: Aporte económico no renovable para mensualidades o proceso de titulación; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Habitantes de Tiltil que cursan segundo año de carrera técnica superior o profesional en institución reconocida por Mineduc.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb', 'corregir', 'c05e42955486bef03ef972e26dc99a21', false, NULL, NULL, 'Apoyo económico para continuidad en educación superior. La fuente no publica el monto ni cada cuánto se paga.', 'Apoyo económico para continuidad en educación superior. La fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Apoyo económico para continuidad en educación superior. La fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Residencia comunal en RSH hasta 70%; Situación socioeconómica deficiente; Alumno regular; Nuevo: NEM 5,7; En curso: promedio 5,5 o 70% de asignaturas aprobadas; Sin título previo ni continuidad de estudios; Una persona por familia; Incompatibilidad con becas JUNAEB y municipales; Máximo cinco semestres técnicos o diez profesionales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('1e938225-cba2-4b78-9da2-98902b06ce31', 'corregir', 'd5fb511915396245a708f28b3eb28dce', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual y 50% de matrícula; beca de rendimiento para continuidad, denominada Excelencia Académica Interna en el protocolo.
REQUISITOS PRINCIPALES: Continuidad; Promedio destacado; Plan al día; Todas las asignaturas anteriores aprobadas; Sin intersemestre anterior; Protocolo 2024 precisa promedio anual mínimo 6,5 y modalidad presencial/online.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('1e9edc0f-6b95-47a1-bf41-19759949d0f7', 'corregir', '6b52d7c4af9986bd1299e12aa0eddea0', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 20% del arancel anual/semestral según carrera.
REQUISITOS PRINCIPALES: Regular diurno; Promedio acumulado 5,5; Asignatura profesionalizante; Sin sanciones; Dos años tras cambio/convalidación.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9', 'corregir', 'd1a669bdc8ed0b8cbc64cf97992b43a0', false, NULL, NULL, 'Transferencia monetaria de apoyo al pregrado; la fuente no publica el monto.', 'Transferencia monetaria de apoyo al pregrado; la fuente no publica el monto.', 'BENEFICIO: Transferencia monetaria de apoyo al pregrado; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia y RSH comunal hasta 60%; Cursar pregrado superior; Promedio 2025 mínimo 5,5 postulantes o 5,0 renovantes; Postulación digital y documentación académica y socioeconómica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('2120c1b4-12d2-48d4-9ae2-460317c24da5', 'corregir', '082f4442748a2b52caab7648a6fa915c', false, NULL, NULL, 'Alimentación: tarjeta utilizable en establecimientos habilitados. Trayectoria Formativa: recursos económicos directos sin restitución; la fuente no publica el monto.', 'Alimentación: tarjeta utilizable en establecimientos habilitados. Trayectoria Formativa: recursos económicos directos sin restitución; la fuente no publica el monto.', 'BENEFICIO: Alimentación: tarjeta utilizable en establecimientos habilitados. Trayectoria Formativa: recursos económicos directos sin restitución; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiantes con mérito académico y vulnerabilidad económica; Trayectoria Formativa exige necesidad de apoyo económico.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: postulación hasta el 12 de marzo. Las fechas del próximo proceso no están publicadas.', NULL, '2026-03-12', NULL),
  ('214dac55-77e8-440a-80db-37c3c18e15f5', 'corregir', '33f073ad97248897fd2e945c2b17f604', false, NULL, NULL, '50% del arancel anual.', '50% del arancel anual.', 'BENEFICIO: 50% del arancel anual.
REQUISITOS PRINCIPALES: Descuento: hijo de funcionario Universidad/ESE con contrato indefinido y jornada de al menos 33 horas; Mantener vínculo laboral.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0', 'desactivar', 'b14af771266618dda72ee3060ce74ed7', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('21bd74a2-b2a0-49b8-944a-266a7718641c', 'corregir', '2fa903e238c0e6925fb3c25d7657125d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 35% a 50% de rebaja del saldo de arancel después de becas externas, según promedio.
REQUISITOS PRINCIPALES: Desde segundo año; Mejor promedio ponderado de carrera por sede, superior a 5,5; Asignación automática.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('223844c4-9dcc-4e50-b350-a4f5d0a757cf', 'corregir', '6c87a455b96f9781b7d8a92bd05f7383', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 100% del arancel anual o proporción evaluada.
REQUISITOS PRINCIPALES: Ingreso o regular de pregrado; Destacado en disciplina con selección DAE UCSH.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('23278ac1-625b-4224-b952-043c07b75daa', 'corregir', 'f881ec75f9e85796200fcbc2e0a60729', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $150.000 por beneficiario para gastos estudiantiles.
REQUISITOS PRINCIPALES: Estudiante superior profesional o técnico con RSH en San Rosendo hasta 60%; Sobre 60% admite cesantía del jefe familiar, enfermedad catastrófica, estudiante embarazada u otro integrante estudiando educación superior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 1 al 30 de abril, hasta las 13:00. Las fechas del próximo proceso no están publicadas.', '2026-04-01', '2026-04-30', NULL),
  ('23818e4d-dc3f-43bb-8b0e-5a3fbd600f38', 'corregir', '094533530c9b47dbfa225b5c196438fd', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% a 100% del arancel anual, según puntaje, carrera, dependencia escolar y sede.
REQUISITOS PRINCIPALES: Alumno nuevo matriculado en primer semestre 2026; Pruebas válidas para admisión 2026 e ingreso por vía regular para esta modalidad.
LÍMITES: Excluye Bachillerato.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('23daf499-8c7c-4dc7-9a92-3dac13c5a533', 'corregir', '3be691230787f93f3698f3da2ab81c21', false, NULL, NULL, '$110.000 mensuales para técnico superior o $140.000 para profesional; diez meses y renovación en agosto. Ordenanza 0113/2026 San Gregorio.', '$110.000 mensuales para carreras técnicas o $140.000 para profesionales, durante diez meses, con renovación en agosto.', 'BENEFICIO: $110.000 mensuales para carreras técnicas o $140.000 para profesionales, durante diez meses, con renovación en agosto.
REQUISITOS PRINCIPALES: Residencia en San Gregorio; RSH hasta 80%; Necesidad socioeconómica y rendimiento académico; Educación superior hasta 25 años y sin título previo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('245e6918-ab24-47e1-b9b3-589f068d919e', 'reactivar', 'ed38980752d88c2a130fe7652ae60142', false, 'Beca Municipal Carmen Vilches Copiapó', NULL, 'Apoyo para estudiar Medicina u Odontología en Argentina. La fuente no publica el monto.', 'Apoyo municipal para que jóvenes de Copiapó estudien Medicina u Odontología en La Rioja, Argentina.', 'BENEFICIO: Apoyo para estudiar Medicina u Odontología en Argentina, mediante convenios con la Universidad Nacional de La Rioja y la Fundación Barceló. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser joven de Copiapó con mérito académico y recursos económicos insuficientes.
LÍMITES: La fuente de 2026 no publica cupos, documentos ni fechas de postulación.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'La municipalidad informó en febrero de 2026 que el programa sigue activo. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'corregir', '81b940862befbe87c00bcb3dabbc0ce2', false, NULL, NULL, 'Apoyo municipal para estudios superiores. La fuente no publica el monto.', 'Apoyo municipal para estudiantes de educación superior de Maipú con buen rendimiento.', 'BENEFICIO: Apoyo municipal para estudios superiores. El instructivo de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Residir en Maipú; Registro Social de Hogares de hasta 90%; ser alumno regular; ingreso familiar por persona de hasta $904.199; promedio de cuarto medio de 6,5 para primer año o promedio anual de 5,5 para cursos superiores.
LÍMITES: No pueden postular quienes ya tienen un título de educación superior, gratuidad u otra ayuda que cubra todo el arancel; las modalidades para jefas de hogar y cuidadoras tienen requisitos adicionales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('25edd97c-70fc-4b4b-9237-7e64dc751d79', 'corregir', 'b77c26f9fb5636ae55d04f1df1ae3aed', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Almuerzo y cena como beca o préstamo.
REQUISITOS PRINCIPALES: Estudiante nuevo que lo requiera; Postular en matrícula.
LÍMITES: Cupos limitados.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('267423a8-fee4-4398-a4ea-0c96fdaa894e', 'corregir', '65a2c484fe3e3a8205b3e89df5c573d5', false, NULL, NULL, '$45.000 mensuales durante diez meses de marzo a diciembre; incompatible con gratuidad.', '$45.000 mensuales durante diez meses de marzo a diciembre; incompatible con gratuidad.', 'BENEFICIO: $45.000 mensuales durante diez meses de marzo a diciembre; incompatible con gratuidad.
REQUISITOS PRINCIPALES: Residencia en San Carlos; Matrícula 2026; RSH entre 40 y 70 según el anuncio.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('267502a0-fee7-49a1-8b2f-49d8e0ad3cd9', 'corregir', 'f015c60fdd80399c9d7cc912d1c5457f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel primer año: 50/75/100% según tabla; sin matrícula.
REQUISITOS PRINCIPALES: Egreso 2024/2025; Selección 2026; No regular USM 2025.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('27af4caf-be79-4d74-8327-31f118eaf49e', 'corregir', '37a274f41d16e6f2f2cf4e62d8b80172', false, NULL, NULL, 'Apoyo económico en modalidad de cofinanciamiento de arancel anual o aporte para residencia fuera de la Región de Coquimbo; la fuente no publica el monto.', 'Apoyo económico en modalidad de cofinanciamiento de arancel anual o aporte para residencia fuera de la Región de Coquimbo; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico en modalidad de cofinanciamiento de arancel anual o aporte para residencia fuera de la Región de Coquimbo; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiantes de Coquimbo que iniciaron o cursan educación superior o técnico-profesional; La fuente vincula residencia fuera de la región con gratuidad o becas Mineduc y evaluación socioeducativa respaldada por informe social.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('27c77d21-e30e-4bc3-9f08-ceaa37a11068', 'corregir', '6a04677f6ed08e471dd3999bd7524e68', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja de 10% a 80% del arancel anual por el año en curso, según evaluación y fondos.
REQUISITOS PRINCIPALES: Pregrado regular con dos semestres cursados, dentro de duración formal; Situación económica sobreviniente desfavorable; Ingreso familiar per cápita máximo 14 UF mensuales; Promedio anual mínimo 5,0 y sin reprobación el último semestre; Postulación o compromiso de postular a FUAS.
LÍMITES: Se puede pedir una colaboración de hasta cuatro horas semanales.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('28918504-0f77-4463-a456-84cc78d5534a', 'corregir', '9264e1b0fdc678970ec53181eef2a5df', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Una cuota por semestre: $600.000 para modalidad presencial; $300.000 para estudios online o satélite.
REQUISITOS PRINCIPALES: RSH local y cédula vigente; Ingreso con promedio de enseñanza media mínimo 5,8, concordante con tabla de nuevos postulantes; Matrícula en estudios técnicos o profesionales, sin título profesional ni licenciatura previa o posgrado; Compromiso de retribución comunitaria; Funcionarios y prestadores municipales excluidos como postulantes.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Cada año, del 20 de febrero al 20 de marzo, según la ordenanza municipal. El segundo llamado, del 15 de julio al 20 de agosto, es solo para renovar.', '2026-02-20', '2026-03-20', NULL),
  ('29c288d8-3e4b-48d8-aa66-da6bcffd0a32', 'corregir', 'dc375d494c06d49c5af62b8e69620b1a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Beca anual o semestral, total o parcial, para el arancel; porcentaje y período individual determinados por resolución según el caso.
REQUISITOS PRINCIPALES: Admisión regular CRUCH; No acceder a otra beca/beneficio del reglamento; Rendimiento sobresaliente; Vulnerabilidad comprobada, inclusión por discapacidad o situación multifactorial excepcional; Nuevos: NEM 6,0; Antiguos: 100% de asignaturas aprobadas en el semestre/año previo; Requisitos generales: estudiante regular de pregrado, duración formal, postulación FUAS, sin título profesional/licenciatura y RSH hasta 70%.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('29e88760-f0c1-427d-a27c-8a6496624a5a', 'corregir', '1b0d091c40e22a13925c4be8b542353e', false, NULL, NULL, 'Ayuda económica para gastos de arriendo y hospedaje; la fuente no publica el monto.', 'Ayuda económica para gastos de arriendo y hospedaje; la fuente no publica el monto.', 'BENEFICIO: Ayuda económica para gastos de arriendo y hospedaje; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiantes UMAG vulnerables provenientes de otras comunas o regiones; Evaluación socioeconómica e informe de trabajadora social municipal de origen.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('2a2b3a7d-68cf-41d6-b672-de395587005e', 'corregir', 'f0540ecf12237f39f54be83b102ba1a3', false, NULL, 'https://www.quillota.cl/becas', 'Apoyo económico para continuidad superior; la fuente no publica el monto.', 'Apoyo económico para continuidad superior; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico para continuidad superior; la fuente no publica el monto.
REQUISITOS PRINCIPALES: RSH con domicilio en Quillota; Alumno regular superior; Vulnerabilidad acreditada por evaluación social; Cuenta RUT vigente y antecedentes económicos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1', 'corregir', '006656f033aa4a2ad0b76b109da02fbb', false, NULL, NULL, '$120.000 en una cuota anual para materiales, colegiatura, transporte, matrícula o alojamiento.', '$120.000 en una cuota anual para materiales, colegiatura, transporte, matrícula o alojamiento.', 'BENEFICIO: $120.000 en una cuota anual para materiales, colegiatura, transporte, matrícula o alojamiento.
REQUISITOS PRINCIPALES: Residencia en Purranque; Estudiante regular de educación superior con rendimiento académico y situación socioeconómica acreditados; Admite universidades, institutos profesionales, CFT y escuelas de Carabineros, Fuerzas Armadas, Gendarmería y PDI; Selección ponderada: antecedentes académicos 40%; RSH 30%; Salud y discapacidad individual/familiar 30%; Incompatible con otra ayuda municipal de educación superior del mismo año.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 18 de agosto al 1 de septiembre. Las fechas del próximo proceso no están publicadas.', '2026-08-18', '2026-09-01', NULL),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'corregir', 'c58437f252cb61ccc31ba8d9d47bdc67', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Apoyo parcial al arancel en modalidades presencial y E-learning; excluye matrícula.
REQUISITOS PRINCIPALES: Residencia del postulante/familia en O’Higgins y RSH local; Educación superior formal reconocida; Al menos cuatro años en Liceo Pioneros del Sur, con excepción de beneficiarios anteriores a 2023; Condiciones por Gratuidad y continuidad técnica a profesional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('2aeb7eab-8154-4531-98ab-9b8b8f452f56', 'corregir', '4c7e27fdefc7a3fb057dbfe4b02d44a6', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 20% segundo hermano; 50% tercero o posteriores; sin matrícula.
REQUISITOS PRINCIPALES: Hermano regular de semestre previo; Matrícula y duración formal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'corregir', '4c5def1be4ea91b070a8c66f5b7ca74b', false, NULL, NULL, '$270.000 en un pago para locomoción, arriendo o arancel; elegir un destino.', '$270.000 en un pago para locomoción, arriendo o arancel; elegir un destino.', 'BENEFICIO: $270.000 en un pago para locomoción, arriendo o arancel; elegir un destino.
REQUISITOS PRINCIPALES: 18 años o más; Residencia Frutillar al menos un año; Estudiante superior con dificultad económica; Regular 2025; Rendición de becas anteriores y antecedentes de notas; Contrato si arriendo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('2b63ca1f-90f6-4a5f-8776-f27a951295c0', 'corregir', '0205d0fd7d47eab4f843c075ae344cbf', false, NULL, 'https://www.munisanpedro.gob.cl/', 'BMES: aporte anual que depende del presupuesto y del número de postulantes. PAES: aporte anual con rendición. La fuente no publica el monto.', 'BMES: aporte anual que depende del presupuesto y del número de postulantes. PAES: aporte anual con rendición. La fuente no publica el monto.', 'BENEFICIO: BMES: aporte anual que depende del presupuesto y del número de postulantes. PAES: aporte anual con rendición. La fuente no publica el monto.
REQUISITOS PRINCIPALES: BMES: RSH en San Pedro, institución superior acreditada, carrera de al menos cuatro semestres, primera carrera o continuidad técnica; Cuarto medio mínimo 5,5 o superior 5,0, con exención de nota si aprueba toda la malla anterior; PAES: egreso del liceo municipal, residencia comunal, primera rendición y al menos 800 puntos; Selección de cuatro mayores puntajes.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('2bcd548a-5a13-41b9-8764-2a8bd1c07541', 'corregir', '3cc13cac7e78db931c76bbcdcdab1273', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Reducción de hasta 100% del arancel anual según tramo de promedio PAES; se aplica al saldo después de beneficios externos.
REQUISITOS PRINCIPALES: Estudiante nuevo de primer año 2026 por Sistema de Acceso; Promedio de Competencia Lectora y Matemática 1 determina el tramo de beneficio.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('2c40d3ea-34c8-4687-b02a-fdf3eb26418e', 'corregir', 'ef1651d03dcd70321cf3dbfc12b892a5', false, NULL, NULL, 'Cupo en residencia estudiantil. Leiva Mella (hombres): $94.000 mensuales a cargo del estudiante.', 'Cupo en residencia estudiantil en Valdivia administrada por la Fundación Leiva Mella, con un costo de $94.000 mensuales a cargo del estudiante.', 'BENEFICIO: Cupo en residencia estudiantil en Valdivia administrada por la Fundación Leiva Mella, con un costo de $94.000 mensuales a cargo del estudiante.
REQUISITOS PRINCIPALES: Matrícula UACh; Preselección Gratuidad FUAS; Familia fuera de Valdivia; Cartola RSH y necesidad socioeconómica de alojamiento; Cupos limitados con prioridad de puntaje PAES/PDT.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('2c5426ce-4880-4f95-b5db-22f873d8877f', 'corregir', '9d2c20c47d50dacab6d1dc52298d946d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 80% de arancel anual según carrera y promedio PAES; aplicado al saldo luego de beneficios ministeriales y CAE.
REQUISITOS PRINCIPALES: Alumno nuevo sin gratuidad que completa FUAS, convocado por DEMRE con PAES válida; Promedio Competencia Lectora y Matemática 1 determina porcentaje; Excluye Medicina.
LÍMITES: Solo compatible con Beca Matrícula; Renovación exige aprobar 100% de asignaturas en los dos últimos semestres, dentro de duración formal.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('2df0d353-0c2f-433b-8ddf-a9397e2aff6b', 'corregir', '0e878f542a9d30c888e26e8052d2f76d', false, NULL, NULL, '5% o 10% del arancel anual, según la trayectoria deportiva.', 'Rebaja de 5% o 10% del arancel anual para deportistas de la UDD.', 'BENEFICIO: 5% o 10% del arancel anual, según la trayectoria deportiva.
REQUISITOS PRINCIPALES: Seleccionado nacional, regional o de alto rendimiento; Actividad de últimos cuatro años acreditada; Entrevista; PAES vigente, selección por DEMRE y matrícula UDD; Excluye Medicina y Bachillerato.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('30f29987-93c4-41f1-a0f6-1a49de76d07e', 'corregir', 'f4148a7c5581cf58d62295e555777970', false, NULL, NULL, '$50.000 mensuales por diez meses de marzo a diciembre.', '$50.000 mensuales por diez meses de marzo a diciembre.', 'BENEFICIO: $50.000 mensuales por diez meses de marzo a diciembre.
REQUISITOS PRINCIPALES: Domicilio acreditado con RSH comunal; Matrícula en superior reconocida; Formulario y documentos; Excluye posgrado, funcionarios y deudores alimenticios; Continuidad técnica a profesional de igual área admite excepción al título previo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('3112dffa-bfb6-4917-884b-1bc63e2fe7c6', 'corregir', '163948d7f0903883403ba3142f3a01b8', false, NULL, NULL, 'Beneficio de arancel; la fuente no publica el porcentaje.', NULL, NULL, NULL, NULL, NULL, NULL),
  ('316b47d8-9980-4673-afd1-d054a9782a4a', 'corregir', 'fc7b9ef0b1348a0947ad6629edd6feca', false, NULL, NULL, '$100.000 en un pago único a la Cuenta RUT, desde mayo, para gastos educativos, transporte, arriendo, alimentación y materiales.', '$100.000 en un pago único a la Cuenta RUT, desde mayo, para gastos educativos, transporte, arriendo, alimentación y materiales.', 'BENEFICIO: $100.000 en un pago único a la Cuenta RUT, desde mayo, para gastos educativos, transporte, arriendo, alimentación y materiales.
REQUISITOS PRINCIPALES: Superior regular reconocido; RSH comunal; Ingreso per cápita hasta $500.000; Cuarto medio 5,5 o superior 5,0 con máximo una reprobación; Discapacidad: 5,0 ingreso o 4,5 superior; Rendición previa.
LÍMITES: Excluye segunda carrera, título previo y continuidad técnica-profesional; Incompatible con la beca deportiva municipal y con un contrato municipal a plazo fijo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('318445bc-34e8-4ca9-a865-afd9424f3378', 'reactivar', 'bc10cfddd24c3ee76e04d9667266a1e9', false, NULL, NULL, 'Aporte en dinero en una cuota anual. El monto depende de la evaluación y del presupuesto.', 'Aporte municipal en una cuota anual para estudiantes de educación superior de Quinchao.', 'BENEFICIO: Aporte en dinero en una cuota anual. El monto depende de la evaluación y del presupuesto.
REQUISITOS PRINCIPALES: Residir en Quinchao según el Registro Social de Hogares; haber cursado algún año de enseñanza básica o media en la comuna; ser alumno regular de una universidad, instituto profesional o CFT; promedio 5,0 en enseñanza media o 4,5 en educación superior.
LÍMITES: Se entrega a una persona por vivienda; no pueden postular quienes ya tienen un título profesional, salvo continuidad de estudios; es compatible con la gratuidad y otras becas; no hay un tope de Registro Social de Hogares.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 8 al 31 de julio en forma presencial y hasta el 2 de agosto por correo. Las fechas del próximo proceso no están publicadas.', '2026-07-08', '2026-08-02', NULL),
  ('32226c69-6ad9-4be3-ba9e-6c95b2218e72', 'corregir', '53b45e48052e4fa09d2ea4f15453c55f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 30% de arancel semestral durante duración formal; 20% cuando se supera en más de 50% esa duración.
REQUISITOS PRINCIPALES: Egreso del Liceo Politécnico Andes; Alumno regular de carrera técnica o profesional Duoc UC; Postulación previa a beneficios estatales mediante FUAS.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('3253c670-8387-4fbe-8d59-0a4e45708c0c', 'corregir', 'e6457fb696ed7e1f60fcce35f45c9eca', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Cupones mensuales de colación para días de clases en casino universitario o convenio.
REQUISITOS PRINCIPALES: Según reglamento: alumno regular desde segundo semestre; Aprobación de al menos 50% de asignaturas o créditos del año previo; Necesidad socioeconómica; Sin otra ayuda de alimentación.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', 'corregir', 'b1267f4fc531266a6ed845d9a5ad92ba', false, NULL, NULL, 'Aporte por cheque para pasajes, matrícula, arancel y materiales; la fuente no publica el monto.', 'Aporte por cheque para pasajes, matrícula, arancel y materiales; la fuente no publica el monto.', 'BENEFICIO: Aporte por cheque para pasajes, matrícula, arancel y materiales; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia local acreditada mediante RSH; Alumno regular de educación superior; Acreditación socioeconómica y evaluación de trabajador social; Carrera de cuatro semestres como mínimo en institución reconocida.
LÍMITES: Excluye capacitación/práctica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'corregir', '7f7fca10a47753578079d4fe381d7ffa', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $100.000 anuales destinados a transporte; 60 cupos inicialmente previstos.
REQUISITOS PRINCIPALES: Residencia/RSH de Tiltil; Matrícula fuera de la comuna dentro de RM o, excepcionalmente, Llay Llay, San Felipe o Los Andes; Asistencia presencial periódica; Restricciones por empleo público, repitencia/abandono y un beneficiario familiar con excepciones presupuestarias.
LÍMITES: Montos y cupos pueden modificarse según presupuesto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'corregir', '7f101e386c74ae75fe60bce50ca12193', false, NULL, NULL, 'Beca general: aporte en dinero con rendición, sin monto publicado. Pescadores: cinco cupos de $300.000.', 'Beca general: aporte en dinero con rendición, sin monto publicado. Pescadores: cinco cupos de $300.000.', 'BENEFICIO: Beca general: aporte en dinero con rendición, sin monto publicado. Pescadores: cinco cupos de $300.000.
REQUISITOS PRINCIPALES: Residencia acreditada con RSH y matrícula regular; Primer ingreso NEM 5,7; Continuidad profesional de al menos ocho semestres con promedio anual 5,3 o técnica de al menos cuatro con 5,6; Pescadores exige progenitor inscrito en RPA Quemchi al menos tres años; Evaluación económica y rendiciones previas al día; Postular simultáneamente a ambas deja ambas inadmisibles.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'corregir', 'f958816925df03476ed59727ccb27514', false, NULL, NULL, 'Aporte en dinero de libre disposición. La fuente no publica el monto.', NULL, 'BENEFICIO: $500.000 anuales, distribuidos en diez pagos de $50.000.
REQUISITOS PRINCIPALES: Estudiantes de la comuna en universidad o instituto; Vulnerabilidad y mérito académico; Acreditar matrícula, residencia y situación económica; Incompatible con Beca Indígena y BPR.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('3465cdb7-f393-4de2-b9e5-cf8fc70c8465', 'corregir', '08964d023123ac7088386743f2fd1c54', false, NULL, NULL, NULL, NULL, 'BENEFICIO: En educación superior, según el avance curricular: 0,7 UTM (60% a 79%), 0,8 UTM (80% a 99%) o 1,23 UTM (100%).
REQUISITOS PRINCIPALES: Pertenecer al grupo familiar de un habitante o residente de Río Verde con al menos seis meses de antigüedad; Tener un avance curricular de 60% o más.
LÍMITES: No cubre prácticas profesionales; Para seguir en el segundo semestre hay que enviar el certificado de alumno regular en agosto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('34df6d9a-f687-4609-83ec-2de1a210d257', 'corregir', '1a3370d522e858a5dade7d55443971d8', false, NULL, NULL, '100% de la matrícula del primer año.', NULL, 'BENEFICIO: 100% de matrícula del primer año.
REQUISITOS PRINCIPALES: Alumno de primer año de programa regular diurno presencial, seleccionado por postulación centralizada o vía especial.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('3548bf9f-2b84-42e8-8ac0-b14272f80fd0', 'corregir', 'ee76021eabf50747cabb98da16df7c32', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Descuento sobre diferencia entre arancel de referencia y arancel anual o ajustado: hasta 30% complementario o hasta 80% sin otras becas internas.
REQUISITOS PRINCIPALES: Rendimiento destacado en pruebas M1 y Competencia Lectora de los dos años previos; Asignación por autoridades competentes de la universidad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642', 'desactivar', 'e89ed39bb4af2aaa6d964ac4911776f8', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('3a50fa0b-6021-4e28-a5a3-600baf00a0d3', 'corregir', '74c267f4f93010b1e166bbf9ef489c17', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 20% del arancel anual.
REQUISITOS PRINCIPALES: Pregrado admitido/aceptado; Seleccionado regional/nacional reciente o trayectoria escolar internacional; Disciplina COCH; Evaluación; Representación.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('3adc76b0-5f00-4243-ac2b-20d9547ced3a', 'corregir', '35dad98878a51d400abb7e53e4487723', false, NULL, 'https://transparencia.unap.cl/activa/web/index.php?a=2026&action=plantillas_generar_archivo&ia=9448&ig=97&m=3', '60%, 80% o 100% del arancel, según el nivel deportivo evaluado.', '60%, 80% o 100% del arancel, según el nivel deportivo evaluado.', 'BENEFICIO: 60%, 80% o 100% del arancel, según el nivel deportivo evaluado.
REQUISITOS PRINCIPALES: Excelencia deportiva acreditada mediante exámenes físicos y técnicos; Alto rendimiento o destaque comunal, regional o nacional; Selección por Coordinación de Deportes y resolución de Asuntos Estudiantiles.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('3b91c020-b195-4128-89eb-affe6c9e5523', 'corregir', 'fd443446873967b115904461841b0d05', false, NULL, NULL, '$150.000 mensuales durante diez meses, de marzo a diciembre (valor 2026).', '$150.000 mensuales durante diez meses, de marzo a diciembre (valor 2026).', 'BENEFICIO: $150.000 mensuales durante diez meses, de marzo a diciembre (valor 2026).
REQUISITOS PRINCIPALES: Residencia en Huasco; Egreso de enseñanza media pública o subvencionada y matrícula en primera carrera de universidad, IP o CFT, presencial u online, conforme a la población descrita.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('3b92e7cd-b4ac-4627-9ecf-e6b44118acbc', 'corregir', 'e556bf84721e5d12fa7b41c87436bbc5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 25% del arancel de primer año.
REQUISITOS PRINCIPALES: Egreso reciente; Admisión centralizada 2026; Promedio CL/M1 mínimo 810/910/935 según carrera.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('3d0bbdd0-8d31-497a-969a-2ea6ddbeb029', 'corregir', '62c6a4329fec4cf859bfec4adcd4798e', false, 'Beca Estímulo para la Enseñanza Superior San Vicente', NULL, '$130.000 por una vez, de libre disposición.', 'Aporte municipal único de $130.000 para estudiantes de San Vicente de Tagua Tagua que estudian fuera de la comuna.', 'BENEFICIO: $130.000 por una vez, de libre disposición.
REQUISITOS PRINCIPALES: Egresados de enseñanza media o estudiantes de una universidad, instituto profesional o CFT acreditado, con dificultad económica para estudiar fuera de la comuna.
LÍMITES: Es distinta de la Beca Municipal de Educación Superior, que tiene su propia ficha.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 1 de febrero al 31 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-02-01', '2026-03-31', NULL),
  ('3e34cf23-7dbb-446f-ade9-16ca13b5f004', 'corregir', '560bd731d12de27226a5366fc4b427ec', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 30% del arancel anual.
REQUISITOS PRINCIPALES: Titulado USS; Primera matrícula en otra carrera de pregrado; Identificación.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('3e8215fc-2554-465f-bedd-5d8dcf7a5f6a', 'corregir', 'd00bd94e6e541155c8ca2244b2f9f86c', false, NULL, NULL, 'Aporte excepcional y único para el pago del arancel (Santiago y Viña del Mar) o de la matrícula (Concepción) del año 2027; monto según presupuesto, sin devolución de dinero al estudiante.', NULL, NULL, NULL, NULL, NULL, NULL),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f', 'corregir', '8bb37792305848cfd11d8645d3576f66', false, NULL, NULL, 'Apoyo económico universitario; la fuente no publica el monto ni cada cuánto se paga.', 'Apoyo económico universitario; la fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Apoyo económico universitario; la fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Alumno regular/matriculado; RSH de Algarrobo; Acreditar arancel, notas e ingresos familiares mediante formulario social.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'corregir', '5a9d18dfcf6ab1086a301ffca91272c0', false, NULL, NULL, 'Aporte de transporte por diez meses; la fuente no publica el monto.', 'Aporte de transporte por diez meses; la fuente no publica el monto.', 'BENEFICIO: Aporte de transporte por diez meses; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia local; Alumno regular de universidad, IP o CFT; RSH hasta 60% y necesidad acreditada.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 2 al 20 de febrero. Las fechas del próximo proceso no están publicadas.', '2026-02-02', '2026-02-20', 60),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'corregir', 'a915a2c8440edb2320811a460efcaeda', false, NULL, NULL, 'Aporte para gastos de transporte de estudiantes de educación superior. La fuente no publica el monto.', NULL, 'BENEFICIO: Aporte para gastos de transporte de estudiantes de educación superior. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Alumno regular de educación superior; RSH hasta 40%; Promedio de cuarto medio 5,5 para ingreso y promedio del año anterior 5,0 para cursos superiores.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('419b8f9d-a696-4139-be2d-2e1561801e90', 'corregir', '2f6b2388072542b3464cff44ab3892d4', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja de arancel calculada en simulador.
REQUISITOS PRINCIPALES: Primer año diurno; Admisión regular 2026; Certificado de beneficio.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('44168295-0fb6-447c-a943-55cc2b33b918', 'corregir', 'f06387803c1c95ab7b832e13cfb67124', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 25%, 50% o 75% de rebaja de arancel real.
REQUISITOS PRINCIPALES: Alumno matriculado en carrera técnica con condición socioeconómica deficiente.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('44605026-b9cf-4fb3-bb25-8a3a8a894aff', 'corregir', '2a7d28a8c08c7915e337a5cd288d8d81', false, NULL, NULL, NULL, NULL, 'BENEFICIO: La empresa financia un monto por orden de compra que AIEP aplica a la deuda del estudiante. No publica porcentaje uniforme.
REQUISITOS PRINCIPALES: El estudiante debe estar matriculado; La orden de compra empresarial debe identificar al estudiante por nombre y RUT; Máximo dos órdenes anuales por estudiante.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4643d856-726f-4ffd-87c0-b795f9d806f9', 'corregir', '0efe5913106f92a82dc5be3f4a95f9ce', false, NULL, NULL, NULL, 'Rebaja variable del arancel anual, según tramos del promedio PAES de Competencia Lectora y Matemática 1. La fuente no publica el porcentaje.', 'BENEFICIO: Rebaja variable del arancel anual, según tramos del promedio PAES de Competencia Lectora y Matemática 1. La fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Primer año; Ingreso por admisión centralizada ACCESO/DEMRE; Utilizar una de las pruebas PAES vigentes de los dos últimos años.
LÍMITES: La renovación es automática si se cumplen los requisitos de la institución.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('47306906-36c3-4a5a-b429-2204e715c9a0', 'corregir', '3ff3ad004b9380a143eefd1bd1505d76', false, NULL, NULL, 'Aporte económico para continuidad educativa; la fuente no publica el monto.', 'Aporte económico para continuidad educativa; la fuente no publica el monto.', 'BENEFICIO: Aporte económico para continuidad educativa; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia comunal; Edad hasta 28 años; RSH hasta 70%; Promedio de enseñanza media 5,5 para egresados; Superior 4,5 y no dos o más asignaturas reprobadas el año anterior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'corregir', 'fe7184d2410adacd34cc86bcb79a8ed5', false, NULL, NULL, 'Media: $40.000 mensuales; superior: $65.000 mensuales, marzo a diciembre. Totales anuales $400.000 y $650.000 según nivel.', 'Media: $40.000 mensuales; superior: $65.000 mensuales, marzo a diciembre. Totales anuales $400.000 y $650.000 según nivel.', 'BENEFICIO: Media: $40.000 mensuales; superior: $65.000 mensuales, marzo a diciembre. Totales anuales $400.000 y $650.000 según nivel.
REQUISITOS PRINCIPALES: RSH y residencia Palena; Necesidad económica; Sin rendición pendiente; Superior presencial reconocido con promedio semestral 5,0 y 60% aprobado; Media promedio 5,5 según etapa.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('47940298-b473-496b-8257-e7995ea82d43', 'corregir', 'a6fa2211a8213b59de176c40b6902934', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel y matrícula completos por duración nominal.
REQUISITOS PRINCIPALES: Mayor ponderado de vía Deportista Élite; Egreso actual/anterior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('479e29cf-f894-41fe-9541-722d4ec3e95f', 'corregir', '5a272140c60cb490987ef7054ec571cf', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $450.000 al año en una cuota, según el reglamento de 2023. La convocatoria 2025 no publica el monto.
REQUISITOS PRINCIPALES: Un año de residencia en la comuna; Registro Social de Hogares de hasta 70%; Cursar una carrera de pregrado presencial.
LÍMITES: No es compatible con la Beca Aysén ni con la Beca Patagonia Aysén.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'corregir', '82080a57281264057f0f119be3d8cb2e', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte único USD 4.000; cinco cupos para movilidad internacional de un semestre.
REQUISITOS PRINCIPALES: Pregrado regular desde quinto semestre; No último semestre; Promedio mínimo 5,0; Sin deudas vencidas ni beca Santander previa ni movilidad semestral financiada equivalente; Inscripción en Santander Open Academy y aceptación de universidad en convenio.
LÍMITES: Solo movilidad internacional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4928b026-41a3-4596-a6c7-cef68f579807', 'corregir', 'f5c8a1a26baa85b8ae6fe83de22c2e75', false, NULL, NULL, NULL, 'Rebaja de arancel con tope determinado por Comisión de Becas; la fuente no publica el porcentaje.', 'BENEFICIO: Rebaja de arancel con tope determinado por Comisión de Becas; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Alto rendimiento y figuración regional, nacional o internacional en disciplinas con selecciones UCEN; Prueba técnica y antecedentes curriculares para acreditar excelencia.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9', 'corregir', 'eddf092b2da819d4f8d80ee5e48f160c', false, NULL, NULL, '$600.000 anuales en diez cuotas mensuales de $60.000.', '$600.000 anuales en diez cuotas mensuales de $60.000.', 'BENEFICIO: $600.000 anuales en diez cuotas mensuales de $60.000.
REQUISITOS PRINCIPALES: 18–28 años; Residencia y RSH Quilleco hasta 70%; Regular en institución reconocida; Sin título técnico o profesional superior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('4a7282f8-a3fd-4945-90a0-bd43cded6ef3', 'corregir', 'a69d1b244773c99091fc885aca841c96', false, NULL, NULL, '20% del arancel, o 40% si además de participar en una selección Duoc UC compite en una federación.', 'Rebaja de 20% o 40% del arancel para deportistas de Duoc UC.', 'BENEFICIO: 20% del arancel, o 40% si además de participar en una selección Duoc UC compite en una federación.
REQUISITOS PRINCIPALES: Representación en selección deportiva Duoc UC; Rendimiento y asistencia adecuados según evaluación institucional.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'corregir', 'a1dc7fa53b4dd8bd3d3a20b619e229d6', false, NULL, NULL, 'Aporte en dinero para estudios superiores. La fuente no publica el monto.', NULL, 'BENEFICIO: Aporte en dinero para estudios superiores. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Bases 2025: residencia en Cartagena de cinco años; RSH comunal entre 40% y 80%; Matrícula en institución superior reconocida por el Estado; Promedio 5,0 del último semestre superior o 5,5 de cuarto medio para egresados; No poseer título técnico superior o profesional; Cédula vigente y correo de contacto.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4af21b24-d546-4733-a831-92cd00d094cc', 'corregir', '220025ca0bc6008f198ac466d44e913b', false, NULL, NULL, NULL, 'Apoyo monetario mensual; la fuente no publica el monto.', 'BENEFICIO: Apoyo monetario mensual; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ingeniería con M2; Ranking superior 30%; Acreditación socioeconómica; Sin otra mantención.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4bbcb873-bb2c-43ae-bada-8786fbbe32a4', 'corregir', '192e2571fd28ca278aa104361455df46', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Educación superior técnica: $200.000; universitaria: $250.000 por beneficiario.
REQUISITOS PRINCIPALES: Alumno regular; Haber estudiado básica en San Juan de la Costa un mínimo de cinco años continuos o discontinuos; Evaluación socioeconómica municipal; Primer año superior: promedio de media 5,5; Continuidad: 5,0.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'corregir', '216a8dab46b5c95e8f0465a228ec1bbe', false, NULL, NULL, 'Aporte monetario para matrícula, arancel, transporte, alimentos y estadía en dos cuotas; la fuente no publica el monto.', 'Aporte monetario para matrícula, arancel, transporte, alimentos y estadía en dos cuotas; la fuente no publica el monto.', 'BENEFICIO: Aporte monetario para matrícula, arancel, transporte, alimentos y estadía en dos cuotas; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Matrícula o alumno regular en superior reconocido, régimen diurno permanente; Necesidad económica y residencia familiar local al 31 de diciembre anterior; Incompatible con BPR; Acreditar continuidad para la segunda cuota.
LÍMITES: El Registro Social de Hogares da puntaje: un tramo de 61% o más suma cero puntos, pero no excluye.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4c415177-cfe8-4201-997d-60c1733ec2ed', 'desactivar', 'd19bb57271548fd97b2b712e6e8af2ca', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('4c9c4533-7b00-4b77-8542-a3bb88c1b178', 'corregir', '30edad4398e089a8ac9ac54749fc4344', false, NULL, NULL, 'Laborancia: apoyo remunerado por tareas en unidades UACh; asignación semestral; la fuente no publica el monto.', 'Laborancia: apoyo remunerado por tareas en unidades UACh; asignación semestral; la fuente no publica el monto.', 'BENEFICIO: Laborancia: apoyo remunerado por tareas en unidades UACh; asignación semestral; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Pregrado regular desde segundo semestre, matrícula/asignaturas vigentes; Todas las asignaturas del semestre anterior aprobadas; Beneficios de arancel publicados; Con CAE o beca privada, primeros tres quintiles según Mineduc.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('4d808fec-66c5-4d13-9b72-b5265fc7fe68', 'corregir', '394be4a2187677978ab365b2cb145c92', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 15% de descuento del arancel remanente después de beneficios externos.
REQUISITOS PRINCIPALES: Trabajadores de Celulosa Arauco y Constitución, sus hijos, cónyuges o convivientes civiles; Acreditar situación laboral y parentesco.
LÍMITES: Excluye carreras de salud y online; Renovación requiere mantener vínculo laboral durante duración formal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4d8e556f-9769-4476-a63a-9fe399176c9d', 'reactivar', 'a2745e182864c7109ad0c7e17bd4bb01', false, 'Beca Municipal de Educación Superior Saavedra', NULL, '$150.000 en un pago único, o $180.000 con voluntariado comunal acreditado (valores 2026).', 'Aporte municipal único de $150.000 para estudiantes de educación superior de Saavedra (valor 2026).', 'BENEFICIO: $150.000 en un pago único, o $180.000 con voluntariado comunal acreditado (valores 2026).
REQUISITOS PRINCIPALES: Residir en la comuna; cursar la primera carrera; Registro Social de Hogares entre 40% y 60%; promedio 5,0 en enseñanza media o 4,5 en el último periodo de educación superior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 30 de abril al 15 de mayo. Las fechas del próximo proceso no están publicadas.', '2026-04-30', '2026-05-15', NULL),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'corregir', '1326a70c89263f736b3f757bd07e53b9', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte en dinero en una sola cuota. El monto se fija cada año según el presupuesto municipal.
REQUISITOS PRINCIPALES: Registro Social de Hogares en la comuna, entre 40% y 70%; Promedio 6,0 en enseñanza media, o 5,5 en educación superior con todos los ramos aprobados.
LÍMITES: Máximo dos beneficiarios por grupo familiar; No pueden postular funcionarios municipales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'corregir', '671274f8c4aaf15edc56911ff859c8b5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Ayuda mensual de 1,1 UF durante diez meses, según la ordenanza de 2006. La convocatoria 2027 no publica el monto.
REQUISITOS PRINCIPALES: Residir en Florida; Registro Social de Hogares de la comuna de hasta 60%; Tener hasta 23 años y 11 meses; Promedio 6,0 para egresados de cuarto medio 2026 o 5,0 en el segundo semestre de 2026 para quienes ya cursan educación superior; La enseñanza media puede haberse cursado dentro o fuera de la comuna.
LÍMITES: Es Florida de la Región del Biobío, no La Florida de Santiago.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('4f9fa436-5263-48d6-82a2-9f79895ae1ce', 'corregir', '55f4bc39ea35cee67c649dc35670a586', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual.
REQUISITOS PRINCIPALES: Hijo de egresado USS; Primer año de pregrado; Acreditar parentesco.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('51454f1c-5ff8-40a4-aacd-cbeff79838db', 'corregir', '4405091e9aeafbe9a85d50af394ae584', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 20% del arancel anual.
REQUISITOS PRINCIPALES: Ingreso a primer año por admisión regular; Puntaje ponderado mínimo definido por carrera.
LÍMITES: No acumulable con otras becas internas; Excluye gratuidad y arancel ajustado.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('519fa77e-9675-4302-b018-369fad80bd7f', 'corregir', '23b805d84b1197b546f9b871f13c50be', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte en dinero en dos cuotas. En 2026 se repartieron $16.800.000 entre 28 becas; el monto por estudiante no se publica.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Pirque.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'corregir', '03b25143b9f871a359a6e6a369d7d826', false, NULL, NULL, 'Aporte para arancel o para gastos de transporte, materiales y alimentación. El monto depende del presupuesto.', 'Aporte monetario parcial para arancel o gastos de transporte, materiales y alimentación; monto según presupuesto.', 'BENEFICIO: Aporte monetario parcial para arancel o gastos de transporte, materiales y alimentación; monto según presupuesto.
REQUISITOS PRINCIPALES: Residencia y RSH de Curarrehue; Alumno regular superior 2026; Sin rendiciones pendientes; Evaluación socioeconómica y de condiciones familiares; Compromiso de voluntariado y rendición.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('54d25af0-92b8-4e03-8ec0-5916895c9028', 'corregir', '6137f79c4e45f1e751b2cdab1f2f0980', false, NULL, NULL, 'Becas de arancel hasta 35%; la fuente no publica el porcentaje.', 'Becas de arancel hasta 35%; la fuente no publica el porcentaje.', 'BENEFICIO: Becas de arancel hasta 35%; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Título técnico o profesional superior de institución chilena acreditada; Carrera previa relacionada con el programa; Título de hasta 10 años; Para título técnico más antiguo se admite certificado laboral de experiencia.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('554478a6-268a-4e26-827d-e56a0d8c011a', 'corregir', 'a0a1d812b73eec2e8180061c215d0ab9', false, NULL, NULL, NULL, 'Aporte en dinero en una cuota; el monto se fija cada año. Práctica y e-learning reciben la mitad.', 'BENEFICIO: Aporte en dinero en una cuota; el monto se fija cada año. Práctica y e-learning reciben la mitad.
REQUISITOS PRINCIPALES: RSH normalmente hasta 40% y un año comunal, con excepción por emergencia evaluada socialmente; Ingreso nota 6,0 o 5,0 discapacidad; Desde segundo año 4,5; Matrícula, rendición y límites de duración.
LÍMITES: Excluye tesis, título salvo continuidad, preuniversitario, capacitación y contrato público vigente; Se permite un solo cambio de carrera, con autorización.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('557600a2-493d-473c-8249-d54de32b5c69', 'corregir', '343ea8531ded5e2d3d4b09970875f290', false, NULL, NULL, 'Rebaja de arancel anual; la fuente no publica el monto.', 'Rebaja de arancel anual; la fuente no publica el monto.', 'BENEFICIO: Rebaja de arancel anual; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Primer año; Liderazgo en organizaciones/proyectos acreditado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('55a8c454-252a-4cab-a93f-5237f5cd5b51', 'reactivar', 'b2171accf1663653b0b4cfab308e36f8', false, 'Beca Concejo Municipal de Ovalle', NULL, '$500.000 al año en dos cuotas.', 'Aporte municipal de $500.000 al año en dos cuotas para estudiantes de Ovalle.', 'BENEFICIO: $500.000 al año en dos cuotas.
REQUISITOS PRINCIPALES: Residir en Ovalle, acreditar vulnerabilidad y mérito, y estar matriculado en una universidad y carrera acreditadas, un instituto profesional o un centro de formación técnica. Hay categorías académica, artística o literaria, deportiva y discapacidad.
LÍMITES: Los requisitos cambian según la categoría.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 9 al 31 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-03-31', NULL),
  ('55ed985e-7701-4293-9526-e7ddabfa856b', 'corregir', '0653aaadfcddbf7d4281394e289c8169', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 25% del arancel con promedio obligatorio PAES de 795 a menos de 850; 50% desde 850 a menos de 930; 100% desde 930 a menos de 1000.
REQUISITOS PRINCIPALES: Ingreso a primer año; Egreso de media dentro de los dos años anteriores y cumplimiento del tramo de promedio de pruebas obligatorias.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('5981f08c-922c-40b5-85c9-7a9f6a510012', 'corregir', 'f101a2a40536b97997c59b48b36f38f5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención parcial de arancel anual: 40% durante primer año; hasta 50% para quienes acrediten situación socioeconómica hasta el noveno decil, según pauta UC.
REQUISITOS PRINCIPALES: Estudiantes nuevos: egreso el año inmediatamente anterior, puntaje máximo en una de las pruebas PAES especificadas por UC y pertenecer al 10% superior de seleccionados de la carrera; Estudiantes en curso: mejor rendimiento de su promoción según definición de Vicerrectoría Académica.
LÍMITES: La asignación es anual.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('59e502a2-ccd0-49f2-b2a3-4df4b0b0de1e', 'corregir', '856b9b51c3bedd48779113e1e6fda5a9', false, NULL, NULL, 'Descuento de arancel según el convenio y el programa. La fuente no publica el porcentaje.', 'Descuento de arancel según convenio y programa. La fuente no publica el porcentaje.', 'BENEFICIO: Descuento de arancel según el convenio y el programa. La fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Pertenecer a una empresa con convenio y cumplir la admisión del programa correspondiente; La convocatoria 2013 identifica funcionarios de Cinecolor, BF Distribución, Kine Imagen, Aural, Fábula y Chilevisión.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('5a06faae-7a6d-44a7-bb04-c259b8488977', 'corregir', 'eb82a6f28516cabfa9df996853a3d98d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel/saldo o 22 UTM; pasantía condicionada.
REQUISITOS PRINCIPALES: Primera PAES año previo; Mayor promedio CL/M1 entre matriculados.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'corregir', '58b1bfd15d3bdd12dc9f26cbacaac786', false, NULL, 'https://munipedroaguirrecerda.gob.cl/postula-a-la-nueva-beca-municipal-de-educacion-superior-2026/', '$500.000 para los puntajes más altos y $300.000 para los siguientes, una vez al año.', 'Aporte municipal anual de $300.000 o $500.000, según el puntaje.', 'BENEFICIO: $500.000 para los puntajes más altos y $300.000 para los siguientes, una vez al año.
REQUISITOS PRINCIPALES: Residencia y RSH de Pedro Aguirre Cerda; Matrícula 2026 en institución reconocida; Nota anual previa mínimo 6,0 al ingresar a primer año o 5,0 desde segundo año; Incompatibilidades por personal municipal/parentesco previsto, deuda alimenticia y antecedentes de violencia intrafamiliar.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 23 de febrero al 2 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-02-23', '2026-03-02', NULL),
  ('5bf4c919-bd7a-4b12-a579-d22ff74eae35', 'corregir', 'ceff8a8eaebf68f8fe954cbd905155e0', false, 'Beca Municipal PAES Panguipulli', NULL, '$300.000 por estudiante seleccionado (valor 2026).', 'Premio municipal de $300.000 a los mejores puntajes PAES de los establecimientos de Panguipulli (valor 2026).', 'BENEFICIO: $300.000 por estudiante seleccionado (valor 2026).
REQUISITOS PRINCIPALES: Tener uno de los mejores puntajes PAES de los establecimientos de la comuna. En 2026 la recibieron quince estudiantes de ocho establecimientos.
LÍMITES: Es distinta de la Beca Municipal de Mantención, que tiene su propia ficha.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3', 'corregir', 'ff14b03a89ff1a18edcb27955f18eae7', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% de descuento del arancel del primer año de segunda carrera.
REQUISITOS PRINCIPALES: Ser estudiante nuevo y titulado AIEP; Disponibilidad de cupos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('5c6c8dbf-70a4-4c00-ae68-1c4392a31085', 'corregir', 'c949b340bed2212c237fb6ac5d4cb851', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual y 100% de matrícula.
REQUISITOS PRINCIPALES: Mérito deportivo acreditado mediante currículo y carpeta de logros; Evaluación institucional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('5ccc92c6-1cf2-4343-9e30-4b1dbabb7168', 'corregir', 'c20190276d44463f6d30e33da3b67254', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja del arancel por la Ley 21.091. La universidad no publica un porcentaje ni un monto.
REQUISITOS PRINCIPALES: El calendario no detalla los requisitos.
LÍMITES: Es una rebaja del cobro, no una beca en dinero.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('5d1cb63f-a806-4a2e-92b3-50ad3c0cb92a', 'corregir', '71963522707ece46c20298e7a7b59fd1', false, NULL, NULL, 'Ocho cuotas mensuales abril–noviembre: complemento $30.000; básica $57.000; media $70.000; completa $82.000, según modalidad y evaluación.', NULL, NULL, NULL, NULL, NULL, NULL),
  ('5f919505-ad66-404a-bb3c-33dd6995265d', 'corregir', '1d2695e696b76d107baaeb840653a907', false, NULL, NULL, 'Hasta $860.000 del arancel anual.', 'Hasta $860.000 del arancel anual.', 'BENEFICIO: Hasta $860.000 del arancel anual.
REQUISITOS PRINCIPALES: Primer año; 50% menores ingresos; NEM 5,0; Pregrado presencial; Institución acreditada al menos tres años.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, '2026-11-06', NULL),
  ('61343ed1-6067-4ff3-a855-8359299426c4', 'corregir', 'fa8c956bae981ebc1b30348700bbea71', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $50.000 mensuales durante diez meses.
REQUISITOS PRINCIPALES: Estudios técnicos o profesionales de educación superior y residencia permanente en la comuna.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 9 de marzo al 1 de abril. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-04-01', NULL),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'corregir', '6dcef5e32d743759c7a33716bdfd66e4', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $150.000 semestrales para gastos de matrícula, arancel y otros; reajuste según presupuesto anual.
REQUISITOS PRINCIPALES: Nacionalidad chilena; Residencia local de doce meses y RSH; Necesidad económica; Superior reconocido presencial en Chile; Ingreso desde media con nota 5,5; Continuidad con totalidad de ramos del año 2021 aprobados en ese proceso.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 6 al 17 de abril. Las fechas del próximo proceso no están publicadas.', '2026-04-06', '2026-04-17', NULL),
  ('6294c915-cdf0-42fd-9108-f26391938851', 'corregir', 'cdd7900e43f25418e81c03fe9c76bee7', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Copago Bicentenario y Copago CAE: 100% en carreras profesionales/universitarias; 50% en Enfermería, Psicología, Obstetricia y Animación Digital según ficha.
REQUISITOS PRINCIPALES: Admisión regular/directa; Beneficiario de Bicentenario o CAE según modalidad y pagaré suscrito; Renovación: promedio acumulado mínimo 5,5; Avance mínimo 70%; Compromisos financieros y matrícula al día.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6313c90b-4332-4718-acbf-613a6591c8ed', 'corregir', '2065b19b395693efa4173bba216e96a6', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 25% del arancel de primer año.
REQUISITOS PRINCIPALES: Egreso reciente; Diploma internacional con convenio y puntaje destacado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6321fa90-534d-4031-acb2-39e78afb3c6c', 'corregir', '16fc00c446aea3b8d04403694062d89a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Primera etapa: vacante residencial con copago según vulnerabilidad; desde cuarto año beca interna mensual base $160.000 inicial o $120.000 egreso, ajustada si arriendo menor.
REQUISITOS PRINCIPALES: Pregrado regular con cuatro ramos por semestre; Familia fuera de RM salvo excepción; Vulnerabilidad y redes débiles; FOCES/RSH, salud y cuenta propia; Nacionalidad o residencia admisible; Sin beneficio de residencia incompatible.
LÍMITES: Excluye memorista/titulación/práctica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('64dd46e4-c0b3-421b-8877-9b90bcbd5e03', 'reactivar', '1b4c179ee5b6ffce4829509232bd2398', false, 'Beca Municipal Anselmo «Profe Chemo» Osorio Cabildo', NULL, 'Aporte en dinero. El aviso de 2026 no publica el monto.', 'Aporte municipal para estudiantes de educación superior de Cabildo. Antes se llamaba Beca Centenario.', 'BENEFICIO: Aporte en dinero. El aviso de 2026 no publica el monto.
REQUISITOS PRINCIPALES: Estar matriculado y ser alumno regular de educación superior; Registro Social de Hogares de hasta 60%; tener cuenta bancaria; informe social presencial después de enviar la solicitud.
LÍMITES: Antes se llamaba Beca Centenario.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Último proceso conocido: postulación hasta el 30 de mayo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, '2026-05-30', 60),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc', 'desactivar', 'a3719d6c8794b7f871f2a21a8ec6e487', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'corregir', '31c0a22560ebce36b927cd35b3b3b588', false, NULL, NULL, 'Apoyo económico destinado a disminuir los costos de traslado entre Aysén y Coyhaique; la fuente no publica el monto.', 'Apoyo económico destinado a disminuir los costos de traslado entre Aysén y Coyhaique; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico destinado a disminuir los costos de traslado entre Aysén y Coyhaique; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiantes de educación superior de la comuna de Aysén que cursan sus estudios en Coyhaique; Postulación o renovación para el segundo semestre de 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'corregir', '0f728b01858e256434a7552fe64e1710', false, 'Beca Municipal de Enseñanza Superior Cunco', NULL, 'Aporte en dinero para gastos educativos, con rendición. La fuente no publica el monto.', 'Aporte municipal para gastos educativos de estudiantes de educación superior de Cunco.', 'BENEFICIO: Aporte en dinero para gastos educativos, que se debe rendir. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Residir en Cunco según el Registro Social de Hogares; estar matriculado en educación superior; ingreso familiar por persona de hasta $500.000; promedio de cuarto medio de 5,5, o promedio 5,0 y máximo una asignatura reprobada en educación superior.
LÍMITES: Hay evaluación especial con promedio 5,0 y 4,5, respectivamente; no pueden postular quienes estudian una segunda carrera con título, ni quienes postulan a la beca deportiva municipal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('67032cda-7bcc-4b59-8293-6522cd1663ab', 'corregir', '1111a512efd0ce547fb939f6e124e584', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual para cada hermano estudiante regular.
REQUISITOS PRINCIPALES: Parentesco entre hermanos acreditado con certificados de nacimiento; Ambos estudiantes regulares; Reglamento aplica descuento después de beneficios estatales y excluye gratuidad.
LÍMITES: Renovación según reglamento: aprobación anual y reglas de reducción por reprobaciones.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6911b56a-30e5-4638-b9de-388952541ac7', 'corregir', 'e9b9a0c58b78f699f63b9b8bf84c7fe8', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel y matrícula: 50/75/100% según tabla; duración nominal.
REQUISITOS PRINCIPALES: Máximo PAES; Egreso 2025; Selección centralizada 2026.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'corregir', 'c144ac44e0a06be0ef9826e25409ffd9', false, NULL, NULL, '$500.000 fuera de comuna o $200.000 dentro; aporte anual en una cuota.', '$500.000 fuera de comuna o $200.000 dentro; aporte anual en una cuota.', 'BENEFICIO: $500.000 fuera de comuna o $200.000 dentro; aporte anual en una cuota.
REQUISITOS PRINCIPALES: Domicilio/RSH Ancud hasta 60%; Pregrado presencial reconocido; Carrera mínima ocho semestres o CFT cuatro; Ingreso promedio 1°–4° medio 6,0; Superiores promedio anterior 5,0 y menos de tres reprobaciones.
LÍMITES: No incluye modalidades en línea ni semipresenciales; Cambio de carrera excluye renovación.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6a0707bc-b5fe-45da-827f-fcd8fb31ba9c', 'corregir', '59ab83069565bd7ede0db00e218dbb86', false, NULL, NULL, 'Aporte económico anual; la fuente no publica el monto.', 'Aporte económico anual. La fuente no publica el monto.', 'BENEFICIO: Aporte económico anual. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudios en universidad, IP o CFT reconocido; Carrera de al menos cuatro semestres; Matrícula regular y acreditación económica; Un beneficiario por grupo familiar; Se excluyen estudios extranjeros, personas con título previo y mayores de 28 años que trabajan permanentemente.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('6a252421-22bc-4121-acd6-5a2ce84a1929', 'corregir', '44d1a84afd5ebc84c33298a915e88b1f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% de descuento del arancel durante la duración total del programa; cupos limitados definidos anualmente.
REQUISITOS PRINCIPALES: Exalumno UNAB de la Facultad de Odontología que postula al beneficio del programa de especialización.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('6af34d13-b2c0-4c75-b688-2e87a81c4c58', 'corregir', 'e64fa503df5d6ee01e7a96c767a180f4', false, NULL, NULL, 'Apoyo económico para continuidad en educación superior; la fuente no publica el monto.', 'Apoyo económico para continuidad en educación superior; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico para continuidad en educación superior; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiantes de Nancagua en educación superior con buen rendimiento académico; Renovantes sujetos al reglamento municipal.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'corregir', 'ddd86358a95238847ee6ea84ad146e69', false, NULL, NULL, 'Aporte económico municipal; la fuente no publica el monto ni cada cuánto se paga.', 'Aporte económico municipal; la fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Aporte económico municipal; la fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Residencia comunal y vulnerabilidad; Matrícula/alumno regular; RSH e ingresos; Nuevos: cuarto medio 5,5; Profesionales: promedio 4,5 de 2024; Técnicos: 5,0.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6c0662b5-f973-4078-97f0-4f4a3ea9a837', 'corregir', 'bfb6ab46b6175dee3557666339df32a8', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual.
REQUISITOS PRINCIPALES: Padres/hermanos/hijos/cónyuges matriculados el mismo año; Acreditar parentesco.
LÍMITES: Solo integrantes matriculados; Incompatible con otras becas, salvo Excelencia USS.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6cba2ff3-7c1a-4938-b511-d04b384ac4a2', 'corregir', 'dd03d0412684fac1275c750a90f28242', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Matrícula y arancel completos; diez cupos, cinco mujeres y cinco hombres.
REQUISITOS PRINCIPALES: Egreso medio 2026; NEM 6,0; PAES admisión 2027 y Distinción de Trayectoria Educativa; Consentimiento DEMRE; Postulación y matrícula UChile; Sin Gratuidad ni beneficio Mineduc equivalente.
LÍMITES: Renovación: avance 70% primer año y 80% posteriores.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('6de0793f-f3f3-453e-a1db-7b79bd796c88', 'reactivar', 'f97ade2f61c861edb86edfda3a4961e9', false, 'Beca Municipal de Educación Superior Teodoro Schmidt', NULL, '$150.000 en un pago único, o $200.000 con promedio 6,5 o más (valores 2026).', 'Aporte municipal único de $150.000 o $200.000, según el promedio, para estudiantes de educación superior de Teodoro Schmidt (valores 2026).', 'BENEFICIO: $150.000 en un pago único, o $200.000 con promedio 6,5 o más (valores 2026).
REQUISITOS PRINCIPALES: Estar matriculado en educación superior; promedio 5,5 en enseñanza media o 5,0 en educación superior. Los requisitos de 2025 pedían además Registro Social de Hogares de la comuna de hasta 60%.
LÍMITES: Es distinta de la beca de residencia estudiantil, que se postula en agosto.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Último proceso conocido: postulación hasta el 31 de mayo de 2026. Las fechas del próximo proceso no están publicadas.', NULL, '2026-05-31', NULL),
  ('6df00ebf-d945-4d8d-8281-c5ce0c8d4e72', 'corregir', 'c2b7893831b59a1028c2bc71af9405d5', false, NULL, NULL, '$60.000 mensuales para arriendo.', '$60.000 mensuales para arriendo.', 'BENEFICIO: $60.000 mensuales para arriendo.
REQUISITOS PRINCIPALES: Estudiantes de otras comunas en situación vulnerable; Postulación y evaluación socioeconómica; Reglas generales 2024: carrera de ingreso PAES/PSU/PDT, duración formal, matrícula vigente; Antiguos, 70% de asignaturas aprobadas el semestre anterior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6e1979d4-9c61-4b08-a45b-6b6d6e2525ca', 'corregir', '28b431eed3237bcb62609a56fb5392cc', false, NULL, NULL, 'Asignación mensual en dinero; la fuente no publica el monto.', 'Asignación mensual en dinero; la fuente no publica el monto.', 'BENEFICIO: Asignación mensual en dinero; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiante deportista destacado que integre la selección representativa UBB; Certificación de la jefatura de Deportes.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 9 al 27 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-03-27', NULL),
  ('6e1c5af0-ae83-4351-9347-eb40dc09afae', 'corregir', 'a822c232b89206c252c32095c743e519', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 100% del arancel anual.
REQUISITOS PRINCIPALES: Mérito PAES 2024/2025; Selección UNAB 2026; Certificado del simulador.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('6e2e5774-e7f1-4969-b6ee-a8a6cd4d9140', 'corregir', '86879b443e9e68bbda9540a8197a160b', false, NULL, NULL, '$400.000 únicos para gastos académicos, pasajes y alojamiento.', '$400.000 únicos para gastos académicos, pasajes y alojamiento.', 'BENEFICIO: $400.000 únicos para gastos académicos, pasajes y alojamiento.
REQUISITOS PRINCIPALES: Residencia y RSH comunal; Regular en superior reconocido; Ingreso NEM 6,0 o continuidad promedio 5,0; Sin título profesional ni posgrado; Cuenta bancaria propia.
LÍMITES: Solo envío digital; La matrícula puede ser anterior; no se aceptan gastos de combustible ni compras con crédito.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'corregir', '5c209e1d9f95270c9298f8775689d5c3', false, NULL, NULL, 'Aporte monetario en diez mensualidades; la fuente no publica el monto. Destinado a gastos educativos rendibles.', 'Aporte monetario en diez mensualidades; la fuente no publica el monto. Destinado a gastos educativos rendibles.', 'BENEFICIO: Aporte monetario en diez mensualidades; la fuente no publica el monto. Destinado a gastos educativos rendibles.
REQUISITOS PRINCIPALES: Residencia local mínima de un año; RSH hasta 60% con excepción evaluada por DIDECO; Primer ingreso universitario con NEM 5,9 o técnico 5,4; Continuidad con 80% de asignaturas aprobadas y no más de dos semestres de atraso; Sin título profesional previo; Continuidad afín desde título técnico permitida.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 30 de marzo al 14 de abril. Las fechas del próximo proceso no están publicadas.', '2026-03-30', '2026-04-14', 60),
  ('6fc9b420-ae9b-4e94-94ed-83b7b2ed7673', 'corregir', '7fa272d5cc63dd7dda5ebfa60db39b3c', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 1,5 UTM mensuales de marzo a diciembre para educación superior presencial. Pasajes son una modalidad separada; Concejo Municipal permite máximo conjunto de 2 UTM mensuales.
REQUISITOS PRINCIPALES: Residencia familiar habitual en Primavera; Estudios presenciales fuera de la comuna en entidad reconocida; Promedio superior mínimo 4,5 y RSH hasta 80%; Sin título técnico o universitario previo ni beca de mantención JUNAEB; Régimen de excepción PIE/discapacidad definido en reglamento.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('702970f1-94de-4951-b7af-b58923e0315b', 'corregir', 'd65c121c56238be3a02cfc93b465149d', false, NULL, NULL, 'Aporte de la institución al arancel anual, definido por carrera. Ejemplo de 2026 en Periodismo: $728.815.', 'Aporte de la institución al arancel anual, definido por carrera. Ejemplo de 2026 en Periodismo: $728.815.', 'BENEFICIO: Aporte de la institución al arancel anual, definido por carrera. Ejemplo de 2026 en Periodismo: $728.815.
REQUISITOS PRINCIPALES: Estudiante nuevo o antiguo matriculado en UdeC y sin gratuidad; Acceso a la Beca Interna sin postular, segun la ficha oficial de carrera.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('70532341-595c-417b-bd04-226946138bcb', 'corregir', '0d1916912c952089737ccb13c6b9036a', false, NULL, NULL, 'Rebaja de arancel mensual; la fuente no publica el porcentaje', 'Rebaja de arancel mensual; la fuente no publica el porcentaje', 'BENEFICIO: Rebaja de arancel mensual; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Ser hijo/a o cónyuge de funcionario/a de la Universidad Adolfo Ibáñez.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('7073f982-63ec-46c1-8938-27c7ee13048c', 'corregir', '5fa2b2bf1fd08e91a2eb57ace7546c40', false, NULL, 'https://www.independencia.cl/tramites-y-servicios/ayuda-social', 'Aporte de hasta $250.000 para gastos de continuidad superior, sujeto a adjudicación y rendición.', 'Aporte de hasta $250.000 para gastos de continuidad superior, sujeto a adjudicación y rendición.', 'BENEFICIO: Aporte de hasta $250.000 para gastos de continuidad superior, sujeto a adjudicación y rendición.
REQUISITOS PRINCIPALES: Domicilio comunal; Alumno regular en institución reconocida; RSH no superior a 90%; Nota primer semestre 2026 mínima 5,0; Ausencia de inhabilidades artículo 10 y postulación completa.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('71116d23-3945-46cb-9394-46ef67db49fd', 'corregir', '0f036bd727d8bc427dfc35db141fab87', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 50% del arancel anual por la duración nominal de la carrera.
REQUISITOS PRINCIPALES: Egreso de enseñanza media del año en curso o anterior; Mayor puntaje ponderado por admisión especial centralizada Deportista en Formación Élite.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('711ab725-9055-42c3-98a7-87db939611d0', 'corregir', 'd995af10a2df8218d3441f4650dacd78', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte anual de $100.000.
REQUISITOS PRINCIPALES: Residencia y RSH vigente en Andacollo; Alumno regular universitario público o privado; Formulario y antecedentes exigidos; Incompatible con Pedro Regalado Videla, Gabriela Mistral, hijos de pirquineros fallecidos y beca para personas con discapacidad.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('725bd129-0f0e-4f93-84ae-b2435a4a505a', 'corregir', 'ddca997b96a0e5bef285b61edeee8d04', false, NULL, NULL, 'Ayuda económica municipal; la fuente no publica el monto.', 'Ayuda económica municipal; la fuente no publica el monto.', 'BENEFICIO: Ayuda económica municipal; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Jóvenes de San Esteban matriculados en educación superior; Vulnerabilidad del grupo familiar evaluada por DIDECO.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('72c5f34c-9def-4bbd-83f2-03ed9f03bb16', 'corregir', '6a622000f24cc81e7fc389520e87dbbf', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% del arancel diferenciado y básico del año siguiente; si terminó estudios se sustituye por 100% del trámite de titulación o graduación.
REQUISITOS PRINCIPALES: Elegido alumno más destacado por su facultad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('73e995f5-9a74-40b3-980c-86433f6f2982', 'desactivar', 'f88557abbdac97db68fdf51cd3d431df', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'corregir', '1b5230c0b2e3b7dc74b3992ad5e2f095', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Alimentación mediante tarjeta.
REQUISITOS PRINCIPALES: Regular profesional o técnico; Necesidad económica; Primer año NEM 5,5; Superiores promedio último semestre al menos promedio de carrera y 4,5; Sin sanción ejecutada; Restricciones de títulos previos y duración.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 22 de enero al 12 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-01-22', '2026-03-12', NULL),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085', 'reactivar', '066835c83e92211569ee08f7cd50330c', false, 'Beca Municipal de Educación Superior Petorca', NULL, 'Aporte en dinero para mantención. La fuente no publica el monto.', 'Aporte municipal de mantención para estudiantes de educación superior de Petorca.', 'BENEFICIO: Aporte en dinero para mantención. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Residir en Petorca; Registro Social de Hogares entre 40% y 60%; ser alumno regular de una carrera técnica o profesional o de las Fuerzas Armadas; haber aprobado el 100% de las asignaturas.
LÍMITES: No es compatible con la Casa Hogar municipal.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 14 al 21 de octubre. Las fechas del próximo proceso no están publicadas.', '2026-10-14', '2026-10-21', NULL),
  ('763f0abc-41bb-4e5e-87ee-22f36512f900', 'corregir', '94db1dcd3c7ec54fa8c507d940fdc6db', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Descuento anual entre 10% y 50% del copago entre arancel de referencia y real o ajustado.
REQUISITOS PRINCIPALES: Pregrado regular en misma carrera tras dos semestres; CAE al 100% del arancel referencial; Avance 80%, mínimo 30 créditos por semestre salvo excepciones y promedio exigido por carrera; Insuficiencia económica; Sin otra rebaja institucional/estatal.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('76c33271-0c0c-4272-bfd8-aaac404ceb66', 'corregir', 'b0c5b0200b1d5eb96fe19a88499719da', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel/saldo o 22 UTM según otra cobertura.
REQUISITOS PRINCIPALES: Egreso previo; NEM 6,3; Criterios de ranking y puntaje relativo.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('76dd2495-a281-43f2-a696-aa0353e9501e', 'corregir', 'f50872ce34195aab007d22e12e588db3', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte en dinero. El monto de 2026 no está publicado.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Codegua; La fuente de 2026 no detalla los demás requisitos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'corregir', '26c80677d5efc0cf1149658822d8abd8', false, NULL, NULL, 'Educación superior: $270.000 sector urbano o $300.000 sector rural; la fuente no publica cada cuánto se paga.', 'Educación superior: $270.000 sector urbano o $300.000 sector rural; la fuente no publica cada cuánto se paga.', 'BENEFICIO: Educación superior: $270.000 sector urbano o $300.000 sector rural; la fuente no publica cada cuánto se paga.
REQUISITOS PRINCIPALES: Matrícula superior técnica o universitaria; RSH comunal hasta 40% y promedio del año anterior o último cursado 5,0; Ambas condiciones admiten excepción por necesidad acreditada.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, 40),
  ('7becac1b-17c8-4653-babf-1d5dd8c9b726', 'corregir', '0f09741b71c7fd0dd3f86d37a98e3613', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Alojamiento en residencias autogestionadas; los residentes contribuyen a los servicios básicos.
REQUISITOS PRINCIPALES: Estudiantes de pregrado provenientes de fuera de Temuco que necesitan alojamiento; Selección contempla antecedentes académicos y socioeconómicos y revisión académica para renovar.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('7c4cf49e-9e43-432a-b662-a72837ca5a94', 'corregir', 'a293fba40e99ed8ba12f0c251731ef4a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Residencia en Antofagasta o Coquimbo.
REQUISITOS PRINCIPALES: Estudiante UCN; Evaluación académica, socioeconómica y psicológica.
LÍMITES: Cupos limitados.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('7c8d64e0-054e-4045-92bb-4dbd5cfdbc34', 'corregir', '06ea21923bea2f7fbd9a072e5f309628', false, NULL, NULL, 'Beca interna de apoyo arancelario por excelencia deportiva; la fuente no publica el porcentaje ni el monto.', 'Beca interna de apoyo arancelario por excelencia deportiva; la fuente no publica el porcentaje ni el monto.', 'BENEFICIO: Beca interna de apoyo arancelario por excelencia deportiva; la fuente no publica el porcentaje ni el monto.
REQUISITOS PRINCIPALES: Nuevos: currículo deportivo con acreditación certificada en admisión; Antiguos: dos años ininterrumpidos en selección UVM y postulación por jefatura y cuerpo técnico; Solo deportes desarrollados oficialmente; Selección según necesidades del plantel.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('7ce99804-4de5-4254-b013-0103abb90ff0', 'corregir', 'ae8cbd9b1401aff097148a3711b4f9cd', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte mensual por un máximo de ocho meses al año, de abril a noviembre. El monto se fija cada año.
REQUISITOS PRINCIPALES: Tres años de residencia en Pelluhue según el Registro Social de Hogares; Tramo de hasta 70%; Estar matriculado en educación superior o en una escuela matriz de orden y seguridad; Desde 2027 se pide promedio 5,0 en enseñanza media o 4,5 en educación superior.
LÍMITES: No incluye carreras 100% e-learning; Se entrega a un integrante por familia y, como excepción, a dos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'corregir', 'ee2abe1812cae81c035076661a5ef725', false, NULL, NULL, '$60.000 mensuales general o $100.000 modalidad PAES; marzo–diciembre.', '$60.000 mensuales general o $100.000 modalidad PAES; marzo–diciembre.', 'BENEFICIO: $60.000 mensuales general o $100.000 modalidad PAES; marzo–diciembre.
REQUISITOS PRINCIPALES: Residencia/RSH Los Ángeles; Institución acreditada; Necesidad económica; Ingreso 2025 con notas al menos 5,5; Superiores último semestre 5,0; PAES ponderado 800 y egreso municipal inmediato para modalidad especial.
LÍMITES: Un integrante por familia; Excluye familias con funcionario municipal o de educación, salud o cementerio municipal; No se puede recibir más de una modalidad.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('7d95bc16-d5ae-43cd-93de-ffb012951f37', 'corregir', '01c1cfa50ba97c82ea77f9e305af2bfa', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 50% del arancel real. Aunque el nombre dice matrícula, cubre arancel.
REQUISITOS PRINCIPALES: Primer puntaje seleccionado y matriculado de cada carrera; Aplicable sin beneficios o con becas/créditos de arancel Mineduc; Gratuidad prevalece.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('7dab4aa9-2da1-48f5-b984-e14ffcd7ece3', 'corregir', 'c3547f8ab106debfa90885ff7e1cddfa', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de diferencia arancel lista–referencia; 50% en Enfermería, Psicología, Obstetricia y Animación Digital.
REQUISITOS PRINCIPALES: Beneficiario CAE con pagaré bancario suscrito; Para renovar: promedio acumulado mínimo 5,5, avance de 70%, obligaciones financieras al día y matrícula en plazo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'corregir', '392b4fd7a6ce183c90a9489e83b717a7', false, NULL, NULL, 'Fondos de libre disposición para contribuir a gastos de mantención de pregrado; monto y número varían por programa y donación anual. La fuente no publica el monto ni cada cuánto se paga.', 'Fondos de libre disposición para contribuir a gastos de mantención de pregrado; monto y número varían por programa y donación anual. La fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Fondos de libre disposición para contribuir a gastos de mantención de pregrado; monto y número varían por programa y donación anual. La fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Matrícula UFRO de pregrado; Financiamiento del arancel por Mineduc, Ingresa o UFRO; Vulnerabilidad socioeconómica acreditada y entrevista DDE; Condiciones generales de compatibilidad; Avance académico y promedio mínimo según cohorte; Condiciones particulares dependen del programa.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('80a979fa-fbf4-4f67-9f7a-af5b6b77e6fb', 'corregir', 'd4f1c4d455691e1c794a109cce827046', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $600.000 al año, en diez cuotas de $60.000. En 2026 hubo 87 cupos.
REQUISITOS PRINCIPALES: Residir en la comuna desde hace al menos tres meses; Registro Social de Hogares de hasta 70%; Promedio 5,5 en enseñanza media o 4,5 en educación superior.
LÍMITES: No es compatible con la Beca Hogar Universitario Limarí ni con la beca PAES del mismo año; No pueden postular quienes ya tienen un título ni funcionarios municipales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'corregir', 'e773a9b2e75f83f3b36d69612e2843b8', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Educación superior: $250.000; 718 cupos en esa categoría.
REQUISITOS PRINCIPALES: Residencia/RSH de San Bernardo, tramos 40%–70%; Alumno regular 2026; Primer ingreso: notas de cuarto medio 6,5; Continuidad: promedio previo 5,5; Declaración de ingresos y restricciones de personal municipal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('825e30aa-51eb-4d0a-aba5-7a25a3ea508e', 'corregir', '67a914032d20dfe1fb413b00e3b8f064', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte en dinero para traslado, estadía, mensualidades o matrícula. En 2026 se entregaron 160 becas; el monto por estudiante no se publica.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Vicuña.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('82c2c767-66b0-4366-9056-f33c4be2e707', 'corregir', '6ba4a69b64bcf7544f447e53b7102d99', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel desde fallecimiento hasta duración oficial más año de gracia.
REQUISITOS PRINCIPALES: Incorporación al plan en matrícula; Fallecimiento del sostenedor.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('83155f59-8a14-4f44-911b-9c9225a5d06a', 'corregir', '5bfe59c0e8da909ea780c8533295a41e', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel completo de primer año.
REQUISITOS PRINCIPALES: Primero matriculado por ponderación; Egreso previo; PAES ponderada 750.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db', 'corregir', '1ee4b49376f8a5d14789822552fac0fa', false, NULL, NULL, 'Apoyo económico anual; la fuente no publica el monto.', 'Apoyo económico anual; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico anual; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiante de familia de Teno, buen rendimiento académico acreditado con notas y condición de alumno regular; Primer ingreso superior presenta NEM.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('8595e873-ce70-4269-bf04-2ccaff04662c', 'corregir', 'ea7d6bb8f8679ec2c7d55894deafcb44', false, NULL, NULL, '$400.000 al año en dos cuotas semestrales de $200.000.', '$400.000 al año en dos cuotas semestrales de $200.000.', 'BENEFICIO: $400.000 al año en dos cuotas semestrales de $200.000.
REQUISITOS PRINCIPALES: Domicilio familiar en Quellón acreditado por RSH, hasta 70%; Primer ingreso: egreso municipal/subvencionado y promedio 2024 de 6,0; Continuidad superior: promedio 2024 de 5,0; Técnico a profesional: 6,0; Pregrado presencial, salvo práctica o tesis con calidad regular.
LÍMITES: No cubre segundas carreras, excepto continuidad de estudios; Incompatible con becas municipales Hijos de Pescadores, CEA y Mujer Trabajadora; Excluye funcionarios municipales, DESAM y concejales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('85a5e73c-b05f-4d22-83f5-4d5a7dc007d8', 'corregir', '85f85d9df17a6206dd44d56fb279514c', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Dinero para alimentación: $3.300 por día cubierto; lunes, miércoles y viernes del período académico.
REQUISITOS PRINCIPALES: Matrícula vigente; Domicilio familiar fuera de la provincia de Valparaíso; Déficit socioeconómico acreditado; Sin BAES.
LÍMITES: Excluye vacaciones, feriados y recesos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Segundo semestre de 2026: del 4 al 21 de agosto. Las fechas del próximo proceso no están publicadas.', '2026-08-04', '2026-08-21', NULL),
  ('86a972ff-4d96-4866-8e70-af58d0271f31', 'corregir', '992e72a2091c53cd95670cd4563856b3', false, NULL, NULL, 'Aporte en dinero. La fuente no publica el monto.', NULL, 'BENEFICIO: Aporte municipal en dinero para estudiantes que ingresan a educación superior. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Modalidad Incentivo: estudiantes del Liceo Trapaqueante con NEM desde 5,5 y calificación socioeconómica menor al 60% en el RSH; La modalidad Excelencia es distinta: NEM superior a 6,0, sin considerar nivel socioeconómico; La fuente incluye estudiantes de CFT y universidades.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('86cad381-f81f-4b75-92f6-e8b5a17ba04e', 'corregir', '8bf149454f0ba76e410e9ad9002ca47a', false, NULL, NULL, 'Descuento de 20% a 70% del arancel anual según carrera, campus y tramo de puntaje ponderado.', 'Descuento de 20% a 70% del arancel anual según carrera, campus y tramo de puntaje ponderado.', 'BENEFICIO: Descuento de 20% a 70% del arancel anual según carrera, campus y tramo de puntaje ponderado.
REQUISITOS PRINCIPALES: Egreso 2024/2025; Primera matrícula; Centralizada 2026; Tramo ponderado aplicable.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('875b069b-2c8b-4685-a262-3f60a3d95745', 'corregir', '7e4f824cf60551ca9d021048250823ef', false, NULL, NULL, '$150.000 por estudiante (valor 2026).', '$150.000 por estudiante (valor 2026).', 'BENEFICIO: $150.000 por estudiante (valor 2026).
REQUISITOS PRINCIPALES: Residencia local, alumno regular superior, vulnerabilidad hasta 60%; Notas de media 6,0 o superior 5,0.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('890fd860-4849-4926-b966-f5bff508a257', 'corregir', '61d59f54e7211af223acbf5dff3e0d1f', false, NULL, 'https://municipalidadsanramon.cl/2026/10/08/180-estudiantes-de-san-ramon-recibieron-beca-de-educacion-superior/', NULL, NULL, 'BENEFICIO: $100.000 por estudiante. En 2026 se entregaron 151 becas, por quinto año consecutivo.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de San Ramón.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'corregir', '8f44129292d0160ede41edd707e0e5e6', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Apoyo monetario para gastos de estudios en dos cuotas; monto individual no fijado en el reglamento leído.
REQUISITOS PRINCIPALES: Residencia en Yungay; RSH hasta 60%; Hasta 28 años; NEM mínimo 5,8 al ingresar; Continuidad exige aprobación del año anterior; Educación superior reconocida y restricciones de modalidad.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 2 al 31 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-02', '2026-03-31', NULL),
  ('8ad49966-ad42-437a-9033-686fb2c5eb05', 'corregir', '2aea260b9ca2f787aea9a0c9604f1825', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $23.000 mensuales para universitarios y $18.000 mensuales para estudiantes técnicos, de marzo a diciembre (valores 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Bulnes; En 2026 la recibieron 351 estudiantes: 264 universitarios y 87 técnicos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('8b13ae4f-4d2c-4e03-8da1-54f5f424fea8', 'corregir', 'b68be02032839bd45b608dd8fc460f91', false, NULL, NULL, 'Apoyo económico al pago de mensualidades; la fuente no publica el monto ni cada cuánto se paga.', 'Apoyo económico al pago de mensualidades; la fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Apoyo económico al pago de mensualidades; la fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Vecino de Curacaví que estudia primera carrera superior y acredita situación económica que amerita la ayuda.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('8bd0297f-36fe-4163-8f6b-1e715fd5179b', 'reactivar', 'fd71280f804a26ae4d32db016116c0e7', false, 'Beca Municipalidad de Punta Arenas en convenio con la USS', NULL, NULL, 'Descuento de 10% o 15% del arancel en la Universidad San Sebastián para egresados de ocho colegios de Punta Arenas.', 'BENEFICIO: Descuento sobre el arancel anual en la Universidad San Sebastián: 10% en Medicina, Odontología, Kinesiología, Tecnología Médica y Medicina Veterinaria, y 15% en las demás carreras.
REQUISITOS PRINCIPALES: Haber egresado el año anterior de uno de los ocho establecimientos de Punta Arenas que nombra la universidad.
LÍMITES: Solo sirve para estudiar en la Universidad San Sebastián.
DOCUMENTOS REQUERIDOS: Licencia de enseñanza media.', 'La universidad la ofrece para la admisión 2027. No publica fechas propias de postulación.', NULL, NULL, NULL),
  ('8c92fdba-65f3-4aee-96c8-e0c1db40d654', 'corregir', 'ca345d85037c4d945afbccde03dd2b64', false, NULL, NULL, '30% del arancel y 100% de la matrícula en carreras en línea.', 'Rebaja de 30% del arancel y 100% de la matrícula en carreras en línea, por convenio de empresa.', 'BENEFICIO: 30% del arancel y 100% de la matrícula en carreras en línea.
REQUISITOS PRINCIPALES: Ser colaborador/a de Constructora Gardilcic y matricularse en carrera online incluida en el convenio.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('8cd18541-622b-49dc-8979-e2ad429488ac', 'corregir', '88a13c844c032251466354751c2738b4', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta seis mensualidades consecutivas de arancel; sin matrícula.
REQUISITOS PRINCIPALES: Regular vespertino; Trabajador dependiente que financia sus estudios; Cesantía involuntaria.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('8db019ff-fe62-4bfe-b2de-5376be1ae71d', 'corregir', 'f6245fb56eeef9c5f2f0b7853a9e0f44', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual.
REQUISITOS PRINCIPALES: Primera matrícula de pregrado por admisión centralizada; Hermano regular de pregrado UFT; Sin gratuidad ni becas ministeriales según regla general; No acumulable con otras becas internas.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('8e47bc49-ad0c-428b-a373-1d8082267d2e', 'corregir', '1344697507e94690eb8182602f397fa4', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte en dinero para gastos de estudio. El monto por estudiante no está publicado para 2025 ni 2026.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de La Calera, con Registro Social de Hogares; En 2025 se pidió promedio 6,0, 5,5 o 5,0 según el caso.
LÍMITES: Para renovar se aceptan como máximo dos ramos reprobados; La renovación de 2026 fue solo para quienes recibieron la beca en el primer semestre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('8e7ebac6-bb29-44e4-b665-99063e08117e', 'inactiva', '8a0bd1e9c4cf0ec0249f1e3eb3e9856a', true, NULL, NULL, NULL, NULL, NULL, 'El último proceso conocido cerró el 28 de julio de 2023. No hay fuente posterior.', NULL, NULL, NULL),
  ('8f084c77-beea-4f88-b3e5-05b9ce35152f', 'corregir', 'fc728468fa54ed0f5394885f1a56fff3', false, NULL, NULL, 'Aporte único de $300.000.', 'Aporte único de $300.000.', 'BENEFICIO: Aporte único de $300.000.
REQUISITOS PRINCIPALES: Alumno regular 2026; RSH hasta 60%; Primer año nota de cuarto medio 6,0; Segundo año en adelante promedio previo 5,0; Evaluación socioeconómica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('8f8b4b5f-1231-4ae9-9207-c6637a09f4de', 'corregir', '43753003c317598c16c4f1ea96627b1a', false, NULL, NULL, '5% del arancel diferenciado para hermanos o matrimonio.', NULL, 'BENEFICIO: Rebaja de 5% del arancel diferenciado para estudiantes con parentesco de hermanos o matrimonio.
REQUISITOS PRINCIPALES: Ser estudiante UTA y tener parentesco de hermanos o matrimonio con otro estudiante UTA; No es renovable; Se postula cada semestre.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('90707e2d-91e0-4019-a4b4-fe6b2f7e08cc', 'reactivar', '71989d4803522d4d2dfc6df097830192', false, 'Beneficio Estudiantil Municipal Lautaro', NULL, '$185.000 en un pago único (valor 2026).', 'Aporte municipal único de $185.000 para estudiantes de educación superior de Lautaro, desde segundo año (valor 2026).', 'BENEFICIO: $185.000 en un pago único (valor 2026). En 2026 hubo 70 cupos.
REQUISITOS PRINCIPALES: Cursar desde segundo año de una carrera técnica o profesional; residir en Lautaro; Registro Social de Hogares de hasta 50%; promedio 5,5 en el año anterior de educación superior; tener cuenta bancaria propia.
LÍMITES: Se aceptan hasta dos beneficiarios por familia; si hay más postulantes que cupos, tienen prioridad quienes no reciben gratuidad ni una beca estatal completa.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 16 al 20 de marzo, en forma presencial. Las fechas del próximo proceso no están publicadas.', '2026-03-16', '2026-03-20', 50),
  ('914b8c1b-8f90-4c85-bdd1-024cf76b54b7', 'corregir', '3422eb61b21c295f4ba84cc4b5a7a423', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 50 UF anuales para gastos de manutención, en 10 cuotas iguales y sucesivas desde marzo; no es descuento de arancel.
REQUISITOS PRINCIPALES: Egreso 2024 o 2025 de establecimiento municipal, particular subvencionado o SLEP fuera de RM y Valparaíso (con excepción de ubicación para Isla de Pascua y Juan Fernández); Puntaje ponderado mínimo 850 en Peñalolén o 840 en Viña del Mar; Selección centralizada ACCESO/DEMRE y matrícula UAI en primer semestre 2026.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('917f5bbf-97ca-47ab-9992-3148b8a88f4e', 'corregir', 'ac9505f8bb721a3f08d7e335fb9e44bb', false, NULL, NULL, 'Aporte en dinero para estudiantes de educación superior. La fuente no publica el monto.', NULL, 'BENEFICIO: Apoyo económico municipal para estudiantes de educación superior de la comuna de Los Vilos.
REQUISITOS PRINCIPALES: Ser residente de la comuna de Los Vilos (tener Registro Social de Hogares en la comuna); Estar matriculado en una institución de educación superior reconocida por el Estado; Promedio mínimo de notas de 5,0 para recién egresados de enseñanza media y de 4,0 para quienes ya cursan estudios superiores; Acreditar situación socioeconómica vulnerable.
LÍMITES: No puede exceder en más de un semestre la duración formal de la carrera, previa evaluación social.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Último proceso publicado: del 3 al 18 de febrero de 2025, de forma presencial en el Departamento Social de la municipalidad. Las fechas del próximo proceso no están publicadas.', NULL, NULL, NULL),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37', 'corregir', 'd7df0eeca6afd5516e12f064b31f66b9', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 50% a 100% del saldo de arancel después de becas externas, según comité y cupos; UST, IP y CFT, incluida modalidad online.
REQUISITOS PRINCIPALES: Alto rendimiento con presencia regional, nacional o internacional; FUAS 2026.
LÍMITES: Renovación: aprobar 75% de asignaturas, informe DAE, mantener condición activa con 75% de participación, regularidad y conducta adecuada.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('935bf4e5-e962-4c04-8a08-4033f94f23eb', 'corregir', '597d51e25c74a89803236f1fd4293f0f', false, NULL, NULL, 'Aporte económico para continuidad de estudios superiores. La fuente no publica el monto ni cada cuánto se paga.', 'Aporte económico para continuidad de estudios superiores. La fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Aporte económico para continuidad de estudios superiores. La fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Estudiantes con continuidad de estudios en educación superior.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('93c1b7f1-5b87-4e40-9568-cd9670c2e64e', 'corregir', '1a4ee52f1ede700d836f3f0bf568cdb4', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Residencia en un hogar municipal para estudiantes de educación superior en Concepción.
REQUISITOS PRINCIPALES: Postulante nuevo o renovante; Acreditar residencia familiar, antecedentes académicos, matrícula/alumno regular y RSH conforme al formulario 2025; No pueden postular personas ya tituladas técnica o profesionalmente; Criterios específicos de nota dependen de situación académica y apelación.
DOCUMENTOS REQUERIDOS: Cédula; Certificado de residencia; Notas y malla según nivel; Matrícula o alumno regular; Cartola RSH; Posibles antecedentes adicionales a criterio de comisión.', NULL, NULL, NULL, NULL),
  ('93ebee9a-8f5e-4c87-bf62-a5c4b924afaf', 'corregir', 'fc491ad4141659609634151d16e9dc0f', false, NULL, NULL, 'Apoyo para cubrir total o parcialmente matrícula y/o arancel por necesidad socioeconómica; la fuente no publica el monto.', 'Apoyo para cubrir total o parcialmente matrícula y/o arancel por necesidad socioeconómica; la fuente no publica el monto.', 'BENEFICIO: Apoyo para cubrir total o parcialmente matrícula y/o arancel por necesidad socioeconómica; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiante que por motivos personales o familiares no puede cubrir total o parcialmente matrícula y/o arancel; Condiciones particulares se fijan anualmente.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('93ec1013-173d-4c9d-a9ed-4c40aff29e99', 'corregir', '06b63a01fe833ea31f378c1c20c7d6f3', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual al segundo y siguientes integrantes de la familia.
REQUISITOS PRINCIPALES: Vínculo de padre, madre, hijo, hermano o cónyuge con estudiante regular UCEN; Acreditar nacimiento o matrimonio al matricularse.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('94012252-50e7-46d9-a1be-42130fc46942', 'corregir', '95826534da484c3262ae2be6ce1f330c', false, NULL, NULL, '$65.000 mensuales para alojamiento.', '$65.000 mensuales para alojamiento.', 'BENEFICIO: $65.000 mensuales para alojamiento.
REQUISITOS PRINCIPALES: Matrícula vigente; Domicilio familiar fuera de la provincia de Valparaíso; Déficit socioeconómico.
LÍMITES: Renovación de primer año exige promedio semestral 4,5; Incompatible con otras ayudas en dinero salvo Madres y Padres.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Segundo semestre de 2026: del 4 al 21 de agosto. Las fechas del próximo proceso no están publicadas.', '2026-08-04', '2026-08-21', NULL),
  ('94c3abb1-c020-48e2-b8bd-ad8f8e589fb7', 'reactivar', 'a368767117d9c54e52fff6d2882b1015', false, NULL, NULL, 'Aporte en dinero en dos cuotas semestrales. El monto se fija cada año.', 'Aporte municipal en dos cuotas para egresados de liceos de Tucapel que ingresan a la universidad o a un instituto profesional.', 'BENEFICIO: Aporte en dinero en dos cuotas semestrales. El monto se fija cada año.
REQUISITOS PRINCIPALES: Haber egresado el año anterior del Liceo de Huépil, el Liceo Andrés Alcázar o el Colegio San Diego de Alcalá; promedio 6,0 en enseñanza media y promedio PAES de 700 puntos en Lenguaje y Matemáticas; cursar una carrera de ocho semestres o más; Registro Social de Hogares de hasta 70%, con evaluación especial hasta 80%.
LÍMITES: Para renovar se pide promedio 5,0 y menos de dos ramos reprobados; no es compatible con el Bono de Movilización ni con la Beca Deportiva.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: postulantes nuevos del 2 al 31 de marzo y renovantes del 3 al 31 de agosto. Las fechas del próximo proceso no están publicadas.', '2026-03-02', '2026-03-31', NULL),
  ('94f20830-16a1-403c-be90-677024a674ec', 'corregir', '79b0ea64da130fd4ff5d51d63ad139be', false, NULL, NULL, 'Dinero mensual para movilización; la fuente no publica el monto; pagos marzo–diciembre.', 'Dinero mensual para movilización; la fuente no publica el monto; pagos marzo–diciembre.', 'BENEFICIO: Dinero mensual para movilización; la fuente no publica el monto; pagos marzo–diciembre.
REQUISITOS PRINCIPALES: Educación superior universitaria, IP o CFT; Desplazamiento diario o semanal desde/hacia Renaico; Carencia económica acreditada en formulario.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'corregir', '84970989a13613c64a73fc9572e9d0e0', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte municipal de $250.000 en dos cuotas; primera por cheque nominativo y segunda por Cuenta RUT, condicionada a certificado de alumno regular del segundo semestre.
REQUISITOS PRINCIPALES: Residencia en Illapel acreditada por RSH actualizado; Estudiante de educación superior en institución reconocida por el Estado; Dentro de la duración de la carrera, con congelación informada cuando corresponda; Evaluación: RSH 20%, visita social 30%, notas 30%, distancia 20%; Excluye título profesional previo, práctica profesional, cursos sin título, reprobaciones del último año/semestre, congelación no informada y parentesco hasta tercer grado con autoridades/jefaturas; Excluye CFT estatal con gratuidad salvo estudiantes rurales; Servicio comunitario no es excluyente de postulación; Participación en ceremonia o representante excepcional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('9635ce70-13f6-427d-a012-6d470a51d2d0', 'desactivar', '866b0517b6f02d5c13038fc5f4c83379', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('963b7c61-9e4b-46f5-8bc4-379299acfc03', 'corregir', 'abcda9b0d1abdbf1bd46e4dd598c0c5b', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $300.000 por estudiante de carrera profesional y $150.000 por estudiante de carrera técnica; dos cuotas de 50% cada una.
REQUISITOS PRINCIPALES: Estudiantes superiores de La Cruz en situación de vulnerabilidad socioeconómica; Se considera continuidad de estudios antes de la segunda cuota.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('9673a00c-aa29-4217-b638-9851f82efff4', 'corregir', 'e18305558a1e2e4830ca9560cb0c2025', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $700.000 anuales para gastos de educación.
REQUISITOS PRINCIPALES: Segundo ciclo básico en escuela de Curepto y media en Liceo Luis Correa Rojas; Sin repetición; NEM mínimo 6,0; Egreso el año previo; Ingreso a universidad CRUCH o adscrita a admisión; RSH hasta 60% y necesidad económica.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'corregir', '6bcce6b00d3e434695c80d3d0842443e', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $350.000 en un pago anual; 160 cupos anunciados.
REQUISITOS PRINCIPALES: Residencia y RSH de Puyehue; Matrícula en institución reconocida; Notas mínimo 5,0; Ingresos per cápita y personales hasta $365.000; Sin rendiciones pendientes; Incompatible con Beca Indígena, BPR y beca deportiva municipal.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('96d3c47f-d79d-493f-b178-9cfd99714599', 'corregir', '394db130bcf49f07a7dfc59b3bcc4f4f', false, NULL, NULL, '$400.000 mensuales marzo–diciembre mediante transferencia.', '$400.000 mensuales marzo–diciembre mediante transferencia.', 'BENEFICIO: $400.000 mensuales marzo–diciembre mediante transferencia.
REQUISITOS PRINCIPALES: Regular de educación superior continental; Residencia Rapa Nui habilitada por Ley 21.070; Vulnerabilidad socioeconómica; Acreditar ingresos.
LÍMITES: Hay 80 cupos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('97495e4e-2b93-4704-b80d-308605f92db4', 'corregir', '1eebe8241ed815ba3afa1410525c5f3f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Entre $35.000 y $69.000 mensuales, según evaluación social.
REQUISITOS PRINCIPALES: Residencia local y RSH; Bajo ingreso; Egreso de cuarto medio con nota 6,0 o continuidad superior acreditada con notas y matrícula.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060', 'corregir', 'c566305136932151ba5861812fb3f28d', false, NULL, NULL, '$100.000 por beneficiario; la fuente no publica cada cuánto se paga.', '$100.000 por beneficiario; la fuente no publica cada cuánto se paga.', 'BENEFICIO: $100.000 por beneficiario; la fuente no publica cada cuánto se paga.
REQUISITOS PRINCIPALES: Domicilio Peñalolén; Matrícula superior reconocida; Cuarto medio mínimo 6,0 o promedio anual superior 5,0; RSH hasta 60%.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('977e9190-46f2-4e17-a190-6a831ce02abd', 'corregir', 'be3b16aca82a90d81de8b1a4e201cb84', false, NULL, NULL, NULL, 'Aporte mensual de marzo a diciembre. Un antecedente antiguo informa $37.605 mensuales.', 'BENEFICIO: Aporte mensual de marzo a diciembre. Un antecedente antiguo informa $37.605 mensuales.
REQUISITOS PRINCIPALES: Ingreso a primer año de educación superior; Promedio de cuarto medio sobre 5,5.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'corregir', 'bb62461649a730bb9bf82cef82255f63', false, NULL, NULL, '$450.000 en un aporte único (valor 2026).', '$450.000 en un aporte único (valor 2026).', 'BENEFICIO: $450.000 en un aporte único (valor 2026).
REQUISITOS PRINCIPALES: Ficha: estudiante y familia residentes Santiago; RSH comunal al menos seis meses; Vulnerabilidad; Último año 5,0 para carreras de ocho o más semestres o 5,5 para cuatro a siete; Cuarto medio 6,0 para ingreso; Entrevista.
LÍMITES: Excluye título profesional, título técnico salvo continuidad de misma especialidad, distancia y notas extranjeras no homologables.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('983d92c4-5857-474a-981c-00eecd86ebef', 'corregir', '7f05ee276b1cd18cb4add84c74a35506', false, NULL, NULL, 'Aporte en dinero, en dos cuotas. La fuente no publica el monto.', 'Aporte en dinero, en dos cuotas. La fuente no publica el monto.', 'BENEFICIO: Aporte en dinero, en dos cuotas. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de la comuna de Laja que curse o inicie educación superior; Postulación con ficha y antecedentes académicos, sociales y económicos; Documento 2026 exige notas de enseñanza media para nuevos o último año para antiguos, matrícula 2026, RSH y acreditación de ingresos y gastos familiares; Segunda cuota exclusivamente para beneficiarios que recibieron el primer pago y presentan certificado del segundo semestre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('98a63c13-f0fa-4331-844d-362bcabd8347', 'corregir', 'af2b140db0d58bf0c2caf14ac3d6e333', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Alojamiento en casa de familia tutora, alimentación y apoyo afectivo; programa JUNAEB ejecutado mediante convenio municipal.
REQUISITOS PRINCIPALES: Estudiantes vulnerables de localidades alejadas que deben trasladarse a Arica para continuar estudios; La publicación incluye 7.º y 8.º básico, enseñanza media y educación superior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('99323baf-0dcd-4d09-a0ed-0469d52f2aa2', 'corregir', 'c50b7654781e072e895f4f4e233fa2ec', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Descuento del copago según tabla.
REQUISITOS PRINCIPALES: CAE por 100% de referencia; Promedio CL/M1 vigente; Carrera/tramo admitidos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'corregir', 'a032e70e8378ad1f5fb7d848259eab47', false, NULL, NULL, 'Aporte para gastos de estudios; contempla dos pagos. La fuente no publica el monto.', 'Aporte para gastos de estudios; contempla dos pagos. La fuente no publica el monto.', 'BENEFICIO: Aporte para gastos de estudios; contempla dos pagos. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Habitantes de San Pedro de Atacama; Chilenos o extranjeros con residencia definitiva/temporaria; Institución reconocida; RSH comunal en tramos 40%–70%; NEM mínimo 5,5 o notas superiores mínimo 5,0; Sin dos o más asignaturas reprobadas.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('99fd11bf-6953-4d10-a099-4b51b2de5468', 'corregir', 'a3b474ad8acdf2a61646964125a3a2d9', false, NULL, NULL, 'Apoyo económico anual según presupuesto; la fuente no publica el monto.', 'Apoyo económico anual según presupuesto; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico anual según presupuesto; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Educación superior, domicilio en Alto Biobío y RSH vigente a nombre del postulante.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('9a699f86-0df1-40d4-91ef-81e0f1e7c7ba', 'corregir', 'e1bc7e100d3427c3217688a80f026c90', false, NULL, NULL, '$100.000 por estudiante.', '$100.000 por estudiante.', 'BENEFICIO: $100.000 por estudiante.
REQUISITOS PRINCIPALES: Estudiantes de Lanco que cursan universidades, institutos o centros de formación técnica.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b', 'corregir', 'bab0cc352ec628dda32ba6b7e6bb324b', false, NULL, NULL, 'Aporte económico para educación superior; la fuente no publica el monto.', 'Aporte económico para educación superior; la fuente no publica el monto.', 'BENEFICIO: Aporte económico para educación superior; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia acreditada mediante RSH comunal; Alumno regular 2026 o semestre en universidad, instituto o CFT reconocido; Promedio previo de semestre o trimestre 5,0; No haber recibido antes este beneficio.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('9b56fbcc-017f-446e-8d83-4547deacfaa5', 'corregir', 'a79ebebce291517c88faf4b05e29ede1', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Dinero de libre disposición al mejor estudiante de cada carrera; incremento para mejor promedio global.
REQUISITOS PRINCIPALES: Curso superior; Promedio general acumulado al menos 5,0; Plan al día; Sin convalidaciones previas ni movimientos académicos salvo excepciones de salud grave o pasantía.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('9b9a66e2-2676-45ee-9b76-f9032fa0df06', 'corregir', '17aa6d2bd185a96aa8f4a8e671b0d96b', false, NULL, NULL, 'Aporte monetario de mantención por una vez al año y en una cuota; la fuente no publica el monto.', 'Aporte monetario de mantención por una vez al año y en una cuota; la fuente no publica el monto.', 'BENEFICIO: Aporte monetario de mantención por una vez al año y en una cuota; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia familiar y RSH local; Matrícula superior reconocida en universidad, CFT, escuela de Fuerzas Armadas o carrera profesional de IP; Primer ingreso con cuarto medio 5,5; Continuidad con todas las asignaturas aprobadas y promedio 5,0; Continuidad técnica a la misma carrera profesional permitida.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 16 de febrero al 17 de abril. Las fechas del próximo proceso no están publicadas.', '2026-02-16', '2026-04-17', NULL),
  ('9becda5a-54bb-4614-ae45-2db48b39f295', 'corregir', 'f237b3e70256e668648811e38fe0aea0', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 75% del arancel anual.
REQUISITOS PRINCIPALES: Regular; Hijo/cuidado judicial de funcionario; Obligaciones financieras y académicas.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('9cfd384d-a492-486b-9533-5c25cd7c3dbc', 'corregir', '52a9d8fb02bdcee0ceff92ed94facb96', false, NULL, NULL, 'Hasta $750.000 por semestre para arancel; pago directo a la institución; segundo semestre sujeto a renovación.', 'Hasta $750.000 por semestre para arancel; pago directo a la institución; segundo semestre sujeto a renovación.', 'BENEFICIO: Hasta $750.000 por semestre para arancel; pago directo a la institución; segundo semestre sujeto a renovación.
REQUISITOS PRINCIPALES: Residencia comunal y necesidad económica; Matrícula en institución admitida; Sin título profesional previo; No funcionario municipal; Promedio anterior mínimo 5.0.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('9e484e32-0f14-42f4-b385-418e1ce29c65', 'corregir', '67386d0fa654481449d4f106fed9b3c7', false, NULL, NULL, 'Aporte único de $150.000.', 'Aporte único de $150.000.', 'BENEFICIO: Aporte único de $150.000.
REQUISITOS PRINCIPALES: 18–29 años; Residencia y RSH comunal hasta 70%; Presencial acreditada; Primer semestre nota cuarto medio 6,0, posteriores 5,5; Excluye Fuerzas Armadas/Orden y funcionarios/autoridades o familiares de primer grado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('9f4f8894-f4aa-4457-91e8-a34cd5f35996', 'corregir', '7c26287354a932dad91e023530fe4615', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Total o parcial del arancel real.
REQUISITOS PRINCIPALES: Regular de pregrado; Destacado en rama deportiva impartida por la universidad; Selección por méritos deportivos mediante Gestión del Deporte.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('9fffa3df-fe63-4cbb-aff2-2b27ceb28a6a', 'corregir', '95068426590401d87e86978b7327f20a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 15% segunda carrera; 10% primera carrera de familiares.
REQUISITOS PRINCIPALES: Egresado/titulado UMayor o familiar admitido; Sin gratuidad/arancel ajustado; Exclusiones salud/Bachillerato/Conservatorio.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a01d0d98-da82-4111-9030-344bedcc65ef', 'desactivar', 'ea4a96e300b0a60582543c3a38a51bfe', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('a0830043-203b-4bbf-8c1d-c3cdeaa28293', 'corregir', 'caa15dfb7ecab1133a092f6754029f2d', false, NULL, NULL, 'Beneficio de arancel; la fuente no publica el porcentaje.', NULL, NULL, NULL, NULL, NULL, NULL),
  ('a0a0a8fa-b63a-4b53-8680-ffa7529fad96', 'corregir', '7235044295fc07f47882f72846b3bd5a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención total o parcial de matrícula o porcentaje de arancel determinado individualmente. Para estudiantes ya exentos: aporte rendible hasta el valor de matrícula para equipamiento, vestuario o alimentación.
REQUISITOS PRINCIPALES: Estudiante UV con méritos deportivos destacados y buen rendimiento académico; Evaluación institucional.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a1b8507f-d645-42d3-9c5c-8e773e5be571', 'corregir', 'df669cf0ccedfa5ae6d6b59b80588726', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Financia el copago del arancel después de beneficios estatales para la modalidad DTE.
REQUISITOS PRINCIPALES: Beneficiario de beca Mineduc Distinción a las Trayectorias Educativas; Ingreso inmediatamente posterior al egreso de media; FUAS del primer periodo correspondiente; Mantener requisitos ministeriales para renovar.
LÍMITES: Solo complemento DTE, no de cualquier ayuda estatal; Excluye gratuidad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a1c86c4a-c48e-40e8-b190-a75e6684fb56', 'corregir', '3e8909db8951986df6f68bbd84eeb67d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $50.000 mensuales de marzo a diciembre.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de escasos recursos y con rendimiento sobresaliente; no tener la Beca Presidente de la República ni otro beneficio similar.
LÍMITES: Es distinta de la Beca Estímulo para la Enseñanza Superior, que tiene su propia ficha.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 1 de febrero al 31 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-02-01', '2026-03-31', NULL),
  ('a2084c17-56e4-40f7-ba9f-8b1992405ada', 'corregir', '4c87a7ebf891ed392ce3a176809b8c1a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Tarjeta electrónica para parte de gastos de alimentación.
REQUISITOS PRINCIPALES: Estudiante de primer año o superior; Institución acreditada; Beneficio de arancel elegible, CAE/Fondo Solidario o gratuidad; Primeros tres quintiles/seis deciles según evaluación informada.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a26a15e6-89fc-4918-9035-58d4ae648aee', 'corregir', 'ced802a5f38ea254734de1797cc15b66', false, NULL, NULL, 'Rebaja de arancel; la fuente no publica el porcentaje.', 'Rebaja de arancel; la fuente no publica el porcentaje.', 'BENEFICIO: Rebaja de arancel; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Primer año; Talento/figuración deportiva; Vía Deportista; Puntaje de ingreso; Representación institucional; Sin eliminación previa.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('a3ee81d1-9903-4d65-a988-a86402ae710a', 'corregir', 'eaeb6cba0faf9d23fdc306a54111cb2f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Matrícula y arancel de dos primeros años.
REQUISITOS PRINCIPALES: Ingreso especial Propedéutico; Primera preferencia USM.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb', 'corregir', '523690db56eb0a4666a70183bed2f481', false, NULL, NULL, '$200.000 anuales en dos cuotas de $100.000, mayo y octubre.', '$200.000 anuales en dos cuotas de $100.000, mayo y octubre.', 'BENEFICIO: $200.000 anuales en dos cuotas de $100.000, mayo y octubre.
REQUISITOS PRINCIPALES: RSH comunal hasta 40%; Regular en universidad o instituto reconocido; Ingreso promedio 6,0; Segundo año o superiores promedio 5,0.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 13 al 25 de mayo hasta las 17:00, en DIDECO, con la prórroga municipal. Las fechas del próximo proceso no están publicadas.', NULL, '2026-05-25', NULL),
  ('a638d02b-a625-4cee-848d-d80051de3d86', 'corregir', '01f06cbe0954e61316d9fcf3b2000888', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel completo primer año.
REQUISITOS PRINCIPALES: Mayor ponderado de vía Deportista Destacado; Egreso actual/anterior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a64ab8be-76a1-4f9f-a047-4237671ab53d', 'corregir', '62b36ade7f361a900eb4ac6da9a0e17f', false, NULL, NULL, '$100.000 por beneficiario de libre disposición; la fuente no publica cada cuánto se paga.', '$100.000 por beneficiario de libre disposición; la fuente no publica cada cuánto se paga.', 'BENEFICIO: $100.000 por beneficiario de libre disposición; la fuente no publica cada cuánto se paga.
REQUISITOS PRINCIPALES: Residencia en Penco; Inscripción en RSH; Egresados de cuarto medio 2025 con promedio mínimo 5.5 o estudiantes superiores con promedio mínimo 5.0.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('a721fbc7-5b58-46db-ac88-5999638e9c38', 'corregir', 'e1c4011beee605f1dfd8f57364bc31dc', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja de 10% a 100% del arancel anual, según la evaluación de antecedentes.
REQUISITOS PRINCIPALES: Deportistas destacados, seleccionados nacionales, deportistas federados o personas con trayectoria de alta competencia. Los antecedentes se presentan al encargado de Deportes de Santiago, Viña del Mar o Concepción.
LÍMITES: Postular no asegura el ingreso ni la beca.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('a8ee4d92-d507-4ac1-87d4-c2f3bfc44673', 'corregir', 'c8a326c1b9ff9348ee236b8ddaf64829', false, NULL, NULL, '$35.000 mensuales para materiales e implementos de estudio.', '$35.000 mensuales para materiales e implementos de estudio.', 'BENEFICIO: $35.000 mensuales para materiales e implementos de estudio.
REQUISITOS PRINCIPALES: Estudiante de primer año con situación económica calificada como deficitaria.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('a9293228-4708-4047-b420-57fa19613c7f', 'corregir', '0f0cf8d0b0e5861adeabd6811c897f25', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de matrícula y 15% de descuento de arancel anual.
REQUISITOS PRINCIPALES: Trabajadores, cónyuges, hijos o cargas de Holding Walmart Chile; Carrera vespertina; Validación del convenio y antecedentes antes de matrícula.
LÍMITES: No acumulable con otros beneficios internos según condiciones del convenio.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('a9b513db-98c2-462b-afe1-02a6c84b24a6', 'reactivar', '7d55d8c6d0469522d61df3ed45f4b0e3', false, 'Beca Municipal de Educación Superior Carahue', NULL, '$200.000 en una cuota (valor 2025).', 'Aporte municipal único de $200.000 para estudiantes de educación superior de Carahue (valor 2025).', 'BENEFICIO: $200.000 en una cuota (valor 2025). En 2025 hubo 210 cupos.
REQUISITOS PRINCIPALES: Residir en Carahue; Registro Social de Hogares de hasta 40%; estar matriculado y ser alumno regular; promedio 6,0 en enseñanza media o 5,5 en el año anterior de educación superior; entrevista en DIDECO.
LÍMITES: Se entrega una beca por familia; los montos y requisitos son de 2025.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Último proceso conocido: del 24 de marzo al 17 de abril de 2025. Las fechas del próximo proceso no están publicadas.', '2025-03-24', '2025-04-17', 40),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'corregir', '71deaaebf2f03d699c5b7cd0c6a453d9', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte único de $350.000 o $650.000 según becas estatales y crédito educativo; con demanda superior al presupuesto, $350.000 para todos los seleccionados.
REQUISITOS PRINCIPALES: Residencia y RSH local hasta 60%, vigente al 30 de noviembre de 2023 según texto literal; Continuidad universitaria con notas mínimas 4,5 o técnica 5,0, acreditadas en ambos semestres 2024; Rendición previa completa o excepción de segundo llamado prevista en reglamento.
LÍMITES: El 50% y el 100% son categorías del aporte, no porcentajes del arancel.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 9 de marzo al 17 de abril. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-04-17', 60),
  ('ab635eb3-897f-4358-8b8a-26488351e033', 'desactivar', '8bb37792305848cfd11d8645d3576f66', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ac5b1d28-04cc-4245-9a37-3291782ad8c7', 'corregir', '62ee2164e8c594eb28a64f35febd0172', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención de arancel no cubierto por otro beneficio.
REQUISITOS PRINCIPALES: Pedagogía; Regular; Ranking superior 30%; Sin cobertura completa ajena.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('ad08ea6a-8ebb-4c3f-8383-05afea9ea271', 'corregir', '741113d8f54feba1324a097ca5cb5fcf', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $20.000 mensuales de marzo a diciembre; total anual $200.000.
REQUISITOS PRINCIPALES: Jóvenes de Tomé con dificultades económicas que cursan carreras técnicas o profesionales en universidad, IP o CFT.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('ad84055a-5cb0-4525-9f03-80f74554e69e', 'corregir', 'e76f2547687f6b1ad597fe18fe5dbf3e', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel según convenio.
REQUISITOS PRINCIPALES: ITC: egresado/titulado y carrera vespertina; DIPRECA: trabajador/cónyuge/hijo; Diurna o vespertina.
LÍMITES: No acumulable.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('af05b33d-c588-4d50-a86f-91046ce852f6', 'corregir', 'b34034ec04fa39594250e5974948abfd', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención de 100% del Derecho Básico de Matrícula menor para un hermano.
REQUISITOS PRINCIPALES: Nuevo de primer año de pregrado diurno; Hermanos regulares con asignaturas inscritas; Parentesco acreditado; Sin beneficios arancelarios Mineduc.
LÍMITES: Incompatible con otros beneficios de la UCSC o del Mineduc.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('b219c6a4-6e29-455a-bb81-2537b50cbe7c', 'corregir', '7b108cad82d301cba5b5367b793fff62', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Una UTM mensual de marzo a diciembre; sin conversión a pesos.
REQUISITOS PRINCIPALES: Matrícula superior o escuela matriz; RSH; Egreso de media 5,5 o continuidad 5,0; Incompatibilidad con BPR, Indígena y Gratuidad salvo caso social.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('b220d9ed-b064-4f12-8553-fc079bd85f53', 'corregir', '8a5f78e00a18333c6a825dd588c6c9b0', false, NULL, NULL, 'Aporte para pasajes o conectividad, de abril a diciembre. En 2015 era de $20.000 mensuales.', 'Aporte para pasajes o conectividad, de abril a diciembre. En 2015 era de $20.000 mensuales.', 'BENEFICIO: Aporte para pasajes o conectividad, de abril a diciembre. En 2015 era de $20.000 mensuales.
REQUISITOS PRINCIPALES: Estudiantes de educación superior que viajan fuera de María Pinto; Selección según sistema municipal previo; Para renovación 2022: matrícula vigente acreditada con certificado de alumno regular del segundo semestre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('b3d099dd-c18b-4ec2-8f5e-5d3aae1a7fd2', 'corregir', '94601cb2d2e462a1cd18d372a556b94b', false, 'Beca Municipal de Educación Superior Dalcahue', NULL, '$350.000 por beneficiario (valor 2026).', 'Aporte municipal de $350.000 para estudiantes de educación superior de Dalcahue (valor 2026).', 'BENEFICIO: $350.000 por beneficiario (valor 2026). En 2026 hubo 60 cupos: 30 para carreras técnicas y 30 para universitarias.
REQUISITOS PRINCIPALES: Cursar presencialmente en una universidad, instituto profesional o CFT; domicilio en Dalcahue según el Registro Social de Hogares; promedio 6,0 o más en el año anterior; no tener rendiciones pendientes.
LÍMITES: Es compatible con la gratuidad y las becas del Estado; no pueden postular hijos de funcionarios municipales ni de concejales; hay que rendir los gastos: si no, se devuelve el dinero y no se puede postular al año siguiente; el tramo del Registro Social de Hogares da puntaje, sin un tope para postular.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('b5866285-b077-4806-b0cb-2d8f277956f6', 'corregir', '8928fbf7d39032913c1e34550e907634', false, NULL, NULL, NULL, 'Financia hasta $600.000 del arancel anual de carreras técnicas o de instituto profesional.', 'BENEFICIO: Hasta $600.000 del arancel anual.
REQUISITOS PRINCIPALES: Nacionalidad chilena; cursar en forma presencial una carrera técnica de nivel superior o una carrera profesional en un instituto profesional; promedio de enseñanza media de 5,0; pertenecer al 70% de menores ingresos según la evaluación del Mineduc con el FUAS; institución acreditada.
LÍMITES: Completar el FUAS no asegura la beca; los estudiantes de cursos superiores deben cumplir avance académico; hay restricciones por títulos y becas anteriores.
DOCUMENTOS REQUERIDOS: La institución puede pedir documentos para acreditar la situación socioeconómica.', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, '2026-11-06', NULL),
  ('b5a8075b-4929-4962-9250-e02ee9fa6236', 'corregir', 'a57a359c1d4116649420c1ae898f124f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte único de $150.000; 400 cupos.
REQUISITOS PRINCIPALES: Residencia en Renca; Primer año superior en institución reconocida; Egreso de media 2023–2025; Nota de cuarto medio mínima 5,5; RSH entre 40% y 70% a diciembre de 2025; Evaluación social y cuenta bancaria.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('b5ab1857-8377-4c27-8f35-ca62aabcce98', 'corregir', '6ba0bc948dae4525eef104b925541d89', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Premio monetario de $300.000 al mejor promedio anual de cada programa; por jornada cuando corresponda.
REQUISITOS PRINCIPALES: Mejor rendimiento anual; Al menos 35 créditos inscritos por semestre sin prácticas ni seminarios; Sin reprobación, eliminación o sanción disciplinaria en periodo evaluado; Asignación sin postulación.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('b7d2fd6e-db4b-4b4f-aa54-dd24152507f8', 'corregir', 'b8964b4a8a481b7cebe28789227ec2d2', false, NULL, NULL, 'Aporte económico para gastos de una carrera universitaria o técnica; la fuente no publica el monto.', 'Aporte económico para gastos de una carrera universitaria o técnica; la fuente no publica el monto.', 'BENEFICIO: Aporte económico para gastos de una carrera universitaria o técnica; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de carrera universitaria o técnica y residente de Collipulli, según requisitos publicados en la ficha de convocatoria.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('b845e5ec-8735-4ab0-949f-bd10a8690b5a', 'corregir', 'b2712d1ecb60f77d2199bf9f3ee66acd', false, NULL, NULL, 'Aporte anual en dinero: Deportista Destacado en ocho pagos de abril a noviembre; Mérito Deportivo en seis pagos de mayo a octubre. La fuente no publica el monto.', 'Aporte anual en dinero: Deportista Destacado en ocho pagos de abril a noviembre; Mérito Deportivo en seis pagos de mayo a octubre. La fuente no publica el monto.', 'BENEFICIO: Aporte anual en dinero: Deportista Destacado en ocho pagos de abril a noviembre; Mérito Deportivo en seis pagos de mayo a octubre. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Destacado: primer semestre de pregrado/postgrado y trayectoria compatible con selección UAH, salud, formularios y entrevista; Mérito: desde tercer semestre, dos semestres en selección, rendimiento al menos promedio de generación y sin Destacado.
LÍMITES: La modalidad Mérito exige postular de nuevo cada año.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('b92f2e33-8568-4c55-bd95-2b0b3506e2b9', 'corregir', '47f4663e84edebffe3575f092c5b657e', false, NULL, NULL, NULL, '$50.000 mensuales; el primer depósito junta marzo, abril y mayo.', 'BENEFICIO: $50.000 mensuales; el primer depósito junta marzo, abril y mayo.
REQUISITOS PRINCIPALES: Alumno regular superior, estudios técnicos o profesionales y acreditación de notas y necesidad económica; Práctica solo para beneficiarios del año anterior, limitada al periodo señalado en la ficha.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('b9768b49-2abf-47b8-9c5b-bd7c9ccd27f0', 'corregir', '8f2366e7b39556bfeac7884ea9c9cb15', false, NULL, NULL, '$400.000 únicos de libre disposición para continuidad superior.', '$400.000 únicos de libre disposición para continuidad superior.', 'BENEFICIO: $400.000 únicos de libre disposición para continuidad superior.
REQUISITOS PRINCIPALES: Residencia El Bosque; Carrera reconocida mínima cuatro semestres; RSH comunal hasta 70% y situación deficitaria; Ingreso cuarto medio 6,0 o continuidad promedio anterior 5,5.
LÍMITES: Excluye título previo salvo continuidad técnica-pregrado, tesis, práctica y quienes recibieron esta beca por más de dos años consecutivos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('ba95a166-513e-4aac-999b-edf175edac44', 'reactivar', '8f0b5dc8cc6e5c8771233984d32d37cb', false, NULL, NULL, 'Aporte mensual de marzo a diciembre. La convocatoria 2026 no publica el monto.', 'Aporte municipal mensual, de marzo a diciembre, para estudiantes de educación superior de Contulmo.', 'BENEFICIO: Aporte mensual de marzo a diciembre. La convocatoria 2026 no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior o técnica de la comuna de Contulmo. El reglamento de 2022 pedía Registro Social de Hogares de hasta 70% y promedio 5,5 al salir de enseñanza media.
LÍMITES: El reglamento más reciente que se pudo leer es de 2022. Confirma los requisitos con la municipalidad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 2 al 13 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-02', '2026-03-13', NULL),
  ('bc110abe-9d75-4a65-b6de-82eef4db4c12', 'corregir', 'befd7f2290dfc07f9d449ca39ff299e5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte monetario de libre disposición, no reembolsable, de 1,5 UTM por beneficiario; una cuota y una entrega por año. Artículos 5 y 18.
REQUISITOS PRINCIPALES: Domicilio en Los Lagos acreditado por RSH; Pertenecer hasta al 60% de mayor vulnerabilidad; Matrícula en educación superior; Egresados de enseñanza media: promedio mínimo 6,0, o 4,5 con credencial de discapacidad; Estudiantes antiguos: promedio mínimo 4,5; Excluye preuniversitarios, capacitación y segundas carreras; Admite práctica profesional y tesis; Selección socioeconómica y académica según pauta y presupuesto.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('bc2eb567-a143-4bf6-9fdb-ef1e722e9df1', 'corregir', '998583c40be39585e7e614c8b266a0cc', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja de 15% a 70% de la matrícula y del arancel anual, según la evaluación económica familiar.
REQUISITOS PRINCIPALES: Ingresar en 2027 a pregrado o bachillerato de la UANDES por admisión directa o PAES; completar el formulario y adjuntar los antecedentes dentro del plazo.
LÍMITES: Para renovar hay que acreditar cada año la situación económica; no aplica al ingreso de mitad de año; no se acumula con otras becas UANDES, pero sí con ayudas del Estado.
DOCUMENTOS REQUERIDOS: Formulario de acreditación económica completo; antecedentes familiares de ingresos y gastos, hasta diez archivos PDF.', NULL, NULL, NULL, NULL),
  ('bc7e4182-acc9-49fa-a062-1f2c158c6616', 'corregir', '8146bfbc0e8b5cd14bde71d3c7ad3e70', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Hasta 100% de diferencia entre arancel lista y arancel de referencia.
REQUISITOS PRINCIPALES: Primer año de programa regular diurno presencial por ingreso centralizado o especial; CAE por primera vez suscrito por 100% del arancel de referencia.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('bde44176-44ab-4658-bf1e-f785e009597f', 'corregir', '5c8cf8530b3c2142e36a23a50d90fe6d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Financiamiento anual de arancel 25%, 50% o 100%; 80 plazas según modalidad.
REQUISITOS PRINCIPALES: Pregrado regular; Sin sanciones; Salud compatible evaluada por DDAF; Presentar un logro entre enero 2025 y abril 2026; Participación activa en selección nacional, institucional, rama reconocida COI/FISU o competencia interna.
LÍMITES: Postulación digital.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('bf5876ae-5c03-4e17-956e-befbdf065784', 'corregir', 'b053454cab453cf357d2147fc619c902', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $70.000 mensuales; 255 cupos anunciados.
REQUISITOS PRINCIPALES: Residencia y RSH de La Unión; Matrícula 2026; Egresados de media: nota mínima 5,5; Estudiantes superiores: 5,0; Evaluación social e ingresos familiares.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c0515fbf-4ff3-4781-9623-d4fb6bd5d554', 'corregir', '9875e9c4228875d2cb77e19a4390a7da', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de matrícula y arancel durante duración formal más un año de gracia.
REQUISITOS PRINCIPALES: Egresado del año o anterior de colegio público o subvencionado; Seleccionado en Educación de Párvulos o Pedagogía Básica de las modalidades indicadas; Primer ingreso a Escuela de Educación.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('c16d155f-4014-4769-b4cc-2a9f1a1052f8', 'corregir', 'eb09892d4b898b868c7031cac6f7d7ee', false, NULL, NULL, '50% del arancel a pagar.', NULL, 'BENEFICIO: 50% del arancel a pagar después de becas ministeriales; sin becas ministeriales, 50% de arancel.
REQUISITOS PRINCIPALES: Promedio de 950 puntos en Competencia Lectora y Matemática 1 o 1000 puntos en alguna prueba obligatoria exigible para la carrera de matrícula.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('c1c28f20-cb82-42d2-ba12-f1f8079ee3e0', 'corregir', 'd26cafa628ead76b452c4fefe8fe7874', false, NULL, NULL, '$50.000 mensuales de marzo a diciembre (valor 2022).', '$50.000 mensuales de marzo a diciembre: $500.000 anuales en 2022. Apoyo a gastos de alimentación, transporte, vestuario y equipamiento tecnológico.', 'BENEFICIO: $50.000 mensuales de marzo a diciembre: $500.000 anuales en 2022. Apoyo a gastos de alimentación, transporte, vestuario y equipamiento tecnológico.
REQUISITOS PRINCIPALES: Estudiantes de Linares que continúan carreras técnicas o profesionales; Promedio de notas igual o superior a 6,0 a diciembre del año anterior; Admite egresados de establecimientos municipales, particulares subvencionados y particulares, científico-humanistas o técnico-profesionales; La autoridad indica flexibilización de requisitos, cuyos criterios de excepción no detalla.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6', 'corregir', 'a1a3020e505c394d94483e736e94975a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Pago único: $150.000 para carrera profesional o $100.000 para carrera técnica profesional.
REQUISITOS PRINCIPALES: Residencia/RSH de Pitrufquén, tramos hasta 70%; Egreso de liceo de la comuna; Matrícula reconocida; Promedio absoluto 6,0 en primer semestre 2026 y ninguna asignatura reprobada; Sin título profesional previo ni cambios/convalidación/congelación durante 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad', 'corregir', 'b14af771266618dda72ee3060ce74ed7', false, NULL, NULL, 'Aporte de la Beca de Ingreso a Educación Superior de Paine 2026; la fuente no publica el monto ni cada cuánto se paga.', 'Aporte monetario de libre disposición entregado una vez al año. La fuente no publica el monto.', 'BENEFICIO: Aporte monetario de libre disposición entregado una vez al año. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ingreso a una universidad, instituto profesional, CFT u otra institución superior en 2025; Egreso de enseñanza media en 2024; Familia con RSH hasta 90%.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c4c03c84-80b6-4411-92eb-03da217bd0a6', 'corregir', '76c54ce98813b09da98e3aaada6e415a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 2 UF mensuales en diez cuotas de marzo a diciembre.
REQUISITOS PRINCIPALES: Estudiante de San Fernando con escasos recursos y rendimiento destacado; Egresado municipal o particular subvencionado; Para este último se exige haber contado con beca de arancel escolar.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'corregir', '676aa8bf3f49170f3e62177fe295aeb1', false, NULL, NULL, 'Apoyo al pago de arancel mensual o similar; la fuente no publica el monto.', 'Apoyo al pago de arancel mensual o similar; la fuente no publica el monto.', 'BENEFICIO: Apoyo al pago de arancel mensual o similar; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia y RSH de Las Condes; Alumno regular en institución reconocida; Primera carrera técnica/profesional de cuatro semestres como mínimo; Notas 5,7 al egresar de media o 5,0 en superior; Evaluación social; Excluye posgrado, segunda carrera y Apoyo al Empleo Juvenil 2026–2027.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c5c15edc-fe9e-42a9-b262-e88b3070eb4e', 'corregir', 'ec2a227ffdc03d5eb6daa381350b5c5a', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $350.000 al año en dos cuotas de $175.000. Suma alimentación de $107.000 mensuales por siete meses, o $54.000 si el estudiante ya recibe apoyo de JUNAEB.
REQUISITOS PRINCIPALES: Vivir en Recoleta; Cursar la primera carrera de pregrado; Promedio de notas 5,0; No tener gratuidad.
LÍMITES: No pueden postular estudiantes con gratuidad.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c5ef4520-9b26-430b-b122-2cbc5061f770', 'corregir', 'f6ae55f922e2c5d19332434e733352ec', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Entre 10% y 50% del arancel anual según sede, escuela y cupos.
REQUISITOS PRINCIPALES: Estudiante AIEP con promedio de asignaturas de al menos 6,0; Sin beneficios estatales; Selección automática por rendimiento.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('c6303482-479e-4955-80d0-9827c0f9151e', 'corregir', '58c5d434a197e5a606b7b796c4ed3a77', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Financia el arancel de referencia anual; puede quedar una diferencia respecto del arancel real.
REQUISITOS PRINCIPALES: Nacionalidad chilena; 70% de menores ingresos evaluado mediante FUAS; Nuevos: universidad acreditada y elegible; Antiguos: universidad CRUCh; La ficha contempla excepciones para universidades estatales; Verificar elegibilidad de institución y carrera para 2027; PAES promedio de pruebas obligatorias desde 510 puntos; Exención PACE para nuevos; Antiguos: escala de ingreso aplicable y avance de 60% al pasar a segundo; 70% desde tercero; Pregrado presencial; Restricciones por título y asignaciones previas.
LÍMITES: Completar el FUAS no asegura la beca.
DOCUMENTOS REQUERIDOS: Completar FUAS; Acreditar situación socioeconómica en la institución si corresponde.', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, '2026-11-06', NULL),
  ('c6af8cf1-d8ee-4803-8107-9253a30e2903', 'corregir', '7605ae5b898ef4f0c576abacf11c12ae', false, NULL, NULL, NULL, 'Descuento según carrera y promedio de enseñanza media. Ejemplo para Arquitectura en Santiago, admisión 2027: 10% con 6,3 a 6,59; 20% con 6,6 a 6,69; 30% desde 6,7.', 'BENEFICIO: Descuento según carrera y promedio de enseñanza media. Ejemplo para Arquitectura en Santiago, admisión 2027: 10% con 6,3 a 6,59; 20% con 6,6 a 6,69; 30% desde 6,7.
REQUISITOS PRINCIPALES: Alumno nuevo; Egreso 2025 según promedio de primero a cuarto medio, o egreso anterior con prueba válida para el proceso; Condiciones por carrera y sede.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('c7a19c94-6821-43ec-ae63-be7125b86796', 'corregir', 'ea5a2d47154d0e69d621788349d825fc', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $400.000 en un único pago para gastos personales vinculados con educación superior, sujetos a rendición.
REQUISITOS PRINCIPALES: Arraigo en la comuna; Cursar primer año en universidad, IP o CFT, públicos o privados, presencial u online; Selección por orden de ingreso con documentación completa.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c889de93-82ea-49c6-8744-4673f20071e8', 'corregir', '6f13299d5957e76a1a1fbb1d11ddef96', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $400.000 anuales en dos cuotas de $200.000; 35 cupos.
REQUISITOS PRINCIPALES: Residencia/RSH de Melipeuco con antigüedad mínima de un año; RSH hasta 70%; NEM mínimo 5,8 o notas superiores 5,0; Admite presencial/online y diurno/nocturno; Sin título técnico/profesional previo ni becas incompatibles de residencia, Indígena o BPR; Restricciones por empleo público con excepción de renta.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c88b5fa2-cc4a-410b-8d69-8d5975d01409', 'corregir', 'a587f1440bb8fcd01d79b8d4a9e248d5', false, NULL, NULL, 'Beca municipal para estudiantes de educación superior; la fuente no publica el monto.', 'Beca municipal para estudiantes de educación superior; la fuente no publica el monto.', 'BENEFICIO: Beca municipal para estudiantes de educación superior; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Certificado de estudio o de alumno regular; Fotocopia de cédula de identidad; Dirección y teléfono.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c8d21ab3-66b0-45ad-8d2b-17c764918549', 'corregir', '03057edee565184e4b3423bb5f308a2e', false, NULL, NULL, 'Matrícula y arancel completos durante la duración formal de la carrera.', 'Cubre toda la matrícula y el arancel en la Universidad de Chile. Cien cupos al año.', 'BENEFICIO: Matrícula y arancel anual completos durante la duración formal de la carrera. Hay cien cupos al año.
REQUISITOS PRINCIPALES: Cursar cuarto medio en 2026 y egresar el año anterior al ingreso; promedio de enseñanza media de 6,0 o más; promedio PAES de Competencia Lectora y Matemática M1 de 700 o más; Registro Social de Hogares de hasta 90%; postular a los beneficios del Mineduc; ser seleccionado y matricularse en la Universidad de Chile.
LÍMITES: No se entrega con gratuidad, Beca Vocación de Profesor ni otra ayuda que cubra todo el arancel; para renovar, aprobar al menos el 70% de los créditos al pasar a segundo año y el 80% desde tercero; se permite un cambio de carrera interno, y con el segundo se pierde la beca.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('c8e8679f-0be1-47c4-a548-f9acfb77ad78', 'reactivar', '47b4246e3e6c7495dcf1bd7ec1703533', false, 'Beca Municipal de Educación Superior Constitución', NULL, '$200.000 en dos cuotas de $100.000. Quienes estudian en Constitución reciben $100.000 en una cuota (valores 2026).', 'Aporte municipal de $200.000 al año para estudiantes de educación superior de Constitución (valor 2026).', 'BENEFICIO: $200.000 en dos cuotas de $100.000. Quienes estudian en Constitución reciben $100.000 en una cuota (valores 2026).
REQUISITOS PRINCIPALES: Residir en Constitución; Registro Social de Hogares de hasta 70%; tener como máximo 28 años; cursar una carrera presencial de al menos cuatro semestres; promedio 5,5 en enseñanza media o 5,0 en educación superior.
LÍMITES: La ordenanza contempla excepciones para puntajes nacionales de la PAES.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 13 de abril al 3 de mayo. Las fechas del próximo proceso no están publicadas.', '2026-04-13', '2026-05-03', 70),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'corregir', 'bbad28a334e0fa06bb5d81d029585a43', false, NULL, NULL, '$50.000 mensuales marzo–diciembre para 90 estudiantes.', '$50.000 mensuales marzo–diciembre para 90 estudiantes.', 'BENEFICIO: $50.000 mensuales marzo–diciembre para 90 estudiantes.
REQUISITOS PRINCIPALES: Residencia comunal acreditada; Superior reconocido por año completo; Necesidad socioeconómica y rendimiento; Tabla solicita cartola RSH tramo 40–60%, promedio medio 5,5 para ingreso y superior anterior 5,0 para continuidad; Entrevista social obligatoria.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('cafc1ede-8dc7-4422-b297-39354c45b603', 'corregir', '3b007dcbd4622dad6c244a6b69ef843d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel anual completo cuando no existe otra cobertura; complemento cuando la cobertura externa es parcial; con gratuidad o cobertura total, aporte anual de 22 UTM.
REQUISITOS PRINCIPALES: Renovación: estudiante regular que continúe representando deportivamente a la universidad, sin sanciones disciplinarias del año anterior y con acreditaciones académicas y deportivas institucionales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('cb00dd91-75c2-4d16-9a34-0e2456c81e20', 'corregir', '9c0e76fb7588ed2a524f52ee3d4aad42', false, NULL, NULL, 'Ayuda económica para gastos de la carrera; la fuente no publica el monto ni cada cuánto se paga.', 'Ayuda económica para gastos de la carrera; la fuente no publica el monto ni cada cuánto se paga.', 'BENEFICIO: Ayuda económica para gastos de la carrera; la fuente no publica el monto ni cada cuánto se paga.
REQUISITOS PRINCIPALES: Cursar tercer semestre superior; Condición regular y promedio mínimo 5,0; Acreditar situación económica y RSH; No recibir Beca Indígena ni Presidente de la República.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('cc02bb04-7363-4469-bc08-965b3c22b50b', 'corregir', 'e6adc05edfc1ddf35a0a15099ef2d8cf', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Descuento base de 20% de colegiaturas mensuales en carreras presenciales.
REQUISITOS PRINCIPALES: Trabajador afiliado o hijo, cónyuge, conviviente civil u otra carga familiar acreditada; Matrícula en INACAP en periodo referido.
LÍMITES: No acumulable con otras becas/descuentos INACAP.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: postulación hasta el 31 de marzo. Las fechas del próximo proceso no están publicadas.', NULL, '2026-03-31', NULL),
  ('ccffe04f-d144-4837-b452-b7dacf9c6bce', 'corregir', '7288580df1315d04ebd4f44fa55fda0d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Alimentación en casino de lunes a viernes durante año académico.
REQUISITOS PRINCIPALES: Estudiante sujeto a acreditación y evaluación socioeconómica institucional; No beneficiario BAES.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 9 al 27 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-03-27', NULL),
  ('cfa2072d-c1f2-4bf8-b31f-3effb792c63b', 'reactivar', 'a0d88ec06e76dd31667424b2939393ed', false, NULL, NULL, 'Aporte mensual en dinero. La fuente no publica el monto.', 'Aporte municipal mensual para estudiantes de educación superior de Providencia.', 'BENEFICIO: Aporte mensual en dinero. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Residir en Providencia; estar en situación económica vulnerable; no tener otra beca municipal; promedio 6,0 al salir de enseñanza media o 5,5 anual en educación superior; entrevista social.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 26 de enero al 13 de febrero, en línea. Las fechas del próximo proceso no están publicadas.', '2026-01-26', '2026-02-13', NULL),
  ('d07b4f20-aa32-40bc-b1ab-4a4a651f8e29', 'corregir', '349a00ac17825f820843f622589afc36', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $450.000 para carrera profesional o $250.000 para nivel técnico; cien cupos por modalidad.
REQUISITOS PRINCIPALES: Residencia en Los Andes y matrícula superior; Acreditar notas previas, RSH e ingresos del grupo familiar y presentar antecedentes sujetos a evaluación social.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('d08ac44a-0358-40b2-90d4-8bf0e458a1b6', 'corregir', 'd1d235e41a711b4c90625bf2faf1496b', false, NULL, NULL, 'Aporte económico para gastos de estudios superiores; la fuente no publica el monto.', 'Aporte económico para gastos de estudios superiores; la fuente no publica el monto.', 'BENEFICIO: Aporte económico para gastos de estudios superiores; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Alumno regular de universidad, IP o CFT acreditado; Residencia y RSH en Puerto Varas; Primer ingreso con NEM mínimo 5,5; Cuenta bancaria y evaluación municipal; El último año cursado también debe alcanzar 5,5; Se excluyen titulados profesionales, licenciados y postgrados.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d12d90d3-2fdc-4d6b-b0f3-d9d776686d8f', 'corregir', 'eb65c772f3e36867e4cd64fcff914d8f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja de 50% del arancel anual de la carrera en la que el estudiante queda convocado. No incluye matrícula.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario en servicio activo o en retiro del Ejército de Chile o del Hospital Militar de Santiago; Haber egresado de enseñanza media en el año en curso o el anterior; Postular a la Universidad de los Andes por el sistema centralizado (PAES) y quedar convocado; Ingresar por primera vez a la Universidad; Mantención: ser alumno regular todo el año de evaluación, estar en el 50% superior del promedio ponderado de su carrera y generación, tener la malla al día y no haber reprobado asignaturas en el último año.
LÍMITES: No se otorga a estudiantes que ingresen a mitad de año ni a programas de Bachillerato; No es acumulable con otras becas de la Universidad; Sí es compatible con becas y créditos del Estado; Si hay más postulantes que cupos en una carrera, se asigna por puntaje ponderado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d1bacbad-1430-44d1-931c-e88e081452a9', 'corregir', '943a70c3893017179739f3d991b3311b', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Una ración diaria de almuerzo en casino institucional según campus.
REQUISITOS PRINCIPALES: Estudiante regular; Evaluación social hasta decil 8 y buen rendimiento académico; Incompatible con BAES.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231', 'corregir', '84e666d67596cba26dcd190c1afb68c8', false, NULL, NULL, 'Dinero de libre disposición para pasajes, alojamiento y alimentación; la fuente no publica el monto.', 'Dinero de libre disposición para pasajes, alojamiento y alimentación; la fuente no publica el monto.', 'BENEFICIO: Dinero de libre disposición para pasajes, alojamiento y alimentación; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia comunal; RSH hasta 60%; Matrícula/regular en educación superior reconocida y presencial; Cuarto medio 5,0 para ingreso o promedio anual superior 4,5.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d2d2f486-7d6e-4ae6-85ff-8f19587f7c65', 'corregir', '31f8f219eb593b7c48c331e6425e8025', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención de cuota básica y arancel; contempla además residencia fuera de la provincia de la sede y aportes de mantención.
REQUISITOS PRINCIPALES: Egreso de última promoción de media, NEM desde 6,0, promedio PAES Lectora y Matemática 1 desde 880; Situación socioeconómica que amerite apoyo.
LÍMITES: Hay 36 cupos anuales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d3a5e7e0-c51a-4851-87e2-a827893bd83c', 'corregir', '6dd294c75cfef89c0e8ff4a878fa1796', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $15.000 mensuales en 2009; aporte anual pagado de marzo a diciembre; años siguientes sujetos a presupuesto.
REQUISITOS PRINCIPALES: Haber estudiado en establecimiento municipal diurno o vespertino y residir localmente; Matrícula en universidad, instituto superior o CFT; Promedio anterior 5,0 y necesidad socioeconómica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d4b5e1f3-91b1-4091-834a-2a9f9f05bfed', 'corregir', 'e277d8c46c2f9dcdd1d89018dd74fe5c', false, NULL, NULL, 'Hasta $1.150.000 del arancel anual.', NULL, 'BENEFICIO: Financia hasta $1.150.000 del arancel anual.
REQUISITOS PRINCIPALES: Nacionalidad chilena; 70% de menores ingresos evaluado mediante FUAS; Institución de educación superior acreditada; Para nuevos y antiguos dentro de la duración formal; PAES promedio de pruebas obligatorias desde 510 puntos; Exención PACE para nuevos; Antiguos: escala de ingreso aplicable y avance de 60% al pasar a segundo; 70% desde tercero; Pregrado presencial; Restricciones por título y asignaciones previas.
LÍMITES: Completar el FUAS no asegura la beca.
DOCUMENTOS REQUERIDOS: Completar FUAS; Acreditar situación socioeconómica en la institución si corresponde.', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, '2026-11-06', NULL),
  ('d65ed352-1244-4441-8d4f-915d14a1b1a6', 'corregir', '96b47a58e8f1bad6fa8ea2599293420c', false, NULL, NULL, 'Rebaja porcentual del arancel anual de pregrado; la fuente no publica el porcentaje.', 'Rebaja porcentual del arancel anual de pregrado; la fuente no publica el porcentaje.', 'BENEFICIO: Rebaja porcentual del arancel anual de pregrado; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Matrícula de pregrado; Seleccionado o preseleccionado nacional o extranjero o regional de nivel equivalente en deporte aprobado; Currículo deportivo evaluado por Unidad de Deportes y comisiones.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d6cff74c-42a3-47ef-b300-bab09ccf0b76', 'corregir', '3206cf34340cc65d3b7d02c63d9fad28', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel de primer año; reconocimiento si ya cubierto.
REQUISITOS PRINCIPALES: Mayor promedio CL/M1 por carrera; Mínimo 900; NEM 6,4; Promoción diciembre 2026.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('d717e436-d0e3-4c58-92d8-bb338f3b0222', 'corregir', '16fea181c6d195b156abb257c739a661', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Dos modalidades: arancel anual hasta $1.000.000; transporte hasta $400.000.
REQUISITOS PRINCIPALES: Estudiantes de educación superior desde primer año; Residencia en Colina; Notas desde 5,5 y necesidad socioeconómica; Arancel: sin beca ministerial, con excepción del CAE que no cubra todo el arancel; Transporte: sin Gratuidad.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('d80f5bb9-1beb-436d-aa41-b722f6d6364f', 'corregir', 'ce8533d97c1a378318dbf4dbdba11cd8', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de matrícula y arancel; primero otras becas.
REQUISITOS PRINCIPALES: Egreso 2024/2025 subvencionado/municipal/SLEP o becado socioeconómico; FUAS; Gratuidad preseleccionada; Ponderado 850 Peñalolén/840 Viña; Centralizada 2026.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('d990dc1f-2449-4123-8078-a3e724ce4ffa', 'corregir', 'c57fffe60ec6d9d96bd7b6cb7ebf2323', false, NULL, NULL, 'Financiamiento de matrícula y/o arancel superior; la fuente no publica el monto.', 'Financiamiento de matrícula y/o arancel superior; la fuente no publica el monto.', 'BENEFICIO: Financiamiento de matrícula y/o arancel superior; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia Vitacura mínima seis meses; RSH comunal; Si supera 90% aportar informe social; Ingreso líquido per cápita hasta $1.000.000; Promedio último año 5,7; Superior en universidad o IP acreditado.
LÍMITES: Máximo dos becas familiares.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('da8bdcfe-2746-4a95-92c0-852042f7a903', 'corregir', '1e3dc43279006d7f9c82a3f4dbc5345d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte anual en una cuota: $1.200.000 para carreras técnicas, IP, CFT y formación policial o militar; $1.400.000 para carreras profesionales universitarias.
REQUISITOS PRINCIPALES: Alumno regular reconocido; Residencia local acreditada por RSH de al menos seis meses; Primer ingreso con cuarto medio 5,5; Continuidad con promedio 5,0 y sin ramos reprobados; Situación económica deficitaria; Sin gratuidad ni Beca Vocación de Profesor; Exclusiones por título previo, continuidad de estudios y vínculo laboral municipal según bases.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('da9f9f5b-9006-466f-824c-08df80484463', 'corregir', '9cfc799dac02e1b7a8bc7b4be8241e88', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $35.000 mensuales.
REQUISITOS PRINCIPALES: Pregrado regular matriculado en el semestre; Primer nivel aprobado; Permanencia dentro de la duración formal; Necesidad socioeconómica acreditada.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('daa0fe10-c9b4-49ca-8e4d-199e96ea3926', 'corregir', 'fe530594fc7d5b964828ae5325ac7f8f', false, NULL, NULL, 'Apoyo económico para matrícula, movilización, materiales y necesidades personales; la fuente no publica el monto.', 'Apoyo económico para matrícula, movilización, materiales y necesidades personales; la fuente no publica el monto.', 'BENEFICIO: Apoyo económico para matrícula, movilización, materiales y necesidades personales; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia permanente local y RSH con antigüedad de seis meses; Promedio anual 5,0; Carrera técnica desde segundo año o práctica y universitaria desde segundo hasta séptimo año en institución reconocida; Necesidad socioeconómica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('dab03438-369e-4df8-ab04-656eae47be98', 'corregir', '9e29b718079e21bfb0ededf083bcde67', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 70% de arancel; matrícula 2 UF. Complemento con tres becas estatales puede alcanzar 100%.
REQUISITOS PRINCIPALES: Colegio público/subvencionado de nómina; Egreso actual/anterior; PAES correspondiente; NEM por carrera; Refuerzo presencial.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('db09f51a-331c-4bae-872d-0df2d9a378e5', 'corregir', '82309c87121e63d853f9a15c9bf487a1', false, NULL, NULL, '$100.000 por estudiante, más un aporte de empresas entregado en cheque (valores 2026).', '$100.000 por estudiante, más un aporte de empresas entregado en cheque (valores 2026).', 'BENEFICIO: $100.000 por estudiante, más un aporte de empresas entregado en cheque (valores 2026).
REQUISITOS PRINCIPALES: Estudiantes superiores de la comuna; Prioridad a jóvenes marginados de beneficios estatales o de organismos que imparten títulos técnicos o profesionales; Evaluación social y rendimiento académico.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('dc6f8e70-8943-43f6-a9c1-2d78896987f1', 'corregir', '7def949e30a9bff36f7e6fb33ccf5a8c', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja del arancel de pregrado para hijos e hijas de funcionarios o académicos de la Universidad de Chile. Primer año de la primera carrera: 100%, sin tope de renta. Desde segundo año, o primer año de una segunda carrera: 100% con renta de hasta $2.585.000 en jornada completa (50% si la supera); en jornada parcial de 22 a 43 horas, 50% (25% si supera ese tope). Hijos de jubilados de jornada completa: 25%. Existe además el beneficio Margarita Ancacoy para casos de fallecimiento, con informe favorable de la Vicerrectoría.
REQUISITOS PRINCIPALES: Ser hijo o hija de funcionario o académico vigente (jornada completa o parcial de 22 horas o más) o de jubilado de jornada completa; Estar matriculado en pregrado de la Universidad de Chile; Registrar el RUN del progenitor durante la matrícula.
LÍMITES: La asignación es automática en la matrícula; Las solicitudes posteriores al proceso no son retroactivas; La renovación es automática si se mantienen las condiciones y el estudiante está al día en sus pagos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('dd0e94d9-2435-4056-b311-b593bfa8cf03', 'reactivar', '1aca75669e3bc698981abe52cd939a72', false, 'Residencia Estudiantil de Educación Superior Catemu', 'https://municatemu.cl/detalle.php?id=57', 'Alojamiento gratuito en una residencia del Gran Valparaíso; no es un aporte en dinero.', 'Alojamiento gratuito en el Gran Valparaíso para estudiantes de educación superior de Catemu.', 'BENEFICIO: Alojamiento gratuito en una residencia del Gran Valparaíso, con espacios de descanso y estudio y servicios básicos.
REQUISITOS PRINCIPALES: Domicilio en Catemu; matrícula en una institución y carrera reconocidas del Gran Valparaíso; vulnerabilidad que dificulte pagar la estadía. En cursos superiores se pide aprobar el 80% de las asignaturas, salvo excepciones justificadas.
LÍMITES: Hasta 22 cupos. La selección es por puntaje.
DOCUMENTOS REQUERIDOS: La municipalidad publica la ficha de postulación 2027 junto al reglamento.', 'Se postula cada año en diciembre y enero. La municipalidad ya publicó el reglamento y la ficha para 2027, sin día exacto de cierre.', NULL, NULL, NULL),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa', 'corregir', '70bf93734454200b179e740d1b908cf0', false, NULL, NULL, 'Aporte monetario de libre disposición; la fuente no publica el monto.', 'Aporte monetario de libre disposición; la fuente no publica el monto.', 'BENEFICIO: Aporte monetario de libre disposición; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Residencia acreditada con RSH local; Matrícula o condición regular de educación superior; Antecedentes de notas del año anterior o cuarto medio e ingresos familiares para evaluación social.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('de630fe3-0bee-4804-af2b-f8b7330b814d', 'corregir', 'c8aaea6896e76047b77e0987010590b5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel semestral restante; sin matrícula ni deuda previa.
REQUISITOS PRINCIPALES: Regular; Padre/madre sostenedor declarado fallecido o inválido durante estudios.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('de87a267-ac67-492e-9bf9-de4454db55b1', 'corregir', 'f7664c37dcf51d18feb0266e56095f3e', false, NULL, NULL, 'Beca de arancel para deportistas destacados; la fuente no publica el porcentaje.', 'Beca de arancel para deportistas destacados; la fuente no publica el porcentaje.', 'BENEFICIO: Beca de arancel para deportistas destacados; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Representación deportiva UACh en selecciones institucionales; Nuevos o renovantes; Formularios deportivos y médicos; Nuevos con currículo acreditado; Renovantes con informe del entrenador.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('de87f683-7d4e-4dba-86ee-eedf62f0ae21', 'corregir', '5ad72bfbb3fb6085120d94e02a846546', false, NULL, NULL, 'Aporte anual en una cuota. El monto se fija según el presupuesto; quienes tienen ciertas becas del Estado reciben la mitad.', 'Aporte anual en una cuota. El monto se fija según el presupuesto; quienes tienen ciertas becas del Estado reciben la mitad.', 'BENEFICIO: Aporte anual en una cuota. El monto se fija según el presupuesto; quienes tienen ciertas becas del Estado reciben la mitad.
REQUISITOS PRINCIPALES: Ordenanza 2021, artículo 5: residencia en Coltauco; Matrícula y calidad de alumno regular en universidad, IP o CFT reconocido por el Estado; Vulnerabilidad y RSH hasta 80%; Excluye título profesional previo, estudios a distancia, Beca Vocación de Profesor y funcionarios municipales; Admite un postulante por familia; La selección evalúa vulnerabilidad y rendimiento del último semestre.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('dea68947-564e-46b2-83ca-c086208efdff', 'corregir', '371e9f7e055062d5f7920e6f9257d66a', false, NULL, NULL, 'Apoyo financiero para continuar estudios ante dificultad económica extraordinaria o sobreviniente; la fuente no publica el monto.', 'Apoyo financiero para continuar estudios ante dificultad económica extraordinaria o sobreviniente; la fuente no publica el monto.', 'BENEFICIO: Apoyo financiero para continuar estudios ante dificultad económica extraordinaria o sobreviniente; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante; Solicitar en DAE por formulario electrónico y presentar antecedentes que justifiquen situación económica y/o de salud; Evaluación socioeconómica por asistente social y revisión del Comité de Becas y Financiamiento de Aranceles.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('dec83ba5-bc47-487a-95ae-392055063d2e', 'corregir', '8840fbb0997ed8987c0e9b6e1c18a4d3', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 50% de matrícula y colegiatura sobre saldo no cubierto por beneficios externos.
REQUISITOS PRINCIPALES: Promedio semestral mínimo 4,8 sin reprobaciones o 5,0 con una; Seleccionado o preseleccionado nacional juvenil/adulto; Compromiso de representar INACAP y acreditar trayectoria.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('df838dc6-c288-460a-8fa1-8e8f01d1e35e', 'corregir', '7a99d6973116553dc230869c6d136306', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Familiares estudiantes pagan una sola matrícula: la de mayor valor.
REQUISITOS PRINCIPALES: Hermano, cónyuge, unión civil, hijo, padre o madre que también estudie en Universidad Mayor; Pregrado o postgrado salvo diplomados; Excluye gratuidad y arancel ajustado.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('dff6bcf3-3b12-46e8-835b-94c2bd179624', 'corregir', '93c919647f2ec48758016d0bbe4a34f5', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $150.000 en una sola entrega. La convocatoria 2025 tuvo 266 cupos.
REQUISITOS PRINCIPALES: Residir en Buin; Ser alumno regular; No tener gratuidad; Registro Social de Hogares entre 40% y 90%; Promedio 5,0 o más en el último año cursado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e026234b-3a85-430b-999f-02706662528a', 'corregir', '8417e2d812677c346e390cb59dd2dd9b', false, NULL, NULL, '$45.000 mensuales de marzo a diciembre (valor 2023).', 'Aporte municipal de $45.000 mensuales de marzo a diciembre para estudiantes de primer año (valor 2023).', 'BENEFICIO: $45.000 mensuales de marzo a diciembre (valor 2023).
REQUISITOS PRINCIPALES: Egreso del Liceo Manuel Montt y promedio igual o superior a 6,0 durante tercero y cuarto medio; Continuidad en educación superior.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e03e7695-ec19-494d-9062-9298222a564d', 'corregir', '465d45bc3aad699568ea2d035e1b6f0e', false, NULL, NULL, 'Financiamiento parcial o total del arancel según la necesidad, asignaciones mensuales y apoyo para titularse. La fuente no publica el porcentaje ni el monto.', NULL, 'BENEFICIO: Financiamiento parcial o total del arancel según la necesidad, asignaciones mensuales y apoyo para titularse. La fuente no publica el porcentaje ni el monto.
REQUISITOS PRINCIPALES: Estudiante vigente de pregrado UAH; Ubicarse en el 35% superior de su carrera/promoción; Necesidad socioeconómica a analizar; No contar con gratuidad para la convocatoria 2024.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e12518fa-caec-47b6-b7e7-e241ab301941', 'corregir', '7921e19dd3616cf14f23404d8b7e34df', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Almuerzos durante el periodo de estudio; el programa entrega 50 almuerzos diarios.
REQUISITOS PRINCIPALES: Acreditación de situación económica, rendimiento y carga académica y procedencia geográfica en la Escuela.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e13bb095-b015-44e3-8918-58345717512c', 'corregir', '9d82ad993654b44c62aa1fccc4dd4893', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención del 100% del arancel anual de matrícula.
REQUISITOS PRINCIPALES: Dos primeros seleccionados y matriculados por carrera mediante vía regular; Egreso de media dentro de los dos años anteriores; No haber usado antes el beneficio; Sin puntaje ponderado mínimo.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e19f64bb-5645-41af-8abf-43457e19775f', 'reactivar', 'c7abbb86582ebf50141265d59612398b', false, 'Beca de Apoyo al Estudiante Técnico y Superior Mulchén', NULL, '$100.000 en un aporte único (valor 2026).', 'Aporte municipal único de $100.000 para estudiantes de educación superior de Mulchén (valor 2026).', 'BENEFICIO: $100.000 en un aporte único (valor 2026).
REQUISITOS PRINCIPALES: Ser estudiante de la comuna en universidad o educación técnica superior; Registro Social de Hogares de hasta 60%; promedio 5,5 en enseñanza media o 5,0 en educación superior.
LÍMITES: Es distinta de la Beca Fray Alejandro Manera.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: del 9 al 31 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-03-09', '2026-03-31', 60),
  ('e1fa97ad-9e9d-47d4-a16e-d9bc092aa6d0', 'corregir', 'e811dd4d13e4a1fae62db9b28b9c2f34', false, NULL, NULL, 'Almuerzo gratuito de lunes a viernes en Valdivia, o ticket diario de almuerzo en Puerto Montt.', 'Almuerzo gratuito de lunes a viernes en Valdivia, o ticket diario de almuerzo en Puerto Montt.', 'BENEFICIO: Almuerzo gratuito de lunes a viernes en Valdivia, o ticket diario de almuerzo en Puerto Montt.
REQUISITOS PRINCIPALES: Matrícula regular 2026 y domicilio familiar distinto de comuna de estudio; Valdivia: evaluación hasta octavo decil y/o beneficio de arancel Mineduc; Puerto Montt: octavo decil y beneficio Mineduc con asignaturas inscritas.
LÍMITES: Valdivia excluye BAES y Gratuidad; Hay que volver a postular: no se renueva sola.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e2213b53-51f8-4b59-b02c-f90a5fc88c4b', 'corregir', '33bf036318c12c3887650d2c335eaa0b', false, 'Beca de Excelencia Académica (BEA)', NULL, 'Hasta $1.150.000 del arancel anual.', 'Financia hasta $1.150.000 del arancel anual de una carrera de pregrado.', 'BENEFICIO: Financia hasta $1.150.000 del arancel anual de una carrera de pregrado.
REQUISITOS PRINCIPALES: Personas chilenas egresadas de enseñanza media el año inmediatamente anterior; Rendimiento entre el 10% superior del establecimiento o distinción DTE conforme a la normativa; Hasta el 80% de menores ingresos; Matrícula presencial de pregrado en institución acreditada.
LÍMITES: Es un beneficio estatal asignado por MINEDUC, no una beca propia de USACH; El tope se imputa al arancel anual y no es dinero libre.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Se postula cada año con el FUAS. Para 2027, el proceso principal fue del 1 de octubre al 6 de noviembre de 2026, con la extensión publicada en fuas.cl. Suele abrirse un segundo periodo en febrero.', NULL, '2026-11-06', NULL),
  ('e2b909f4-393c-4d10-b34e-060ddac7fdc8', 'corregir', '12c5cb7c3887dffdb1dc1311a8f37c00', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de arancel básico y diferenciado durante la carrera; AGCID aporta $300.000 mensuales entre marzo y diciembre.
REQUISITOS PRINCIPALES: Nacionalidad peruana o boliviana; Egreso de media el año inmediatamente anterior al proceso; Cursar pregrado en UTA.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e367096b-2790-45ea-904e-5e5373a90e08', 'corregir', '0e589822dd168f848d1ba124d0601acc', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja de arancel; hasta dos becas completas divisibles; sin matrícula.
REQUISITOS PRINCIPALES: Mérito deportivo profesional/amateur; FUAS; Contacto con Director de Deportes.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'corregir', '2ed4a800b0d7e4062b8a335c751b3b67', false, NULL, NULL, 'Aporte monetario anual; la fuente no publica el monto.', 'Aporte monetario anual; la fuente no publica el monto.', 'BENEFICIO: Aporte monetario anual; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Estudiante y familia residentes comunales con RSH al menos un año salvo mudanza interna; RSH hasta 70%; Regular superior reconocido; Ingreso notas 5,0 o 4,8 discapacidad; Continuidad 75% de asignaturas aprobadas o 60% discapacidad; Duración normal y Cuenta RUT.
LÍMITES: Excluye a quienes ya tienen un título, salvo continuidad técnica a profesional.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 23 de febrero al 6 de marzo; la postulación en línea cerró el 2 de marzo. Las fechas del próximo proceso no están publicadas.', '2026-02-23', '2026-03-06', NULL),
  ('e44d35f2-542a-491c-ae56-80883bf89e0d', 'corregir', '757851df5300a06056b190409ba10bcf', false, 'Beca Municipal de Mantención Panguipulli', NULL, 'Aporte en dinero para mantención. La fuente no publica el monto.', 'Aporte municipal de mantención para estudiantes de Panguipulli con necesidad socioeconómica.', 'BENEFICIO: Aporte en dinero para mantención. La fuente no publica el monto.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior, media, básica o especial con residencia en Panguipulli y acreditar necesidad socioeconómica.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'corregir', '1149fd981e42674271ba56f162876e7f', false, NULL, NULL, '$50.000 mensuales en ocho cuotas; $400.000 en total (valor 2026).', 'Ocho cuotas mensuales de $50.000; total $400.000 en 2026. Renovación condicionada.', 'BENEFICIO: Ocho cuotas mensuales de $50.000; total $400.000 en 2026. Renovación condicionada.
REQUISITOS PRINCIPALES: Primera carrera/semestre superior acreditado, con excepción CFT estatales; Residencia comunal; NEM 5,5; Carencia económica evaluada por entrevista; Rendición mensual de gastos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e4d1e6ae-c939-4f0d-9592-8ec6558b1e45', 'corregir', 'f8dbf549ca7624bbf4efe28c6bd0d97f', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $130.000 por una vez; $160.000 para los diez mejores promedios. Modalidad de $90.000 para hijos de funcionarios de planta/contrata en áreas señaladas.
REQUISITOS PRINCIPALES: Residencia local acreditada con RSH; Alumno regular de universidad, IP, CFT o Fuerzas Armadas reconocidos; Evaluación socioeconómica y académica; Excluye cursos, diplomados y posgrados.
LÍMITES: Incompatible con residencia municipal/Asociación Valle del Itata.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e50604ba-024c-46a2-a1a6-1e940d86ea7a', 'corregir', 'ba969263f3020edbb562b9186460d900', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 40%, 60% o 100% de arancel según promedio de ingreso 750–800, 801–850 o 851 y más.
REQUISITOS PRINCIPALES: Pregrado de admisión regular por sistema centralizado; Cumplir tramo de puntaje; Renovación exige aprobar todas las asignaturas del año anterior; Pérdida de regularidad o cambio de carrera causa pérdida.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e531d2dc-9bfb-4f55-890e-8da5c0362556', 'corregir', 'd6fc4fdc59887d528aed6d8b4bf12270', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 2 UF mensuales de marzo a diciembre, por los cuatro o cinco años de la carrera si se renueva cada año.
REQUISITOS PRINCIPALES: El acta considera el rendimiento y la situación de vulnerabilidad del estudiante; No detalla los demás requisitos.
LÍMITES: Tiene pocos cupos: ocho estudiantes la recibían en 2024; Es distinta de la beca municipal de apoyo a la matrícula.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e624598d-0746-4369-b52b-65cc668c40ae', 'reactivar', '1d384cc6bba9eb6eb0fa6384b1b433c3', false, NULL, NULL, '$78.000 mensuales, hasta por diez meses (valor 2026).', 'Aporte municipal de $78.000 mensuales, hasta por diez meses, para estudiantes de educación superior de Cisnes (valor 2026).', 'BENEFICIO: $78.000 mensuales, hasta por diez meses (valor 2026).
REQUISITOS PRINCIPALES: Ser alumno regular de educación superior; promedio 5,5 al salir de enseñanza media; para continuar, 80% de ramos aprobados y nota mínima 4,0; acreditar ingresos.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', 'Proceso 2026: primer semestre del 16 de febrero al 16 de marzo y segundo semestre del 13 de julio al 13 de agosto. Las fechas del próximo proceso no están publicadas.', '2026-07-13', '2026-08-13', NULL),
  ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0', 'corregir', '2888f498fd6c5144de2f56016cbfcc00', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte de $200.000.
REQUISITOS PRINCIPALES: RSH de Río Negro hasta 40%; Egreso de cuarto medio en establecimiento de la comuna; Alumno regular superior; Un beneficiario por familia; Sin segunda carrera ni posgrado, salvo continuidad técnica a profesional; Restricción de funcionarios según ingresos.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e6ef0e92-595f-4789-b6ee-99a24e8005d6', 'corregir', '442749d6c1ec00f1c6a8f4ce5c75c8cf', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 15% de descuento del arancel anual.
REQUISITOS PRINCIPALES: Personal activo o pasivo de ENAER y cargas familiares; Estudiante nuevo 2026 de carrera cubierta; Acreditación antes de matrícula.
LÍMITES: Renovación por duración formal exige 100% de asignaturas aprobadas en los últimos dos semestres; Solo compatible con Beca Matrícula; Incompatible con CAE; Aplicación al saldo después de beneficios ministeriales.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e7a527bf-c235-4b3f-a0a6-3a728f415e63', 'corregir', '645dad427352fb84f24d4275aeddee76', false, NULL, NULL, 'Ayuda económica de libre disposición durante diez meses; monto según evaluación social.', 'Ayuda económica de libre disposición durante diez meses; monto según evaluación social.', 'BENEFICIO: Ayuda económica de libre disposición durante diez meses; monto según evaluación social.
REQUISITOS PRINCIPALES: Residencia local y matrícula superior reconocida; Nuevo ingreso NEM 5,5; Continuidad universitaria 4,3 o técnica 5,0, con máximo un ramo reprobado según UBB; Disponibilidad para actividad comunitaria.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('e9549296-13fb-469f-a7eb-bc2214bc13a0', 'corregir', 'dbada75b93d231cfb47abce7aedb6d24', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Rebaja anual de arancel sobre saldo después de beneficios externos; el programa Talento indica apoyo hasta 100% del copago según evaluación, no cobertura universal.
REQUISITOS PRINCIPALES: Estudiantes antiguos que representen a UBO y destaquen por capacidad deportiva; Seguimiento anual por expertos y Comisión de Becas; Programa Talento exige selección deportiva, carga académica al día salvo excepción y participación constante.
LÍMITES: Tope del programa no garantiza adjudicación completa.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'corregir', '71775e4a597c0d82a4882a8eab72f52c', false, NULL, NULL, '$150.000 mensuales de marzo a diciembre.', '$150.000 mensuales de marzo a diciembre.', 'BENEFICIO: $150.000 mensuales de marzo a diciembre.
REQUISITOS PRINCIPALES: Domicilio Tortel; Cinco años de básica en escuela local; Estudios presenciales fuera de comuna; RSH entre 40% y 90%; Primer ingreso hasta dos años después de egreso; Renovación con 60% de ramos aprobados.
LÍMITES: Un cambio de carrera permitido.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, 90),
  ('ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f', 'corregir', 'd61c2753d4ac3f98f4864caacbe721f9', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Arancel/saldo o 22 UTM según otra cobertura.
REQUISITOS PRINCIPALES: Primera PAES año previo; Mejor promedio CL/M1 regional.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('ea8f47d1-b670-4afc-a1e3-73626eb14baf', 'corregir', '5e11220363bc35d088f3289d48bb0ecc', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel remanente después de becas externas; un hermano beneficiado.
REQUISITOS PRINCIPALES: Tener un hermano con matrícula activa en UST, IP o CFT; Acreditar parentesco y condición estudiantil; Modalidad presencial; Ambos deben mantener regularidad para renovar.
LÍMITES: No incluye a cónyuges ni a hijos de titulados.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d', 'corregir', '42e9c6c58940766cf348ee285a7a2c7c', false, NULL, NULL, 'Apoyo en una sola modalidad: arancel, movilización, materiales o arriendo; la fuente no publica el monto.', 'Apoyo en una sola modalidad: arancel, movilización, materiales o arriendo; la fuente no publica el monto.', 'BENEFICIO: Apoyo en una sola modalidad: arancel, movilización, materiales o arriendo; la fuente no publica el monto.
REQUISITOS PRINCIPALES: Alumno regular 2026; RSH Chonchi hasta 80%; Cuarto medio 5,5 ingreso o promedio anual superior 5,0; Acreditar ingresos familiares y contrato notarial si arriendo.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd', 'corregir', '4ebd622e65275c04c1babbe1f75b1691', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $200.000 en un pago para gastos asociados a los estudios.
REQUISITOS PRINCIPALES: Residencia en Vichuquén; RSH hasta 60%; Alumno regular superior 2026; Notas 2025 mínimo 5,5; No haber sido beneficiado en años anteriores.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('eea290f9-20ed-4b2a-ab5a-7f13ca27b668', 'corregir', '917891fb842b2371b95917745b3c23df', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 50% nacional o 100% internacional del arancel.
REQUISITOS PRINCIPALES: Participación deportiva destacada; FUAS; Compromiso de representación exclusiva.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('ef6a9e50-6bea-4d10-95c6-200f80b09c44', 'corregir', 'e631fe1342eb0bf53b1625a2c32c23cb', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Un almuerzo menú ejecutivo; no respaldo para cena ni subsidio monetario.
REQUISITOS PRINCIPALES: Estudiante UFRO sin BAES, con beneficios de arancel y domicilio acreditado.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('f10dcc10-b985-4bb8-aa58-329d54d8ed60', 'corregir', '49a887ac77050d359dda3abfab03f16b', false, NULL, NULL, 'Rebaja porcentual del arancel semestral, comprendiendo matrícula, colegiatura y titulación; la fuente no publica el porcentaje.', 'Rebaja porcentual del arancel semestral, comprendiendo matrícula, colegiatura y titulación; la fuente no publica el porcentaje.', 'BENEFICIO: Rebaja porcentual del arancel semestral, comprendiendo matrícula, colegiatura y titulación; la fuente no publica el porcentaje.
REQUISITOS PRINCIPALES: Alumno regular de Universidad Tecnológica de Chile INACAP matriculado en primer semestre 2026; Pertenecer al 60% de menores ingresos según evaluación; Promedio 4,8 sin reprobadas o 5,0 con una reprobada.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Proceso 2026: del 24 de marzo al 13 de abril. Las fechas del próximo proceso no están publicadas.', '2026-03-24', '2026-04-13', 60),
  ('f191dd70-1764-4fef-9a10-7073a1734980', 'corregir', '25af48aad7ec63559fe95c9b5620855e', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 100% de arancel anual con promedio PAES desde 890; 50% entre 850 y 889; complemento cuando existen becas ministeriales.
REQUISITOS PRINCIPALES: Promedio de pruebas obligatorias indicado; Renovación exige 100% de asignaturas aprobadas y calidad regular en la misma carrera.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('f329850f-2089-4f37-afb8-f733e7c101ed', 'corregir', '13ce14405e7630bcc5bdf31dd4600702', false, NULL, NULL, 'Asignación anual única en dinero para mantención o escolaridad; monto sujeto al presupuesto anual.', 'Asignación anual única en dinero para mantención o escolaridad; monto sujeto al presupuesto anual.', 'BENEFICIO: Asignación anual única en dinero para mantención o escolaridad; monto sujeto al presupuesto anual.
REQUISITOS PRINCIPALES: Residencia y RSH local; Situación económica deficitaria; Educación superior reconocida; Ingreso con promedio de media 5,0, o 4,5 en discapacidad; Continuidad con promedio anterior 4,5; Un postulante por familia.
LÍMITES: Máximo tres años del beneficio.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('f34f34e9-bb29-47a7-8dfb-6c1c470da438', 'corregir', 'f16c3a808611d6c6b99f4038c3c2b478', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Exención total o parcial del arancel anual; cubre titulación para egreso de carrera con promedio mínimo 6,0.
REQUISITOS PRINCIPALES: Mérito académico y vulnerabilidad; RSH hasta 90% dentro de becas de pertinencia social; Primer año: egreso de media dentro de los dos años anteriores; También contempla cursos superiores.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('f3610e47-c31f-4c26-8536-03cd63cec234', 'corregir', '0c1d99933035a3d979f8b619c9e34f35', false, NULL, NULL, 'Beca Concejo Municipal: $600.000 en dos cuotas de $300.000 (2026). Beca Samuel Ovalle: la fuente no publica el monto.', NULL, 'BENEFICIO: Concejo: $600.000; Samuel Ovalle: $300.000. Cada una en dos cuotas.
REQUISITOS PRINCIPALES: Residencia y RSH en Mostazal; Vulnerabilidad evaluada; Primer ingreso NEM 5,5 o continuidad con todas las asignaturas aprobadas; Concejo exige egreso de liceos Alberto Hurtado o Elvira Sánchez Garcés; Samuel Ovalle egreso de liceos de fuera de la comuna.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('f4cea848-5ebe-4c19-b51f-d0b868496fdb', 'corregir', 'f51f767a164480f2244bd7292559a4e7', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 15–100% según carrera y puntaje. Públicos/subvencionados: matrícula y arancel; particulares: arancel. Complemento estatal condicionado.
REQUISITOS PRINCIPALES: Primer ingreso; Convocado; Egreso escolar actual o anterior; Puntaje de tabla propia; Bachilleratos excluidos.
LÍMITES: Si te retiras, puede que debas devolver el beneficio.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('f761a86e-2e8e-4a5f-80b2-0212c05522d6', 'corregir', 'da42c638b82ea7df78a8c33f2f37945d', false, NULL, NULL, '15% del arancel anual para cajas de compensación, FACh, Aviación, Ejército, liceos y municipalidades en convenio; 20% para Armada y PDI.', 'Descuento de 15% o 20% del arancel anual según el convenio.', 'BENEFICIO: 15% del arancel anual para cajas de compensación, FACh, Aviación, Ejército, liceos y municipalidades en convenio; 20% para Armada y PDI.
REQUISITOS PRINCIPALES: Pertenecer a una institución en convenio con la universidad. En las cajas de compensación también sirve si el afiliado es el padre, la madre o el tutor económico.
LÍMITES: El descuento por cajas no se aplica en Obstetricia, Enfermería, Tecnología Médica ni Entrenador Deportivo.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('f763f289-b70d-472a-bedd-141f216e0ed1', 'corregir', '040e252eb13bca60af89d7b7fe828c01', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 50% o 100% del arancel de magíster o diplomado seleccionado; no incluye matrícula.
REQUISITOS PRINCIPALES: Ser egresado/licenciado de la Universidad Autónoma de Chile; Postular en plazo; Cumplir admisión del programa y condiciones de las bases.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('f7dd45a3-baf6-4868-a346-93841e1cfd76', 'corregir', 'a8977ac9a46aedbc45d2b9a112ff6105', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Descuento de arancel con topes máximos 40/45/50/75/100% según beneficiarios; proporcional a jornada y condiciones institucionales.
REQUISITOS PRINCIPALES: Hijo de funcionario administrativo elegible o académico con contrato/nombramiento vigentes; Alumno regular; Hasta 28 años en pregrado o 30 en postgrado.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('fa7513fd-4c90-456d-ba67-f81fedcc07d9', 'corregir', '0e815bc32e9cca018788127381b03f1d', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Aporte económico de libre disposición de $654.600 como valor referencial anual, pagado en hasta diez cuotas para educación superior.
REQUISITOS PRINCIPALES: Ascendencia indígena acreditada por Conadi; Estar matriculado o ser alumno regular en una institución de educación superior reconocida por el Estado; Postulación: pertenecer al 60% más vulnerable del Registro Social de Hogares (hasta 80% en la comuna de Isla de Pascua); Si eres egresado de cuarto medio que ingresa a primer año, promedio mínimo de 5,0; Renovación: pertenecer al 70% más vulnerable del RSH y promedio mínimo de 4,5 en educación superior.
LÍMITES: No pueden postular estudiantes extranjeros, de postgrado, ni quienes ya tienen un título técnico o profesional; Si no cumples el requisito de nota para renovar, puedes apelar de forma excepcional con el anexo de Junaeb; Si obtienes la beca y dejas de estudiar, debes informar la suspensión.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('fa7f66c1-8d80-4594-ba58-be96dc378931', 'corregir', 'e048c747a7e3413367c21ad239c1c3cf', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 10% del arancel anual.
REQUISITOS PRINCIPALES: Alumni de pregrado UFT que cursa segunda carrera.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('fb4e9d28-1652-477e-b905-42972ef6c0a5', 'corregir', '90173acd2af94f340326a8884be94193', false, NULL, NULL, '$300.000 (valor 2026).', '$300.000 (valor 2026).', 'BENEFICIO: $300.000 (valor 2026).
REQUISITOS PRINCIPALES: Residencia familiar y RSH local hasta 60%; Institución reconocida; Ingreso NEM 6,0; Continuidad técnica de cuatro semestres con 5,5 o profesional de ocho a diez semestres con 5,0 y aprobación del 90% como mínimo.
LÍMITES: Excluye práctica, internado, tesis y seminario; Máximo tres años del beneficio mediante postulación anual.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'corregir', 'c025f32e9a9914aad42d2740a7ed9727', false, NULL, NULL, NULL, NULL, 'BENEFICIO: $80.000 mensuales de marzo a diciembre; renovación semestral.
REQUISITOS PRINCIPALES: Residencia en Porvenir; Alumno regular presencial en institución acreditada; Evaluación socioeconómica/RSH; Incompatibilidades con ayudas de mantención y personal/parientes municipales previstos; Renovación: al menos 80% de asignaturas aprobadas.
LÍMITES: Es compatible con becas de arancel, gratuidad y alimentación.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL),
  ('fc65e10e-f9ad-4698-a261-1d03b1212a14', 'corregir', '4c2a702f69024f4d5b0cc5047a917255', false, NULL, NULL, 'Apoyo municipal para estudiantes de educación superior. La fuente no publica el monto.', 'Apoyo municipal para estudiantes de educación superior. La fuente no publica el monto.', 'BENEFICIO: Apoyo municipal para estudiantes de educación superior. La fuente no publica el monto.
REQUISITOS PRINCIPALES: La documentación municipal identifica a estudiantes de educación superior postulantes y renovantes.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('fe455bbb-f320-4d3c-88e9-c23dabbabad6', 'corregir', 'eb05a6311ce84dae3df1f0668d47136c', false, NULL, NULL, NULL, NULL, 'BENEFICIO: 90% del arancel durante la carrera.
REQUISITOS PRINCIPALES: Ingreso centralizado; Egreso escolar 2025; Promedio PAES CL y M1 al menos 800; Excluye pedagogías con Beca Vocación de Profesor; Renovación entre 30% superior de cohorte y aprobación de al menos 80% de carga.
DOCUMENTOS REQUERIDOS: No especificados en la fuente revisada.', NULL, NULL, NULL, NULL),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d', 'desactivar', '730514328b7e3dd36e351e5d64186f4e', false, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ff4ef933-fe40-48f6-a450-ddf0bd6f59a3', 'corregir', '472cbc0dea649a7666d478817cd96c37', false, NULL, NULL, NULL, NULL, 'BENEFICIO: Cupo en hogar universitario; cinco becas anuales.
REQUISITOS PRINCIPALES: Mujer, egresada de última promoción de media, matriculada en primer año UdeC; NEM desde 6,0 y promedio PAES Lectora/Matemática 1 desde 880; Domicilio familiar fuera de la provincia de Concepción y necesidad socioeconómica.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, NULL);

CREATE TEMP TABLE d24 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d24 VALUES
  ('29e88760-f0c1-427d-a27c-8a6496624a5a', 'Informe socioeconómico emitido por trabajador o trabajadora social de la comuna de procedencia', true),
  ('dab03438-369e-4df8-ab04-656eae47be98', 'Notas de enseñanza media de I° a III° medio del Mineduc (hasta IV° medio si ya egresó)', true),
  ('dab03438-369e-4df8-ab04-656eae47be98', 'Carta de presentación al consejo de la carrera con motivación, interés y méritos', true),
  ('dab03438-369e-4df8-ab04-656eae47be98', 'Certificado de inglés nivel B2, si postula a International Business y no rinde el test', false),
  ('eea290f9-20ed-4b2a-ab5a-7f13ca27b668', 'Compromiso firmado de participación exclusiva por la Universidad en la actividad', true),
  ('67032cda-7bcc-4b59-8293-6522cd1663ab', 'Certificados de nacimiento que acrediten que son hermanos', true),
  ('e6ef0e92-595f-4789-b6ee-99a24e8005d6', 'Certificado de carga legal emitido por la institución en convenio, si postula como carga', false),
  ('a721fbc7-5b58-46db-ac88-5999638e9c38', 'Licencia de enseñanza media emitida y homologada por el Mineduc', true),
  ('a721fbc7-5b58-46db-ac88-5999638e9c38', 'Certificado de nacimiento', true),
  ('a721fbc7-5b58-46db-ac88-5999638e9c38', 'Documentos o certificados de una asociación o club que acrediten condición de deportista destacado', true),
  ('a721fbc7-5b58-46db-ac88-5999638e9c38', 'Currículum deportivo con historial de tres años', true),
  ('12162948-fc74-4e7a-bc0e-602f309da68a', 'Certificado válido emitido por el Simulador de Becas y Beneficios UNAB', true),
  ('6e1c5af0-ae83-4351-9347-eb40dc09afae', 'Certificado válido emitido por el Simulador de Becas y Beneficios UNAB', true),
  ('44605026-b9cf-4fb3-bb25-8a3a8a894aff', 'Orden de compra de la empresa a nombre de Instituto Profesional AIEP SpA, con nombre y RUT del estudiante', true),
  ('711ab725-9055-42c3-98a7-87db939611d0', 'Fotocopia de la cédula de identidad vigente', true),
  ('711ab725-9055-42c3-98a7-87db939611d0', 'Certificado de alumno regular o documento que acredite esa calidad', true),
  ('711ab725-9055-42c3-98a7-87db939611d0', 'Cartola del Registro Social de Hogares', true),
  ('711ab725-9055-42c3-98a7-87db939611d0', 'Formulario único de postulación (Anexo 1)', true),
  ('711ab725-9055-42c3-98a7-87db939611d0', 'Fotocopia de la cuenta RUT por el lado frontal', true),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Fotocopia de la cédula de identidad del solicitante', true),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Tres últimas liquidaciones de sueldo, declaración simple de ingresos o seis últimas boletas de honorarios', true),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Certificado de cotizaciones previsionales de los mayores de 18 años', true),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Boletas de gastos básicos (luz, agua o gas)', true),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Certificado de ingresos en el formato de la municipalidad', true),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Contrato de trabajo, si corresponde', false),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Certificado de enfermedad del solicitante o de un familiar, si corresponde', false),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Colilla de pago de pensión o jubilación, si corresponde', false),
  ('0c88fc2a-4f58-4ce9-b997-5ebeb1cf3542', 'Respaldo de pensión de alimentos, si corresponde', false),
  ('dea68947-564e-46b2-83ca-c086208efdff', 'Documentación que permita la evaluación socioeconómica', true),
  ('dea68947-564e-46b2-83ca-c086208efdff', 'Formulario electrónico de postulación', true),
  ('85a5e73c-b05f-4d22-83f5-4d5a7dc007d8', 'Antecedentes socioeconómicos del grupo familiar', true),
  ('85a5e73c-b05f-4d22-83f5-4d5a7dc007d8', 'Formulario de postulación', true),
  ('94012252-50e7-46d9-a1be-42130fc46942', 'Antecedentes socioeconómicos del grupo familiar', true),
  ('94012252-50e7-46d9-a1be-42130fc46942', 'Formulario de postulación', true),
  ('cafc1ede-8dc7-4422-b297-39354c45b603', 'Currículum deportivo relevante, al menos a nivel regional', true),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Certificado de alumno regular o de matrícula del año en curso', true),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Certificado de estudios que acredite cinco años en la Escuela Comandante Luis Bravo Bravo de Caleta Tortel', true),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Cartola del Registro Social de Hogares actualizada (tope 90%) con domicilio en Caleta Tortel', true),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Fotocopia de la cédula de identidad', true),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Fotocopia de la tarjeta o estado de cuenta de la Cuenta RUT del BancoEstado', true),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Certificado de aprobación de al menos 60% de los ramos del año anterior, si renueva', false),
  ('e9b695d5-6b81-4727-bfd3-84c885702130', 'Certificado del colegio que acredite al apoderado, si se usa la cuenta del padre o la madre', false),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Certificado de Registro Social de Hogares de hasta 60%', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Ficha de postulación del estudiante', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Certificado de alumno regular de la universidad, instituto o centro de formación técnica', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Fotocopia de la cédula de identidad', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Certificado de concentración de notas de enseñanza media', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Certificado de residencia', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Justificación de ingresos de los últimos tres meses', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Declaración jurada simple para el subsidio de transporte', true),
  ('3fbb74c4-279f-4ecf-8c5e-4b9cbe98c4d3', 'Fotocopia de la licencia de enseñanza media, solo en el primer año de postulación', false),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Formulario único de postulación (Anexo 1 y Anexo 2)', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Fotocopia de la tarjeta Cuenta RUT activa a nombre del postulante', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Certificado o comprobante de pago de matrícula', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Certificado de alumno regular actualizado', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Certificado semestral de notas de los dos últimos semestres, o anual de cuarto medio si es de primer año', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Documentos que acrediten la situación socioeconómica del grupo familiar', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Carta motivacional', true),
  ('a9d0f01b-1b36-432b-8f9f-20151ec88fc1', 'Certificado médico actualizado, si afecta al jefe de hogar u otro integrante', false),
  ('c88b5fa2-cc4a-410b-8d69-8d5975d01409', 'Certificado de estudio o de alumno regular', true),
  ('c88b5fa2-cc4a-410b-8d69-8d5975d01409', 'Fotocopia de la cédula de identidad', true),
  ('e03e7695-ec19-494d-9062-9298222a564d', 'Formulario de postulación', true),
  ('e03e7695-ec19-494d-9062-9298222a564d', 'Anexo de ficha socioeconómica', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Fotocopia de la matrícula del año', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Certificado del Registro Social de Hogares de hasta 60%', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Malla curricular', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Certificado de alumno regular', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Fotocopia de la Cuenta RUT u otra cuenta bancaria', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Fotocopia de la cédula de identidad', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Concentración de notas (NEM si es de primer año)', true),
  ('6ec7f358-681e-43d2-a8cc-5a8d7a27da76', 'Declaración jurada en el formato municipal', true),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Fotocopia de la cédula de identidad por ambos lados del postulante y su grupo familiar', true),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Cartola del Registro Social de Hogares actualizada, hasta 90%', true),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Certificado de notas anuales del año anterior, en original', true),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Certificado de alumno regular', true),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Antecedentes económicos del grupo familiar (liquidaciones, pensiones, cotizaciones o boletas)', true),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Certificado médico actualizado por enfermedades de gasto extraordinario', false),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Certificado de alumno regular de padres, hermanos o hijos del grupo familiar', false),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Licencia de enseñanza media, en la categoría Mujer Jefa de Hogar', false),
  ('24dbac8b-a756-4f08-a99e-0e0daa6e382a', 'Credencial de cuidadora, en la categoría Mujer Cuidadora', false),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'Formulario de postulación', true),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'Fotocopia de la cédula de identidad por ambos lados del postulante y su grupo familiar', true),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'Certificado de matrícula o de alumno regular', true),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'Documentos que acrediten los ingresos del grupo familiar', true),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'Certificado de notas de cuarto medio, si egresa de enseñanza media', false),
  ('61fdbc15-b108-4d89-9657-8fdda6b595e1', 'Certificado de notas del último período anual, si cursa estudios superiores', false),
  ('b9768b49-2abf-47b8-9c5b-bd7c9ccd27f0', 'Certificados de notas', true),
  ('b9768b49-2abf-47b8-9c5b-bd7c9ccd27f0', 'Cartola del Registro Social de Hogares', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Formulario de postulación (Anexo 1)', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Declaración jurada simple de postulación (Anexo 2)', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Cartola del Registro Social de Hogares', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Resultado de la postulación a la gratuidad', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Certificado de alumno regular del semestre', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Certificado de arancel anual de la carrera', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Certificado de notas del semestre anterior', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Información de la cuenta bancaria del postulante', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Certificado de haber estudiado al menos cuatro años en el Liceo Pioneros del Sur', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Certificado de residencia de la junta de vecinos o declaración jurada del Registro Civil', true),
  ('2aad95d1-4696-4a7f-b255-b3df3eca0bec', 'Malla curricular', true),
  ('94f20830-16a1-403c-be90-677024a674ec', 'Formulario de postulación con antecedentes que acrediten la carencia económica', true),
  ('983d92c4-5857-474a-981c-00eecd86ebef', 'Ficha de postulación', true),
  ('983d92c4-5857-474a-981c-00eecd86ebef', 'Antecedentes académicos, sociales y económicos según la beca', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Fotocopia de la cédula de identidad', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Registro Social de Hogares', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Certificado de alumno regular', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Certificado de matrícula', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Última liquidación de sueldo, pensión o declaración jurada del jefe de hogar', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Concentración de notas de 4° medio', true),
  ('33d96d0d-f819-4949-ab85-a6ca61b73bcb', 'Documento que acredite la Cuenta RUT', true),
  ('e7a527bf-c235-4b3f-a0a6-3a728f415e63', 'Formulario único de postulación y renovación', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Comprobante de pago de arancel o contrato con la casa de estudios', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Certificado de deuda de pensión alimenticia, para mayores de 18 años', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Matrícula, contrato de matrícula o certificado de alumno regular', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Certificado anual de notas del año previo', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Registro Social de Hogares (tramos de 40% a 100%)', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Certificado de antecedentes vigente', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Anexo 1: Ficha Beca Municipal', true),
  ('5b96c1f3-2d86-4332-b736-db7700914247', 'Anexo 2: Declaración jurada de inexistencia de parentesco', true),
  ('6fc9b420-ae9b-4e94-94ed-83b7b2ed7673', 'Ficha de postulación', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Formulario de postulación', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Fotocopia de la cédula de identidad del alumno', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Cartola del Registro Social de Hogares', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Certificado o concentración de notas del último año, o de 1° a 4° medio si egresa', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Certificado de matrícula o de alumno regular', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Acreditación de ingresos del grupo familiar', true),
  ('33832e5a-348a-481a-9355-4cb88829a48c', 'Certificado de las últimas 12 cotizaciones de mayores de 18 años que no estudian ni trabajan', false),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Fotocopia de la cédula de identidad del postulante y de su grupo familiar', true),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificado de notas del año anterior, original', true),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificado de matrícula o de estudiante regular, original', true),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Fotocopia de libreta de ahorro, tarjeta Cuenta RUT o número de cuenta bancaria', true),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Comprobantes de ingresos de los tres últimos meses del grupo familiar', true),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Comprobantes de egresos del hogar', true),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificados de estudiante regular de familiares en enseñanza superior', false),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificado médico por enfermedad catastrófica, crónica severa o discapacidad', false),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificado que acredite estar interno en una institución', false),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificado de inicio y término de práctica', false),
  ('981ee801-3c80-4888-877b-db29c7dea7a7', 'Certificado de práctica no remunerada', false),
  ('f10dcc10-b985-4bb8-aa58-329d54d8ed60', 'Formulario de Postulación BECH en la intranet', true),
  ('f10dcc10-b985-4bb8-aa58-329d54d8ed60', 'Documentación de respaldo de la situación socioeconómica declarada', true),
  ('cc02bb04-7363-4469-bc08-965b3c22b50b', 'Acreditación del vínculo con la institución del convenio', true),
  ('f763f289-b70d-472a-bedd-141f216e0ed1', 'Formulario de postulación en línea', true),
  ('554478a6-268a-4e26-827d-e56a0d8c011a', 'Formulario de postulación', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Fotocopia de la cédula de identidad', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Cartola del Registro Social de Hogares', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Fotocopia de la tarjeta Cuenta RUT o certificado bancario', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Certificado de nacimiento para todo trámite', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Certificado de matrícula o de alumno regular', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Certificado anual de estudios o informe de notas del último año', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Liquidaciones de sueldo o últimas 12 cotizaciones de los mayores de 18 años', true),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Certificado de no afiliación previsional, si corresponde', false),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Últimas 12 boletas de honorarios, si hay trabajadores independientes', false),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Último comprobante de pago de pensiones, subsidios o pensión de alimentos', false),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Certificados médicos por patologías catastróficas o de alto costo', false),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Credencial de discapacidad de algún integrante del grupo familiar', false),
  ('780110ee-13c0-409d-82c5-9df2c596b863', 'Antecedentes de necesidad manifiesta (defunción, incendio, desalojo o embargo)', false),
  ('4bbcb873-bb2c-43ae-bada-8786fbbe32a4', 'Certificado de alumno regular', true),
  ('4bbcb873-bb2c-43ae-bada-8786fbbe32a4', 'Documento que acredite el promedio general de notas', true),
  ('4bbcb873-bb2c-43ae-bada-8786fbbe32a4', 'Certificado de estudios que acredite cinco años de educación básica en la comuna', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Cédula de identidad vigente o certificado de nacimiento', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Cartola o formulario de ingreso al Registro Social de Hogares con domicilio en Las Condes', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Certificado de residencia o cuenta de un gasto básico de no más de un mes', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Certificado de matrícula o de alumno regular', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Certificado anual de notas', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Declaración simple de cursar una carrera técnica o profesional por primera vez', true),
  ('c5993f59-b9d2-482f-b670-5f63d97bd9de', 'Residencia definitiva o certificado en trámite, si es persona extranjera', false),
  ('ea8f47d1-b670-4afc-a1e3-73626eb14baf', 'Certificado de matrícula del hermano o hermana en Santo Tomás', true),
  ('ea8f47d1-b670-4afc-a1e3-73626eb14baf', 'Certificado de nacimiento de ambos hermanos con el nombre de los padres', true),
  ('6321fa90-534d-4031-acb2-39e78afb3c6c', 'Cartola Hogar del Registro Social de Hogares actualizada', true),
  ('6321fa90-534d-4031-acb2-39e78afb3c6c', 'Carta de solicitud o traslado en el formato de la Universidad de Chile', true),
  ('6321fa90-534d-4031-acb2-39e78afb3c6c', 'Informe social externo de la región de origen (primer año) o síntesis social de la unidad académica (antiguos)', true),
  ('0573fb91-8350-4e79-850c-322ffc876913', 'Formulario de postulación en la Zona de Estudiantes', true),
  ('0573fb91-8350-4e79-850c-322ffc876913', 'Documentación de respaldo socioeconómico en PDF', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Boletín de notas del primer y segundo semestre del año anterior (curso superior)', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Comprobante del Formulario de Actualización Socioeconómica (FAS)', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Certificado de residencia en formato ULagos o de junta de vecinos', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Cédula de identidad vigente por ambos lados', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Certificado del Registro Social de Hogares vigente', true),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Concentración de notas de enseñanza media, si es de primer año', false),
  ('74742803-319e-4295-b5a4-c29eb9f43f8a', 'Respaldo de situaciones excepcionales (siniestro, enfermedad, cesantía)', false),
  ('7c8d64e0-054e-4045-92bb-4dbd5cfdbc34', 'Currículum deportivo con acreditación certificada', true),
  ('316b47d8-9980-4673-afd1-d054a9782a4a', 'Formulario de postulación', true),
  ('316b47d8-9980-4673-afd1-d054a9782a4a', 'Informe social de la DIDECO, si no tiene Registro Social de Hogares', false),
  ('d990dc1f-2449-4123-8078-a3e724ce4ffa', 'Formulario de postulación con sus anexos', true),
  ('d990dc1f-2449-4123-8078-a3e724ce4ffa', 'Documentación académica y socioeconómica', true),
  ('d990dc1f-2449-4123-8078-a3e724ce4ffa', 'Informe social, si el tramo del RSH supera el 90%', false),
  ('3adc76b0-5f00-4243-ac2b-20d9547ced3a', 'Carta formal con motivo, objetivos y motivaciones', true),
  ('3adc76b0-5f00-4243-ac2b-20d9547ced3a', 'Currículum deportivo en el formato institucional, con certificados que lo respalden', true),
  ('3adc76b0-5f00-4243-ac2b-20d9547ced3a', 'Certificado médico de condición física, de no más de 60 días', true),
  ('a9293228-4708-4047-b420-57fa19613c7f', 'Certificado de la empresa que acredite el vínculo laboral', true),
  ('23daf499-8c7c-4dc7-9a92-3dac13c5a533', 'Formulario de postulación de educación superior', true),
  ('a64ab8be-76a1-4f9f-a047-4237671ab53d', 'Formulario de postulación', true),
  ('1178ad3c-4894-4f76-a060-e0d75cacfa1e', 'Documentación de respaldo socioeconómico en la institución, si el FUAS tiene datos inconsistentes o incompletos', false),
  ('d65ed352-1244-4441-8d4f-915d14a1b1a6', 'Currículum deportivo al momento de matricularse', true),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'Formulario de postulación', true),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'Declaración de no tener procesos judiciales ni sumarios con sanción', true),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'Carta motivacional y de presentación', true),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'Respaldo de los ingresos familiares de los últimos tres meses', true),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'Certificado de residencia familiar con boleta de respaldo', true),
  ('7f4ea8b9-6d21-4b3d-b1c9-9f9878e86995', 'Antecedentes de remuneración y judiciales, si los padres están separados', false),
  ('07ea6341-bf45-4a3d-b0dd-7335383d4ab0', 'Formulario de postulación en el campus en línea', true),
  ('6df00ebf-d945-4d8d-8281-c5ce0c8d4e72', 'Formulario de postulación en el campus en línea', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Ficha de postulación municipal', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Certificado original de concentración de notas de enseñanza media o de ramos aprobados del año anterior', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Certificado de alumno regular original o comprobante de matrícula', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Fotocopia de la cuenta para el depósito', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Acreditación socioeconómica del grupo familiar (liquidaciones, pensiones o certificado de renta)', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Certificado del Registro Social de Hogares de hasta 60%', true),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Declaración jurada notarial de ingresos, si no hay ingresos formales', false),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Certificado de nacimiento de los hijos, si es madre o padre', false),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41', 'Respaldo de enfermedades catastróficas, discapacidad o familiares estudiando', false);

DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c24 c ON c.public_id = b.public_id WHERE c.accion = 'reactivar' AND NOT b.estado_activa;
  IF n <> 19 THEN RAISE EXCEPTION 'Guardia de fichas (reactivar): % de 19. No se aplica nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c24 c ON c.public_id = b.public_id WHERE c.accion = 'desactivar' AND b.estado_activa AND b.convocatoria_anual;
  IF n <> 10 THEN RAISE EXCEPTION 'Guardia de fichas (desactivar): % de 10. No se aplica nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c24 c ON c.public_id = b.public_id WHERE c.accion = 'corregir' AND b.estado_activa AND b.convocatoria_anual;
  IF n <> 331 THEN RAISE EXCEPTION 'Guardia de fichas (corregir): % de 331. No se aplica nada.', n; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c24 c ON c.public_id = b.public_id WHERE c.accion = 'inactiva' AND NOT b.estado_activa;
  IF n <> 1 THEN RAISE EXCEPTION 'Guardia de fichas (inactiva): % de 1. No se aplica nada.', n; END IF;
  IF (SELECT count(*) FROM instituciones WHERE nombre = 'Ministerio de Educación') <> 1 THEN RAISE EXCEPTION 'Guardia de institución: Ministerio de Educación.'; END IF;
  IF (SELECT count(*) FROM instituciones WHERE nombre = 'Universidad San Sebastián') <> 1 THEN RAISE EXCEPTION 'Guardia de institución: Universidad San Sebastián.'; END IF;
  SELECT count(*) INTO n FROM becas b JOIN c24 c ON c.public_id = b.public_id WHERE md5(btrim((regexp_split_to_array(replace(b.descripcion_larga, E'\r', ''), 'TRAZABILIDAD EDITORIAL:', 'i'))[1], E' \t\n')) <> c.md5_previo;
  IF n <> 0 THEN RAISE EXCEPTION 'Guardia de texto: % fichas cambiaron desde la revisión. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca JOIN c24 c ON c.public_id = b.public_id
    WHERE c.public_id IN (SELECT public_id FROM d24);
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c24 c ON c.public_id = b.public_id
    WHERE c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % fichas ya tienen RSH. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote24_20261222 AS SELECT b.* FROM becas b JOIN c24 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote24_20261222 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c24 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote24_20261222 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET
  estado_activa = CASE c.accion WHEN 'reactivar' THEN true WHEN 'desactivar' THEN false ELSE b.estado_activa END,
  convocatoria_anual = CASE c.accion WHEN 'reactivar' THEN true WHEN 'desactivar' THEN false ELSE b.convocatoria_anual END,
  nombre = COALESCE(c.nombre, b.nombre),
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  descripcion_corta = COALESCE(c.corta, b.descripcion_corta),
  descripcion_larga = COALESCE(c.larga, b.descripcion_larga),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  fecha_inicio_postulacion = CASE WHEN c.quitar_fechas THEN NULL ELSE COALESCE(c.inicio, b.fecha_inicio_postulacion) END,
  fecha_cierre_postulacion = CASE WHEN c.quitar_fechas THEN NULL ELSE COALESCE(c.cierre, b.fecha_cierre_postulacion) END,
  version = b.version + 1
FROM c24 c WHERE c.public_id = b.public_id;

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, c.rsh FROM c24 c JOIN becas b ON b.public_id = c.public_id WHERE c.rsh IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d24 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote24_20261222 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote24_20261222 r ON r.public_id = b.public_id WHERE b.version = r.version + 1) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote24_20261222) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c24 c ON c.public_id = b.public_id
     WHERE r.rsh_maximo_porcentaje = c.rsh) AS rsh_cargados;

UPDATE becas SET id_institucion = (SELECT id_institucion FROM instituciones WHERE nombre = 'Ministerio de Educación') WHERE public_id = 'e2213b53-51f8-4b59-b02c-f90a5fc88c4b';
UPDATE becas SET id_institucion = (SELECT id_institucion FROM instituciones WHERE nombre = 'Universidad San Sebastián') WHERE public_id = '8bd0297f-36fe-4163-8f6b-1e715fd5179b';

ROLLBACK;
