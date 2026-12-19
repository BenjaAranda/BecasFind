-- Lote 15 · 35 fichas de universidades con fuente oficial revisada el 17/12/2026 (lecturas de UDP, UTalca, UCN, USM, USS,
-- UAI, AIEP y UCentral). Corrige nombres, montos y periodos con texto literal de la fuente, carga requisitos
-- (NEM, PAES, flags de primer año) y documentos listados en la fuente. No cambia fechas ni enlaces (las fuentes
-- coinciden con el enlace ya cargado). Se omiten: 0e0b0cdf (nombre no encontrado en la página, sin cambio);
-- 419b8f9d (periodo de la fuente cita el proceso 2026, se mantiene); 4643d856 (se mantiene el nombre actual).
-- Monto no cargado cuando la fuente no lo indica (3 fichas USS y 1 deportiva). Para deshacer: revertir_lote15.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote15_20261217') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 15 ya fue aplicado (existe becas_respaldo_lote15_20261217).';
  END IF;
END
$guardia$;

-- Guardia: las 34 fichas existen, están activas y anuales, sin documentos y con requisitos vacíos.
DO $guardia2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas WHERE estado_activa AND convocatoria_anual AND public_id IN (
  '16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid,
  '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid,
  '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid,
  '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid,
  '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid,
  'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid,
  '4af21b24-d546-4733-a831-92cd00d094cc'::uuid,
  '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid,
  '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid,
  '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid,
  'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid,
  'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid,
  'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid,
  '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid,
  '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid,
  '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid,
  '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid,
  '47940298-b473-496b-8257-e7995ea82d43'::uuid,
  'a638d02b-a625-4cee-848d-d80051de3d86'::uuid,
  'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid,
  '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid,
  '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid,
  '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid,
  '557600a2-493d-473c-8249-d54de32b5c69'::uuid,
  '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid,
  'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid,
  '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid,
  '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid,
  'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid,
  '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid,
  '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid,
  '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid,
  '4928b026-41a3-4596-a6c7-cef68f579807'::uuid,
  '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid);
  IF n <> 34 THEN RAISE EXCEPTION 'Guardia de fichas: % de 34. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id IN (
  '16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid,
  '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid,
  '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid,
  '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid,
  '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid,
  'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid,
  '4af21b24-d546-4733-a831-92cd00d094cc'::uuid,
  '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid,
  '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid,
  '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid,
  'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid,
  'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid,
  'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid,
  '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid,
  '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid,
  '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid,
  '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid,
  '47940298-b473-496b-8257-e7995ea82d43'::uuid,
  'a638d02b-a625-4cee-848d-d80051de3d86'::uuid,
  'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid,
  '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid,
  '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid,
  '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid,
  '557600a2-493d-473c-8249-d54de32b5c69'::uuid,
  '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid,
  'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid,
  '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid,
  '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid,
  'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid,
  '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid,
  '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid,
  '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid,
  '4928b026-41a3-4596-a6c7-cef68f579807'::uuid,
  '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid);
  IF docs <> 0 THEN RAISE EXCEPTION 'Estas fichas ya tienen documentos (% filas). No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
  WHERE b.public_id IN (
  '16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid,
  '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid,
  '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid,
  '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid,
  '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid,
  'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid,
  '4af21b24-d546-4733-a831-92cd00d094cc'::uuid,
  '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid,
  '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid,
  '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid,
  'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid,
  'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid,
  'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid,
  '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid,
  '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid,
  '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid,
  '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid,
  '47940298-b473-496b-8257-e7995ea82d43'::uuid,
  'a638d02b-a625-4cee-848d-d80051de3d86'::uuid,
  'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid,
  '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid,
  '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid,
  '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid,
  '557600a2-493d-473c-8249-d54de32b5c69'::uuid,
  '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid,
  'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid,
  '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid,
  '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid,
  'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid,
  '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid,
  '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid,
  '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid,
  '4928b026-41a3-4596-a6c7-cef68f579807'::uuid,
  '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid)
    AND r.rsh_maximo_porcentaje IS NULL AND r.nem_minimo IS NULL AND r.paes_minimo IS NULL
    AND NOT r.es_para_primer_anio AND NOT r.es_para_curso_superior;
  IF req <> 34 THEN RAISE EXCEPTION 'Guardia de requisitos: % de 34 filas vacías. No se aplica nada.', req; END IF;
END
$guardia2$;

CREATE TABLE becas_respaldo_lote15_20261217 AS SELECT * FROM becas;
CREATE TABLE requisitos_respaldo_lote15_20261217 AS SELECT * FROM requisitos_perfil;

-- 1. Textos de la ficha (nombre, monto y periodo), con versión +1.
UPDATE becas SET nombre = 'Beca Distinción a las Trayectorias Educativas UDP', monto_cobertura = '100% del arancel y matrícula, primer año', periodo_postulacion = 'Para recién egresados con puntaje máximo en la PAES de la admisión regular. Beca anual; la universidad publica las fechas de postulación en su sitio.', version = version + 1 WHERE public_id = '16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid;
UPDATE becas SET monto_cobertura = 'Hasta 20% del arancel anual, renovable por la duración de la carrera', periodo_postulacion = 'Deportistas seleccionados o preseleccionados regionales o nacionales. Postulación con formulario de la universidad.', version = version + 1 WHERE public_id = '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid;
UPDATE becas SET monto_cobertura = '25% del arancel anual, primer año (según puntaje PAES)', periodo_postulacion = 'Recién egresados por admisión regular o centralizada. Promedio PAES de Lectora y Matemática 1. Tramos de 810 o más, y de 910 o más y 935 o más en carreras de mayor exigencia.', version = version + 1 WHERE public_id = '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid;
UPDATE becas SET monto_cobertura = '25% del arancel anual, primer año', periodo_postulacion = 'Recién egresados con diplomas de Bachillerato Internacional con convenio vigente con la UDP. Condiciones en la página de bachilleratos.', version = version + 1 WHERE public_id = '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid;
UPDATE becas SET nombre = 'Beca de Cesantía para Estudiantes Vespertinos UDP', monto_cobertura = 'Hasta 6 mensualidades consecutivas de arancel (sin matrícula)', periodo_postulacion = 'Para estudiantes regulares de carreras vespertinas que financian su carrera como sostenedores y están en cesantía involuntaria.', version = version + 1 WHERE public_id = '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid;
UPDATE becas SET monto_cobertura = '10% de descuento en el arancel anual, según convenio (CFT ITC o Carabineros)', periodo_postulacion = 'Descuentos no acumulables con otros descuentos de la UDP. Convenio CFT Instituto Tecnológico de Computación (egresados y titulados) y convenio Dirección de Previsión de Carabineros (trabajadores, cónyuges e hijos).', version = version + 1 WHERE public_id = 'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid;
UPDATE becas SET monto_cobertura = 'Beneficio económico mensual de mantención', periodo_postulacion = 'Postulación en primer año, renovable. Para quienes rinden la prueba complementaria de matemáticas M2 y están en el 30% superior del ranking de egreso.', version = version + 1 WHERE public_id = '4af21b24-d546-4733-a831-92cd00d094cc'::uuid;
UPDATE becas SET nombre = 'Beca al más alto puntaje promedio en las pruebas de admisión universitaria', monto_cobertura = 'Exime del arancel anual o entrega 22 UTM, según condiciones', periodo_postulacion = 'Para el estudiante con el puntaje promedio más alto entre Competencia Lectora y Matemática 1 de los matriculados. Debe haber rendido la prueba el año anterior a su ingreso.', version = version + 1 WHERE public_id = '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid;
UPDATE becas SET monto_cobertura = 'Exime del arancel anual o entrega 22 UTM, según condiciones', periodo_postulacion = 'Para el 10% superior de matrícula, con NEM mínimo de 6,3 y puntaje promedio en el 10% nacional de Lectora y Matemática 1.', version = version + 1 WHERE public_id = '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid;
UPDATE becas SET monto_cobertura = '75% del arancel anual', periodo_postulacion = 'Para hijos e hijas de funcionarios de planta o contrata de la Universidad de Talca. Postulación en cualquier año de la carrera.', version = version + 1 WHERE public_id = '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid;
UPDATE becas SET monto_cobertura = 'Exención del arancel anual', periodo_postulacion = 'Para estudiantes de pedagogía en el 30% superior del ranking de egreso de su establecimiento. Postulación en primer año, renovable.', version = version + 1 WHERE public_id = 'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid;
UPDATE becas SET nombre = 'Beca a los mejores puntajes promedio regionales en pruebas de admisión universitaria', monto_cobertura = 'Exime del arancel anual o entrega un monto en dinero', periodo_postulacion = 'Para quien obtiene el mejor puntaje promedio entre Competencia Lectora y Matemática 1 en su región.', version = version + 1 WHERE public_id = 'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid;
UPDATE becas SET nombre = 'Distinción Excelencia Académica UCN', monto_cobertura = 'Cubre el arancel de carrera del primer año', periodo_postulacion = 'Automática para egresados de la promoción con mejor promedio PAES (Lectora y Matemática 1) de primer año. Quienes tienen gratuidad o becas estatales que cubren el arancel solo reciben el reconocimiento.', version = version + 1 WHERE public_id = 'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid;
UPDATE becas SET monto_cobertura = 'Alojamiento en residencias de Antofagasta y Coquimbo, con cupos limitados', periodo_postulacion = 'Postulación al momento de la matrícula. Requiere requisitos académicos, socioeconómicos y evaluación psicológica.', version = version + 1 WHERE public_id = '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid;
UPDATE becas SET monto_cobertura = 'Almuerzo y cena en beca o préstamo a largo plazo, según cupos', periodo_postulacion = 'Postulación al momento de la matrícula.', version = version + 1 WHERE public_id = '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid;
UPDATE becas SET monto_cobertura = 'Pago del arancel de carrera si fallece el sostenedor económico, hasta la duración oficial más un año de gracia', periodo_postulacion = 'Se incorpora durante el proceso de matrícula.', version = version + 1 WHERE public_id = '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid;
UPDATE becas SET nombre = 'Premio a la Excelencia para Primer Año', monto_cobertura = 'Exención parcial del arancel de primer año: 100%, 75% o 50% según puntaje ponderado USM (950 o más, 925 a 949, 900 a 924)', periodo_postulacion = 'Para seleccionados por Admisión Centralizada 2027, egresados 2025 o 2026 y que no fueron alumnos regulares USM en 2026. La tabla de puntajes ponderados se publica en enero de 2027.', version = version + 1 WHERE public_id = '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid;
UPDATE becas SET monto_cobertura = 'Liberación total del arancel y matrícula durante la duración nominal de la carrera', periodo_postulacion = 'Admisión especial centralizada Deportista Élite. Para egresados del año en curso o anterior con el mayor puntaje ponderado.', version = version + 1 WHERE public_id = '47940298-b473-496b-8257-e7995ea82d43'::uuid;
UPDATE becas SET monto_cobertura = 'Liberación total del arancel, solo primer año', periodo_postulacion = 'Admisión especial centralizada Deportista Destacado. Para egresados del año en curso o anterior con el mayor puntaje ponderado.', version = version + 1 WHERE public_id = 'a638d02b-a625-4cee-848d-d80051de3d86'::uuid;
UPDATE becas SET nombre = 'Beca Ingreso Programa Propedéutico Ex Umbra in Solem', monto_cobertura = 'Liberación total de matrícula y arancel durante los dos primeros años', periodo_postulacion = 'Para admitidos por Ingreso Especial Programa Propedéutico Ex Umbra in Solem. Debe postular en primera preferencia a la USM.', version = version + 1 WHERE public_id = 'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid;
UPDATE becas SET monto_cobertura = 'Descuento del 20% del arancel anual o semestral', periodo_postulacion = 'No postulable, vigente por un año calendario. Requiere promedio acumulado de notas de 5,5 o más, incluidas las reprobadas.', version = version + 1 WHERE public_id = '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid;
UPDATE becas SET monto_cobertura = '30% de descuento en el arancel anual', periodo_postulacion = 'Para titulados USS que se matriculen en primer año de una carrera de pregrado. Se solicita en la matrícula.', version = version + 1 WHERE public_id = '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid;
UPDATE becas SET monto_cobertura = '10% de descuento en el arancel anual', periodo_postulacion = 'Para hijos de egresados de la USS que se matriculen en primer año. Se solicita en la matrícula.', version = version + 1 WHERE public_id = '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid;
UPDATE becas SET periodo_postulacion = 'Postulación cerrada. Para líderes de organizaciones o proyectos de acción social, científicos o de emprendimiento que ingresan a primer año.', version = version + 1 WHERE public_id = '557600a2-493d-473c-8249-d54de32b5c69'::uuid;
UPDATE becas SET monto_cobertura = '10% de descuento en el arancel anual', periodo_postulacion = 'Para todos los integrantes de un grupo familiar (padres, hermanos, hijos y cónyuge) matriculados en la USS el mismo año.', version = version + 1 WHERE public_id = '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid;
UPDATE becas SET periodo_postulacion = 'Admisión especial vía deportista. En admisión centralizada, las postulaciones se abren en octubre de cada año.', version = version + 1 WHERE public_id = 'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid;
UPDATE becas SET nombre = 'Beca Puntaje Ponderado Pedro Luis González (PLG) UAI', monto_cobertura = 'Descuento de 20% a 70% del arancel anual según carrera, campus y tramo de puntaje ponderado', periodo_postulacion = 'Para egresados 2025 o 2026 seleccionados por Admisión Centralizada 2027. Mantención: 50 créditos anuales y PPA mínimo por carrera (6,0 o 6,2 en colegios particulares pagados; 5,5 o 5,7 en subvencionados, municipales y SLEP).', version = version + 1 WHERE public_id = '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid;
UPDATE becas SET nombre = 'Beca de Mantención Regiones UAI', monto_cobertura = 'UF 50 anuales, en 10 cuotas desde marzo de cada año', periodo_postulacion = 'Para egresados 2025 o 2026 de colegios particulares subvencionados, municipales o SLEP fuera de las regiones Metropolitana y de Valparaíso. Puntaje ponderado de al menos 860 en Peñalolén o 840 en Viña del Mar. Admisión 2027.', version = version + 1 WHERE public_id = '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid;
UPDATE becas SET monto_cobertura = '100% de la matrícula y arancel anual, hasta la duración formal del plan de estudios', periodo_postulacion = 'Para egresados 2025 o 2026 de colegios subvencionados, municipales o SLEP, preseleccionados para gratuidad (hasta el sexto decil). Puntaje ponderado de al menos 860 en Peñalolén o 840 en Viña del Mar. Admisión 2027 centralizada.', version = version + 1 WHERE public_id = 'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid;
UPDATE becas SET nombre = 'Beca Deportistas AIEP', monto_cobertura = '15% del arancel anual (deportista federado) o 80% (deportista de alto rendimiento seleccionado nacional)', periodo_postulacion = 'Deportistas con participación destacada en campeonatos federados, o integrantes de la selección nacional al momento de la matrícula. Para renovar en alto rendimiento se debe mantener el estatus de seleccionado.', version = version + 1 WHERE public_id = '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid;
UPDATE becas SET monto_cobertura = 'Matrícula sin costo y 10% de descuento en el arancel del primer año', periodo_postulacion = 'Apoyo financiero para titulados de AIEP que estudian una segunda carrera. Requiere certificado de título. Cupos limitados.', version = version + 1 WHERE public_id = '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid;
UPDATE becas SET monto_cobertura = 'Rebaja de un porcentaje del arancel anual según tramo del puntaje promedio PAES (Lectora y Matemática 1)', periodo_postulacion = 'Para estudiantes de primer año que ingresan por admisión centralizada, según la prueba de selección vigente de los dos últimos años. Hay también Beca Complementaria y Beca de Matrícula (puntaje de más de 550).', version = version + 1 WHERE public_id = '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid;
UPDATE becas SET monto_cobertura = 'Rebaja en el arancel con tope definido por la Comisión de Becas', periodo_postulacion = 'Para estudiantes con figuración regional, nacional o internacional en disciplinas con selección de la universidad. Requiere prueba técnica y evaluación de antecedentes.', version = version + 1 WHERE public_id = '4928b026-41a3-4596-a6c7-cef68f579807'::uuid;
UPDATE becas SET nombre = 'Beca Filiación UCentral', monto_cobertura = '10% del arancel anual de la carrera', periodo_postulacion = 'Para quienes tienen vínculo familiar directo (padre, madre, hijo, hermano o cónyuge) con un alumno regular. Se otorga desde el segundo miembro de la familia.', version = version + 1 WHERE public_id = '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid;

-- 2. Requisitos (la fila ya existe vacía en producción).
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid;
UPDATE requisitos_perfil r SET paes_minimo = 810, es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid;
UPDATE requisitos_perfil r SET nem_minimo = 6.3, es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = 'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid;
UPDATE requisitos_perfil r SET nem_minimo = 6.4, paes_minimo = 900, es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = 'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '557600a2-493d-473c-8249-d54de32b5c69'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = 'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid;
UPDATE requisitos_perfil r SET es_para_primer_anio = true FROM becas b WHERE r.id_beca = b.id_beca AND b.public_id = '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid;

-- 3. Documentos listados en la fuente.
INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, d.nombre, d.ob FROM becas b JOIN (VALUES
  ('3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid, 'Currículum deportivo con respaldos', true),
  ('3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid, 'Certificado médico deportivo', true),
  ('3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid, 'Pase o libertad de acción deportiva', true),
  ('3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid, 'Carta compromiso de representar a la UDP', true),
  ('3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid, 'Carta del colegio (deportistas escolares con experiencia internacional)', false),
  ('6313c90b-4332-4718-acbf-613a6591c8ed'::uuid, 'Diploma de Bachillerato Internacional con convenio vigente con la UDP', true),
  ('4af21b24-d546-4733-a831-92cd00d094cc'::uuid, 'Acreditación socioeconómica vigente (Dirección de Bienestar Estudiantil)', true),
  ('3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid, 'Cédula de identidad', true),
  ('4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid, 'Certificado de nacimiento que acredita el parentesco con el egresado', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Certificado de concentración de notas de enseñanza media certificado por Mineduc', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Carta de recomendación que acredite liderazgo', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Cédula de identidad o pasaporte del estudiante', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Cédula de identidad o pasaporte del sostenedor', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Certificados de participación en organizaciones o emprendimientos', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Currículum', true),
  ('557600a2-493d-473c-8249-d54de32b5c69'::uuid, 'Licencia de enseñanza media certificada por Mineduc', true),
  ('6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid, 'Certificado de nacimiento o de matrimonio que acredite el parentesco', true),
  ('a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid, 'Currículum deportivo', true),
  ('a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid, 'Certificados de competencia deportiva emitidos por autoridades competentes', true),
  ('a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid, 'Certificado médico que avale condiciones físicas para deporte de alta competencia', true),
  ('a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid, 'Compromiso de representar a la USS o de ser embajador USS', true),
  ('d80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid, 'FUAS completado para la Educación Superior 2027', true),
  ('5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid, 'Certificado de título', true),
  ('93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid, 'Certificado de nacimiento o de matrimonio que acredite el vínculo', true)
) AS d(public_id, nombre, ob) ON d.public_id = b.public_id;

SELECT
  (SELECT count(*) FROM becas WHERE public_id IN ('16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid,
  '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid,
  '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid,
  '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid,
  '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid,
  'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid,
  '4af21b24-d546-4733-a831-92cd00d094cc'::uuid,
  '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid,
  '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid,
  '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid,
  'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid,
  'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid,
  'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid,
  '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid,
  '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid,
  '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid,
  '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid,
  '47940298-b473-496b-8257-e7995ea82d43'::uuid,
  'a638d02b-a625-4cee-848d-d80051de3d86'::uuid,
  'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid,
  '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid,
  '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid,
  '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid,
  '557600a2-493d-473c-8249-d54de32b5c69'::uuid,
  '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid,
  'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid,
  '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid,
  '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid,
  'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid,
  '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid,
  '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid,
  '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid,
  '4928b026-41a3-4596-a6c7-cef68f579807'::uuid,
  '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid) AND version > 0) AS fichas_tocadas,
  (SELECT count(*) FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca WHERE b.public_id IN ('16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid,
  '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid,
  '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid,
  '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid,
  '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid,
  'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid,
  '4af21b24-d546-4733-a831-92cd00d094cc'::uuid,
  '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid,
  '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid,
  '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid,
  'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid,
  'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid,
  'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid,
  '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid,
  '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid,
  '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid,
  '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid,
  '47940298-b473-496b-8257-e7995ea82d43'::uuid,
  'a638d02b-a625-4cee-848d-d80051de3d86'::uuid,
  'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid,
  '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid,
  '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid,
  '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid,
  '557600a2-493d-473c-8249-d54de32b5c69'::uuid,
  '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid,
  'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid,
  '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid,
  '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid,
  'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid,
  '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid,
  '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid,
  '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid,
  '4928b026-41a3-4596-a6c7-cef68f579807'::uuid,
  '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid)) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca WHERE b.public_id IN ('16cc9651-6c93-4894-a9f9-6d6b8f7a4a4e'::uuid,
  '3a50fa0b-6021-4e28-a5a3-600baf00a0d3'::uuid,
  '3b92e7cd-b4ac-4627-9ecf-e6b44118acbc'::uuid,
  '6313c90b-4332-4718-acbf-613a6591c8ed'::uuid,
  '8cd18541-622b-49dc-8979-e2ad429488ac'::uuid,
  'ad84055a-5cb0-4525-9f03-80f74554e69e'::uuid,
  '4af21b24-d546-4733-a831-92cd00d094cc'::uuid,
  '5a06faae-7a6d-44a7-bb04-c259b8488977'::uuid,
  '76c33271-0c0c-4272-bfd8-aaac404ceb66'::uuid,
  '9becda5a-54bb-4614-ae45-2db48b39f295'::uuid,
  'ac5b1d28-04cc-4245-9a37-3291782ad8c7'::uuid,
  'ea5ac8c6-5d0f-4aaf-b69a-26c89f50cb7f'::uuid,
  'd6cff74c-42a3-47ef-b300-bab09ccf0b76'::uuid,
  '7c4cf49e-9e43-432a-b662-a72837ca5a94'::uuid,
  '25edd97c-70fc-4b4b-9237-7e64dc751d79'::uuid,
  '82c2c767-66b0-4366-9056-f33c4be2e707'::uuid,
  '267502a0-fee7-49a1-8b2f-49d8e0ad3cd9'::uuid,
  '47940298-b473-496b-8257-e7995ea82d43'::uuid,
  'a638d02b-a625-4cee-848d-d80051de3d86'::uuid,
  'a3ee81d1-9903-4d65-a988-a86402ae710a'::uuid,
  '1e9edc0f-6b95-47a1-bf41-19759949d0f7'::uuid,
  '3e34cf23-7dbb-446f-ade9-16ca13b5f004'::uuid,
  '4f9fa436-5263-48d6-82a2-9f79895ae1ce'::uuid,
  '557600a2-493d-473c-8249-d54de32b5c69'::uuid,
  '6c0662b5-f973-4078-97f0-4f4a3ea9a837'::uuid,
  'a26a15e6-89fc-4918-9035-58d4ae648aee'::uuid,
  '86cad381-f81f-4b75-92f6-e8b5a17ba04e'::uuid,
  '914b8c1b-8f90-4c85-bdd1-024cf76b54b7'::uuid,
  'd80f5bb9-1beb-436d-aa41-b722f6d6364f'::uuid,
  '158e87b5-89f3-4761-9a15-85abdec89e25'::uuid,
  '5c0aba1f-d33b-49c0-8ae9-e84f4d7611a3'::uuid,
  '4643d856-726f-4ffd-87c0-b795f9d806f9'::uuid,
  '4928b026-41a3-4596-a6c7-cef68f579807'::uuid,
  '93ec1013-173d-4c9d-a9ed-4c40aff29e99'::uuid) AND (r.nem_minimo IS NOT NULL OR r.paes_minimo IS NOT NULL OR r.es_para_primer_anio)) AS requisitos_cargados;

ROLLBACK;
