-- Lote 4 · revisión de becas del 12/12/2026
-- RSH, NEM y listas de documentos de 35 fichas con página oficial leída.
-- Filas de documentos a cargar: 146. No cambia nombres, fechas, estados ni textos.
-- Solo toca requisitos_perfil y documentos_requeridos.
-- Para deshacer: revertir_lote4.sql. Revertir solo si no hubo cambios de requisitos
-- posteriores a este lote: la reversión restaura las tablas completas.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.requisitos_respaldo_lote4_20261212') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 4 ya fue aplicado (existe requisitos_respaldo_lote4_20261212).';
  END IF;
END
$guardia$;

-- Respaldo completo antes de cambiar nada.
CREATE TABLE requisitos_respaldo_lote4_20261212 AS SELECT * FROM requisitos_perfil;
CREATE TABLE documentos_respaldo_lote4_20261212 AS SELECT * FROM documentos_requeridos;

CREATE TEMP TABLE cambios_lote4 (
  public_id uuid PRIMARY KEY,
  nombre_esperado text NOT NULL,
  rsh int,
  nem numeric(3,1)
) ON COMMIT DROP;

INSERT INTO cambios_lote4 (public_id, nombre_esperado, rsh, nem) VALUES
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Aporte Económico Municipal Algarrobo$q$, NULL, NULL),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Beca Municipal de Educación Superior Algarrobo$q$, NULL, NULL),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Beca Municipal Educación Superior Cerro Navia$q$, 60, NULL),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Programa Beca Municipal de Educación Superior$q$, 60, NULL),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0'::uuid, $q$Beca Municipal Educación Superior Paine$q$, NULL, NULL),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad'::uuid, $q$Beca Municipal para la Educación Superior Paine$q$, NULL, NULL),
  ('dec83ba5-bc47-487a-95ae-392055063d2e'::uuid, $q$Beca Deportista Destacado$q$, NULL, NULL),
  ('54d25af0-92b8-4e03-8ec0-5916895c9028'::uuid, $q$Beca Titulado IP Chile$q$, NULL, NULL),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Beca Municipal Ed. Superior Cañete 2025$q$, 70, NULL),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Beca de Educación Superior Ilustre Municipalidad de Chonchi$q$, 80, NULL),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Beca Municipal Educación Superior Huechuraba$q$, 60, NULL),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Beca de Educación Superior Penalolen$q$, 60, NULL),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Beca Municipal de Educación Superior Pichilemu$q$, NULL, NULL),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, $q$Beca Municipal y Beca Mérito Deportivo$q$, NULL, NULL),
  ('4a1e3ab6-2492-4159-8718-cbdd03eae1a9'::uuid, $q$Beca Municipal de Apoyo a la Educación Superior Quilleco$q$, 70, NULL),
  ('a5aeebbd-0be7-48ea-825d-7cbb8099e7fb'::uuid, $q$Beca Municipal de Educación Superior 2026$q$, 40, NULL),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b'::uuid, $q$Beca de Educación Superior Sagrada Familia$q$, NULL, NULL),
  ('267423a8-fee4-4398-a4ea-0c96fdaa894e'::uuid, $q$Beca Municipal de Educación Superior San Carlos$q$, 70, NULL),
  ('23278ac1-625b-4224-b952-043c07b75daa'::uuid, $q$Beca Municipal y Beca de Devolución de Matrícula$q$, 60, NULL),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db'::uuid, $q$Beca Municipal Teno$q$, NULL, NULL),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, $q$Beca Municipal Educación Superior Vichuquen$q$, 60, NULL),
  ('4d808fec-66c5-4d13-9b72-b5265fc7fe68'::uuid, $q$Beca Convenio Empresas Santo Tomas$q$, NULL, NULL),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37'::uuid, $q$Beca Deportiva Santo Tomas$q$, NULL, NULL),
  ('1a82484e-1c2b-4867-a6b9-1f84c46c42d6'::uuid, $q$Beca Titulado Santo Tomas$q$, NULL, NULL),
  ('de87a267-ac67-492e-9bf9-de4454db55b1'::uuid, $q$Beca Deportiva UACh$q$, NULL, NULL),
  ('af05b33d-c588-4d50-a86f-91046ce852f6'::uuid, $q$Beca Matrícula Familiar UCSC$q$, NULL, NULL),
  ('6cba2ff3-7c1a-4938-b511-d04b384ac4a2'::uuid, $q$Beca Andres Bello$q$, NULL, 6.0),
  ('bde44176-44ab-4658-bf1e-f785e009597f'::uuid, $q$Beca Deportiva UChile$q$, NULL, NULL),
  ('c8d21ab3-66b0-45ad-8d2b-17c764918549'::uuid, $q$Beca Universidad de Chile$q$, NULL, 6.0),
  ('ef6a9e50-6bea-4d10-95c6-200f80b09c44'::uuid, $q$Beca de Alimentación UFRO$q$, NULL, NULL),
  ('c7a19c94-6821-43ec-ae63-be7125b86796'::uuid, $q$Beca Municipal Incentivo a la Educación Superior$q$, NULL, NULL),
  ('b9768b49-2abf-47b8-9c5b-bd7c9ccd27f0'::uuid, $q$Beca Municipal de Educación Superior El Bosque$q$, 70, NULL),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Beca Municipal Educación Superior Futaleufu$q$, 70, NULL),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231'::uuid, $q$Beca Municipal Estudiantil Galvarino$q$, 60, NULL),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Beca Municipal de Educación Superior La Union$q$, NULL, NULL);

