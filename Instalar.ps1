[CmdletBinding()]
param([string]$InstallPath = 'C:\TIToolkit\NetworkMonitor')
$ErrorActionPreference = 'Stop'
$sourceConfig = Join-Path $PSScriptRoot 'config\hosts.csv'
$configDir = Join-Path $InstallPath 'config'
New-Item -ItemType Directory -Force -Path $configDir,(Join-Path $InstallPath 'Logs'),(Join-Path $InstallPath 'Reports') | Out-Null
$targetConfig = Join-Path $configDir 'hosts.csv'
if (-not (Test-Path $targetConfig)) { Copy-Item -LiteralPath $sourceConfig -Destination $targetConfig }
Write-Host "Instalacao concluida. Edite $targetConfig e inicie o monitoramento."
