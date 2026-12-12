# -*- coding: utf-8 -*-
"""Genera los entregables de la revisión de becas del 12/12/2026.

Entradas:
  - catalogo_prod.json: catálogo público exportado de producción (512 fichas).
  - gen/spec.py: cambios verificados contra fuentes oficiales (CHANGES).
Salidas (en OUT):
  - revision_512.csv: una fila por beca con banderas automáticas y acción propuesta.
  - cambios_verificados.csv: antes/después de cada ficha verificada.
  - aplicar_revision_BORRADOR.sql: NO aplicado. Termina en ROLLBACK (simulacro).
  - revertir_revision_BORRADOR.sql: restaura desde las tablas de respaldo.
"""
import csv
import importlib.util
import json
import os
import re
from urllib.parse import urlparse

CAT = "/home/claude/work/catalogo_prod.json"
SPEC = "/home/claude/work/gen/spec.py"
OUT = "/home/claude/BecasFind/documentacion/revision_becas_2026_12_12"
HOY = "2026-12-12"
TAG = "20261212"

# Fichas verificadas que NO se tocan en el lote por defecto: requieren decisión de Benja.
EXCLUIDAS_PREF = {
    "eaaeaf30-b43e-4562-b9db-e5c6facb46e5": "Duplicado de BMES (decisión 3): elegir ficha y dejar la otra sin convocatoria.",
    "a45dd673-3a60-4ab7-ad2f-7776047c5211": "Duplicado de BMES (decisión 3): elegir ficha y dejar la otra sin convocatoria.",
    "dc6f8e70-8943-43f6-a9c1-2d78896987f1": "Asignación automática en matrícula vs postulación (decisión 6).",
    "d4b5e1f3": "Cierre 5 u 6 de noviembre según la fuente (decisión 5).",
}

def _id_por_prefijo(prefijo):
    ids = [i for i in lista if i.startswith(prefijo)]
    assert len(ids) == 1, prefijo
    return ids[0]

