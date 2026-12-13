# -*- coding: utf-8 -*-
"""Lote 4 · revisión de becas del 12/12/2026.

RSH y NEM mínimos, y listas de documentos, de fichas cuya página oficial
se leyó. No toca nombres, fechas, estados ni textos de la ficha.
Reglas: un umbral RSH es el tramo superior que dice la página; el NEM solo
se carga con un único umbral (si hay dos umbrales por grupo, queda nulo);
la lista de documentos solo se reemplaza si la página la da completa.
Los datos están en lote4_datos.json; las fichas con identidad dudosa quedan
fuera (clave excluidas) y se listan en el informe.

Genera: cambios_lote4.csv, aplicar_lote4.sql, simular_lote4.sql, revertir_lote4.sql
"""
import csv
import json
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATOS = os.path.join(BASE, 'scripts', 'lote4_datos.json')


def q(texto):
    return 'NULL' if texto is None else '$q$' + texto + '$q$'


def num(valor):
    return 'NULL' if valor is None else str(valor)


def csv_limpio(texto):
    # AGENTS.md: los CSV no llevan comas dentro de los campos.
    return (texto or '').replace(',', ';').replace('\n', ' ')


def cuerpo(fichas):
    filas_cambios = []
    filas_docs = []
    for t in fichas:
        filas_cambios.append(
            f"  ('{t['public_id']}'::uuid, {q(t['nombre'])}, {num(t['rsh'])}, {num(t['nem'])})"
        )
        for nombre_doc, obligatorio in (t['docs'] or []):
            filas_docs.append(
                f"  ('{t['public_id']}'::uuid, {q(nombre_doc)}, {'TRUE' if obligatorio else 'FALSE'})"
            )

    sql = []
    sql.append("CREATE TEMP TABLE cambios_lote4 (\n"
               "  public_id uuid PRIMARY KEY,\n"
               "  nombre_esperado text NOT NULL,\n"
               "  rsh int,\n"
               "  nem numeric(3,1)\n"
               ") ON COMMIT DROP;\n")
    sql.append("INSERT INTO cambios_lote4 (public_id, nombre_esperado, rsh, nem) VALUES\n"
               + ",\n".join(filas_cambios) + ";\n")
    sql.append("CREATE TEMP TABLE docs_lote4 (\n"
               "  public_id uuid NOT NULL,\n"
               "  nombre_documento text NOT NULL,\n"
               "  es_obligatorio boolean NOT NULL\n"
               ") ON COMMIT DROP;\n")
    sql.append("INSERT INTO docs_lote4 (public_id, nombre_documento, es_obligatorio) VALUES\n"
               + ",\n".join(filas_docs) + ";\n")
    n = len(fichas)
    sql.append(
        "-- Guardia: las fichas existen con el nombre que se revisó.\n"
        "DO $guardia2$\n"
        "DECLARE\n"
        "  esperadas int;\n"
        "  encontradas int;\n"
        "BEGIN\n"
        "  SELECT count(*) INTO esperadas FROM cambios_lote4;\n"
        "  SELECT count(*) INTO encontradas\n"
        "    FROM cambios_lote4 c JOIN becas b ON b.public_id = c.public_id AND b.nombre = c.nombre_esperado;\n"
        f"  IF encontradas <> esperadas OR esperadas <> {n} THEN\n"
        "    RAISE EXCEPTION 'Guardia: coinciden % de % fichas. No se aplica nada.', encontradas, esperadas;\n"
        "  END IF;\n"
        "END\n"
        "$guardia2$;\n"
    )
    sql.append(
        "-- 1. Requisitos RSH y NEM. NULL conserva el valor actual.\n"
        "INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo)\n"
        "SELECT b.id_beca, c.rsh, c.nem\n"
        "FROM cambios_lote4 c JOIN becas b ON b.public_id = c.public_id\n"
        "WHERE c.rsh IS NOT NULL OR c.nem IS NOT NULL\n"
        "ON CONFLICT (id_beca) DO UPDATE SET\n"
        "  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje),\n"
        "  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo);\n"
    )
    sql.append(
        "-- 2. Documentos. Solo en las fichas con lista leída de la página.\n"
        "DELETE FROM documentos_requeridos dr\n"
        "USING becas b\n"
        "WHERE dr.id_beca = b.id_beca\n"
        "  AND b.public_id IN (SELECT public_id FROM docs_lote4);\n\n"
        "INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)\n"
        "SELECT b.id_beca, d.nombre_documento, d.es_obligatorio\n"
        "FROM docs_lote4 d JOIN becas b ON b.public_id = d.public_id;\n"
    )
    sql.append(
        "-- Control tras aplicar.\n"
        "SELECT\n"
        "  (SELECT count(*) FROM requisitos_perfil) AS requisitos,\n"
        "  (SELECT count(*) FROM documentos_requeridos) AS documentos,\n"
        "  (SELECT count(*) FROM cambios_lote4) AS fichas_en_lote;\n"
    )
    return "\n".join(sql)


