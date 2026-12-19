-- SIMULACRO (termina en ROLLBACK). Lote 16 · revisión de las becas activas pendientes contra su fuente oficial (17/12/2026).
-- Fuentes: páginas y PDF oficiales enlazados en cada ficha (texto literal guardado el 14/12/2026; detalle por ficha en
-- revision_lote16.csv). Cambios: 17 duplicados desactivados (misma fuente, mismo monto y mismas fechas que otra ficha
-- activa; no se borran), RSH/NEM en 11 fichas, 196 documentos en 33 fichas, y monto o fechas en 3 fichas.
-- El NEM solo se carga cuando la beca es exclusiva de quienes ingresan a primer año; si el umbral rige solo para primer año
-- en una beca que también admite cursos superiores, no se carga. No toca las 34 fichas del lote 15.
-- Para deshacer: revertir_lote16.sql.
BEGIN;
DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote16_20261217') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 16 ya fue aplicado (existe becas_respaldo_lote16_20261217).';
  END IF;
END $g$;
CREATE TEMP TABLE c16 (public_id uuid PRIMARY KEY, desactivar boolean, rsh integer, nem numeric(3,1), primer boolean, monto text, ini date, cie date, periodo text) ON COMMIT DROP;
INSERT INTO c16 VALUES
  ('2aeb7eab-8154-4531-98ab-9b8b8f452f56', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Hermano
  ('de630fe3-0bee-4804-af2b-f8b7330b814d', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Padre o Madre Sostenedor
  ('5c6c8dbf-70a4-4c00-ae68-1c4392a31085', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Deportiva IP Chile
  ('697c276e-0325-469f-a1ba-9a2576a608a3', false, 60, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior Ancud
  ('bd9baef7-1706-4674-94a8-c32ca1671df2', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Arauco (Educación Superior)
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', false, 70, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior Arauco
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Apoyo a la Educación Superior Cabo de Horn
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', false, 80, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Educación Superior
  ('8f084c77-beea-4f88-b3e5-05b9ce35152f', false, 60, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Casablanca
  ('b9a756ea-f0e9-4b1a-957d-bc604fc1b1e7', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Estudios Superiores Casablanca
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Programa Beca Municipal de Enseñanza Superior
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Programa Beca Estudiantil Educación Superior
  ('9673a00c-aa29-4217-b638-9851f82efff4', false, 60, 6.0, true, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca de Apoyo a la Educación Superior Curepto
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior Frutillar
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Illapel
  ('617a1559-c694-4506-a665-acee0f9899f7', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Isla de Maipo
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', false, 60, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca de Educación Superior Isla de Maipo
  ('6b2016bd-a299-4f14-9db5-77053657f98c', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Apoyo a la Educación Superior La Granja
  ('e5d013bd-2dad-4fca-976b-d5ad691e9deb', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal para Estudios Superiores La Granja
  ('87e0f3a8-aac5-4be8-b93f-e922e26819ac', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca de Educación Superior
  ('2083137e-35a7-4d96-bf4b-c66e7718fecf', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Estudiantil Lo Prado
  ('9e484e32-0f14-42f4-b385-418e1ce29c65', false, 70, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal para Estudiantes de Educación Superior Lo Pra
  ('4c37174e-858b-479d-9c77-884ecca2b344', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Longaví
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca a Estudiantes de Enseñanza Superior Los Angeles
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', false, 40, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal para Estudiantes de Educación Superior Lota
  ('080e209e-a886-44ac-a224-191f45c2eefd', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca de Educación Superior Ilustre Municipalidad de Mariquin
  ('28918504-0f77-4463-a456-84cc78d5534a', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Navidad
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Sebastián Reyes Fuentealba
  ('a64ab8be-76a1-4f9f-a047-4237671ab53d', false, NULL, NULL, false, NULL::text, NULL::date, DATE '2026-03-06', 'Último proceso conocido: hasta el 6 de marzo de 2026. Suele abrirse cada año en fechas parecidas.'),  -- Beca Municipal Educación Superior Penco
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior Porvenir
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Aysen
  ('96a2f04e-fa92-4963-bbca-0820613a6941', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Heriberto Hott Contreras 2025/2026
  ('e8f3a485-41c5-4b85-a991-cfefd7879b56', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Ilustre Municipalidad de Quintero
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior San Antonio
  ('84f4de8c-14a6-4f74-979b-4ee171ac3d77', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior San Bernardo
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', false, 70, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior San Bernardo
  ('d2244da5-c569-444f-bfcf-3f3c5911828c', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal (Programa Becas San Fernando)
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Social de Estudios Municipalidad San Pedro de Atacama
  ('8c1071d7-0d47-49f1-83c0-e6abe4d9f62d', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Aporte Económico para Educación Superior
  ('1d094e6a-ce66-4551-80e9-476525a1bcad', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal Educación Superior Talagante
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Educación Superior Talagante
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Transporte Escolar (Educación Superior)
  ('848def6c-70a5-4a0d-825c-12bef34e5387', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Municipal de Apoyo a la Educación Superior
  ('a8ee4d92-d507-4ac1-87d4-c2f3bfc44673', false, NULL, NULL, false, '$35.000 mensuales para materiales e implementos de estudio (Beca de Estudio PUCV), para estudiantes de pregrado con situación socioeconómica deficitaria.', NULL::date, NULL::date, NULL::text),  -- Beca de Apoyo Socioeconómico PUCV
  ('b845e5ec-8735-4ab0-949f-bd10a8690b5a', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Deportiva UAH
  ('e1fa97ad-9e9d-47d4-a16e-d9bc092aa6d0', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Bono Alimenticio UACh
  ('2c40d3ea-34c8-4687-b02a-fdf3eb26418e', false, 40, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Hogar Estudiantil UACh
  ('e6ef0e92-595f-4789-b6ee-99a24e8005d6', false, NULL, NULL, false, 'Descuento sobre el arancel según la institución en convenio: entre 10% y 25% (por ejemplo, 15% para Gendarmería, Carabineros, PDI y Armada; 20% para el Ejército). Algunos convenios incluyen descuento en la matrícula.', NULL::date, NULL::date, NULL::text),  -- Beca Convenio Empresas UBO
  ('88ac6a26-91b8-4051-82dd-e61355adeff4', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca de Excelencia Académica UCT
  ('d2d2f486-7d6e-4ae6-85ff-8f19587f7c65', false, NULL, 6.0, true, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Excelencia Académica UdeC
  ('91f1a6fe-7d85-4079-8b30-c123669e2eab', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Académica UDLA
  ('4c415177-cfe8-4201-997d-60c1733ec2ed', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Familiar UDLA
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', false, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Santander ULagos
  ('3f0c550a-ea26-4661-91e5-b391c64cebc9', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Excelencia Académica UBB
  ('bd0b68e3-6abc-411a-9e55-01f918483576', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text),  -- Beca Deportista Destacado UDD
  ('057d6d1a-dbc6-4479-a2e1-1cdfebc8eec8', true, NULL, NULL, false, NULL::text, NULL::date, NULL::date, NULL::text);  -- Beca Convenio Empresas UVM

CREATE TEMP TABLE d16 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d16 VALUES
  ('2aeb7eab-8154-4531-98ab-9b8b8f452f56', 'Certificado de nacimiento propio y del o los hermanos, entregado en Financiamiento Estudiantil de la sede', true),
  ('de630fe3-0bee-4804-af2b-f8b7330b814d', 'Certificado de defunción del padre o madre sostenedor, o resolución de COMPIN de su invalidez total y permanente', true),
  ('5c6c8dbf-70a4-4c00-ae68-1c4392a31085', 'Currículo deportivo', true),
  ('5c6c8dbf-70a4-4c00-ae68-1c4392a31085', 'Carpeta con evidencias de los logros y méritos deportivos', true),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'Copia de la cédula de identidad vigente por ambos lados', true),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'Cartola hogar del Registro Social de Hogares vigente con domicilio en Ancud', true),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'Certificado de matrícula o de alumno regular con vigencia no superior a 30 días y código de validación', true),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'Certificado de notas del año anterior (sin tres o más asignaturas reprobadas y con el promedio exigido)', true),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'Declaración jurada de legitimidad de los datos informados, firmada', true),
  ('697c276e-0325-469f-a1ba-9a2576a608a3', 'Certificado de discapacidad, credencial o certificado médico, si corresponde', false),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Certificado de matrícula o de alumno regular del año de postulación', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Dos copias de la cédula de identidad del postulante por ambos lados', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Copia de la cédula de identidad del jefe de hogar', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Concentración de notas (de 1° a 4° medio para egresados; de todos los periodos cursados para estudiantes de educación superior)', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Registro Social de Hogares del núcleo familiar', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Malla curricular vigente de la carrera', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Respaldo de egresos permanentes del hogar (servicios básicos, arriendo, dividendos o créditos)', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Respaldo de ingresos de todos los integrantes del grupo familiar que perciban ingresos', true),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Certificado de alumno regular o matrícula de otros integrantes del núcleo familiar que estudien', false),
  ('e411bffb-2c8b-432b-975f-fd0e372505e0', 'Informes médicos por enfermedades de alto costo, cuando corresponda', false),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Ficha de postulación con dirección, teléfonos y correo electrónico', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Cartola del Registro Social de Hogares vigente del grupo familiar', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Certificado de matrícula del año a cursar', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Certificado de alumno regular', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Certificado de residencia', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Malla curricular de la carrera con régimen de estudios, valor de matrícula y arancel mensual', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Certificado de concentración de notas de 1° a 4° medio', true),
  ('1a803d53-3830-4aad-aad7-529208c2b6c4', 'Certificado médico de enfermedad catastrófica o credencial de discapacidad de algún miembro del grupo familiar, si corresponde', false),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'Certificado de alumno regular del año de postulación, con firma y timbre', true),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'Certificado de notas de educación superior del último semestre cursado, con firma y timbre', true),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'Certificado de notas de enseñanza media emitido por el Mineduc', true),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'Documentos que acrediten los ingresos mensuales (liquidaciones de sueldo o de pensión, finiquitos u otros)', true),
  ('4a7821dc-31f5-47c0-bec0-c2d9e6f6ed37', 'Documentos médicos, si existe una situación de salud', false),
  ('8f084c77-beea-4f88-b3e5-05b9ce35152f', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('8f084c77-beea-4f88-b3e5-05b9ce35152f', 'Cartola actualizada del Registro Social de Hogares', true),
  ('8f084c77-beea-4f88-b3e5-05b9ce35152f', 'Certificado de concentración de notas con asignaturas aprobadas y reprobadas, timbrado y firmado', true),
  ('8f084c77-beea-4f88-b3e5-05b9ce35152f', 'Certificado de alumno regular 2026, timbrado y firmado', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Fotocopia de la Cuenta RUT BancoEstado a nombre del alumno', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Certificado de matrícula o de alumno regular del semestre a cursar', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Certificado de concentración de notas del último semestre o año cursado', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Registro Social de Hogares que acredite residencia en Cunco', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Declaración jurada simple de solicitud del beneficio (formato municipal)', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Acreditación de ingresos del grupo familiar (liquidaciones, boletas o declaración jurada)', true),
  ('66adbcf6-f39b-4356-b404-21c6579f2bf3', 'Certificado de discapacidad o carnet de paciente con enfermedad crónica o catastrófica, si corresponde', false),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'Carta de postulación (formato de oficina de partes)', true),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'Datos de cuenta RUT o cuenta bancaria', true),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'Cartola del Registro Social de Hogares en la comuna', true),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'Certificado de matrícula o de alumno regular 2026', true),
  ('548e96a8-e7d8-4b16-b549-c802242d17a4', 'Carta de compromiso', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Cartola del Registro Social de Hogares', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Certificado de residencia emitido por la junta de vecinos', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Comprobante de matrícula o certificado de alumno regular', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Formulario de postulación (se solicita en DIDECO)', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Certificado de notas del último año cursado (o de enseñanza media si postula por primera vez)', true),
  ('2b60e99f-ae81-45a0-b110-2884a70e4a30', 'Contrato de arriendo ante notario (solo ítem arriendo)', false),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Fotocopia de la cédula de identidad del alumno', true),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Certificado de alumno regular o de matrícula del año', true),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Concentración de notas de enseñanza media o de educación superior', true),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Malla curricular de la carrera', true),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Cartola del Registro Social de Hogares actualizada', true),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Declaración jurada simple de exclusiones (formato municipal)', true),
  ('95c31b8b-aa34-4393-b483-0d9f718c10d1', 'Documentos que acrediten ingresos y egresos del grupo familiar (visita domiciliaria)', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Fotocopia de la cédula de identidad', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Fotocopia por ambos lados de la tarjeta Cuenta RUT BancoEstado', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Certificado de residencia vigente', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Cartola del Registro Social de Hogares actualizada', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Comprobante de pago de matrícula o mensualidad', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Resultados FUAS', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Certificado de matrícula o de alumno regular del año en curso', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Concentración de notas (1° a 4° medio si inicia estudios; año académico anterior si continúa)', true),
  ('c95d649e-7f4b-4d51-8e38-035ba87b6aa6', 'Certificados de becas académicas externas, si corresponde', false),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Certificado anual de notas original y timbrado (4° medio para quienes ingresan; último año cursado para quienes continúan)', true),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Certificado de matrícula o de alumno regular del año, original', true),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Fotocopia ampliada de la cédula de identidad (lado principal)', true),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Certificado del Registro Social de Hogares a nombre del postulante', true),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Documento que acredite una cuenta bancaria activa (ahorro, vista o cuenta RUT)', true),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Certificado de matrícula de hermanos, padres o hijos que estudien, si corresponde', false),
  ('6b2016bd-a299-4f14-9db5-77053657f98c', 'Certificado médico, si corresponde', false),
  ('9e484e32-0f14-42f4-b385-418e1ce29c65', 'Certificado de matrícula o de alumno regular', true),
  ('9e484e32-0f14-42f4-b385-418e1ce29c65', 'Certificado de concentración de notas del semestre anterior en PDF (en primer semestre, el de 4° medio del Mineduc)', true),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'Formulario único de postulación', true),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'Fotocopia de la cédula de identidad', true),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'Certificado de matrícula u otro documento equivalente', true),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'Fotocopia de la cartola de la Cuenta RUT o similar', true),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'Certificado de enfermedad catastrófica o discapacidad, si corresponde', false),
  ('4c37174e-858b-479d-9c77-884ecca2b344', 'Documentos que demuestren gastos relevantes del grupo familiar', false),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Ficha de postulación', true),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Fotocopia de la cédula de identidad del postulante', true),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Cartola del Registro Social de Hogares en la comuna de Los Ángeles', true),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Certificado de matrícula 2026 o resumen de matrícula', true),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Certificado de notas (enseñanza media para quienes ingresan; último semestre para quienes continúan)', true),
  ('7d6eab5d-efc3-4206-9f21-5b31ade95eba', 'Documentos de ingresos del grupo familiar según su situación (finiquito, cotizaciones, liquidaciones o pensión de alimentos)', false),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'Certificado de alumno regular del primer semestre del año', true),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'Certificado de nacimiento del postulante', true),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'Certificado del Registro Social de Hogares', true),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'Fotocopia de la cédula de identidad del postulante', true),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'Certificado de residencia emitido por la junta de vecinos', true),
  ('40e7d3f9-1353-4ce3-80cf-f6309d56a24f', 'Certificado de notas del año anterior', true),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Certificado de notas (4° medio para primer año; segundo semestre 2025 para quienes continúan)', true),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Certificado de alumno regular o de matrícula 2026', true),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Certificado de residencia o cartola del Registro Social de Hogares con fecha 2026', true),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Fotocopia de la cédula de identidad', true),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Documentación que acredite los ingresos de la familia (o declaración de gastos)', true),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Documentación de enfermedades catastróficas o crónicas de la familia, si las hay', false),
  ('080e209e-a886-44ac-a224-191f45c2eefd', 'Certificado de matrícula o alumno regular de hermanos que estudian, si corresponde', false),
  ('28918504-0f77-4463-a456-84cc78d5534a', 'Formulario de postulación Beca Municipal Profesionales para el Futuro', true),
  ('28918504-0f77-4463-a456-84cc78d5534a', 'Cédula de identidad vigente del postulante', true),
  ('28918504-0f77-4463-a456-84cc78d5534a', 'Certificado de concentración de notas', true),
  ('28918504-0f77-4463-a456-84cc78d5534a', 'Certificado de alumno regular', true),
  ('28918504-0f77-4463-a456-84cc78d5534a', 'Certificado de matrícula', true),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Certificado semestral de notas del año anterior', true),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Certificado de alumno regular vigente o certificado de matrícula', true),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Fotocopia de la cédula de identidad del grupo familiar registrado en el Registro Social de Hogares', true),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Fotocopia de cuenta bancaria a nombre del estudiante', true),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Tres últimas liquidaciones de sueldo del jefe de hogar, si tiene contrato', false),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Declaración jurada simple de ingresos y gastos, si no tiene trabajo formal', false),
  ('477f2e55-255d-46f9-98c5-ccab0c23040d', 'Certificado de alumno regular o matrícula de hermanos que estudian fuera de la comuna, si corresponde', false),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Copia de la cédula de identidad', true),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Certificado de alumno regular', true),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Comprobante de matrícula', true),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Registro Social de Hogares actualizado', true),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Comprobantes de ingresos del grupo familiar de los últimos tres meses', true),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Declaración jurada simple firmada', true),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Contrato de arriendo o pensión', false),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Boletas o comprobantes de gastos (alimentación, servicios básicos, transporte)', false),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Certificados médicos', false),
  ('fb9b67a0-9b78-4a95-ab2f-267f2307daaf', 'Certificados de estudio de otros integrantes del grupo familiar', false),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'Fotocopia de la cédula de identidad', true),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'Certificado de alumno regular', true),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'Cartola del Registro Social de Hogares', true),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'Liquidaciones de sueldo o pensiones de los últimos tres meses (o declaración de gastos con respaldos)', true),
  ('664e60cb-3989-4b3c-8108-e936edff7cd4', 'Credencial de discapacidad, si corresponde', false),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Cédula de identidad vigente del alumno por ambos lados', true),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Formulario de identificación del grupo familiar', true),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Certificado de alumno regular 2026 (actualizado a agosto)', true),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Certificado anual de notas 2025 (o de 4° medio para quienes ingresaron en 2026)', true),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Declaración jurada simple de no tener otra beca', true),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Certificado de cotizaciones previsionales AFP de los últimos 12 meses del alumno (o de no afiliación)', true),
  ('96a2f04e-fa92-4963-bbca-0820613a6941', 'Documento que acredite el ingreso económico de la familia', true),
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', 'Ficha del Registro Social de Hogares que indique residencia en San Antonio', true),
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', 'Copia simple de la cédula de identidad del estudiante por ambos lados', true),
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', 'Certificado original de matrícula o de alumno regular', true),
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', 'Certificado de arancel del año académico anterior', true),
  ('32d2a10c-1c8b-46d9-b461-84b8082d9a6a', 'Acreditación socioeconómica (última liquidación de sueldo, pensión o boleta de honorarios, o declaración de gastos)', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Copia de la cédula de identidad por ambos lados', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Certificado de alumno regular 2026', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Certificado de notas anual 2025 con el promedio mínimo según nivel', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Cartola hogar del Registro Social de Hogares vigente', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Documentación de ingresos del jefe o jefa de hogar según su situación', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Datos de Cuenta RUT u otra cuenta bancaria', true),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Copia de la credencial de discapacidad, si corresponde', false),
  ('82238e26-0d6e-456b-92be-b1deef4a2b8b', 'Certificado médico por enfermedad catastrófica, si corresponde', false),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Formulario de postulación (anexo 1)', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Declaración de gastos mensuales (anexo 3)', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Fotocopia de la cédula de identidad del postulante', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Certificado de notas original del año anterior o último año cursado', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Comprobante de matrícula o certificado de alumno regular original', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Cartola del Registro Social de Hogares vigente', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Fotocopia de cuenta de ahorro, cuenta vista o Cuenta RUT', true),
  ('996eddb7-7f41-4663-9f39-10b21144d7b3', 'Carta de compromiso de voluntariado comunitario (anexo 2), si aplica', false),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Fotocopia de la cédula de identidad por ambos lados', true),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Fotocopia de la tarjeta Cuenta RUT BancoEstado', true),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Cartola del Registro Social de Hogares (acredita domicilio)', true),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Certificado de matrícula vigente para el periodo', true),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Fotocopia de pagarés u otro documento que acredite el arancel', true),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Credencial de discapacidad, si corresponde', false),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Certificados médicos por enfermedad en el grupo familiar', false),
  ('e46607d5-8ca6-4cd4-9bcf-dcd2e6bf0292', 'Recibos de arriendo o dividendo del grupo familiar', false),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Cartola del Registro Social de Hogares', true),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Fotocopia de la cédula de identidad del estudiante', true),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Certificado de alumno regular', true),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Certificado de notas del último año cursado', true),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Declaración de gastos (anexo 1)', true),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Certificado social emitido por la Unidad de Acción Social Universal', true),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Credencial de discapacidad, cuando corresponda', false),
  ('330eaf2c-1b10-4128-ad9a-4dbb24ace547', 'Certificado de enfermedades catastróficas, cuando corresponda', false),
  ('b845e5ec-8735-4ab0-949f-bd10a8690b5a', 'Formulario de Postulación (página de Admisión UAH)', true),
  ('b845e5ec-8735-4ab0-949f-bd10a8690b5a', 'Formulario de Trayectoria Deportiva', true),
  ('b845e5ec-8735-4ab0-949f-bd10a8690b5a', 'Certificado médico de salud compatible con la práctica deportiva', true),
  ('b845e5ec-8735-4ab0-949f-bd10a8690b5a', 'Formulario de Compromiso', true),
  ('e1fa97ad-9e9d-47d4-a16e-d9bc092aa6d0', 'Declaración jurada simple (no notarial)', true),
  ('e1fa97ad-9e9d-47d4-a16e-d9bc092aa6d0', 'Cartola del Registro Social de Hogares actualizada', true),
  ('e1fa97ad-9e9d-47d4-a16e-d9bc092aa6d0', 'Comprobante de domicilio distinto a la comuna del Registro Social de Hogares (boleta de luz o agua)', true),
  ('4c415177-cfe8-4201-997d-60c1733ec2ed', 'Certificado de matrimonio, unión civil o libreta de familia que acredite el vínculo', true),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'Formulario de postulación ULagos (formato Word)', true),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'Certificado de alumno regular', true),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'Carta de motivación', true),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'Boletines curriculares de todos los semestres cursados', true),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'Certificado médico', true),
  ('47d224f7-9731-4ca3-a691-a177f0b5966c', 'Copia de la cédula de identidad', true);

