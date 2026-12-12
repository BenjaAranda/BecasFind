# -*- coding: utf-8 -*-
"""Lote 5 · revisión de becas del 12/12/2026.

Revisión de las fichas inactivas (estado_activa = false) con páginas oficiales.
Solo cambia fechas y periodos que la página oficial dice de forma explícita y
que la ficha todavía no tiene. No activa fichas: no hay convocatoria 2026/2027
vigente confirmada en páginas legibles. Las fichas de PDF sin leer no se tocan.

Genera: cambios_lote5.csv, aplicar_lote5.sql, simular_lote5.sql, revertir_lote5.sql
"""
import csv
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# (public_id, fecha_inicio, fecha_cierre, periodo, fuente). None = no cambia ese campo.
CAMBIOS = [
    ("8e7ebac6-bb29-44e4-b665-99063e08117e", None, "2026-07-28",
     "Postulación hasta el 28 de julio de 2026.",
     "https://lampa.cl/noticias/asi-puedes-postular-a-la-beca-de-arancel-municipal-para-la-educacion-superior/"),
]


def q(texto):
    return "NULL" if texto is None else "'" + texto.replace("'", "''") + "'"


def fecha(valor):
    return "NULL" if valor is None else f"'{valor}'::date"


def cuerpo():
    filas = []
    for pid, ini, cie, per, _ in CAMBIOS:
        filas.append(f"  ('{pid}'::uuid, {fecha(ini)}, {fecha(cie)}, {q(per)})")
    n = len(CAMBIOS)
    ids = ", ".join(f"'{c[0]}'::uuid" for c in CAMBIOS)
    return (
        "CREATE TEMP TABLE cambios_lote5 (\n"
        "  public_id uuid PRIMARY KEY,\n"
        "  fecha_inicio date,\n"
        "  fecha_cierre date,\n"
        "  periodo text\n"
        ") ON COMMIT DROP;\n\n"
        "INSERT INTO cambios_lote5 (public_id, fecha_inicio, fecha_cierre, periodo) VALUES\n"
        + ",\n".join(filas) + ";\n\n"
        f"-- Guardia: las fichas existen y siguen inactivas, como se revisó.\n"
        "DO $guardia2$\n"
        "DECLARE\n"
        "  encontradas int;\n"
        "BEGIN\n"
        "  SELECT count(*) INTO encontradas FROM becas b\n"
        f"  WHERE b.public_id IN ({ids}) AND b.estado_activa = false;\n"
        f"  IF encontradas <> {n} THEN\n"
        f"    RAISE EXCEPTION 'Guardia: coinciden % de {n} fichas inactivas. No se aplica nada.', encontradas;\n"
        "  END IF;\n"
        "END\n"
        "$guardia2$;\n\n"
        "UPDATE becas b SET\n"
        "  fecha_inicio_postulacion = COALESCE(c.fecha_inicio, b.fecha_inicio_postulacion),\n"
        "  fecha_cierre_postulacion = COALESCE(c.fecha_cierre, b.fecha_cierre_postulacion),\n"
        "  periodo_postulacion = COALESCE(c.periodo, b.periodo_postulacion),\n"
        "  version = b.version + 1\n"
        "FROM cambios_lote5 c\n"
        "WHERE b.public_id = c.public_id;\n\n"
        "SELECT count(*) AS fichas_cambiadas FROM cambios_lote5;\n"
    )


GUARDIA = (
    "DO $guardia$\n"
    "BEGIN\n"
    "  IF to_regclass('public.becas_respaldo_lote5_20261212') IS NOT NULL THEN\n"
    "    RAISE EXCEPTION 'El lote 5 ya fue aplicado (existe becas_respaldo_lote5_20261212).';\n"
    "  END IF;\n"
    "END\n"
    "$guardia$;\n"
)

CABECERA = (
    "-- Lote 5 · revisión de becas del 12/12/2026\n"
    "-- Fichas inactivas con página oficial legible: fechas de cierre y periodo que la página confirma.\n"
    f"-- Fichas en el lote: {len(CAMBIOS)}. No activa fichas ni cambia nombres, requisitos ni documentos.\n"
    "-- Para deshacer: revertir_lote5.sql.\n"
)


def main():
    out_csv = os.path.join(BASE, "cambios_lote5.csv")
    with open(out_csv, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["public_id", "fecha_inicio", "fecha_cierre", "periodo", "fuente"])
        for pid, ini, cie, per, fuente in CAMBIOS:
            w.writerow([pid, ini or "", cie or "", per.replace(",", ";"), fuente])

    respaldo = (
        "CREATE TABLE becas_respaldo_lote5_20261212 AS SELECT * FROM becas;\n\n"
    )
    cuerpo_sql = cuerpo()

    with open(os.path.join(BASE, "aplicar_lote5.sql"), "w", encoding="utf-8") as f:
        f.write(CABECERA + "BEGIN;\n\n" + GUARDIA + "\n" + respaldo + cuerpo_sql + "\nCOMMIT;\n")

    with open(os.path.join(BASE, "simular_lote5.sql"), "w", encoding="utf-8") as f:
        f.write(CABECERA + "-- Simulacro: termina en ROLLBACK.\n")
        f.write("BEGIN;\n\n" + GUARDIA + "\n" + respaldo + cuerpo_sql + "\nROLLBACK;\n")

    ids = ", ".join(f"'{c[0]}'::uuid" for c in CAMBIOS)
    with open(os.path.join(BASE, "revertir_lote5.sql"), "w", encoding="utf-8") as f:
        f.write(
            "-- Revierte el lote 5 desde becas_respaldo_lote5_20261212 (solo las fichas del lote).\n"
            "BEGIN;\n"
            "UPDATE becas b SET\n"
            "  fecha_inicio_postulacion = s.fecha_inicio_postulacion,\n"
            "  fecha_cierre_postulacion = s.fecha_cierre_postulacion,\n"
            "  periodo_postulacion = s.periodo_postulacion,\n"
            "  version = b.version + 1\n"
            "FROM becas_respaldo_lote5_20261212 s\n"
            f"WHERE b.id_beca = s.id_beca AND b.public_id IN ({ids});\n"
            "COMMIT;\n"
        )
    print(f"fichas: {len(CAMBIOS)}. Escritos: cambios_lote5.csv, aplicar_lote5.sql, simular_lote5.sql, revertir_lote5.sql")


if __name__ == "__main__":
    main()
