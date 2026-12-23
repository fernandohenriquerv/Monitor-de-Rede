[CmdletBinding()]
param(
 [ValidateRange(5,86400)][int]$IntervalSeconds=30,
 [ValidateRange(200,10000)][int]$TimeoutSeconds=1500,
 [string]$ConfigPath='C:\TIToolkit\NetworkMonitor\config\hosts.csv'
)
$ErrorActionPreference='Stop'
if(-not(Test-Path -LiteralPath $ConfigPath)){throw "Configuracao nao encontrada: $ConfigPath. Execute Instalar.ps1."}
$logDir='C:\TIToolkit\NetworkMonitor\Logs'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
$logPath=Join-Path $logDir ("Rede-"+(Get-Date -Format 'yyyyMMdd-HHmmss')+'.csv')
$targets=Import-Csv -LiteralPath $ConfigPath
if(-not $targets){throw 'Nenhum dispositivo configurado.'}
Write-Host "Monitoramento iniciado. Intervalo: $IntervalSeconds segundos. Ctrl+C encerra."
while($true){
 $inicio=Get-Date
 foreach($alvo in $targets){
  if($alvo.Enabled -notmatch '^(?i:true|1|yes|sim)$' -or [string]::IsNullOrWhiteSpace($alvo.Address)){continue}
  $pingOk=$false; $latencia=$null; $tcpOk=$null; $status='OFFLINE'
  try{$res=Test-Connection -ComputerName $alvo.Address -Count 1 -ErrorAction Stop; if($res){$pingOk=$true;$latencia=[int]$res.Latency}}catch{}
  if(-not [string]::IsNullOrWhiteSpace($alvo.Port)){
   $porta=0
   if([int]::TryParse($alvo.Port,[ref]$porta) -and $porta -ge 1 -and $porta -le 65535){
    try{$tcpOk=[bool](Test-NetConnection -ComputerName $alvo.Address -Port $porta -InformationLevel Quiet -WarningAction SilentlyContinue)}catch{$tcpOk=$false}
   }
  }
  if($pingOk -or $tcpOk -eq $true){$status='ONLINE'}
  [pscustomobject]@{DataHora=(Get-Date).ToString('s');Nome=$alvo.Name;Endereco=$alvo.Address;PingOk=$pingOk;LatenciaMs=$latencia;Porta=$alvo.Port;TcpOk=$tcpOk;Status=$status} |
   Export-Csv -LiteralPath $logPath -NoTypeInformation -Append -Encoding UTF8
  Write-Host ("{0,-20} {1,-22} {2}" -f $alvo.Name,$alvo.Address,$status)
 }
 $decorrido=((Get-Date)-$inicio).TotalSeconds
 Start-Sleep -Seconds ([math]::Max(1,[int]($IntervalSeconds-$decorrido)))
}
