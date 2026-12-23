# Monitoramento de Rede

Script PowerShell para acompanhar a disponibilidade de computadores, servidores, impressoras e outros dispositivos autorizados da rede.

## Funcionalidades
- Verificação contínua por ping (ICMP).
- Teste opcional de portas TCP.
- Registro dos resultados em arquivos CSV.
- Lista de dispositivos configurável em `config/hosts.csv`.
- Exportação de relatório consolidado.
- Não exige módulos externos.

## Requisitos
Windows 10/11 ou Windows Server com Windows PowerShell 5.1 ou superior. O ICMP pode estar bloqueado por firewall; nesse caso, configure uma porta TCP de um serviço conhecido.

## Instalação
Extraia o projeto, abra o PowerShell na pasta e execute:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\Instalar.ps1
```

## Configuração
Edite `C:\TIToolkit\NetworkMonitor\config\hosts.csv`. As colunas são:
- `Name`: nome amigável.
- `Address`: endereço IP ou nome DNS.
- `Port`: porta TCP opcional.
- `Enabled`: `True` para habilitar ou `False` para ignorar.

Exemplo:
```csv
Name,Address,Port,Enabled
Gateway,192.168.1.1,,True
Servidor,192.168.1.10,445,True
Impressora,192.168.1.50,9100,True
```

## Execução
```powershell
.\Iniciar-Monitoramento.ps1 -IntervalSeconds 30
```
Pressione Ctrl+C para encerrar. Os registros ficam em `C:\TIToolkit\NetworkMonitor\Logs`.

## Relatório
```powershell
.\scripts\Export-Report.ps1
```
O relatório consolidado será salvo na pasta Reports.

## Observações
O teste TCP confirma apenas que a conexão foi aceita, não que a aplicação esteja saudável. Utilize somente em redes que você administra ou tem autorização para monitorar.
