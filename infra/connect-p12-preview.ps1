param(
    [string]$KeyPath = (Join-Path $env:USERPROFILE '.ssh\becasfind'),
    [string]$Destination = $env:BECASFIND_SSH,
    [ValidatePattern('\Ahttps://([a-z0-9-]+\.vercel\.app|becasfind\.benjaminaranda\.dev)\z')]
    [string]$Origin = 'https://becasfind-ejsx6hw61-benjatlou13-1274.vercel.app',
    [switch]$SetFrontendUrl
)
$ErrorActionPreference = 'Stop'
if (-not $Destination) { throw 'Define BECASFIND_SSH (usuario@servidor) o pasa -Destination; el servidor no se guarda en el repositorio.' }
$helperPath = Join-Path $PSScriptRoot 'connect-p12-preview.py'
foreach ($requiredPath in @($KeyPath, $helperPath)) {
    if (-not (Test-Path -LiteralPath $requiredPath -PathType Leaf)) {
        throw "Falta un archivo necesario: $requiredPath"
    }
}
# Transmitir bytes evita la recodificación de stdin en Windows PowerShell 5.1.
$encoded = [Convert]::ToBase64String([IO.File]::ReadAllBytes($helperPath))
$remoteCommand = "printf '%s' '$encoded' | base64 --decode | python3 - --origin '$Origin'"
if ($SetFrontendUrl) { $remoteCommand += ' --set-frontend-url' }
& ssh.exe -T -o ConnectTimeout=15 -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes `
    -i $KeyPath $Destination $remoteCommand
if ($LASTEXITCODE -ne 0) { throw 'La transición no terminó correctamente. Revisar antes de repetir.' }
