# -*- coding: utf-8 -*-
"""Lote 2 de la revisión de becas (12/12/2026), aprobado por Benja en el hilo.

Incluye: lote 1 (13 fichas verificadas), Hijos de Funcionarios (UChile) aclarada,
Juan Gómez Millas (fechas), nombres corregidos, duplicados desactivados y
descripción corta derivada del texto BENEFICIO de cada ficha (512).
"""
import csv, importlib.util, json, os, re

CAT = "/home/claude/work/catalogo_prod.json"
SPEC = "/home/claude/work/gen/spec.py"
OUT = "/home/claude/BecasFind/documentacion/revision_becas_2026_12_12"
TAG = "20261212"
FECHA = "12/12/2026"

cat = json.load(open(CAT, encoding="utf-8"))
lista = {x["idBeca"]: x for x in cat["list"]}
det = cat["det"]
spec = importlib.util.spec_from_file_location("spec", SPEC)
S = importlib.util.module_from_spec(spec); spec.loader.exec_module(S)

def por_prefijo(p):
    ids = [i for i in lista if i.startswith(p)]
    assert len(ids) == 1, p
    return ids[0]

# Fila por ficha: solo los campos que cambian (None = no tocar).
rows = {i: {} for i in lista}

# 1. Lote de la v1 (13 fichas verificadas) + Hijos de Funcionarios (UChile) aclarada.
for c in S.CHANGES:
    if c.get("verificacion_solo"):
        continue
    r = rows[c["public_id"]]
    r.update({
        "fecha_inicio": c.get("fecha_inicio"), "fecha_cierre": c.get("fecha_cierre"),
        "url": c.get("url"), "monto": c.get("monto"), "periodo": c.get("periodo"),
        "estado_activa": c.get("estado_activa"), "convocatoria_anual": c.get("convocatoria_anual"),
        "rsh": c.get("rsh"), "nem": c.get("nem"), "paes": c.get("paes"),
        "docs": c.get("docs") or None,
        "texto": (c.get("texto") or "").rstrip() + "\nTRAZABILIDAD EDITORIAL: Revisada el %s contra la fuente oficial indicada en FUENTE OFICIAL. Texto anterior en respaldo_%s." % (FECHA, TAG),
    })

# Hijos de Funcionarios: el monto de la v1 pasa de 255 caracteres (límite de la columna). Se acorta sin cambiar el sentido.
rows[por_prefijo("dc6f8e70")]["monto"] = ("Rebaja de arancel: 100% en primer año de la primera carrera. Desde segundo año, 100% con renta de hasta "
    "$2.585.000 en jornada completa, o 50% si es mayor. Jornada parcial de 22 a 43 horas: 50% o 25%. Jubilado de jornada completa: 25%.")

# 2. Juan Gómez Millas: fechas según Ventanilla Única (actualizada el 5/11, cierre 6/11 14:00).
r = rows[por_prefijo("d4b5e1f3")]
r.update({"fecha_inicio": "2026-10-01", "fecha_cierre": "2026-11-06",
          "periodo": "Dos procesos al año (octubre y febrero). Proceso 2026: inicio 1 de octubre de 2026 a las 12:00; cierre 6 de noviembre de 2026 a las 14:00, según Ventanilla Única (ficha actualizada el 5/11)."})

# 3. Duplicados: se desactivan (no se borran; conservan respaldo y relaciones).
for p, nota in (("c40dabd6", "Duplicado de Beca Cursos Superiores UNAB (misma beca). Desactivada el %s." % FECHA),
                ("eaaeaf30", "Duplicado de la Beca de Mantención para la Educación Superior (BMES). Ya no es postulable. Desactivada el %s." % FECHA)):
    r = rows[por_prefijo(p)]
    r.update({"estado_activa": False, "convocatoria_anual": False, "periodo": nota})

# 3b. Molina: dos fichas municipales para la misma beca (una sin enlace). Se desactiva la genérica y la otra recibe el enlace oficial.
rows[por_prefijo("436dd866")].update({"estado_activa": False, "convocatoria_anual": False,
    "periodo": "Duplicado de la beca municipal de Molina (ficha 0ae3b7e4). Desactivada el %s." % FECHA})
rows[por_prefijo("0ae3b7e4")].update({"url": "https://web.molina.cl/?p=81376",
    "periodo": "Resultados de la Beca Municipal de Educación Superior 2026 publicados por la municipalidad (7/05/2026). Calendario 2026 no confirmado en la fuente oficial."})

