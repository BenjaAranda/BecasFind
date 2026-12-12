# -*- coding: utf-8 -*-
"""Lote 3 · revisión de becas del 12/12/2026.

Solo fechas y periodos que la página oficial (municipio, universidad, Mineduc)
dice de forma explícita. No toca nombres, requisitos, documentos ni textos.
Las fichas dudosas (nombre que no coincide con la página, fechas sin confirmar)
quedan fuera y se listan en el informe.

Genera: cambios_lote3.csv, aplicar_lote3.sql, simular_lote3.sql, revertir_lote3.sql
"""
import csv
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FUENTE_CSV = os.path.join(BASE, 'revision_512.csv')

# (public_id, fecha_inicio, fecha_cierre, periodo). None = no cambia ese campo.
CAMBIOS = [
    ("a5aeebbd-0be7-48ea-825d-7cbb8099e7fb", "2026-05-13", "2026-05-20",
     "Postulación presencial en DIDECO del 13 al 20 de mayo de 2026."),
    ("554478a6-268a-4e26-827d-e56a0d8c011a", "2026-03-02", "2026-03-31",
     "Postulación del 2 al 31 de marzo de 2026."),
    ("23daf499-8c7c-4dc7-9a92-3dac13c5a533", "2026-03-19", "2026-03-27",
     "Recepción de antecedentes del 19 al 27 de marzo de 2026; resultados el 8 de abril de 2026."),
    ("6cba2ff3-7c1a-4938-b511-d04b384ac4a2", "2027-01-04", "2027-01-28",
     "Convocatoria para Admisión 2027: postulación del 4 al 28 de enero de 2027."),
    ("bde44176-44ab-4658-bf1e-f785e009597f", "2026-03-30", "2026-04-12",
     "Postulación del 30 de marzo al 12 de abril de 2026."),
    ("c8d21ab3-66b0-45ad-8d2b-17c764918549", "2026-09-21", "2026-10-30",
     "Convocatoria para Admisión 2027: postulación del 21 de septiembre al 30 de octubre de 2026."),
    ("214dac55-77e8-440a-80db-37c3c18e15f5", "2026-11-19", None,
     "Inicio de postulaciones el 19 de noviembre de 2026; el cierre es en enero de 2027 (día no publicado)."),
    ("4a7282f8-a3fd-4945-90a0-bd43cded6ef3", None, None,
     "Dos convocatorias al año: del 1 al 31 de mayo y del 1 al 31 de octubre."),
    ("dddef2eb-17b8-43b7-a1cc-855b5fe705aa", None, None,
     "Anual: postulación del 1 al 31 de marzo de cada año."),
    ("6638adb2-8ea1-40fc-82b6-2c9b2da608fc", "2026-03-02", "2026-05-29",
     "Postulación desde el primer día hábil de marzo hasta el último día hábil de mayo de 2026."),
    ("ee214984-660e-433b-80bd-1a2ccc48e3dd", None, "2026-03-31",
     "Postulación hasta el 31 de marzo de 2026."),
    ("b7d2fd6e-db4b-4b4f-aa54-dd24152507f8", None, "2026-05-11",
     "Postulación en la plataforma web hasta el 11 de mayo de 2026."),
    ("d990dc1f-2449-4123-8078-a3e724ce4ffa", None, "2026-04-24",
     "Publicada el 3 de marzo de 2026; postulación hasta el 24 de abril de 2026."),
    ("bf5876ae-5c03-4e17-956e-befbdf065784", None, "2026-03-31",
     "Postulación hasta el 31 de marzo de 2026, con solicitud de hora y entrevista social en el Departamento Social."),
    ("bc110abe-9d75-4a65-b6de-82eef4db4c12", "2026-03-02", "2026-04-02",
     "Postulación presencial del 2 de marzo al 2 de abril de 2026."),
    ("7073f982-63ec-46c1-8938-27c7ee13048c", "2026-07-31", "2026-08-10",
     "Postulación del 31 de julio al 10 de agosto de 2026 (finalizada; resultados publicados)."),
    ("0714d240-79cc-4583-83cc-b5cff8246167", "2026-03-09", "2026-03-22",
     "Postulación del 9 al 22 de marzo de 2026."),
    ("9cfd384d-a492-486b-9533-5c25cd7c3dbc", "2026-03-01", "2026-03-25",
     "Postulación del 1 al 25 de marzo de 2026."),
    ("d07b4f20-aa32-40bc-b1ab-4a4a651f8e29", None, "2026-03-06",
     "Postulación hasta el 6 de marzo de 2026."),
    ("976b9336-ded8-4207-ae3b-2b9b9410f060", "2026-03-02", "2026-03-31",
     "Postulación del 2 al 31 de marzo de 2026."),
    ("1ef19ead-4f2a-489a-9f51-f7c966f6abd9", "2026-03-01", "2026-03-31",
     "Postulación del 1 al 31 de marzo de 2026; resultados desde el 30 de abril de 2026."),
    ("fec2dc6f-d651-41eb-972e-a9e418ee2e3d", "2026-03-01", "2026-03-31",
     "Postulación del 1 al 31 de marzo de 2026; resultados desde el 30 de abril de 2026."),
    ("267423a8-fee4-4398-a4ea-0c96fdaa894e", "2026-01-15", "2026-02-15",
     "Postulación 100% online del 15 de enero al 15 de febrero de 2026."),
    ("780110ee-13c0-409d-82c5-9df2c596b863", "2026-01-05", "2026-03-31",
     "Postulación del 5 de enero al 31 de marzo de 2026."),
    ("725bd129-0f0e-4f93-84ae-b2435a4a505a", "2026-02-16", "2026-03-31",
     "Postulación del 16 de febrero al 31 de marzo de 2026."),
    ("983d92c4-5857-474a-981c-00eecd86ebef", "2026-02-02", "2026-03-02",
     "Postulación del 2 de febrero al 2 de marzo de 2026."),
    ("f10dcc10-b985-4bb8-aa58-329d54d8ed60", None, None,
     "Postulación del 24 de marzo al 13 de abril de 2026 (BECH asistencial)."),
]

