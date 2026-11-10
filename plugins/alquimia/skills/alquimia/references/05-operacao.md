# 5. Operação

## Backup

- Banco: `templates/backup.sh` (pg_dump + gzip, retenção de 14 dias) via cron às 3h.
- Objetos e evidências: volume do storage ou bucket; faça cópia periódica.
- **Backup só no mesmo servidor não protege contra a perda do servidor.** Recomende cópia externa (outro bucket, rclone, snapshot do provedor).
- Teste a restauração em ambiente de teste: `gunzip -c backup.sql.gz | docker compose exec -T postgres psql -U <user> <db>`.

## Cron

Instale por arquivo, nunca por pipe com `set -e`, e confira em seguida. Conteúdo de `/tmp/cron.txt`:

```text
0 3 * * * /opt/APP/deploy/backup.sh >> /opt/backups/backup.log 2>&1
*/15 * * * * cd /opt/APP && docker compose -f compose.prod.yaml run --rm JOB >> /opt/backups/jobs.log 2>&1
```

```bash
crontab /tmp/cron.txt && rm /tmp/cron.txt && crontab -l
```

## Atualizar a aplicação

No computador local, enviar o código:

```bash
git ls-files -co --exclude-standard -z | tar --null -T - -czf /tmp/app.tgz
scp /tmp/app.tgz deploy@HOST:/tmp/
```

No servidor:

```bash
cd /opt/APP && tar -xzf /tmp/app.tgz && rm /tmp/app.tgz
docker compose -f compose.prod.yaml up -d --build
docker compose -f compose.prod.yaml ps -a
```

Rode o backup antes de atualizar quando houver migração. O `.env` não é sobrescrito, porque não vai no tar.

## Rollback

Versione no Git, volte o código ao commit anterior, reenvie e reconstrua. Para migração irreversível, restaure o dump anterior.

## Logs e saúde

```bash
docker compose -f compose.prod.yaml ps -a
docker compose -f compose.prod.yaml logs --tail=100 api
sudo tail -n 50 /var/log/nginx/error.log
df -h /; free -h; docker system df
```

Limpeza segura: `docker image prune -f`. Evite `docker system prune -a --volumes` (apaga dados).

## Monitoramento mínimo

Health check externo (UptimeRobot ou similar) em `/health`, alerta de disco acima de 80% e renovação do certificado verificada com `sudo certbot renew --dry-run`.

## Checklist de produção

- [ ] Acesso por chave, sem senha nem root
- [ ] Firewall ativo, só 22/80/443
- [ ] HTTPS válido e redirecionamento de HTTP
- [ ] `.env` com `chmod 600`, fora do Git
- [ ] Ambiente em `production` com SMTP, S3 e cookies seguros
- [ ] Backup diário testado e cópia externa
- [ ] Cron dos jobs instalado
- [ ] Sem credenciais de demonstração no front nem usuários seed
- [ ] Documentado: IP, URL, usuário, como atualizar e pendências