CREATE TEMP TABLE docs_lote4 (
  public_id uuid NOT NULL,
  nombre_documento text NOT NULL,
  es_obligatorio boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO docs_lote4 (public_id, nombre_documento, es_obligatorio) VALUES
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Certificado de matrícula o de alumno regular del año en curso$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Pagarés, contratos de prestación de servicios u otro documento que acredite el arancel$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Comprobante de arriendo o dividendo$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Liquidaciones de sueldo o declaraciones juradas de integrantes en edad laboral del grupo familiar$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Certificado de notas del último semestre cursado (educación superior)$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Certificado de notas de cuarto medio$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Certificado de participación en el subsistema Seguridades y Oportunidades (si corresponde)$q$, FALSE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Registro Social de Hogares de la comuna de Algarrobo$q$, TRUE),
  ('ab635eb3-897f-4358-8b8a-26488351e033'::uuid, $q$Formulario de postulación (Departamento Social)$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Certificado de matrícula o de alumno regular del año en curso$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Pagarés, contratos de prestación de servicios u otro documento que acredite el arancel$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Comprobante de arriendo o dividendo$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Liquidaciones de sueldo o declaraciones juradas de integrantes en edad laboral del grupo familiar$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Certificado de notas del último semestre cursado (educación superior)$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Certificado de notas de cuarto medio$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Certificado de participación en el subsistema Seguridades y Oportunidades (si corresponde)$q$, FALSE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Registro Social de Hogares de la comuna de Algarrobo$q$, TRUE),
  ('3f6ac7f8-fa4a-4a82-8ef0-3f5904b7015f'::uuid, $q$Formulario de postulación (Departamento Social)$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Cédula de identidad por ambos lados$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Certificado de notas año 2025$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Certificado de alumno regular 2026$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Certificado de arancel (valor de la carrera)$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Certificado de renta actual de todos los miembros del hogar$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Registro Social de Hogares$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Indicar tipo de cuenta bancaria, número y banco$q$, TRUE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Certificado de becas (si recibe otra ayuda)$q$, FALSE),
  ('1ef19ead-4f2a-489a-9f51-f7c966f6abd9'::uuid, $q$Certificado de participación en Seguridades y Oportunidades (Programa Familia)$q$, FALSE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Cédula de identidad por ambos lados$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Certificado de notas año 2025$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Certificado de alumno regular 2026$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Certificado de arancel (valor de la carrera)$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Certificado de renta actual de todos los miembros del hogar$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Registro Social de Hogares$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Indicar tipo de cuenta bancaria, número y banco$q$, TRUE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Certificado de becas (si recibe otra ayuda)$q$, FALSE),
  ('fec2dc6f-d651-41eb-972e-a9e418ee2e3d'::uuid, $q$Certificado de participación en Seguridades y Oportunidades (Programa Familia)$q$, FALSE),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0'::uuid, $q$Fotocopia de cédula de identidad del postulante$q$, TRUE),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0'::uuid, $q$Cartola del Registro Social de Hogares$q$, TRUE),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0'::uuid, $q$Comprobante de matrícula$q$, TRUE),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0'::uuid, $q$Certificado anual de notas de cuarto medio (2025)$q$, TRUE),
  ('21b70095-4dfe-46aa-90ad-c3908ed358a0'::uuid, $q$Certificado de residencia$q$, TRUE),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad'::uuid, $q$Fotocopia de cédula de identidad del postulante$q$, TRUE),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad'::uuid, $q$Cartola del Registro Social de Hogares$q$, TRUE),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad'::uuid, $q$Comprobante de matrícula$q$, TRUE),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad'::uuid, $q$Certificado anual de notas de cuarto medio (2025)$q$, TRUE),
  ('c3185637-8e0b-47ff-bd29-c1304407c9ad'::uuid, $q$Certificado de residencia$q$, TRUE),
  ('dec83ba5-bc47-487a-95ae-392055063d2e'::uuid, $q$Certificado deportivo o carta de presentación del club, asociación o federación, firmado por autoridad competente$q$, TRUE),
  ('dec83ba5-bc47-487a-95ae-392055063d2e'::uuid, $q$Compromiso firmado de representar a la institución en eventos deportivos$q$, TRUE),
  ('54d25af0-92b8-4e03-8ec0-5916895c9028'::uuid, $q$Título técnico o profesional de institución de educación superior chilena acreditada$q$, TRUE),
  ('54d25af0-92b8-4e03-8ec0-5916895c9028'::uuid, $q$Certificado laboral que acredite experiencia (si el título tiene más de 10 años)$q$, FALSE),
  ('54d25af0-92b8-4e03-8ec0-5916895c9028'::uuid, $q$Título extranjero apostillado o legalizado (si corresponde)$q$, FALSE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Ficha de postulación$q$, TRUE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Fotocopia de cédula de identidad del postulante o renovante$q$, TRUE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Certificado de alumno regular del año en curso$q$, TRUE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Certificado de notas del año anterior o último período aprobado$q$, TRUE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Liquidación de sueldo, colilla de pago de pensión o declaración de gastos del mes de febrero$q$, TRUE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Ficha socioeconómica del grupo familiar$q$, TRUE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Certificado de alumno regular de hermanos o hijo (si corresponde)$q$, FALSE),
  ('1d6ba3fc-74c3-41c5-aaaa-ea4b7bd74dbb'::uuid, $q$Certificados médicos de integrantes del grupo familiar (si corresponde)$q$, FALSE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Fotocopia de cédula de identidad del postulante$q$, TRUE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Certificado de alumno regular 2026$q$, TRUE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Concentración de notas del último año cursado (educación superior ≥5,0; cuarto medio ≥ el mínimo indicado en la bases)$q$, TRUE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Certificado de cotizaciones AFP de los últimos 12 meses (si trabaja por cuenta propia o informal)$q$, FALSE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Certificado emitido por contador con promedio de ingresos (si es trabajador independiente formalizado)$q$, FALSE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Colilla de pago de pensión del mes de abril (si hay personas mayores en el grupo)$q$, FALSE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Certificado médico (si corresponde)$q$, FALSE),
  ('eda80e69-7f17-4c52-9e7c-6535c915376d'::uuid, $q$Credencial de cuidador/a (si corresponde)$q$, FALSE),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Cédula de identidad$q$, TRUE),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Certificado de alumno regular$q$, TRUE),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Notas del último año cursado$q$, TRUE),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Malla curricular$q$, TRUE),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Cartola del Registro Social de Hogares$q$, TRUE),
  ('0714d240-79cc-4583-83cc-b5cff8246167'::uuid, $q$Cuenta RUT habilitada$q$, TRUE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Fotocopia de cédula de identidad vigente$q$, TRUE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Cartola del Registro Social de Hogares$q$, TRUE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Comprobante de matrícula o certificado de alumno regular$q$, TRUE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Concentración de notas del último año cursado (estudiantes de educación superior)$q$, TRUE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Credencial de discapacidad (si corresponde)$q$, FALSE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Certificado médico de enfermedad rara o catastrófica en el grupo familiar (si corresponde)$q$, FALSE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Credencial de cuidador/a del Registro Social de Hogares (si corresponde)$q$, FALSE),
  ('976b9336-ded8-4207-ae3b-2b9b9410f060'::uuid, $q$Carta de compromiso de probidad firmada por el postulante$q$, TRUE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Cartola del Registro Social de Hogares con domicilio en Pichilemu$q$, TRUE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Certificado de alumno regular del año vigente$q$, TRUE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Certificado de notas del año anterior a la postulación$q$, TRUE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Certificado de notas de cuarto medio (si recién ingresa a educación superior)$q$, FALSE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Declaración notarial de ingresos del grupo familiar de los últimos tres meses$q$, TRUE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Certificado médico por enfermedad crónica del postulante (si corresponde)$q$, FALSE),
  ('dddef2eb-17b8-43b7-a1cc-855b5fe705aa'::uuid, $q$Certificado de estudiantes hermanos del postulante (si corresponde)$q$, FALSE),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, $q$Cédula de identidad por ambos lados$q$, TRUE),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, $q$Informe social emitido por profesional del municipio (antigüedad no superior a 60 días)$q$, TRUE),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, $q$Certificado de antecedentes para mayores de 14 años (antigüedad no superior a lo indicado en el reglamento)$q$, TRUE),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, $q$Cédula del tutor responsable si el postulante es menor de edad$q$, FALSE),
  ('6638adb2-8ea1-40fc-82b6-2c9b2da608fc'::uuid, $q$Acreditación de residencia permanente con Registro Social de Hogares$q$, TRUE),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b'::uuid, $q$Copia de la cédula de identidad$q$, TRUE),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b'::uuid, $q$Certificado de alumno regular vigente$q$, TRUE),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b'::uuid, $q$Certificado de concentración de notas del período anterior$q$, TRUE),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b'::uuid, $q$Declaración simple de veracidad de datos$q$, TRUE),
  ('9b4b7934-1f13-498e-b7dd-e0a13e7c9c6b'::uuid, $q$Documentos de cesantía reciente del sostenedor, o certificados médicos por enfermedades crónicas o discapacidad (si corresponde)$q$, FALSE),
  ('23278ac1-625b-4224-b952-043c07b75daa'::uuid, $q$Copia de la cédula de identidad$q$, TRUE),
  ('23278ac1-625b-4224-b952-043c07b75daa'::uuid, $q$Certificado de alumno regular o comprobante de matrícula vigente$q$, TRUE),
  ('23278ac1-625b-4224-b952-043c07b75daa'::uuid, $q$Certificado que acredite situación especial (médico, cesantía o estudios de otro integrante) si el RSH supera 60%$q$, FALSE),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db'::uuid, $q$Fotocopia de cédula de identidad por ambos lados$q$, TRUE),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db'::uuid, $q$Certificado de alumno regular del año en curso$q$, TRUE),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db'::uuid, $q$Certificado de notas del año anterior con firma, timbre o código QR$q$, TRUE),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db'::uuid, $q$Concentración de notas de enseñanza media (NEM) para primer año de educación superior$q$, FALSE),
  ('846bcf1d-45f4-47e2-ad41-eb2ad963c3db'::uuid, $q$Certificado de salud con antigüedad máxima de un año (solo si hay problemas de salud)$q$, FALSE),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, $q$Certificado de notas del último año cursado$q$, TRUE),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, $q$Certificado de alumno regular 2026$q$, TRUE),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, $q$Fotocopia de cédula de identidad del postulante$q$, TRUE),
  ('ee214984-660e-433b-80bd-1a2ccc48e3dd'::uuid, $q$Cartola del Registro Social de Hogares vigente (marzo 2026)$q$, TRUE),
  ('4d808fec-66c5-4d13-9b72-b5265fc7fe68'::uuid, $q$Certificado de trabajador vigente emitido por RRHH de la empresa$q$, TRUE),
  ('4d808fec-66c5-4d13-9b72-b5265fc7fe68'::uuid, $q$Certificado de parentesco y de nacimiento o matrimonio (si es hijo o cónyuge del trabajador)$q$, FALSE),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37'::uuid, $q$Antecedentes deportivos que acrediten alto rendimiento y presencia regional, nacional o internacional$q$, TRUE),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37'::uuid, $q$Formulario FUAS (alumnos nuevos)$q$, TRUE),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37'::uuid, $q$Certificado médico vigente de aptitud para la actividad deportiva (renovación)$q$, FALSE),
  ('927af1a7-13bc-437a-9857-4bfcff1dea37'::uuid, $q$Currículum deportivo redactado por el DAE (renovación)$q$, FALSE),
  ('1a82484e-1c2b-4867-a6b9-1f84c46c42d6'::uuid, $q$Certificado de egreso o título de una carrera de Santo Tomás$q$, TRUE),
  ('de87a267-ac67-492e-9bf9-de4454db55b1'::uuid, $q$Formulario 1: antecedentes deportivos$q$, TRUE),
  ('de87a267-ac67-492e-9bf9-de4454db55b1'::uuid, $q$Formulario 2: antecedentes médicos$q$, TRUE),
  ('de87a267-ac67-492e-9bf9-de4454db55b1'::uuid, $q$Formulario 3: informe técnico del entrenador$q$, TRUE),
  ('de87a267-ac67-492e-9bf9-de4454db55b1'::uuid, $q$Currículum deportivo en PDF con certificaciones de federaciones y cartas de recomendación (postulantes nuevos)$q$, TRUE),
  ('af05b33d-c588-4d50-a86f-91046ce852f6'::uuid, $q$Certificado de nacimiento de ambos hermanos$q$, TRUE),
  ('af05b33d-c588-4d50-a86f-91046ce852f6'::uuid, $q$Libreta de matrimonio o acuerdo de unión civil (si corresponde)$q$, FALSE),
  ('bde44176-44ab-4658-bf1e-f785e009597f'::uuid, $q$Registro del logro deportivo realizado entre el 1 de enero de 2025 y el 12 de abril de 2026$q$, TRUE),
  ('ef6a9e50-6bea-4d10-95c6-200f80b09c44'::uuid, $q$Acreditar domicilio$q$, TRUE),
  ('c7a19c94-6821-43ec-ae63-be7125b86796'::uuid, $q$Cédula de Identidad chilena vigente$q$, TRUE),
  ('c7a19c94-6821-43ec-ae63-be7125b86796'::uuid, $q$Certificado de Alumno Regular (segundo semestre del primer año, desde agosto)$q$, TRUE),
  ('c7a19c94-6821-43ec-ae63-be7125b86796'::uuid, $q$Licencia de Enseñanza Media con fecha de egreso y nombre del liceo$q$, TRUE),
  ('c7a19c94-6821-43ec-ae63-be7125b86796'::uuid, $q$Registro Social de Hogares o certificado de residencia$q$, TRUE),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Formulario de postulación (Anexo 1)$q$, TRUE),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Fotocopia de Cédula de Identidad$q$, TRUE),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Concentración de notas$q$, TRUE),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Certificado de matrícula o alumno regular (marzo 2026)$q$, TRUE),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Cartola del Registro Social de Hogares$q$, TRUE),
  ('47306906-36c3-4a5a-b429-2204e715c9a0'::uuid, $q$Credencial de discapacidad o certificados de programas sociales$q$, FALSE),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231'::uuid, $q$Formulario de postulación$q$, TRUE),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231'::uuid, $q$Certificado de nacimiento$q$, TRUE),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231'::uuid, $q$Cartola vigente del Registro Social de Hogares (antigüedad máxima 30 días antes de postular)$q$, TRUE),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231'::uuid, $q$Certificado anual de notas (4° medio, o del último año cursado en educación superior)$q$, TRUE),
  ('d2182b03-0dc3-492e-99e7-96ee560fc231'::uuid, $q$Certificado de matrícula o alumno regular del año de postulación$q$, TRUE),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Fotocopia de cédula de identidad del alumno$q$, TRUE),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Fotocopia de cuenta RUT a nombre del postulante$q$, TRUE),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Concentración de notas 2025 con firma y timbre$q$, TRUE),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Cartola del Registro Social de Hogares y certificado de residencia$q$, TRUE),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Certificado de matrícula 2026 original$q$, TRUE),
  ('bf5876ae-5c03-4e17-956e-befbdf065784'::uuid, $q$Liquidación de sueldo de febrero 2026 o certificados de cotizaciones del grupo familiar$q$, TRUE);