# 4. Nombres.
NOMBRES = {
    "3e8215fc": "Beca Cursos Superiores UNAB",
    "d12d90d3": "Beca Ejército UANDES",
    "d0ee5abe": "Beca Presidente de la República",
    "fa7513fd": "Beca Indígena",
    "d3f2c97f": "Beca de Integración Territorial (BIT)",
    "5d1cb63f": "Beca de Atención Económica (UChile)",
    "dc6f8e70": "Beca Hijos de Funcionarios (UChile)",
}
ACENTOS = [("Socioeconomica", "Socioeconómica"), ("Socioeconomico", "Socioeconómico"), ("Atencion", "Atención"),
           ("Ejercito", "Ejército"), ("Republica", "República"), ("Indigena", "Indígena"),
           ("Educacion", "Educación"), ("Mantencion", "Mantención"), ("Integracion", "Integración"),
           ("Alimentacion", "Alimentación"), ("Devolucion", "Devolución"), ("Estimulo", "Estímulo"),
           ("Merito", "Mérito"), ("Matricula", "Matrícula"), ("Ano ", "Año ")]
ACENTO_TOPONIMO = {"Maipu": "Maipú", "Tome": "Tomé", "Copiapo": "Copiapó", "Machali": "Machalí",
    "Constitucion": "Constitución", "Penaflor": "Peñaflor", "San Fabian": "San Fabián", "Mulchen": "Mulchén",
    "Rio Negro": "Río Negro", "Rio Verde": "Río Verde", "Rio Bueno": "Río Bueno", "Puchuncavi": "Puchuncaví",
    "Pitrufquen": "Pitrufquén", "Traiguen": "Traiguén", "Pucon": "Pucón", "Vicuna": "Vicuña", "Concon": "Concón",
    "Longavi": "Longaví", "Colbun": "Colbún", "Chanaral": "Chañaral", "Quellon": "Quellón", "Chaiten": "Chaitén",
    "San Jose de Maipo": "San José de Maipo", "San Ramon": "San Ramón", "San Joaquin": "San Joaquín",
    "Sebastian": "Sebastián", "Canete": "Cañete", "Jose Panichine": "José Panichine"}
for i, x in lista.items():
    n = x["nombre"]
    pref = i[:8]
    if pref in NOMBRES:
        nuevo = NOMBRES[pref]
    else:
        nuevo = n
        for a, b in ACENTOS:
            nuevo = nuevo.replace(a, b)
        for a, b in ACENTO_TOPONIMO.items():
            nuevo = re.sub(r"(?<![\wÁÉÍÓÚÑáéíóúñ])" + re.escape(a) + r"(?![\wÁÉÍÓÚÑáéíóúñ])", b, nuevo)
    if nuevo != n:
        rows[i]["nombre"] = nuevo

# 5. Descripción corta derivada del texto BENEFICIO (o explícita si no hay).
def beneficio(texto):
    m = re.search(r"BENEFICIO:\s*(.+)", texto or "")
    if not m:
        return None
    b = m.group(1).split("\n")[0].strip()
    if not b or b.lower().startswith("no especificado"):
        return None
    if len(b) > 200:
        k = b.rfind(". ", 0, 200)
        b = b[:k + 1] if k > 60 else b
    return b

sin_beneficio = []
for i, x in lista.items():
    texto_final = rows[i].get("texto") or (det[i].get("descripcionLarga") or "")
    b = beneficio(texto_final)
    if i.startswith("bc2eb567"):
        b = "Rebaja de 15% a 70% del arancel y la matrícula, según evaluación socioeconómica."
    if i.startswith("a721fbc7"):
        b = "Rebaja de 10% a 100% del arancel, según evaluación del programa."
    if b is None:
        sin_beneficio.append(x["nombre"])
        b = "Beneficio no especificado en la ficha."
    rows[i]["descripcion_corta"] = b

# Límites de columna: monto VARCHAR(255), periodo VARCHAR(400), nombre VARCHAR(255).
for i, r in rows.items():
    assert len(r.get("monto") or "") <= 255, (lista[i]["nombre"], len(r["monto"]))
    assert len(r.get("periodo") or "") <= 400, (lista[i]["nombre"], len(r["periodo"]))
    assert len(r.get("nombre") or lista[i]["nombre"]) <= 255