# Fichas que NO entran al lote 3 por duda de identidad o de fechas (ver informe):
# 6fc9b420 (Cerro Sombrero vs página de Primavera), 75e2f5b1 (Petorca, nombre
# "Mantención"), 23278ac1 (San Rosendo, nombre distinto), 8ad49966 (Bulnes,
# "Transporte"), 1d6ba3fc (Cañete "2025"), 4c9c4533 (UACh "Laborancia", fechas
# copiadas de alimentación), 9b4b7934 (Sagrada Familia), 66adbcf6 (Cunco),
# c7a19c94 (Imda), dab03438 (UANDES NEM).


def q(texto):
    if texto is None:
        return 'NULL'
    return "'" + texto.replace("'", "''") + "'"


def main():
    fuente = {}
    with open(FUENTE_CSV, newline='', encoding='utf-8') as f:
        for r in csv.DictReader(f):
            fuente[r['idBeca']] = r

    faltan = [c[0] for c in CAMBIOS if c[0] not in fuente]
    if faltan:
        raise SystemExit(f'IDs no encontrados en revision_512.csv: {faltan}')
    ids = [c[0] for c in CAMBIOS]
    if len(set(ids)) != len(ids):
        raise SystemExit('Hay public_id repetidos en CAMBIOS')

    out_csv = os.path.join(BASE, 'cambios_lote3.csv')
    with open(out_csv, 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['public_id', 'nombre', 'fecha_inicio', 'fecha_cierre', 'periodo', 'fuente'])
        for pid, ini, cie, per in CAMBIOS:
            r = fuente[pid]
            w.writerow([pid, r['nombre'], ini or '', cie or '', per, r['url_oficial']])

    valores = ',\n'.join(
        f"  ('{pid}'::uuid, {q(ini)}::date, {q(cie)}::date, {q(per)})"
        for pid, ini, cie, per in CAMBIOS)
    n = len(CAMBIOS)
    lista_ids = ', '.join(f"'{pid}'::uuid" for pid in ids)

    cabecera = (
        "-- Lote 3 · revisión de becas del 12/12/2026\n"
        "-- Fechas y periodos confirmados en páginas oficiales de 2026. No cambia nombres,\n"
        "-- requisitos, documentos ni textos. Respaldo antes de tocar nada.\n"
        f"-- Fichas en el lote: {n}. Aplicar DESPUÉS del lote 2 (o sin él, son independientes).\n"
    )

    guardia = (
        "DO $guardia$\n"
        "BEGIN\n"
        "  IF to_regclass('public.becas_respaldo_lote3_20261212') IS NOT NULL THEN\n"
        "    RAISE EXCEPTION 'El lote 3 ya fue aplicado (existe becas_respaldo_lote3_20261212).';\n"
        "  END IF;\n"
        "END\n"
        "$guardia$;\n"
    )

    cuerpo = (
        "CREATE TABLE becas_respaldo_lote3_20261212 AS SELECT * FROM becas;\n\n"
        "CREATE TEMP TABLE cambios_lote3 (\n"
        "  public_id uuid PRIMARY KEY,\n"
        "  fecha_inicio date,\n"
        "  fecha_cierre date,\n"
        "  periodo text\n"
        ");\n\n"
        "INSERT INTO cambios_lote3 (public_id, fecha_inicio, fecha_cierre, periodo) VALUES\n"
        f"{valores};\n\n"
        "DO $conteo$\n"
        "DECLARE\n"
        "  n integer;\n"
        "BEGIN\n"
        "  SELECT count(*) INTO n FROM cambios_lote3 c JOIN becas b ON b.public_id = c.public_id;\n"
        f"  IF n <> {n} THEN\n"
        f"    RAISE EXCEPTION 'Se esperaban {n} fichas y se encontraron %.', n;\n"
        "  END IF;\n"
        "END\n"
        "$conteo$;\n\n"
        "UPDATE becas b SET\n"
        "  fecha_inicio_postulacion = COALESCE(c.fecha_inicio, b.fecha_inicio_postulacion),\n"
        "  fecha_cierre_postulacion = COALESCE(c.fecha_cierre, b.fecha_cierre_postulacion),\n"
        "  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),\n"
        "  version = b.version + 1\n"
        "FROM cambios_lote3 c\n"
        "WHERE b.public_id = c.public_id;\n"
    )

    with open(os.path.join(BASE, 'aplicar_lote3.sql'), 'w', encoding='utf-8') as f:
        f.write(cabecera + "-- Para deshacer: revertir_lote3.sql.\n")
        f.write("BEGIN;\n\n" + guardia + "\n" + cuerpo + "\nCOMMIT;\n")

    with open(os.path.join(BASE, 'simular_lote3.sql'), 'w', encoding='utf-8') as f:
        f.write(cabecera + "-- Simulacro: termina en ROLLBACK.\n")
        f.write("BEGIN;\n\n" + guardia + "\n" + cuerpo + "\nROLLBACK;\n")

    with open(os.path.join(BASE, 'revertir_lote3.sql'), 'w', encoding='utf-8') as f:
        f.write("-- Revierte el lote 3 desde becas_respaldo_lote3_20261212.\n")
        f.write("-- Si también se aplicó el lote 2, revertir primero este lote 3.\n")
        f.write("BEGIN;\n")
        f.write(
            "UPDATE becas b SET\n"
            "  fecha_inicio_postulacion = s.fecha_inicio_postulacion,\n"
            "  fecha_cierre_postulacion = s.fecha_cierre_postulacion,\n"
            "  periodo_postulacion = s.periodo_postulacion,\n"
            "  version = b.version + 1\n"
            "FROM becas_respaldo_lote3_20261212 s\n"
            "WHERE b.id_beca = s.id_beca\n"
            f"  AND b.public_id IN ({lista_ids});\n")
        f.write("COMMIT;\n")

    print(f'Lote 3: {n} fichas. Archivos escritos en {BASE}')


if __name__ == '__main__':
    main()
