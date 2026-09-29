# Módulo — infraestrutura e desempenho

Começar somente leitura. Descobrir plataforma antes de escolher comandos.

## Baseline

- sistema/hypervisor/cloud;
- CPU, fila e throttling;
- memória disponível, swap e pressão;
- disco, latência, throughput, inodes e filas;
- rede, erros, drops, retransmissões, DNS/TLS;
- processos/serviços;
- containers/orquestração;
- logs e eventos;
- versões, suporte, quotas e limites;
- backup/restore e observabilidade.

Usar série de amostras para métricas instantâneas. Correlacionar sintoma → serviço → dependência → banco/fila/storage/rede → capacidade/defeito.

Não executar restart, prune, scale, delete, maintenance ou atualização durante diagnóstico sem confirmação específica.

## Seleção do coletor

Antes de coletar métricas, identificar o sistema operacional. Preferir o launcher `scripts/collect-system-audit.py` para execução local:

```text
Linux   → scripts/linux/collect-system-docker-audit.sh
macOS   → scripts/macos/collect-system-docker-audit.sh
Windows → scripts/windows/collect-system-docker-audit.ps1
```

Não tentar executar o coletor Linux no macOS ou Windows. No Windows, usar PowerShell nativo sem depender de WSL. O PostgreSQL pode ser auditado separadamente com `scripts/postgres/readonly-audit.sql` em qualquer sistema operacional.

Os coletores são somente leitura e devem tolerar ferramentas ausentes sem tentar instalá-las.
