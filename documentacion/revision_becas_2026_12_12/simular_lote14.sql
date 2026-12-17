-- SIMULACRO (termina en ROLLBACK) · Lote 14 · documentos, RSH y duplicados de becas municipales con fuente oficial 2026 (17/12/2026)
-- Fuentes leídas el 14/12/2026 (texto literal en extraccion_textos_20261214.csv del PC de Benja):
-- 1) El Quisco (elquisco.cl/beca-municipal-2026): «Los documentos requeridos incluyen: Cartola del Registro Social de
--    Hogares actualizada con domicilio en El Quisco. Certificado de alumno regular correspondiente al primer semestre
--    de 2026. Cédula de identidad vigente (ambos lados).» Se cargan en 30f29987.
--    6f13d587 («Beca Municipal Educación Superior», Municipalidad de El Quisco) es la misma beca: misma página oficial,
--    mismo monto y mismas fechas. Se desactiva; no se borra.
-- 2) Maipú (bases 2026, media.municipalidadmaipu.cl/.../17708410446008.pdf): 50d864aa y 24dbac8b son la misma beca
--    (misma fuente, mismas fechas, RSH 90%). Se desactiva 50d864aa y se conserva 24dbac8b. No se borra.
-- 3) Río Negro (munirionegro.cl, «Postulación beca de estudios profesor Luis Castillo Cid, año 2026»): «Contar con
--    registro social de hogares hasta el 40% de vulnerabilidad» y lista de documentos.
-- 4) Rapa Nui (rapanui.net/noticias/22873, Beca Haka Ara 2026): «Durante el proceso deberán adjuntar: Cédula de
--    identidad. Certificado de alumno regular. Declaración de ingresos del grupo familiar.»
-- 5) Yungay (Reglamento Beca Municipal 2026): «RSH, el cual debe tener un tramo no superior al 60% de vulnerabilidad».
--    El NEM 5,8 solo rige para primer año (desde segundo año se exige malla aprobada), por eso no se carga.
-- Las filas de requisitos ya existen vacías en producción: se completan con UPDATE. Estas fichas no tenían documentos.
-- Para deshacer: revertir_lote14.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote14_20261217') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 14 ya fue aplicado (existe becas_respaldo_lote14_20261217).';
  END IF;
END
$guardia$;

-- Guardia de duplicados: las cuatro fichas están activas y anuales con la misma fuente de su par.
DO $guardia2$
DECLARE
  n integer;
BEGIN
  SELECT count(*) INTO n FROM becas
  WHERE estado_activa AND convocatoria_anual AND (
    (public_id IN ('6f13d587-6739-4cf2-9c4b-abf87db5d90a'::uuid, '30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid)
       AND url_oficial = 'https://www.elquisco.cl/beca-municipal-2026/')
    OR (public_id IN ('50d864aa-269c-4ee6-a1eb-b685a8841caf'::uuid, '24dbac8b-a756-4f08-a99e-0e0daa6e382a'::uuid)
       AND url_oficial = 'https://media.municipalidadmaipu.cl/media/documentos/2026/2/17708410446008.pdf'));
  IF n <> 4 THEN
    RAISE EXCEPTION 'Guardia de duplicados: coinciden % de 4 fichas. No se aplica nada.', n;
  END IF;
END
$guardia2$;

-- Guardia de documentos y requisitos: no hay documentos cargados y el RSH está vacío.
DO $guardia3$
DECLARE
  docs integer;
  req integer;
BEGIN
  SELECT count(*) INTO docs
  FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id IN ('30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid, 'e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid,
                        '96d3c47f-d79d-493f-b178-9cfd99714599'::uuid);
  IF docs <> 0 THEN
    RAISE EXCEPTION 'Estas fichas ya tienen documentos (% filas). No se aplica nada.', docs;
  END IF;
  SELECT count(*) INTO req
  FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
  WHERE b.public_id IN ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, '8aadf4e9-53dc-4ebd-a682-3dd906b13c41'::uuid)
    AND r.rsh_maximo_porcentaje IS NULL;
  IF req <> 2 THEN
    RAISE EXCEPTION 'Guardia de requisitos: % de 2 filas con RSH vacío. No se aplica nada.', req;
  END IF;
END
$guardia3$;

CREATE TABLE becas_respaldo_lote14_20261217 AS SELECT * FROM becas;

-- 1. Duplicados: se desactivan, no se borran.
UPDATE becas SET
  estado_activa = false,
  convocatoria_anual = false,
  version = version + 1
WHERE public_id IN ('6f13d587-6739-4cf2-9c4b-abf87db5d90a'::uuid, '50d864aa-269c-4ee6-a1eb-b685a8841caf'::uuid);

-- 2. RSH en las filas de requisitos existentes.
UPDATE requisitos_perfil r SET rsh_maximo_porcentaje = c.rsh
FROM becas b, (VALUES
  ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, 40),
  ('8aadf4e9-53dc-4ebd-a682-3dd906b13c41'::uuid, 60)
) AS c(public_id, rsh)
WHERE r.id_beca = b.id_beca AND b.public_id = c.public_id;

-- 3. Documentos.
INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, d.nombre, true
FROM becas b JOIN (VALUES
  ('30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid, 'Cartola del Registro Social de Hogares actualizada con domicilio en El Quisco'),
  ('30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid, 'Certificado de alumno regular correspondiente al primer semestre de 2026'),
  ('30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid, 'Cédula de identidad vigente (ambos lados)'),
  ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, 'Fotocopia por ambos lados de la cédula de identidad del alumno'),
  ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, 'Certificado anual de estudios de cuarto medio (para acreditar establecimiento de egreso de enseñanza media)'),
  ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, 'Certificado de matrícula o alumno regular de educación superior 2026'),
  ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, 'Cartola del Registro Social de Hogares para acreditar residencia, vulnerabilidad hasta el 40% e ingreso per cápita'),
  ('96d3c47f-d79d-493f-b178-9cfd99714599'::uuid, 'Cédula de identidad'),
  ('96d3c47f-d79d-493f-b178-9cfd99714599'::uuid, 'Certificado de alumno regular'),
  ('96d3c47f-d79d-493f-b178-9cfd99714599'::uuid, 'Declaración de ingresos del grupo familiar')
) AS d(public_id, nombre) ON d.public_id = b.public_id;

SELECT
  (SELECT count(*) FROM becas WHERE public_id IN ('6f13d587-6739-4cf2-9c4b-abf87db5d90a'::uuid, '50d864aa-269c-4ee6-a1eb-b685a8841caf'::uuid) AND NOT estado_activa) AS desactivadas,
  (SELECT count(*) FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
     WHERE b.public_id IN ('30f29987-93c4-41f1-a0f6-1a49de76d07e'::uuid, 'e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, '96d3c47f-d79d-493f-b178-9cfd99714599'::uuid)) AS documentos_nuevos,
  (SELECT count(*) FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
     WHERE b.public_id IN ('e66bd0e5-eb94-41d4-9dbb-02a5664029d0'::uuid, '8aadf4e9-53dc-4ebd-a682-3dd906b13c41'::uuid) AND r.rsh_maximo_porcentaje IS NOT NULL) AS rsh_cargados;

ROLLBACK;
