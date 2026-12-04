param(
    [string]$KeyPath = (Join-Path $env:USERPROFILE '.ssh\becasfind'),
    [string]$Destination = $env:BECASFIND_SSH
)

$ErrorActionPreference = 'Stop'
if (-not $Destination) { throw 'Define BECASFIND_SSH (usuario@servidor) o pasa -Destination; el servidor no se guarda en el repositorio.' }
$sqlPath = Join-Path $PSScriptRoot 'verify-p12-catalog.sql'
foreach ($requiredPath in @($KeyPath, $sqlPath)) {
    if (-not (Test-Path -LiteralPath $requiredPath -PathType Leaf)) {
        throw "Falta un archivo necesario: $requiredPath"
    }
}

Write-Host 'Comprobacion de solo lectura: no importa, modifica ni activa becas.'
Get-Content -LiteralPath $sqlPath -Raw -Encoding UTF8 | & ssh.exe -T `
    -o ConnectTimeout=15 -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes `
    -i $KeyPath $Destination `
    'sudo -n docker exec -i becasfind-db psql -X -U postgres -d becasfind -v ON_ERROR_STOP=1'
if ($LASTEXITCODE -ne 0) { throw 'La comprobacion no terminó correctamente; no se han reimportado datos.' }
