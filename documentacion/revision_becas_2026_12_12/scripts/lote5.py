# -*- coding: utf-8 -*-
"""Lote 5 · revisión de becas del 12/12/2026 (versión 2).

Cambios verificados en la página oficial, más las decisiones de Benja del
12/12/2026 a las 16:37 UTC:
- Lampa (8e7ebac6): cierre y periodo de la convocatoria 2026. Sigue inactiva.
- Laborancia (4c9c4533): periodo de la convocatoria 2026. Sigue activa. El texto
  anterior «Suele abrirse cada año» no viene de la fuente y se reemplaza.
- Andacollo (711ab725) y Coquimbo (27af4caf): disponibles todos los años, es
  decir, activas como convocatoria anual, con el periodo que dice la página.
- Medicina UDD admisión directa (0db85f64): sin cambio, decisión de Benja.

Cada ficha lleva el estado que tenía al revisarla (guardia). Si no coincide,
no se aplica nada.

Genera: cambios_lote5.csv, aplicar_lote5.sql, simular_lote5.sql, revertir_lote5.sql
"""
import csv
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

CAMBIOS = [
    {
        "public_id": "8e7ebac6-bb29-44e4-b665-99063e08117e",
        "activa_esperada": False, "anual_esperada": False,
        "activa": None, "anual": None,
        "fecha_inicio": None, "fecha_cierre": "2026-07-28",
        "periodo": "Postulación hasta el 28 de julio de 2026.",
        "fuente": "https://lampa.cl/noticias/asi-puedes-postular-a-la-beca-de-arancel-municipal-para-la-educacion-superior/",
    },
    {
        "public_id": "4c9c4533-7b00-4b77-8542-a3bb88c1b178",
        "activa_esperada": True, "anual_esperada": True,
        "activa": None, "anual": None,
        "fecha_inicio": None, "fecha_cierre": None,
        "periodo": "Postulación del 3 al 21 de agosto de 2026.",
        "fuente": "https://dae.uach.cl/proceso/beca-de-estimulo-universitario/",
    },
    {
        "public_id": "711ab725-9055-42c3-98a7-87db939611d0",
        "activa_esperada": False, "anual_esperada": False,
        "activa": True, "anual": True,
        "fecha_inicio": None, "fecha_cierre": None,
        "periodo": "Postulación anual desde el primer día hábil de abril hasta el último día hábil de mayo.",
        "fuente": "https://www.andacollochile.cl/page/Becas-Municipales",
    },
    {
        "public_id": "27af4caf-be79-4d74-8327-31f118eaf49e",
        "activa_esperada": False, "anual_esperada": False,
        "activa": True, "anual": True,
        "fecha_inicio": None, "fecha_cierre": None,
        "periodo": "Postulación anual hasta el 28 de febrero.",
        "fuente": "https://www.municoquimbo.cl/index.php/noticias/4834-invitan-a-jovenes-de-coquimbo-a-postular-a-aportes-municipales-para-la-educacion-superior",
    },
]


def q(texto):
    return "NULL" if texto is None else "'" + texto.replace("'", "''") + "'"


def booleano(valor):
    return "NULL" if valor is None else ("true" if valor else "false")


def fecha(valor):
    return "NULL" if valor is None else f"'{valor}'::date"


def valores():
    filas = []
    for c in CAMBIOS:
        filas.append(
            f"  ('{c['public_id']}'::uuid, {booleano(c['activa_esperada'])}, "
            f"{booleano(c['anual_esperada'])}, {booleano(c['activa'])}, "
            f"{booleano(c['anual'])}, {fecha(c['fecha_inicio'])}, "
            f"{fecha(c['fecha_cierre'])}, {q(c['periodo'])})"
        )
    return ",\n".join(filas)


