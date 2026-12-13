-- Lote 2 · revisión de becas del 12/12/2026 · @FIN@
-- Aprobado por Benja en el hilo: nombres, duplicados, fechas, descripciones cortas y aclaración UChile.
-- Respaldo completo antes de cambiar nada. Una segunda ejecución se detiene con la guardia.
-- Para deshacer: revertir_lote2.sql (restaura desde las tablas *_respaldo_revision_@TAG@).
BEGIN;

DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_revision_@TAG@') IS NOT NULL THEN
    RAISE EXCEPTION 'El lote 2 ya fue aplicado (existe becas_respaldo_revision_@TAG@).';
  END IF;
END
$guardia$;

CREATE TABLE becas_respaldo_revision_@TAG@ AS SELECT * FROM becas;
CREATE TABLE requisitos_respaldo_revision_@TAG@ AS SELECT * FROM requisitos_perfil;
CREATE TABLE documentos_respaldo_revision_@TAG@ AS SELECT * FROM documentos_requeridos;

CREATE TEMP TABLE revision (
  public_id uuid PRIMARY KEY,
  nombre_esperado text NOT NULL,
  nombre text,
  descripcion_corta text NOT NULL,
  descripcion_larga text,
  monto text,
  fecha_inicio date,
  fecha_cierre date,
  url text,
  periodo text,
  estado_activa boolean,
  convocatoria_anual boolean,
  rsh int,
  nem numeric(3,1),
  paes int,
  n_docs int NOT NULL
) ON COMMIT DROP;

INSERT INTO revision VALUES
@FILAS@;

CREATE TEMP TABLE docs_nuevos (
  public_id uuid NOT NULL,
  nombre_documento varchar(255) NOT NULL,
  es_obligatorio boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO docs_nuevos VALUES
@DOCS@;

-- Guardia: las 512 fichas existen con el nombre que se revisó.
DO $guardia2$
DECLARE
  esperadas int;
  encontradas int;
BEGIN
  SELECT count(*) INTO esperadas FROM revision;
  SELECT count(*) INTO encontradas
    FROM revision r JOIN becas b ON b.public_id = r.public_id AND b.nombre = r.nombre_esperado;
  IF encontradas <> esperadas OR esperadas <> 512 THEN
    RAISE EXCEPTION 'Guardia: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

-- 1. Fichas. NULL significa «no tocar».
UPDATE becas b SET
  nombre = COALESCE(r.nombre, b.nombre),
  descripcion_corta = r.descripcion_corta,
  descripcion_larga = COALESCE(r.descripcion_larga, b.descripcion_larga),
  monto_cobertura = COALESCE(r.monto, b.monto_cobertura),
  fecha_inicio_postulacion = COALESCE(r.fecha_inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(r.fecha_cierre, b.fecha_cierre_postulacion),
  url_oficial = COALESCE(r.url, b.url_oficial),
  periodo_postulacion = COALESCE(r.periodo, b.periodo_postulacion),
  estado_activa = COALESCE(r.estado_activa, b.estado_activa),
  convocatoria_anual = COALESCE(r.convocatoria_anual, b.convocatoria_anual),
  version = b.version + 1
FROM revision r
WHERE b.public_id = r.public_id;

-- 2. Requisitos RSH, NEM y PAES (NULL conserva el valor actual).
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo)
SELECT b.id_beca, r.rsh, r.nem, r.paes
FROM revision r JOIN becas b ON b.public_id = r.public_id
WHERE r.rsh IS NOT NULL OR r.nem IS NOT NULL OR r.paes IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje),
  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo),
  paes_minimo = COALESCE(EXCLUDED.paes_minimo, requisitos_perfil.paes_minimo);

-- 3. Documentos: solo en fichas con lista verificada.
DELETE FROM documentos_requeridos dr
USING becas b
WHERE dr.id_beca = b.id_beca
  AND b.public_id IN (SELECT public_id FROM docs_nuevos);

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, n.nombre_documento, n.es_obligatorio
FROM docs_nuevos n JOIN becas b ON b.public_id = n.public_id;

-- Control tras aplicar.
SELECT
  count(*) FILTER (WHERE estado_activa) AS activas,
  count(*) FILTER (WHERE convocatoria_anual) AS anuales,
  count(*) AS fichas
FROM becas;

@FIN@