def cargar(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

cat = json.load(open(CAT, encoding="utf-8"))
lista = {x["idBeca"]: x for x in cat["list"]}
det = cat["det"]
spec = cargar(SPEC, "spec")
CHANGES = spec.CHANGES
FECHA_REV = spec.FECHA_REV
ids_verif = {c["public_id"] for c in CHANGES}
# Resolver las claves cortas (prefijo de id) contra el catálogo real.
EXCLUIDAS = {}
for _k, _v in EXCLUIDAS_PREF.items():
    EXCLUIDAS[_k if len(_k) > 8 else _id_por_prefijo(_k)] = _v

os.makedirs(OUT, exist_ok=True)

# ---------- 1. Banderas automáticas sobre el estado actual ----------
RE_CAL = re.compile(r"convocatoria (\d{4} )?cerrada|CALENDARIO VERIFICADO|Recepción desde", re.I)
RE_RSH = re.compile(r"\bRSH\b|Registro Social", re.I)
RE_NEM = re.compile(r"\bNEM\b|enseñanza media|cuarto medio", re.I)
RE_MONTO_VAC = re.compile(r"no especific|desconocid|pendiente", re.I)
GENERICA = "Ficha confirmada para el alcance indicado en el detalle. Vigencia actual pendiente de comprobación."

filas = []
conteo = {}

def inc(k):
    conteo[k] = conteo.get(k, 0) + 1

for bid, x in lista.items():
    d = det.get(bid, {})
    lp = d.get("requisitoPerfil") or {}
    texto = (d.get("descripcionLarga") or "")
    docs = d.get("documentosRequeridos") or []
    url = x.get("urlOficial") or ""
    estado = x.get("estadoPostulacion")
    activa = x.get("estadoActiva")
    anual = x.get("convocatoriaAnual")
    cierre = x.get("fechaCierrePostulacion")
    inst = (x.get("nombreInstitucion") or "")
    banderas = []
    if estado in ("ABIERTA", "CONVOCATORIA_ANUAL") and RE_CAL.search(texto):
        banderas.append("calendario_contradictorio")
    if RE_RSH.search(texto) and lp.get("rshMaximoPorcentaje") is None:
        banderas.append("rsh_en_texto_sin_campo")
    if RE_NEM.search(texto) and lp.get("nemMinimo") is None:
        banderas.append("nem_en_texto_sin_campo")
    if not docs:
        banderas.append("sin_lista_documentos")
    if "DOCUMENTOS REQUERIDOS: No especificado" in texto:
        banderas.append("documentos_no_especificados")
    if RE_MONTO_VAC.search(x.get("montoCobertura") or ""):
        banderas.append("monto_no_especificado")
    if not url:
        banderas.append("url_vacia")
    else:
        p = urlparse(url)
        if "web.archive.org" in url:
            banderas.append("url_archivada")
        if p.path in ("", "/"):
            banderas.append("url_raiz_dominio")
        if url.lower().endswith(".pdf"):
            banderas.append("url_pdf")
    if estado == "ABIERTA" and not cierre:
        banderas.append("abierta_sin_fecha_cierre")
    if activa and not anual and cierre and cierre < HOY:
        banderas.append("activa_con_cierre_vencido")
    if (x.get("descripcionCorta") or "") == GENERICA:
        banderas.append("descripcion_corta_generica")
    for b in banderas:
        inc(b)

    verificada = bid in ids_verif
    if verificada:
        inc("verificadas")
    if bid in EXCLUIDAS:
        accion = "pendiente de decisión: " + EXCLUIDAS[bid]
    elif verificada and any(c["public_id"] == bid and not c.get("verificacion_solo") for c in CHANGES):
        accion = "corregir en lote 12/12 (ver cambios_verificados.csv)"
    elif verificada:
        accion = "verificada en fuente oficial, sin cambios"
    elif banderas:
        accion = "pendiente de revisión manual (sin fuente verificada aún)"
    else:
        accion = "sin banderas automáticas; sin fuente verificada aún"
    inc("accion: " + accion.split(":")[0].split(" (")[0])

    filas.append({
        "idBeca": bid,
        "nombre": x.get("nombre"),
        "institucion": inst,
        "tipo_beca": x.get("nombreTipoBeca"),
        "region": x.get("nombreRegion"),
        "estado_postulacion": estado,
        "estado_activa": activa,
        "convocatoria_anual": anual,
        "fecha_inicio": x.get("fechaInicioPostulacion") or "",
        "fecha_cierre": cierre or "",
        "url_oficial": url,
        "monto_actual": x.get("montoCobertura"),
        "n_documentos": len(docs),
        "rsh_campo": lp.get("rshMaximoPorcentaje", ""),
        "nem_campo": lp.get("nemMinimo", ""),
        "banderas": ";".join(banderas),
        "verificada_oficial": "SI" if verificada else "NO",
        "accion_propuesta": accion,
    })

filas.sort(key=lambda r: (r["verificada_oficial"] != "SI", -len(r["banderas"]), r["nombre"] or ""))
with open(os.path.join(OUT, "revision_512.csv"), "w", encoding="utf-8", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(filas[0].keys()))
    w.writeheader()
    w.writerows(filas)

# ---------- 2. Cambios verificados: antes / después ----------
actual = {}
for bid, x in lista.items():
    d = det.get(bid, {})
    lp = d.get("requisitoPerfil") or {}
    actual[bid] = {
        "nombre": x.get("nombre"),
        "fecha_inicio": x.get("fechaInicioPostulacion") or "",
        "fecha_cierre": x.get("fechaCierrePostulacion") or "",
        "url": x.get("urlOficial") or "",
        "monto": x.get("montoCobertura") or "",
        "periodo": x.get("periodoPostulacion") or "",
        "estado_activa": x.get("estadoActiva"),
        "convocatoria_anual": x.get("convocatoriaAnual"),
        "rsh": lp.get("rshMaximoPorcentaje", ""),
        "nem": lp.get("nemMinimo", ""),
        "paes": "",  # PAES no viene en el DTO público; el valor de la BD no se lee aquí
        "n_docs": len(d.get("documentosRequeridos") or []),
    }

def nv(v):
    return "" if v is None else str(v)

cambios_rows = []
for c in CHANGES:
    bid = c["public_id"]
    if bid not in lista:
        raise SystemExit("ID no encontrado en catálogo: " + bid)
    a = actual[bid]
    if a["nombre"] != c["nombre_actual"]:
        # El nombre de referencia del spec llevaba una aclaración (p. ej. «(UChile)»).
        # La guardia del SQL usa el nombre tal como está en la base de producción.
        print("  nombre en catálogo usado para la guardia:", repr(a["nombre"]), "(spec:", repr(c["nombre_actual"]) + ")")
        c["nombre_actual"] = a["nombre"]
    nuevo = {
        "fecha_inicio": nv(c.get("fecha_inicio")) or a["fecha_inicio"],
        "fecha_cierre": nv(c.get("fecha_cierre")) or a["fecha_cierre"],
        "url": c.get("url") or a["url"],
        "monto": nv(c.get("monto")) or a["monto"],
        "periodo": c.get("periodo") or a["periodo"],
        "estado_activa": c.get("estado_activa", a["estado_activa"]),
        "convocatoria_anual": c.get("convocatoria_anual", a["convocatoria_anual"]),
        "rsh": nv(c.get("rsh")) or a["rsh"],
        "nem": nv(c.get("nem")) or a["nem"],
        "paes": nv(c.get("paes")) or a["paes"],
        "n_docs": len(c.get("docs") or []) or a["n_docs"],
    }
    if bid in EXCLUIDAS:
        estado = "NO incluida en el lote por defecto: " + EXCLUIDAS[bid]
    elif c.get("verificacion_solo"):
        estado = "verificada, sin cambios"
    else:
        estado = "incluida en el lote"
    for campo in ("fecha_inicio", "fecha_cierre", "url", "monto", "periodo",
                  "estado_activa", "convocatoria_anual", "rsh", "nem", "paes", "n_docs"):
        if str(nuevo[campo]) != str(a[campo]):
            cambios_rows.append({
                "public_id": bid, "nombre": a["nombre"], "campo": campo,
                "valor_anterior": a[campo], "valor_nuevo": nuevo[campo],
                "fuente": c.get("fuente", ""), "estado": estado,
                "nota": c.get("nota", ""),
            })
    cambios_rows.append({
        "public_id": bid, "nombre": a["nombre"], "campo": "descripcion_larga",
        "valor_anterior": "(texto anterior en la ficha)", "valor_nuevo": "(texto revisado " + FECHA_REV + ")",
        "fuente": c.get("fuente", ""), "estado": estado, "nota": c.get("nota", ""),
    })
with open(os.path.join(OUT, "cambios_verificados.csv"), "w", encoding="utf-8", newline="") as f:
    w = csv.DictWriter(f, fieldnames=["public_id", "nombre", "campo", "valor_anterior",
                                      "valor_nuevo", "fuente", "estado", "nota"])
    w.writeheader()
    w.writerows(cambios_rows)

# ---------- 3. SQL borrador (no aplicado) ----------
def q(s):
    if s is None or s == "":
        return "NULL"
    assert "$q$" not in s, "delimitador colisiona"
    return "$q$" + s + "$q$"

def dt(s):
    return "NULL::date" if not s else "'%s'::date" % s

def bo(v):
    return "TRUE" if v else "FALSE"

def num(v):
    return "NULL" if v in (None, "") else str(v)

incluidos = [c for c in CHANGES if not c.get("verificacion_solo") and c["public_id"] not in EXCLUIDAS]
ids_sql = ",\n  ".join("'%s'::uuid" % c["public_id"] for c in incluidos)

val_rows = []
for c in incluidos:
    texto = (c.get("texto") or "").rstrip()
    texto += "\nTRAZABILIDAD EDITORIAL: Revisada el " + FECHA_REV + " contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_" + TAG + "."
    val_rows.append("  ('%s'::uuid, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)" % (
        c["public_id"], q(c["nombre_actual"]), dt(c.get("fecha_inicio")), dt(c.get("fecha_cierre")),
        q(c.get("url")), q(c.get("monto")), q(c.get("periodo")),
        bo(c.get("estado_activa")), bo(c.get("convocatoria_anual")),
        num(c.get("rsh")), num(c.get("nem")), num(c.get("paes")),
        q(texto), len(c.get("docs") or [])))

doc_rows = []
for c in incluidos:
    for nombre, obl in (c.get("docs") or []):
        assert len(nombre) <= 255, "documento > 255 caracteres: " + nombre[:60]
        doc_rows.append("  ('%s'::uuid, %s, %s)" % (c["public_id"], q(nombre), bo(obl)))

sql = []
sql.append("""-- BORRADOR · Revisión de becas del 12/12/2026 · NO APLICAR A PRODUCCIÓN.
-- Requiere confirmación escrita de Benja en el hilo antes de cualquier ejecución contra Oracle.
-- Alcance: %(n_incl)d fichas verificadas en fuentes oficiales (ver cambios_verificados.csv).
-- Excluidas por decisión pendiente: %(n_excl)d (BMES x2, Hijos de Funcionarios UChile, Juan Gómez Millas).
-- Reglas: no inventa valores. Un NULL en fecha, monto, RSH, NEM o PAES conserva el valor actual (COALESCE).
-- Las fichas sin lista de documentos en la revisión conservan su lista actual.
-- El script termina en ROLLBACK: es un simulacro. Para aplicar, cambiar la última línea a COMMIT.
-- Requiere PostgreSQL con infra/ddl.sql y migraciones 001–007 aplicadas.
-- Tras revertir, para volver a aplicar hay que borrar antes las tablas *_respaldo_revision_%(tag)s; si no, la guardia lo impide.
BEGIN;

-- Guardia: impide correrlo dos veces.
DO $guardia$
BEGIN
  IF to_regclass('public.becas_respaldo_revision_%(tag)s') IS NOT NULL THEN
    RAISE EXCEPTION 'La revisión del 12/12/2026 ya fue aplicada (existe becas_respaldo_revision_%(tag)s).';
  END IF;
END
$guardia$;

-- Respaldo completo de lo que se toca.
CREATE TABLE becas_respaldo_revision_%(tag)s AS
  SELECT b.* FROM becas b WHERE b.public_id IN (
  %(ids)s
  );
CREATE TABLE requisitos_respaldo_revision_%(tag)s AS
  SELECT r.* FROM requisitos_perfil r JOIN becas b ON b.id_beca = r.id_beca
  WHERE b.public_id IN (SELECT public_id FROM becas_respaldo_revision_%(tag)s);
CREATE TABLE documentos_respaldo_revision_%(tag)s AS
  SELECT d.* FROM documentos_requeridos d JOIN becas b ON b.id_beca = d.id_beca
  WHERE b.public_id IN (SELECT public_id FROM becas_respaldo_revision_%(tag)s);

CREATE TEMP TABLE revision (
  public_id uuid PRIMARY KEY,
  nombre_esperado text NOT NULL,
  fecha_inicio date,
  fecha_cierre date,
  url text,
  monto text,
  periodo text,
  estado_activa boolean NOT NULL,
  convocatoria_anual boolean NOT NULL,
  rsh int,
  nem numeric(3,1),
  paes int,
  texto text NOT NULL,
  n_docs int NOT NULL
) ON COMMIT DROP;

INSERT INTO revision VALUES
%(vals)s;

CREATE TEMP TABLE docs_nuevos (
  public_id uuid NOT NULL,
  nombre_documento varchar(255) NOT NULL,
  es_obligatorio boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO docs_nuevos VALUES
%(docs)s;

-- Guardia: cada ficha existe y tiene el nombre que se revisó.
DO $guardia2$
DECLARE
  esperadas int;
  encontradas int;
BEGIN
  SELECT count(*) INTO esperadas FROM revision;
  SELECT count(*) INTO encontradas
    FROM revision r JOIN becas b ON b.public_id = r.public_id AND b.nombre = r.nombre_esperado;
  IF encontradas <> esperadas THEN
    RAISE EXCEPTION 'Guardia: coinciden %% de %% fichas. No se aplica nada.', encontradas, esperadas;
  END IF;
END
$guardia2$;

-- 1. Fichas: fechas, URL, monto, periodo, estado y texto revisado.
UPDATE becas b SET
  fecha_inicio_postulacion = COALESCE(r.fecha_inicio, b.fecha_inicio_postulacion),
  fecha_cierre_postulacion = COALESCE(r.fecha_cierre, b.fecha_cierre_postulacion),
  url_oficial = COALESCE(r.url, b.url_oficial),
  monto_cobertura = COALESCE(r.monto, b.monto_cobertura),
  periodo_postulacion = COALESCE(r.periodo, b.periodo_postulacion),
  estado_activa = r.estado_activa,
  convocatoria_anual = r.convocatoria_anual,
  descripcion_larga = r.texto,
  version = b.version + 1
FROM revision r
WHERE b.public_id = r.public_id;

-- 2. Requisitos RSH / NEM / PAES (solo los valores verificados; NULL conserva el actual).
INSERT INTO requisitos_perfil (id_beca, rsh_maximo_porcentaje, nem_minimo, paes_minimo)
SELECT b.id_beca, r.rsh, r.nem, r.paes
FROM revision r JOIN becas b ON b.public_id = r.public_id
WHERE r.rsh IS NOT NULL OR r.nem IS NOT NULL OR r.paes IS NOT NULL
ON CONFLICT (id_beca) DO UPDATE SET
  rsh_maximo_porcentaje = COALESCE(EXCLUDED.rsh_maximo_porcentaje, requisitos_perfil.rsh_maximo_porcentaje),
  nem_minimo = COALESCE(EXCLUDED.nem_minimo, requisitos_perfil.nem_minimo),
  paes_minimo = COALESCE(EXCLUDED.paes_minimo, requisitos_perfil.paes_minimo);

-- 3. Documentos: solo en fichas que traen lista verificada.
DELETE FROM documentos_requeridos dr
USING becas b
WHERE dr.id_beca = b.id_beca
  AND b.public_id IN (SELECT DISTINCT public_id FROM docs_nuevos);

INSERT INTO documentos_requeridos (id_beca, nombre_documento, es_obligatorio)
SELECT b.id_beca, n.nombre_documento, n.es_obligatorio
FROM docs_nuevos n JOIN becas b ON b.public_id = n.public_id;

-- Control: conteos tras aplicar.
SELECT
  count(*) FILTER (WHERE b.estado_activa) AS activas,
  count(*) FILTER (WHERE b.convocatoria_anual) AS anuales,
  count(*) AS fichas_tocadas
FROM becas b JOIN revision r ON r.public_id = b.public_id;

ROLLBACK;  -- simulacro. Cambiar a COMMIT solo con confirmación escrita de Benja.
""" % {
    "tag": TAG,
    "n_incl": len(incluidos),
    "n_excl": len(EXCLUIDAS),
    "ids": ids_sql,
    "vals": ",\n".join(val_rows),
    "docs": ",\n".join(doc_rows),
})

with open(os.path.join(OUT, "aplicar_revision_BORRADOR.sql"), "w", encoding="utf-8") as f:
    f.write("".join(sql))

rev = """-- BORRADOR de reversión de la revisión del 12/12/2026. NO ejecutar sin confirmación.
-- Restaura desde las tablas de respaldo creadas por aplicar_revision_BORRADOR.sql.
BEGIN;
UPDATE becas b SET
  nombre = s.nombre,
  descripcion_larga = s.descripcion_larga,
  monto_cobertura = s.monto_cobertura,
  fecha_inicio_postulacion = s.fecha_inicio_postulacion,
  fecha_cierre_postulacion = s.fecha_cierre_postulacion,
  url_oficial = s.url_oficial,
  estado_activa = s.estado_activa,
  convocatoria_anual = s.convocatoria_anual,
  periodo_postulacion = s.periodo_postulacion,
  version = b.version + 1
FROM becas_respaldo_revision_%(tag)s s
WHERE b.id_beca = s.id_beca;

DELETE FROM requisitos_perfil rp USING requisitos_respaldo_revision_%(tag)s s WHERE rp.id_beca = s.id_beca;
DELETE FROM requisitos_perfil rp USING becas_respaldo_revision_%(tag)s s WHERE rp.id_beca = s.id_beca;
INSERT INTO requisitos_perfil SELECT * FROM requisitos_respaldo_revision_%(tag)s;

DELETE FROM documentos_requeridos dr USING becas_respaldo_revision_%(tag)s s WHERE dr.id_beca = s.id_beca;
INSERT INTO documentos_requeridos SELECT * FROM documentos_respaldo_revision_%(tag)s;
COMMIT;
""" % {"tag": TAG}
with open(os.path.join(OUT, "revertir_revision_BORRADOR.sql"), "w", encoding="utf-8") as f:
    f.write(rev)

print("filas revision:", len(filas))
print("verificadas en spec:", len(CHANGES), "incluidas en lote:", len(incluidos), "excluidas:", len(EXCLUIDAS))
for k in sorted(conteo):
    print(f"  {k}: {conteo[k]}")
