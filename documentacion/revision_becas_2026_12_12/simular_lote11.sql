-- SIMULACRO (termina en ROLLBACK). Lote 11 · documentos y RSH de becas municipales con fuente vigente (14/12/2026)
-- Melipeuco (2 fichas, bases 2026): RSH hasta 70% y lista de documentos. El NEM tiene dos umbrales
-- (egresados y estudiantes en curso), por eso no se carga.
-- Purranque (ordenanza 05 de 26/09/2025): lista de documentos. Las bases no traen fechas; el monto ya está en la ficha.
-- Las filas nuevas no reemplazan nada: estas tres fichas no tenían documentos ni RSH cargados.
-- Para deshacer: revertir_lote11.sql.
BEGIN;

DO $guardia$
DECLARE
  n integer;
BEGIN
  SELECT count(*) INTO n
  FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id IN ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, '39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, '2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid);
  IF n > 0 THEN
    RAISE EXCEPTION 'El lote 11 ya fue aplicado o estas fichas ya tienen documentos (% filas).', n;
  END IF;
END
$guardia$;

CREATE TEMP TABLE docs_lote11 (
  public_id uuid NOT NULL,
  nombre_documento varchar(255) NOT NULL,
  es_obligatorio boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO docs_lote11 VALUES
  ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, 'Formulario de postulación', true),
  ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, 'Cédula de identidad', true),
  ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, 'Registro Social de Hogares de la comuna, con al menos un año de antigüedad', true),
  ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, 'Certificado de matrícula o de alumno regular', true),
  ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, 'Certificado de notas', true),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, 'Formulario de postulación', true),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, 'Cédula de identidad', true),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, 'Registro Social de Hogares de la comuna, con al menos un año de antigüedad', true),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, 'Certificado de matrícula o de alumno regular', true),
  ('39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid, 'Certificado de notas', true),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid, 'Cédula de identidad', true),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid, 'Formulario de postulación (Anexo 1)', true),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid, 'Certificado de alumno regular, con no más de 30 días de antigüedad', true),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid, 'Cartola del Registro Social de Hogares, con no más de 30 días de antigüedad', true),
  ('2a43fa46-4a31-4018-9242-9e45bc61e0f1'::uuid, 'Certificado de notas del primer semestre', true);

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, d.nombre_documento, d.es_obligatorio
FROM docs_lote11 d JOIN becas b ON b.public_id = d.public_id;

INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje)
SELECT b.id_beca, 70
FROM becas b
WHERE b.public_id IN ('c889de93-82ea-49c6-8744-4673f20071e8'::uuid, '39dbabc3-52ea-4f92-9620-ddcf530a7642'::uuid)
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje);

SELECT count(*) AS documentos_nuevos FROM docs_lote11;

ROLLBACK;
