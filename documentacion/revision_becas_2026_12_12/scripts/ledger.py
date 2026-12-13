import json,csv,re,unicodedata
def norm(s):
    s=unicodedata.normalize('NFKD',s or '').encode('ascii','ignore').decode().lower()
    return re.sub(r'[^a-z0-9ñ ]+',' ',s)
STOP=set('beca becas de del la el los las y en para por al a un una con sin universidad instituto municipal municipalidad estudiantes educacion superior'.split())
d=json.load(open('export_activas.json',encoding='utf-8'))
scr={}
for r in d['rows']:
    scr[r['url']]={'ok': r.get('status')=='completed' and len(r.get('content') or '')>400, 'content': norm(r.get('content') or ''), 'len': len(r.get('content') or '')}
pend=list(csv.DictReader(open('/home/claude/work/lotes/pendientes.csv',encoding='utf-8')))
out=[]
for f in pend:
    if f['estado_activa']!='True': continue
    u=f['url_oficial']
    s=scr.get(u)
    if s is None:
        out.append([f['idBeca'],f['nombre'],f['institucion'],u,'no_scrapeada','','','sin_verificar']); continue
    if not s['ok']:
        out.append([f['idBeca'],f['nombre'],f['institucion'],u,'scrape_fallo','','','sin_verificar']); continue
    toks=[t for t in norm(f['nombre']).split() if len(t)>3 and t not in STOP]
    hit=[t for t in toks if t in s['content']]
    frac=len(hit)/len(toks) if toks else 0
    nombre='si' if frac>=0.99 else ('parcial' if frac>=0.5 else 'no')
    anio='si' if re.search(r'2026|2027', s['content']) else 'no'
    verdict='enlace_ok_beca_mencionada' if nombre in('si',) else ('enlace_ok_revisar_nombre' if nombre=='parcial' else 'enlace_ok_beca_no_encontrada')
    out.append([f['idBeca'],f['nombre'],f['institucion'],u,'ok',nombre,anio,verdict])
w=csv.writer(open('ledger_activas.csv','w',newline='',encoding='utf-8'))
w.writerow(['idBeca','nombre','institucion','url','scrape','nombre_en_pagina','2026_2027_en_pagina','veredicto'])
w.writerows(out)
import collections
print(collections.Counter(r[7] for r in out))
print(collections.Counter(r[4] for r in out))
