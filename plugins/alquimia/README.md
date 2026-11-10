# Alquimia

Plugin de infraestrutura e operação de servidores com o subagente Edward e o fluxo Renkinjutsu.

## Capacidades

- escolha de provedor e dimensionamento de VPS ou cloud;
- diagnóstico de sistema, recursos, portas e serviços;
- acesso SSH, firewall, fail2ban, atualizações e swap;
- deploy com Docker Compose, Nginx e HTTPS;
- banco, storage S3, SMTP e criação segura do primeiro usuário;
- backups, cron, atualização, rollback e monitoramento;
- troubleshooting de falhas recorrentes de infraestrutura e aplicação.

## Uso

Use `$alquimia`, `/renkinjutsu` ou peça diretamente uma tarefa de servidor. Quando a plataforma oferece subagentes, a skill delega a execução ao Edward.

Qualquer alteração remota começa com diagnóstico somente leitura, seguida de plano e confirmação explícita.
