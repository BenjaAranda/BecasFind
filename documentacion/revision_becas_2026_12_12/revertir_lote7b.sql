-- Revierte el lote 7b: vuelve a insertar el documento duplicado que había agregado el lote 7.
BEGIN;

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca,
       'Certificado emitido, timbrado y firmado por la Dirección de Bienestar del Ejército de Chile u Hospital Militar de Santiago, que acredita al padre o madre como miembro activo o en retiro',
       true
FROM becas b
WHERE b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid;

COMMIT;
