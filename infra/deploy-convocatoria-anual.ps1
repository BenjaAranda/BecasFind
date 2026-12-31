param(
    [string]$KeyPath = (Join-Path $env:USERPROFILE '.ssh\becasfind'),
    [string]$Destination = $env:BECASFIND_SSH,
    [string]$ApiBase = $env:BECASFIND_API_URL,
    # Commit completo de main ya aprobado por Quality; no se fija en el script para no desplegar uno obsoleto.
    [ValidatePattern('\A[0-9a-f]{40}\z')]
    [string]$Release,
    [switch]$Status
)

$ErrorActionPreference = 'Stop'
if (-not $Destination) { throw 'Define BECASFIND_SSH (usuario@servidor) o pasa -Destination; el servidor no se guarda en el repositorio.' }
if (-not (Test-Path -LiteralPath $KeyPath -PathType Leaf)) { throw 'No se encuentra la clave SSH.' }
if (-not $Status) {
    if (-not $Release) { throw 'Indica -Release con el commit completo que se desplegará.' }
    if (-not $ApiBase) { throw 'Define BECASFIND_API_URL o pasa -ApiBase; la URL de la API no se guarda en el repositorio.' }
    $ApiBase = $ApiBase.TrimEnd('/')
}
$releaseSha = $Release
$sshOptions = @('-T', '-o', 'ConnectTimeout=15', '-o', 'StrictHostKeyChecking=yes',
    '-o', 'IdentitiesOnly=yes', '-o', 'ServerAliveInterval=10', '-o', 'ServerAliveCountMax=3',
    '-i', $KeyPath, $Destination)
$decodeAndRun = @'
set -o pipefail; umask 077; payload=$(mktemp) || exit 1; trap 'rm -f -- $payload' EXIT; tr -d '\015' | base64 --decode > $payload && bash $payload
'@
if ($Status) {
    $probe = @'
set -e
hostname
sudo -n docker ps -a --filter name=becasfind-api --filter name=becasfind-anual-check --format '{{.Names}} {{.Image}} {{.Status}}'
find "$HOME" -maxdepth 1 -type d -name 'becasfind-anual.*' -printf '%T@ %p\n' | sort -nr | head -n 3
'@
    $encodedProbe = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($probe -replace "`r`n", "`n")))
    $encodedProbe | & ssh.exe @sshOptions $decodeAndRun
    if ($LASTEXITCODE -ne 0) { throw 'La consulta de estado por SSH no se pudo completar.' }
    return
}
$qualityUri = "https://api.github.com/repos/BenjaAranda/BecasFind/actions/workflows/quality.yml/runs?head_sha=$releaseSha&per_page=5"
$deadline = [DateTime]::UtcNow.AddMinutes(20)
Write-Host 'Esperando el resultado de Quality para este commit.'
do {
    $runs = Invoke-RestMethod -TimeoutSec 20 -Uri $qualityUri
    $run = $runs.workflow_runs | Where-Object { $_.head_sha -eq $releaseSha } | Select-Object -First 1
    if ($run.status -eq 'completed') {
        if ($run.conclusion -ne 'success') { throw "Quality indica $($run.conclusion). Oracle sigue sin cambios." }
        break
    }
    Start-Sleep -Seconds 20
} while ([DateTime]::UtcNow -lt $deadline)
if ($run.conclusion -ne 'success') { throw 'Tiempo de espera de Quality agotado. Oracle sigue sin cambios.' }

$remote = @'
set -euo pipefail
umask 077
release=__RELEASE__
origin=https://becasfind.benjaminaranda.dev
work=$(mktemp -d "$HOME/becasfind-anual.XXXXXXXX")
exec 9> "$HOME/.config/becasfind/deploy-convocatoria-anual.lock"
if ! flock -n 9; then
    echo 'Hay otro despliegue de convocatorias anuales en curso.' >&2
    exit 1
fi
exec > >(tee -a "$work/deploy.log") 2>&1
echo "ORACLE_CONECTADO trabajo=$work"
echo 'Descargando el commit aprobado.'
curl -fsSL --retry 2 --max-time 120 --max-filesize 209715200 \
    "https://codeload.github.com/BenjaAranda/BecasFind/tar.gz/$release" -o "$work/source.tar.gz"
prefix="BecasFind-$release"
tar -xzf "$work/source.tar.gz" --strip-components=1 -C "$work" \
    "$prefix/backend" "$prefix/infra/migrations/006_municipal_search_regions.sql" \
    "$prefix/infra/migrations/007_convocatoria_anual.sql" \
    "$prefix/documentacion/auditoria_corpus/procesados/activacion_anual_2026_12_05/aplicar_activacion.sql" \
    "$prefix/infra/import-p12-catalog.py" "$prefix/infra/connect-p12-preview.py"
cd "$work"
image="becasfind-api:anual-${release:0:8}"
echo 'Compilando el backend.'
sudo -n docker build -t "$image" backend
echo 'Verificando el respaldo antes de la migracion.'
python3 - <<'PY'
import runpy

