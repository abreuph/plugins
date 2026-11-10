# 6. Problemas conhecidos

| Sintoma | Causa | Solução |
|---|---|---|
| `sshpass: command not found` | Não instalado | Usar `SSH_ASKPASS` temporário (ver SKILL.md) |
| `pull access denied for minio/minio` | Imagem oficial removida | Usar alternativa S3 (ver fase 4); testar com `docker manifest inspect` |
| `minio-init` falha com `connection refused` | A imagem sobe o servidor duas vezes e o healthcheck passa cedo | `until mc alias set ...; do sleep 2; done` |
| `.env.production.example` não aparece no `git status` | `.env.*` no `.gitignore` | Adicionar `!.env.production.example` |
| Porta 80/443 em uso ao subir Nginx em container | O Nginx do host já ocupa | Publicar só em `127.0.0.1:8081` e usar o proxy do host |
| App recusa iniciar em `production` | Validação exige PostgreSQL, S3 com criptografia, SMTP autenticado, HTTPS e CORS explícito | Ler a mensagem do log; usar `staging` até cumprir |
| `crontab -l` vazio após instalar | Instalação por pipe com `set -e` | Instalar via arquivo e conferir |
| Login SSH por senha continua funcionando | `50-cloud-init.conf` vence | Drop-in `00-hardening.conf` e conferir com `sshd -T` |
| 502/503 no site | Container web caído ou porta errada | `docker compose ps`, `logs web api`, conferir o `proxy_pass` |
| Build derruba o servidor | Pouca RAM | Swap de 2 GB; buildar com `COMPOSE_PARALLEL_LIMIT=1` |
| Cookies/login falham atrás de proxy | `X-Forwarded-Proto` ausente ou CORS sem HTTPS | Repassar `X-Forwarded-Proto https`; `PUBLIC_URL` e CORS com `https://` |
| Certbot falha | DNS ainda não propagou ou porta 80 bloqueada | `dig +short dominio`, liberar a 80 no ufw e no painel do provedor |
| Login já preenchido na tela | Credenciais demo fixas no front | Remover do código, reconstruir e reenviar |
| Heredoc quebra comando remoto/local | `EOF` aninhado no texto | Usar delimitadores distintos ou escrever o arquivo com a ferramenta de escrita |