-- Guardias: todas las fichas existen y están activas y anuales; las fichas con documentos nuevos no tienen documentos;
-- el RSH y el NEM que se cargan están vacíos.
DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c16 c ON c.public_id = b.public_id WHERE b.estado_activa AND b.convocatoria_anual;
  IF n <> 56 THEN RAISE EXCEPTION 'Guardia de fichas: % de 56 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca WHERE b.public_id IN (SELECT public_id FROM d16);
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c16 c ON c.public_id = b.public_id
   WHERE (c.rsh IS NOT NULL AND r.rsh_maximo_porcentaje IS NOT NULL) OR (c.nem IS NOT NULL AND r.nem_minimo IS NOT NULL);
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % filas ya tienen RSH o NEM. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote16_20261217 AS SELECT b.* FROM becas b JOIN c16 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote16_20261217 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c16 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote16_20261217 (id_documento bigint PRIMARY KEY);

-- 1. Duplicados: se desactivan, no se borran.
UPDATE becas b SET estado_activa = false, convocatoria_anual = false, version = b.version + 1
FROM c16 c WHERE c.public_id = b.public_id AND c.desactivar;

-- 2. Monto y fechas.
UPDATE becas b SET
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  fecha_inicio_postulacion = COALESCE(c.ini, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.cie, b.fecha_cierre_postulacion),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  version = b.version + 1
FROM c16 c WHERE c.public_id = b.public_id AND (c.monto IS NOT NULL OR c.cie IS NOT NULL OR c.periodo IS NOT NULL);

-- 3. Requisitos (RSH y NEM). Si la ficha no tuviera fila, se crea.
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo, es_para_primer_anio)
SELECT b.id_beca, c.rsh, c.nem, c.primer FROM c16 c JOIN becas b ON b.public_id = c.public_id
WHERE c.rsh IS NOT NULL OR c.nem IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje),
  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo),
  es_para_primer_anio = requisitos_perfil.es_para_primer_anio OR EXCLUDED.es_para_primer_anio;

-- 4. Documentos.
WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d16 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote16_20261217 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN c16 c ON c.public_id = b.public_id WHERE c.desactivar AND NOT b.estado_activa) AS desactivadas,
  (SELECT count(*) FROM documentos_lote16_20261217) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c16 c ON c.public_id = b.public_id
     WHERE (c.rsh IS NULL OR r.rsh_maximo_porcentaje = c.rsh) AND (c.nem IS NULL OR r.nem_minimo = c.nem) AND (c.rsh IS NOT NULL OR c.nem IS NOT NULL)) AS requisitos_cargados;

ROLLBACK;
