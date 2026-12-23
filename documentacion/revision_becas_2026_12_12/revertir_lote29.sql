-- Deshace el lote 29: vuelve a crear las instituciones repetidas, les devuelve sus becas y perfiles, y repone los dos textos.
BEGIN;
INSERT INTO instituciones (id_institucion, id_tipo_inst, rut, nombre, sitio_web, contacto_email) SELECT id_institucion, id_tipo_inst, rut, nombre, sitio_web, contacto_email FROM instituciones_unidas_lote29_20261222;
UPDATE becas b SET version = b.version + 1, id_institucion = m.id_institucion FROM becas_movidas_lote29_20261222 m WHERE b.public_id = m.public_id;
UPDATE perfiles_estudiante p SET id_institucion = m.id_institucion FROM perfiles_movidos_lote29_20261222 m JOIN instituciones_unidas_lote29_20261222 u USING (id_institucion) WHERE p.id_perfil = m.id_perfil AND p.id_institucion = u.id_correcta;
UPDATE becas b SET version = b.version + 1, descripcion_larga = c.descripcion_larga FROM becas_corregidas_lote29_20261222 c WHERE b.public_id = c.public_id;
DROP TABLE instituciones_unidas_lote29_20261222, becas_movidas_lote29_20261222, perfiles_movidos_lote29_20261222, becas_corregidas_lote29_20261222;
COMMIT;
