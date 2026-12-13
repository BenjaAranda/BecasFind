-- BORRADOR de reversión de la revisión del 12/12/2026. NO ejecutar sin confirmación.
-- Restaura desde las tablas de respaldo creadas por aplicar_revision_BORRADOR.sql.
BEGIN;
UPDATE becas b SET
  nombre = s.nombre,
  descripcion_larga = s.descripcion_larga,
  monto_cobertura = s.monto_cobertura,
  fecha_inicio_postulacion = s.fecha_inicio_postulacion,
  fecha_cierre_postulacion = s.fecha_cierre_postulacion,
  url_oficial = s.url_oficial,
  estado_activa = s.estado_activa,
  convocatoria_anual = s.convocatoria_anual,
  periodo_postulacion = s.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_revision_20261212 s
WHERE b.id_beca = s.id_beca;

DELETE FROM requisitos_perfil rp USING requisitos_respaldo_revision_20261212 s WHERE rp.id_beca = s.id_beca;
DELETE FROM requisitos_perfil rp USING becas_respaldo_revision_20261212 s WHERE rp.id_beca = s.id_beca;
INSERT INTO requisitos_perfil SELECT * FROM requisitos_respaldo_revision_20261212;

DELETE FROM documentos_requeridos dr USING becas_respaldo_revision_20261212 s WHERE dr.id_beca = s.id_beca;
INSERT INTO documentos_requeridos SELECT * FROM documentos_respaldo_revision_20261212;
COMMIT;
