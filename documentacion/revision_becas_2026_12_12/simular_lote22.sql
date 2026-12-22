-- SIMULACRO (termina en ROLLBACK). Lote 22 · Seis fichas que mostraban «Información en revisión» y el nombre de la beca familiar de AIEP.
-- Fuentes leídas el 21/12/2026: ver revision_lote22.csv. Siguen en revisión La Calera y Trehuaco.
-- Requiere el lote 21 aplicado. Para deshacer: revertir_lote22.sql.
BEGIN;

DO $g$ BEGIN
  IF to_regclass('public.becas_respaldo_lote21_20261221') IS NULL THEN
    RAISE EXCEPTION 'Falta el lote 21 (no existe becas_respaldo_lote21_20261221). No se aplica nada.';
  END IF;
  IF to_regclass('public.becas_respaldo_lote22_20261222') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 22 ya fue aplicado (existe becas_respaldo_lote22_20261222).';
  END IF;
END $g$;

CREATE TEMP TABLE c22 (public_id uuid PRIMARY KEY, nombre text, url text, monto text, corta text, larga text, periodo text, inicio date, cierre date, rsh integer) ON COMMIT DROP;
INSERT INTO c22 VALUES
  ('4e730f8c-c167-4088-989c-27e746d3e27c', NULL, 'https://muniflorida.cl/wp-content/uploads/2026/12/REQUISITOS-POSTULANTES-BECA-MUNICIPAL.pdf', 'Ayuda mensual de 1,1 UF durante diez meses, según la ordenanza municipal 120 de 2006. La convocatoria 2027 no publica el monto.', 'Ayuda económica municipal para estudiantes de educación superior de la comuna de Florida. La convocatoria 2027 recibe postulaciones del 4 al 22 de enero de 2027.', 'ALCANCE VERIFICADO: Convocatoria 2027 de la Municipalidad de Florida (Biobío) y ordenanza municipal 120 de 2006.
BENEFICIO: Ayuda mensual de 1,1 UF durante diez meses, según la ordenanza de 2006. La convocatoria 2027 no publica el monto.
REQUISITOS PRINCIPALES: Residir en Florida; Registro Social de Hogares de la comuna de hasta 60%; tener hasta 23 años y 11 meses. Promedio 6,0 para egresados de cuarto medio 2026 o 5,0 en el segundo semestre de 2026 para quienes ya cursan educación superior. La enseñanza media puede haberse cursado dentro o fuera de la comuna.
LÍMITES: Es Florida de la Región del Biobío, no La Florida de Santiago.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', 'Convocatoria 2027: del 4 al 22 de enero de 2027. Los documentos se entregan en la Dirección de Desarrollo Comunitario (DIDECO), oficinas 8 y 9.', '2027-01-04', '2027-01-22', 60),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', NULL, 'https://munimaullin.cl/wp-content/uploads/2025/12/ordenanza-municipal-beca-ensen%CC%83anza-superior.pdf', 'Aporte en dinero en una sola cuota. El monto se fija cada año según el presupuesto municipal.', 'Aporte municipal en una sola cuota para estudiantes de educación superior de Maullín. El monto depende del presupuesto de cada año.', 'ALCANCE VERIFICADO: Ordenanza municipal de Maullín publicada en diciembre de 2025.
BENEFICIO: Aporte en dinero en una sola cuota. El monto se fija cada año según el presupuesto municipal.
REQUISITOS PRINCIPALES: Registro Social de Hogares en la comuna, entre 40% y 70%. Promedio 6,0 en enseñanza media, o 5,5 en educación superior con todos los ramos aprobados.
LÍMITES: Máximo dos beneficiarios por grupo familiar. No pueden postular funcionarios municipales. Las fechas 2027 aún no se publican.
DOCUMENTOS REQUERIDOS: Ver la lista de documentos de la ficha.', NULL, NULL, NULL, 70),
  ('8ad49966-ad42-437a-9033-686fb2c5eb05', NULL, 'https://www.imb.cl/noticias/municipalidad-de-bulnes-entrega-beca-de-transporte-a-351-estudiantes-de-educacion-superior/', '$23.000 mensuales para universitarios y $18.000 mensuales para estudiantes técnicos, de marzo a diciembre (valores 2026).', 'Aporte mensual para transporte de estudiantes de educación superior de Bulnes: $23.000 en universidad y $18.000 en carreras técnicas (valores 2026).', 'ALCANCE VERIFICADO: Noticia de la Municipalidad de Bulnes del 31 de marzo de 2026.
BENEFICIO: $23.000 mensuales para universitarios y $18.000 mensuales para estudiantes técnicos, de marzo a diciembre (valores 2026).
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de Bulnes. En 2026 la recibieron 351 estudiantes: 264 universitarios y 87 técnicos.
LÍMITES: La noticia no publica fechas de postulación, puntaje de Registro Social de Hogares ni notas mínimas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', NULL, NULL, NULL, NULL),
  ('890fd860-4849-4926-b966-f5bff508a257', NULL, 'https://municipalidadsanramon.cl/2026/05/28/151-estudiantes-de-la-comuna-fueron-beneficiados-con-las-becas-de-educacion-superior/', '$100.000 por estudiante (entrega 2026).', 'Aporte municipal de $100.000 por estudiante de educación superior de San Ramón. En 2026 se entregaron 151 becas.', 'ALCANCE VERIFICADO: Noticia de la Municipalidad de San Ramón del 28 de mayo de 2026.
BENEFICIO: $100.000 por estudiante. En 2026 se entregaron 151 becas, por quinto año consecutivo.
REQUISITOS PRINCIPALES: Ser estudiante de educación superior de la comuna de San Ramón.
LÍMITES: La noticia no publica fechas de postulación, puntaje de Registro Social de Hogares ni notas mínimas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', NULL, NULL, NULL, NULL),
  ('7becac1b-17c8-4653-babf-1d5dd8c9b726', NULL, 'https://dde.ufro.cl/wp-content/uploads/2026/03/Preguntas-Frecuentes-Beneficios-Estudiantiles.pdf', NULL, NULL, NULL, 'Se postula en el primer semestre de cada año. La UFRO indica escribir la primera semana de marzo a residencias.estudiantiles@ufrontera.cl. Los cupos dependen de los egresos de residentes.', NULL, NULL, NULL),
  ('5ccc92c6-1cf2-4343-9e30-4b1dbabb7168', NULL, 'https://doctoradoptys.uct.cl/wp-content/uploads/DR-117-2024-Calendario-Acadeimico-2025.pdf', 'Rebaja del arancel por la Ley 21.091. La universidad no publica un porcentaje ni un monto.', 'Rebaja del cobro del arancel de la Universidad Católica de Temuco según la Ley 21.091. No es un pago en dinero.', 'ALCANCE VERIFICADO: Calendario académico 2025 de la Universidad Católica de Temuco (decreto de rectoría 117 de 2024).
BENEFICIO: Rebaja del arancel por la Ley 21.091. La universidad no publica un porcentaje ni un monto.
REQUISITOS PRINCIPALES: El calendario no detalla los requisitos.
LÍMITES: Es una rebaja del cobro, no una beca en dinero. Las fechas de 2027 no están confirmadas.
DOCUMENTOS REQUERIDOS: La fuente no publica una lista de documentos.', 'Último proceso conocido: del 9 al 17 de junio de 2025, según el calendario académico de la universidad. Las fechas del próximo proceso no están confirmadas.', NULL, NULL, NULL),
  ('0e0b0cdf-3bde-4890-b04b-01ee6b71d3e6', 'Beca Hijos y Padres de Estudiantes AIEP', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

CREATE TEMP TABLE d22 (public_id uuid, nombre_documento varchar(255), es_obligatorio boolean) ON COMMIT DROP;
INSERT INTO d22 VALUES
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Cédula de identidad por ambos lados', true),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Certificado de residencia', true),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Concentración de notas de 1° a 4° medio, o informe de notas del segundo semestre de 2026', true),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Certificado de alumno regular del primer semestre de 2027', true),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Colillas de pago o acreditación de ingresos del grupo familiar', true),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Certificado médico de enfermedad crónica o catastrófica, si corresponde', false),
  ('4e730f8c-c167-4088-989c-27e746d3e27c', 'Acreditación de discapacidad, si corresponde', false),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Formulario de postulación', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Cédula de identidad', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Certificado de alumno regular', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Concentración de notas', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Cartola del Registro Social de Hogares', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Certificado de residencia de la junta de vecinos', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Datos de la cuenta bancaria', true),
  ('4e6e42c8-9ad5-485a-a37d-631911a93a5c', 'Antecedentes socioeconómicos', true);

DO $g2$
DECLARE n integer; docs integer; req integer;
BEGIN
  SELECT count(*) INTO n FROM becas b JOIN c22 c ON c.public_id = b.public_id WHERE b.estado_activa AND b.convocatoria_anual;
  IF n <> 7 THEN RAISE EXCEPTION 'Guardia de fichas: % de 7 activas y anuales. No se aplica nada.', n; END IF;
  SELECT count(*) INTO docs FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca JOIN c22 c ON c.public_id = b.public_id;
  IF docs <> 0 THEN RAISE EXCEPTION 'Guardia de documentos: ya hay % documentos en estas fichas. No se aplica nada.', docs; END IF;
  SELECT count(*) INTO req FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c22 c ON c.public_id = b.public_id
    WHERE r.rsh_maximo_porcentaje IS NOT NULL;
  IF req <> 0 THEN RAISE EXCEPTION 'Guardia de requisitos: % fichas ya tienen RSH. No se aplica nada.', req; END IF;
END $g2$;

CREATE TABLE becas_respaldo_lote22_20261222 AS SELECT b.* FROM becas b JOIN c22 c ON c.public_id = b.public_id;
CREATE TABLE requisitos_respaldo_lote22_20261222 AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c22 c ON c.public_id = b.public_id;
CREATE TABLE documentos_lote22_20261222 (id_documento bigint PRIMARY KEY);

UPDATE becas b SET
  nombre = COALESCE(c.nombre, b.nombre),
  url_oficial = COALESCE(c.url, b.url_oficial),
  monto_cobertura = COALESCE(c.monto, b.monto_cobertura),
  descripcion_corta = COALESCE(c.corta, b.descripcion_corta),
  descripcion_larga = COALESCE(c.larga, b.descripcion_larga),
  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),
  fecha_inicio_postulacion = COALESCE(c.inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(c.cierre, b.fecha_cierre_postulacion),
  version = b.version + 1
FROM c22 c WHERE c.public_id = b.public_id;

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, c.rsh FROM c22 c JOIN becas b ON b.public_id = c.public_id WHERE c.rsh IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET rsh_maximo_porcentaje = EXCLUDED.rsh_maximo_porcentaje;

WITH ins AS (
  INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
  SELECT b.id_beca, d.nombre_documento, d.es_obligatorio FROM d22 d JOIN becas b ON b.public_id = d.public_id
  RETURNING id_documento)
INSERT INTO documentos_lote22_20261222 SELECT id_documento FROM ins;

SELECT
  (SELECT count(*) FROM becas b JOIN becas_respaldo_lote22_20261222 r ON r.public_id = b.public_id WHERE b.version = r.version + 1) AS fichas_cambiadas,
  (SELECT count(*) FROM documentos_lote22_20261222) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca JOIN c22 c ON c.public_id = b.public_id
     WHERE r.rsh_maximo_porcentaje = c.rsh) AS rsh_cargados;

ROLLBACK;