backup = runpy.run_path('infra/import-p12-catalog.py')
backup['verify_backup']()
PY

sudo -n docker exec -i becasfind-db psql -X -U postgres -d becasfind -v ON_ERROR_STOP=1 \
    < infra/migrations/006_municipal_search_regions.sql
sudo -n docker exec -i becasfind-db psql -X -U postgres -d becasfind -v ON_ERROR_STOP=1 \
    < infra/migrations/007_convocatoria_anual.sql
# La activación guarda su propio respaldo y se niega a correr dos veces.
applied=$(sudo -n docker exec -i becasfind-db psql -X -At -U postgres -d becasfind \
    -c "select to_regclass('becas_respaldo_activacion_20261205') is not null")
if [ "$applied" = "t" ]; then
    echo 'La activación del 05/12/2026 ya estaba aplicada.'
else
    sudo -n docker exec -i becasfind-db psql -X -U postgres -d becasfind -v ON_ERROR_STOP=1 \
        < documentacion/auditoria_corpus/procesados/activacion_anual_2026_12_05/aplicar_activacion.sql
fi
sudo -n docker exec -i becasfind-db psql -X -At -U postgres -d becasfind \
    -c "select 'activas=' || count(*) filter (where estado_activa) || ' anuales=' || count(*) filter (where convocatoria_anual) from becas"

# Verificar el candidato en la red privada antes de sustituir el servicio activo.
candidate="becasfind-anual-check-${work##*.}"
sudo -n docker run -d --name "$candidate" --network becasfind-private --memory 2g \
    --cap-drop ALL --security-opt no-new-privileges:true --log-opt max-size=10m --log-opt max-file=2 \
    --env-file "$HOME/.config/becasfind/backend.env" -p 127.0.0.1:18080:8080 "$image" > /dev/null
trap 'sudo -n docker rm -f "$candidate" > /dev/null' EXIT

verify_api() {
    python3 - "$1" "$origin" <<'PY'
import json
import sys
import time
import urllib.request

base, origin = sys.argv[1:]
with open('backend/src/main/resources/catalogo-publico-uuid.txt', encoding='utf-8') as listing:
    total = len({line.strip() for line in listing if line.strip()})

def request(path, payload=None):
    query = urllib.request.Request(base + path, headers={'Origin': origin, 'Content-Type': 'application/json'},
                                   data=None if payload is None else json.dumps(payload).encode())
    with urllib.request.urlopen(query, timeout=5) as response:
        assert response.headers.get('Access-Control-Allow-Origin') == origin
        return json.load(response)['data']

for attempt in range(45):
    try:
        request('/regiones')
        break
    except OSError:
        time.sleep(2)
else:
    raise SystemExit('La API no inició dentro del plazo')

options = request('/becas/catalogo/filtros')
municipal = next(item for item in options['categorias'] if item['nombre'] == 'Municipal')
assert not any('municipalidad' in item['nombre'].casefold() for item in options['instituciones'])
region_name = 'Valpara\u00edso'
region = next(item for item in options['regiones'] if item['nombre'] == region_name)
regional = request('/becas/catalogo/buscar', {'regionId': region['id'], 'incluirNacionales': False,
                   'idTipoInstitucion': municipal['id'], 'size': 100})
assert regional['totalElements'] > 0
assert all(region_name in item['nombreRegion'] for item in regional['content'])
state = request('/becas/catalogo/buscar', {'soloEstatales': True, 'size': 100})
assert state['totalElements'] > 0
assert request('/becas/catalogo/buscar', {'size': 1})['totalElements'] == total
anual = request('/becas/catalogo/buscar', {'size': 100})['content']
assert any(item.get('estadoPostulacion') == 'CONVOCATORIA_ANUAL' for item in anual)
print(json.dumps({'api': base, 'catalogo': total, 'municipales_valparaiso': regional['totalElements'],
                  'estatales': state['totalElements'], 'convocatoria_anual': 'VISIBLE', 'filtros_y_cors': 'APROBADOS'}))
PY
}

verify_api http://127.0.0.1:18080/api
sudo -n docker rm -f "$candidate" > /dev/null
trap - EXIT
publicas=$(grep -c . backend/src/main/resources/catalogo-publico-uuid.txt)
python3 infra/connect-p12-preview.py --origin "$origin" --image "$image" --expected-total "$publicas"
verify_api __API_BASE__/api
printf 'ORACLE_LISTO release=%s\n' "$release"
'@

$remote = $remote.Replace('__RELEASE__', $releaseSha).Replace('__API_BASE__', $ApiBase) -replace "`r`n", "`n"
$encoded = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($remote))
$encoded | & ssh.exe @sshOptions $decodeAndRun
if ($LASTEXITCODE -ne 0) { throw 'El despliegue de Oracle se detuvo. Revisa el primer error antes de repetir.' }
