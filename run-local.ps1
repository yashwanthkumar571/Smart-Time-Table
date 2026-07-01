#!/usr/bin/env pwsh
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$nodeDir = Join-Path $root 'nodejs-portable\node-v24.18.0-win-x64'
if (-not (Test-Path $nodeDir)) {
    Write-Error "Portable Node runtime not found at: $nodeDir"
    exit 1
}
$env:PATH = "$nodeDir;$env:PATH"
Set-Location $root
Write-Host "Using portable Node runtime: $nodeDir"
Write-Host "Node version: $(Get-Command node -ErrorAction Stop | Select-Object -ExpandProperty Version)"
Write-Host "npm version: $(Get-Command npm -ErrorAction Stop | Select-Object -ExpandProperty Version)"
& npm install
& npm run dev
