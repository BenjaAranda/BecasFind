-- Restaura las fichas borradas en el lote 25 desde sus tablas de respaldo.
BEGIN;
INSERT INTO becas SELECT * FROM becas_borradas_lote25_20261222;
INSERT INTO becas_regiones SELECT * FROM becas_regiones_borradas_lote25_20261222;
INSERT INTO requisitos_perfil SELECT * FROM requisitos_perfil_borradas_lote25_20261222;
INSERT INTO documentos_requeridos SELECT * FROM documentos_requeridos_borradas_lote25_20261222;
DROP TABLE becas_borradas_lote25_20261222;
DROP TABLE becas_regiones_borradas_lote25_20261222;
DROP TABLE requisitos_perfil_borradas_lote25_20261222;
DROP TABLE documentos_requeridos_borradas_lote25_20261222;
COMMIT;