# ---------- Salidas ----------
def q(s):
    if s is None or s == "":
        return "NULL"
    assert "$q$" not in s
    return "$q$" + s + "$q$"
def dt(s): return "NULL::date" if not s else "'%s'::date" % s
def bo(v): return "NULL" if v is None else ("TRUE" if v else "FALSE")
def nm(v): return "NULL" if v in (None, "") else str(v)

val = []
for i, r in rows.items():
    val.append("  ('%s'::uuid, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)" % (
        i, q(lista[i]["nombre"]), q(r.get("nombre")), q(r["descripcion_corta"]), q(r.get("texto")),
        q(r.get("monto")), dt(r.get("fecha_inicio")), dt(r.get("fecha_cierre")), q(r.get("url")),
        q(r.get("periodo")), bo(r.get("estado_activa")), bo(r.get("convocatoria_anual")),
        nm(r.get("rsh")), nm(r.get("nem")), nm(r.get("paes")),
        str(len(r["docs"]) if r.get("docs") else 0)))
# docs_nuevos
dv = []
for i, r in rows.items():
    for nombre, obl in (r.get("docs") or []):
        assert len(nombre) <= 255
        dv.append("  ('%s'::uuid, %s, %s)" % (i, q(nombre), "TRUE" if obl else "FALSE"))
ids_docs = sorted({i for i, r in rows.items() if r.get("docs")})

TEMPLATE = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "plantilla.sql"), encoding="utf-8").read()
def render(modo):
    txt = TEMPLATE.replace("@TAG@", TAG).replace("@FIN@", modo)
    txt = txt.replace("@FILAS@", ",\n".join(val)).replace("@DOCS@", ",\n".join(dv))
    txt = txt.replace("@IDS_DOCS@", ",\n  ".join("'%s'::uuid" % i for i in ids_docs))
    return txt

os.makedirs(OUT, exist_ok=True)
open(os.path.join(OUT, "simular_lote2.sql"), "w", encoding="utf-8").write(render("ROLLBACK;  -- simulacro"))
open(os.path.join(OUT, "aplicar_lote2.sql"), "w", encoding="utf-8").write(render("COMMIT;"))

rev = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "revertir.sql"), encoding="utf-8").read().replace("@TAG@", TAG)
open(os.path.join(OUT, "revertir_lote2.sql"), "w", encoding="utf-8").write(rev)

# CSV de cambios
cambios = []
for i, r in rows.items():
    x = lista[i]
    for campo, nuevo, viejo in (
        ("nombre", r.get("nombre"), x["nombre"]),
        ("fecha_inicio", r.get("fecha_inicio"), x.get("fechaInicioPostulacion")),
        ("fecha_cierre", r.get("fecha_cierre"), x.get("fechaCierrePostulacion")),
        ("url", r.get("url"), x.get("urlOficial")),
        ("monto", r.get("monto"), x.get("montoCobertura")),
        ("periodo", r.get("periodo"), x.get("periodoPostulacion")),
        ("estado_activa", r.get("estado_activa"), x.get("estadoActiva")),
        ("convocatoria_anual", r.get("convocatoria_anual"), x.get("convocatoriaAnual")),
    ):
        if nuevo is not None and nuevo != viejo:
            cambios.append([i, viejo, campo, viejo, nuevo])
with open(os.path.join(OUT, "cambios_lote2.csv"), "w", encoding="utf-8", newline="") as f:
    w = csv.writer(f)
    w.writerow(["public_id", "nombre_actual", "campo", "valor_anterior", "valor_nuevo"])
    for c in cambios:
        w.writerow([c[0], lista[c[0]]["nombre"], c[2], "" if c[3] is None else c[3], c[4]])
with open(os.path.join(OUT, "descripciones_cortas_512.csv"), "w", encoding="utf-8", newline="") as f:
    w = csv.writer(f)
    w.writerow(["public_id", "nombre", "descripcion_corta_anterior", "descripcion_corta_nueva"])
    for i, r in rows.items():
        w.writerow([i, r.get("nombre") or lista[i]["nombre"], lista[i]["descripcionCorta"], r["descripcion_corta"]])

print("fichas:", len(rows), "cambios de campo:", len(cambios))
print("sin BENEFICIO (fallback):", len(sin_beneficio), sin_beneficio[:10])
print("nombres cambiados:", sum(1 for r in rows.values() if "nombre" in r))
print("estado_activa a False:", [lista[i]["nombre"] for i, r in rows.items() if r.get("estado_activa") is False])
