-- Revierte el lote 18 desde sus tablas de respaldo. Solo si el lote 18 ya se aplicó.
BEGIN;
UPDATE becas b SET version = b.version + 1
FROM becas_respaldo_lote18_20261219 r WHERE b.public_id = r.public_id AND b.version <> r.version;
UPDATE requisitos_perfil p SET rsh_maximo_porcentaje = r.rsh_maximo_porcentaje
FROM requisitos_respaldo_lote18_20261219 r WHERE p.id_requisito = r.id_requisito;
DELETE FROM documentos_requeridos d USING documentos_lote18_20261219 x WHERE d.id_documento = x.id_documento;
DROP TABLE documentos_lote18_20261219;
DROP TABLE requisitos_respaldo_lote18_20261219;
DROP TABLE becas_respaldo_lote18_20261219;
COMMIT;
