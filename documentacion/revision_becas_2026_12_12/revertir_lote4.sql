-- Revierte el lote 4 desde requisitos_respaldo_lote4_20261212 y
-- documentos_respaldo_lote4_20261212 (tablas completas tomadas antes de aplicar).
BEGIN;
DELETE FROM requisitos_perfil;
INSERT INTO requisitos_perfil SELECT * FROM requisitos_respaldo_lote4_20261212;
DELETE FROM documentos_requeridos;
INSERT INTO documentos_requeridos SELECT * FROM documentos_respaldo_lote4_20261212;
SELECT setval('requisitos_perfil_id_requisito_seq',
  COALESCE((SELECT max(id_requisito) FROM requisitos_perfil), 0) + 1, false);
SELECT setval('documentos_requeridos_id_documento_seq',
  COALESCE((SELECT max(id_documento) FROM documentos_requeridos), 0) + 1, false);
COMMIT;
