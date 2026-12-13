-- SIMULACRO (termina en ROLLBACK) · Lote 7b · corrección del lote 7
-- El lote 7 agregó a Beca Ejército UANDES un certificado que ya existía desde el lote 2
-- («Certificado de la Dirección de Bienestar del Ejército de Chile o del Hospital Militar de Santiago,
-- emitido, timbrado y firmado, ...»). Este lote elimina solo la fila duplicada que agregó el lote 7.
-- La fila del lote 2 se conserva. Para deshacer: revertir_lote7b.sql.
BEGIN;

DO $guardia$
DECLARE
  dup integer;
  original integer;
BEGIN
  SELECT count(*) INTO dup
  FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid
    AND d.nombre_documento = 'Certificado emitido, timbrado y firmado por la Dirección de Bienestar del Ejército de Chile u Hospital Militar de Santiago, que acredita al padre o madre como miembro activo o en retiro';
  SELECT count(*) INTO original
  FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid
    AND d.nombre_documento = 'Certificado de la Dirección de Bienestar del Ejército de Chile o del Hospital Militar de Santiago, emitido, timbrado y firmado, que acredite que el padre o la madre es miembro activo o en retiro';
  IF dup <> 1 OR original <> 1 THEN
    RAISE EXCEPTION 'Guardia: duplicado=% original=%. Se esperaba 1 y 1. No se aplica nada.', dup, original;
  END IF;
END
$guardia$;

DELETE FROM documentos_requeridos d
USING becas b
WHERE d.id_beca = b.id_beca
  AND b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid
  AND d.nombre_documento = 'Certificado emitido, timbrado y firmado por la Dirección de Bienestar del Ejército de Chile u Hospital Militar de Santiago, que acredita al padre o madre como miembro activo o en retiro';

SELECT count(*) AS documentos_restantes_ejercito
FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
WHERE b.public_id = 'd12d90d3-2fdc-4d6b-b0f3-d9d776686d8f'::uuid;

ROLLBACK;
