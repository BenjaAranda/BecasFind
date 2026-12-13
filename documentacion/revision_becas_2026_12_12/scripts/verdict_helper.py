import json,csv,re,sys
d=json.load(open('/home/claude/work/verif/export_activas.json',encoding='utf-8'))
rows=d['rows']
pend=list(csv.DictReader(open('/home/claude/work/lotes/pendientes.csv',encoding='utf-8')))
by={}
for r in pend:
    by.setdefault(r['url_oficial'],[]).append(r)
PAT=re.compile(sys.argv[2] if len(sys.argv)>2 and sys.argv[2] else r'(2026|2027|postul|cierr|convocatoria|requisit|document|RSH|Registro Social|NEM|promedio|monto|arancel|anual|vigente|cerrad|abre|plazo)', re.I)
idx=[int(x) for x in sys.argv[1].split(',')]
MAXL=int(sys.argv[3]) if len(sys.argv)>3 else 14
for i in idx:
    r=rows[i]; u=r['url']; c=r.get('content') or ''
    fich=by.get(u,[])
    print(f"=== [{i}] {u[:110]} | len={len(c)} | fichas={len(fich)}")
    for f in fich:
        print(f"  F {f['idBeca'][:8]} {f['nombre'][:60]} | {f['institucion'][:28]} | act={f['estado_activa']} | cierre={f['fecha_cierre']} | ini={f['fecha_inicio']} | est={f['estado_postulacion']} | {f['banderas'][:80]}")
    n=0; seen=set()
    for line in c.splitlines():
        s=re.sub(r'\s+',' ',line).strip()
        if len(s)<8 or s in seen: continue
        if PAT.search(s):
            seen.add(s); print('   -', s[:200]); n+=1
            if n>=MAXL: break
