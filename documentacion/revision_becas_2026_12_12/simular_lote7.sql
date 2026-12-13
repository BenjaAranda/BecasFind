-- SIMULACRO (termina en ROLLBACK) · Lote 7 · decisiones pendientes de la revisión del 12/12/2026 y beca abierta UANDES Ejército
-- 1) Ovalle (55a8c454) y Petorca (75e2f5b1): la fuente no corresponde a la beca o la identidad es dudosa.
--    Sin fuente oficial propia no se publican como vigentes: estado_activa y convocatoria_anual pasan a false.
--    No se borra nada; la ficha conserva su historial.
-- 2) Beca Ejército UANDES (d12d90d3): la página oficial pide un certificado timbrado y firmado por la
--    Dirección de Bienestar. Se agrega como documento obligatorio. No cambia fechas ni montos.
-- Para deshacer: revertir_lote7.sql.
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_lote7_20261213') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 7 ya fue aplicado (existe becas_respaldo_lote7_20261213).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_lote7_20261213 AS SELECT * FROM becas;

CREATE TEMP TABLE cambios_lote7 (
  public_id uuid PRIMARY KEY,
  esperada_activa boolean NOT NULL,
  esperada_anual boolean NOT NULL,
  nueva_activa boolean NOT NULL,
  nueva_anual boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO cambios_lote7 VALUES
  ('55a8c454-252a-4cab-a93f-5237f5cd5b51'::uuid, true, true, false, false),
  ('75e2f5b1-e021-4fe4-8534-fd2b2cf2c085'::uuid, true, true, false, false);

DO $guardia2$
DECLARE
  esperadas integer := 2;
  encontradas integer;
BEGIN
  SELECT count(*) INTO encontradas
  FROM becas b JOIN cambios_lote7 c ON b.public_id = c.public_id
  WHERE b.estado_activa = c.esperada_activa AND b.convocatoria_anual = c.esperada_anual;
  IF encontradas <> esperadas THEN
    RAISE EXCEPTION 'Guardia de estado: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

DO $guardia3$
DECLARE
  n integer;
BEGIN
  SELECT count(*) INTO n
  FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid
    AND d.nombre_documento LIKE 'Certificado emitido, timbrado y firmado por la Dirección de Bienestar%';
  IF n <> 0 THEN
    RAISE EXCEPTION 'El documento de Ejército ya existe (% filas). No se aplica nada.', n;
  END IF;
END
$guardia3$;

UPDATE becas b SET
  estado_activa = c.nueva_activa,
  convocatoria_anual = c.nueva_anual,
  version = b.version + 1
FROM cambios_lote7 c
WHERE b.public_id = c.public_id;

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca,
       'Certificado emitido, timbrado y firmado por la Dirección de Bienestar del Ejército de Chile u Hospital Militar de Santiago, que acredita al padre o madre como miembro activo o en retiro',
       true
FROM becas b
WHERE b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid;

SELECT count(*) AS fichas_cambiadas FROM cambios_lote7;

ROLLBACK;
