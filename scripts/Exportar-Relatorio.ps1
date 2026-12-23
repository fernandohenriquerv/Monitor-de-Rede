[CmdletBinding()]
param([string]$PastaLogs='C:\TIToolkit\NetworkMonitor\Logs')
$ErrorActionPreference='Stop'
if(-not(Test-Path $PastaLogs)){throw "Pasta de registros nao encontrada: $PastaLogs"}
$arquivos=Get-ChildItem -LiteralPath $PastaLogs -Filter 'Rede-*.csv' -File
if(-not $arquivos){throw 'Nenhum registro encontrado.'}
$dados=foreach($arquivo in $arquivos){Import-Csv -LiteralPath $arquivo.FullName}
$pastaRelatorios='C:\TIToolkit\NetworkMonitor\Reports'
New-Item -ItemType Directory -Force -Path $pastaRelatorios | Out-Null
$saida=Join-Path $pastaRelatorios ("Resumo-Rede-"+(Get-Date -Format 'yyyyMMdd-HHmmss')+'.csv')
$dados | Export-Csv -LiteralPath $saida -NoTypeInformation -Encoding UTF8
Write-Host "Relatorio consolidado salvo em: $saida"