GUARDIA = (
    "DO $guardia$\n"
    "BEGIN\n"
    "  IF to_regclass('public.requisitos_respaldo_lote4_20261212') IS NOT NULL THEN\n"
    "    RAISE EXCEPTION 'El lote 4 ya fue aplicado (existe requisitos_respaldo_lote4_20261212).';\n"
    "  END IF;\n"
    "END\n"
    "$guardia$;\n"
)

RESPALDO = (
    "-- Respaldo completo antes de cambiar nada.\n"
    "CREATE TABLE requisitos_respaldo_lote4_20261212 AS SELECT * FROM requisitos_perfil;\n"
    "CREATE TABLE documentos_respaldo_lote4_20261212 AS SELECT * FROM documentos_requeridos;\n"
)


def cabecera(n_fichas, n_docs):
    return (
        "-- Lote 4 · revisión de becas del 12/12/2026\n"
        f"-- RSH, NEM y listas de documentos de {n_fichas} fichas con página oficial leída.\n"
        f"-- Filas de documentos a cargar: {n_docs}. No cambia nombres, fechas, estados ni textos.\n"
        "-- Solo toca requisitos_perfil y documentos_requeridos.\n"
    )


def main():
    with open(DATOS, encoding='utf-8') as f:
        datos = json.load(f)
    fichas = datos['fichas']
    n_docs = sum(len(t['docs'] or []) for t in fichas)

    # CSV de revisión
    out_csv = os.path.join(BASE, 'cambios_lote4.csv')
    with open(out_csv, 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['public_id', 'nombre', 'institucion', 'rsh_maximo_porcentaje', 'nem_minimo',
                    'n_documentos', 'url_oficial', 'documentos', 'nota'])
        for t in fichas:
            docs = t['docs'] or []
            w.writerow([
                t['public_id'], csv_limpio(t['nombre']), csv_limpio(t['institucion']),
                t['rsh'] if t['rsh'] is not None else '',
                t['nem'] if t['nem'] is not None else '',
                len(docs), t['url'],
                ' | '.join(csv_limpio(d[0]) + (' (obligatorio)' if d[1] else ' (si corresponde)') for d in docs),
                csv_limpio(t['nota']),
            ])

    cuerpo_sql = cuerpo(fichas)
    avisos = (
        "-- Para deshacer: revertir_lote4.sql. Revertir solo si no hubo cambios de requisitos\n"
        "-- posteriores a este lote: la reversión restaura las tablas completas.\n"
    )

    with open(os.path.join(BASE, 'aplicar_lote4.sql'), 'w', encoding='utf-8') as f:
        f.write(cabecera(len(fichas), n_docs) + avisos)
        f.write("BEGIN;\n\n" + GUARDIA + "\n" + RESPALDO + "\n" + cuerpo_sql + "\nCOMMIT;\n")

    with open(os.path.join(BASE, 'simular_lote4.sql'), 'w', encoding='utf-8') as f:
        f.write(cabecera(len(fichas), n_docs) + "-- Simulacro: termina en ROLLBACK.\n")
        f.write("BEGIN;\n\n" + GUARDIA + "\n" + RESPALDO + "\n" + cuerpo_sql + "\nROLLBACK;\n")

    with open(os.path.join(BASE, 'revertir_lote4.sql'), 'w', encoding='utf-8') as f:
        f.write(
            "-- Revierte el lote 4 desde requisitos_respaldo_lote4_20261212 y\n"
            "-- documentos_respaldo_lote4_20261212 (tablas completas tomadas antes de aplicar).\n"
            "BEGIN;\n"
            "DELETE FROM requisitos_perfil;\n"
            "INSERT INTO requisitos_perfil SELECT * FROM requisitos_respaldo_lote4_20261212;\n"
            "DELETE FROM documentos_requeridos;\n"
            "INSERT INTO documentos_requeridos SELECT * FROM documentos_respaldo_lote4_20261212;\n"
            "SELECT setval('requisitos_perfil_id_requisito_seq',\n"
            "  COALESCE((SELECT max(id_requisito) FROM requisitos_perfil), 0) + 1, false);\n"
            "SELECT setval('documentos_requeridos_id_documento_seq',\n"
            "  COALESCE((SELECT max(id_documento) FROM documentos_requeridos), 0) + 1, false);\n"
            "COMMIT;\n"
        )

    print(f"fichas: {len(fichas)}, filas de documentos: {n_docs}")
    print("escritos: cambios_lote4.csv, aplicar_lote4.sql, simular_lote4.sql, revertir_lote4.sql")


if __name__ == '__main__':
    main()
