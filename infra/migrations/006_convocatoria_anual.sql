-- Convocatorias anuales: una beca activa que se convoca todos los años no se muestra
-- como cerrada fuera de su plazo, sino como «Disponible todos los años».
ALTER TABLE becas ADD COLUMN IF NOT EXISTS convocatoria_anual BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE becas ADD COLUMN IF NOT EXISTS periodo_postulacion VARCHAR(400);
