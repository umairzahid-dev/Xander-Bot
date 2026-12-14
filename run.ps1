$ErrorActionPreference = 'Stop'
$project = $PSScriptRoot
$classProject = Split-Path -Parent $project
$backend = Join-Path $project 'backend'
$frontend = Join-Path $project 'frontend'

function Get-EnvValue([string]$path, [string]$name) {
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    $line = Get-Content -LiteralPath $path | Where-Object { $_ -match "^\s*$([regex]::Escape($name))\s*=" } | Select-Object -Last 1
    if (-not $line) { return $null }
    return (($line -split '=', 2)[1]).Trim().Trim('"').Trim("'")
}

function Set-EnvValue([string]$path, [string]$name, [string]$value) {
    $lines = @()
    if (Test-Path -LiteralPath $path) { $lines = @(Get-Content -LiteralPath $path) }
    $pattern = "^\s*$([regex]::Escape($name))\s*="
    $found = $false
    $lines = @($lines | ForEach-Object {
        if ($_ -match $pattern) {
            if (-not $found) { $found = $true; "$name=$value" }
        } else { $_ }
    })
    if (-not $found) { $lines += "$name=$value" }
    Set-Content -LiteralPath $path -Value $lines -Encoding utf8
}

$parentEnv = Join-Path $classProject '.env'
if (-not (Get-EnvValue $parentEnv 'GROQ_API_KEY')) {
    throw "GROQ_API_KEY is missing from Class Project 2/.env. Add your Groq key there, then run this script again."
}

$backendEnv = Join-Path $backend '.env'
$authKey = Get-EnvValue $backendEnv 'AUTHENTICATED_KEY'
if (-not $authKey) {
    $bytes = New-Object byte[] 32
    $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    try { $rng.GetBytes($bytes) } finally { $rng.Dispose() }
    $authKey = [BitConverter]::ToString($bytes).Replace('-', '').ToLowerInvariant()
    Set-EnvValue $backendEnv 'AUTHENTICATED_KEY' $authKey
}

$frontendEnv = Join-Path $frontend '.env.local'
Set-EnvValue $frontendEnv 'BACKEND_URL' 'http://localhost:8000'
Set-EnvValue $frontendEnv 'BACKEND_API_KEY' $authKey

Write-Host 'Installing backend dependencies...'
Push-Location $backend
try { uv sync } finally { Pop-Location }
Write-Host 'Installing frontend dependencies...'
Push-Location $frontend
try { npm install } finally { Pop-Location }

$backendCommand = "Set-Location -LiteralPath '$backend'; uv run fastapi dev main.py"
$frontendCommand = "Set-Location -LiteralPath '$frontend'; npm run dev"
Start-Process powershell.exe -ArgumentList @('-NoExit', '-Command', $backendCommand)
Start-Process powershell.exe -ArgumentList @('-NoExit', '-Command', $frontendCommand)
Write-Host 'Xander Bot is starting. Open http://localhost:3000 when both terminals are ready.'

