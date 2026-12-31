param(
    [string]$KeyPath = (Join-Path $env:USERPROFILE '.ssh\becasfind'),
    [string]$Destination = $env:BECASFIND_SSH,
    [string]$ApiBase = $env:BECASFIND_API_URL,
    [string[]]$Origins = @('https://becasfind.benjaminaranda.dev', 'https://becasfind.vercel.app')
)

$ErrorActionPreference = 'Stop'
if (-not $Destination) { throw 'Define BECASFIND_SSH (usuario@servidor) o pasa -Destination; el servidor no se guarda en el repositorio.' }
if (-not $ApiBase) { throw 'Define BECASFIND_API_URL o pasa -ApiBase; la URL de la API no se guarda en el repositorio.' }
$ApiBase = $ApiBase.TrimEnd('/')
$probe = @'
set -euo pipefail
systemctl is-active docker nginx becasfind-web-firewall.service certbot.timer
systemctl is-enabled becasfind-fuas-cierre.timer
systemctl is-active becasfind-fuas-cierre.timer
systemctl list-timers --all becasfind-fuas-cierre.timer --no-pager
sudo -n docker inspect --format '{{.Name}} {{.State.Status}} {{.Image}} restart={{.HostConfig.RestartPolicy.Name}}' becasfind-api becasfind-db
for name in becasfind-api becasfind-db; do
    test "$(sudo -n docker inspect --format '{{.State.Running}}' "$name")" = true
    test "$(sudo -n docker inspect --format '{{.HostConfig.RestartPolicy.Name}}' "$name")" = unless-stopped
done
sudo -n docker exec becasfind-db pg_isready -U postgres -d becasfind
sudo -n docker exec becasfind-db psql -AtX -U postgres -d becasfind -v ON_ERROR_STOP=1 -c 'SELECT system_identifier FROM pg_control_system();'
df -h / /var/lib/docker
curl -fsS --max-time 15 -o /dev/null __API_BASE__/api/regiones
echo 'HTTPS API OK'
shopt -s nullglob
backups=("$HOME"/.local/state/becasfind/backups/*.dump)
newest=
for backup in "${backups[@]}"; do
    if [[ -z "$newest" || "$backup" -nt "$newest" ]]; then newest="$backup"; fi
done
test -n "$newest"
test -s "$newest"
sudo -n docker exec -i becasfind-db pg_restore --list < "$newest" > /dev/null
stat --format='Respaldo legible: %n | bytes=%s | modificado=%y | permisos=%a' "$newest"
echo 'Contenedores API detenidos disponibles para evaluar una reversion:'
sudo -n docker ps -a --filter status=exited --filter name=becasfind-api-before-preview- --format '{{.Names}} {{.Image}} {{.Status}}'
'@

if (-not (Test-Path -LiteralPath $KeyPath -PathType Leaf)) { throw 'No se encuentra la clave SSH.' }
# Codificar el script conserva saltos LF y evita cambios de codificacion al transmitirlo.
$probe = $probe.Replace('__API_BASE__', $ApiBase)
$encoded = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($probe -replace "`r`n", "`n")))
$remoteCommand = "printf '%s' '$encoded' | base64 --decode | bash"
& ssh.exe -T -o ConnectTimeout=15 -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes `
    -i $KeyPath $Destination $remoteCommand
if ($LASTEXITCODE -ne 0) { throw 'La comprobacion en Oracle quedo incompleta. Revisa el primer fallo.' }

foreach ($origin in $Origins) {
    $headers = @(& curl.exe -fsS --max-time 15 -D - -o NUL -X OPTIONS "$ApiBase/api/becas/buscar" `
        -H "Origin: $origin" -H 'Access-Control-Request-Method: POST' `
        -H 'Access-Control-Request-Headers: content-type')
    if ($LASTEXITCODE -ne 0 -or $headers -notcontains "Access-Control-Allow-Origin: $origin") {
        throw "Fallo el preflight externo de $origin."
    }
    Write-Host "Preflight OK: $origin"
}
Write-Host 'P13: comprobaciones de operacion aprobadas. No se ejecuto una reversion.'
