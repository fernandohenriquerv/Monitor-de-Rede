[CmdletBinding()]
param(
 [Parameter(Mandatory)][string]$Endereco,
 [ValidateRange(1,65535)][int]$Porta=443
)
Write-Host "Dispositivo: $Endereco"
try{$r=Test-Connection -ComputerName $Endereco -Count 1 -ErrorAction Stop;Write-Host "ICMP: OK - $($r.Latency) ms"}catch{Write-Host 'ICMP: sem resposta (pode estar bloqueado)'}
try{if(Test-NetConnection -ComputerName $Endereco -Port $Porta -InformationLevel Quiet -WarningAction SilentlyContinue){Write-Host "TCP $Porta: OK"}else{Write-Host "TCP $Porta: FALHOU"}}catch{Write-Host "Falha no teste TCP: $($_.Exception.Message)"}