def cuerpo():
    n = len(CAMBIOS)
    return (
        "CREATE TEMP TABLE cambios_lote5 (\n"
        "  public_id uuid PRIMARY KEY,\n"
        "  esperada_activa boolean NOT NULL,\n"
        "  esperada_anual boolean NOT NULL,\n"
        "  nueva_activa boolean,\n"
        "  nueva_anual boolean,\n"
        "  fecha_inicio date,\n"
        "  fecha_cierre date,\n"
        "  periodo text\n"
        ") ON COMMIT DROP;\n\n"
        "INSERT INTO cambios_lote5 VALUES\n" + valores() + ";\n\n"
        "-- Guardia: las fichas existen y tienen el estado que se revisó.\n"
        "DO $guardia2$\n"
        "DECLARE\n"
        "  encontradas int;\n"
        "BEGIN\n"
        "  SELECT count(*) INTO encontradas FROM becas b\n"
        "  JOIN cambios_lote5 c ON c.public_id = b.public_id\n"
        "  WHERE b.estado_activa = c.esperada_activa AND b.convocatoria_anual = c.esperada_anual;\n"
        f"  IF encontradas <> {n} THEN\n"
        f"    RAISE EXCEPTION 'Guardia: coinciden % de {n} fichas con el estado revisado. No se aplica nada.', encontradas;\n"
        "  END IF;\n"
        "END\n"
        "$guardia2$;\n\n"
        "UPDATE becas b SET\n"
        "  estado_activa = COALESCE(c.nueva_activa, b.estado_activa),\n"
        "  convocatoria_anual = COALESCE(c.nueva_anual, b.convocatoria_anual),\n"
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
    "-- Lote 5 (versión 2) · revisión de becas del 12/12/2026\n"
    f"-- Fichas en el lote: {len(CAMBIOS)}. Fechas y periodos de 2 fichas, periodo de 1 y\n"
    "-- activación como convocatoria anual de 2 fichas, según la decisión de Benja del 12/12 a las 16:37 UTC.\n"
    "-- No cambia nombres, requisitos ni documentos. Para deshacer: revertir_lote5.sql.\n"
)

RESPALDO = "CREATE TABLE becas_respaldo_lote5_20261212 AS SELECT * FROM becas;\n\n"


def main():
    with open(os.path.join(BASE, "cambios_lote5.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["public_id", "estado_activa", "convocatoria_anual", "fecha_inicio",
                    "fecha_cierre", "periodo", "fuente"])
        for c in CAMBIOS:
            w.writerow([
                c["public_id"],
                "" if c["activa"] is None else str(c["activa"]).lower(),
                "" if c["anual"] is None else str(c["anual"]).lower(),
                c["fecha_inicio"] or "",
                c["fecha_cierre"] or "",
                c["periodo"].replace(",", ";"),
                c["fuente"],
            ])

    with open(os.path.join(BASE, "aplicar_lote5.sql"), "w", encoding="utf-8") as f:
        f.write(CABECERA + "BEGIN;\n\n" + GUARDIA + "\n" + RESPALDO + cuerpo() + "\nCOMMIT;\n")

    with open(os.path.join(BASE, "simular_lote5.sql"), "w", encoding="utf-8") as f:
        f.write(CABECERA + "-- Simulacro: termina en ROLLBACK.\n")
        f.write("BEGIN;\n\n" + GUARDIA + "\n" + RESPALDO + cuerpo() + "\nROLLBACK;\n")

    ids = ", ".join(f"'{c['public_id']}'::uuid" for c in CAMBIOS)
    with open(os.path.join(BASE, "revertir_lote5.sql"), "w", encoding="utf-8") as f:
        f.write(
            "-- Revierte el lote 5 (versión 2) desde becas_respaldo_lote5_20261212, solo las fichas del lote.\n"
            "BEGIN;\n"
            "UPDATE becas b SET\n"
            "  estado_activa = s.estado_activa,\n"
            "  convocatoria_anual = s.convocatoria_anual,\n"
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
