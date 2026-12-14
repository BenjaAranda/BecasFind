-- Revierte el lote 13: restaura enlace, nombre, fechas y monto de las cuatro fichas desde
-- becas_respaldo_lote13_20261214, devuelve a vacía la fila de requisitos y quita los documentos cargados.
-- Antes del lote esas fichas tenían la fila de requisitos vacía y ningún documento (la guardia lo comprueba al aplicar).
-- Solo si el lote 13 ya se aplicó.
BEGIN;

UPDATE becas b SET
  nombre = r.nombre,
  url_oficial = r.url_oficial,
  fecha_inicio_postulacion = r.fecha_inicio_postulacion,
  fecha_cierre_postulacion = r.fecha_cierre_postulacion,
  periodo_postulacion = r.periodo_postulacion,
  monto_cobertura = r.monto_cobertura,
  version = b.version + 1
FROM becas_respaldo_lote13_20261214 r
WHERE b.public_id = r.public_id
  AND b.public_id IN (
    '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid,
    'e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid,
    'f3610e47-c31f-4c26-8536-03cd63cec234'::uuid,
    'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid
  );

DELETE FROM documentos_requeridos d
USING becas b
WHERE d.id_beca = b.id_beca
  AND b.public_id IN (
    'b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid,
    '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid,
    'e4d1e6ae-c939-4f0d-9592-8ec6558b1e45'::uuid,
    'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid
  );

UPDATE requisitos_perfil r SET
  rsh_maximo_porcentaje = NULL,
  nem_minimo = NULL,
  es_para_primer_anio = false
FROM becas b
WHERE r.id_beca = b.id_beca
  AND b.public_id IN (
    'b5a8075b-4929-4962-9250-e02ee9fa6236'::uuid,
    '8595e873-ce70-4269-bf04-2ccaff04662c'::uuid,
    'c2d34bc4-82a0-44d4-b0b3-f1cd8232c1b6'::uuid
  );

COMMIT;