-- Guardia: las fichas existen con el nombre que se revisó.
DO $guardia2$
DECLARE
  esperadas int;
  encontradas int;
BEGIN
  SELECT count(*) INTO esperadas FROM cambios_lote4;
  SELECT count(*) INTO encontradas
    FROM cambios_lote4 c JOIN becas b ON b.public_id = c.public_id AND b.nombre = c.nombre_esperado;
  IF encontradas <> esperadas OR esperadas <> 35 THEN
    RAISE EXCEPTION 'Guardia: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

-- 1. Requisitos RSH y NEM. NULL conserva el valor actual.
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo)
SELECT b.id_beca, c.rsh, c.nem
FROM cambios_lote4 c JOIN becas b ON b.public_id = c.public_id
WHERE c.rsh IS NOT NULL OR c.nem IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje),
  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo);

-- 2. Documentos. Solo en las fichas con lista leída de la página.
DELETE FROM documentos_requeridos dr
USING becas b
WHERE dr.id_beca = b.id_beca
  AND b.public_id IN (SELECT public_id FROM docs_lote4);

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, d.nombre_documento, d.es_obligatorio
FROM docs_lote4 d JOIN becas b ON b.public_id = d.public_id;

-- Control tras aplicar.
SELECT
  (SELECT count(*) FROM requisitos_perfil) AS requisitos,
  (SELECT count(*) FROM documentos_requeridos) AS documentos,
  (SELECT count(*) FROM cambios_lote4) AS fichas_en_lote;

COMMIT;
