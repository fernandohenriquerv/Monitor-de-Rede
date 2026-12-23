# Exemplos de uso

## Monitorar dispositivos
Edite o arquivo `config/hosts.csv` e habilite os dispositivos desejados.

## Definir intervalo de verificação
```powershell
.\Iniciar-Monitoramento.ps1 -IntervalSeconds 15
```

O intervalo mínimo é de 5 segundos. Evite intervalos muito curtos em listas grandes.
