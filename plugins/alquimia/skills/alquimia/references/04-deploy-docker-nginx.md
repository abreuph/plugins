# 4. Deploy com Docker, Nginx do host e HTTPS

## Arquitetura recomendada

```text
Internet -> Nginx do host (80/443, Let's Encrypt) -> 127.0.0.1:8081 -> container web (HTTP)
                                                                     -> api -> postgres / storage S3 (rede interna)
```

O Nginx do host termina o TLS; o container `web` serve HTTP puro em localhost. Banco e storage ficam em rede `internal: true`.

## Passos

1. **Ler o projeto:** o que a aplicação exige em produção (validações de config). Se exigir SMTP ou S3 criptografado que ainda não existem, suba em `staging` com e-mail em arquivo e registre como pendência; só passe a `production` quando os requisitos estiverem prontos.
2. **Arquivos de produção** no repositório: `compose.prod.yaml`, `nginx.prod.conf` do container web, `.env.production.example`, `deploy/backup.sh`. Modelos em `templates/`. Garanta que o `.gitignore` não oculte o `.env.production.example` (se houver `.env.*`, acrescente `!.env.production.example`).
3. **Enviar o código** para `/opt/<app>` (tar via `git ls-files -co --exclude-standard`).
4. **Criar `.env`** a partir do exemplo, com segredos gerados no servidor e `chmod 600`.
5. **Subir:** `docker compose -f compose.prod.yaml up -d --build`; acompanhe `ps -a` e `logs migrate api`.
6. **Nginx do host:** backup do vhost, apontar o upstream para `127.0.0.1:8081`, ajustar `client_max_body_size`, rodar `nginx -t` e `systemctl reload nginx`.
7. **HTTPS:** se o hostname já tem certificado, reaproveite. Com domínio novo: aponte o DNS (registro A), aguarde a propagação e rode `sudo certbot --nginx -d app.dominio.com.br`.
8. **Verificar de fora:**

```bash
curl -s -o /dev/null -w '%{http_code}\n' https://HOST/
curl -s https://HOST/health
curl -s https://HOST/api/health/ready
```

## Armazenamento de objetos (S3)

- O MinIO **não publica mais imagens oficiais** no Docker Hub nem no Quay. Opções: `bitnamilegacy/minio` (congelada, sem patches; manter só em rede interna e anotar como dívida técnica), SeaweedFS, Garage, RustFS, ou S3 gerenciado (AWS, Backblaze, Wasabi). Antes de decidir, teste com `docker manifest inspect <imagem>` no servidor.
- Se a imagem inicia o servidor duas vezes no setup (Bitnami), o healthcheck pode passar cedo: faça o job de criação do bucket tentar em laço (`until mc alias set ...; do sleep 2; done`).
- Se a aplicação exigir criptografia no servidor (SSE) em produção, o MinIO exige KMS; um S3 real resolve.

## E-mail

SMTP autenticado (caixa do provedor, SES, Brevo etc.) com SPF e DKIM no domínio do remetente. Sem isso, e-mails de recuperação de senha caem em spam. Mailpit serve só para desenvolvimento local, nunca para produção.

## Primeiro usuário

Não rode seed com dados fictícios em produção. Crie o administrador por um comando idempotente próprio, que leia login e senha de variáveis de ambiente (`APP_ADMIN_LOGIN`, `APP_ADMIN_PASSWORD`) e rode como serviço de uma execução (`restart: "no"`) a cada `up`, depois das migrações, sem alterar quem já existe. Assim, um servidor novo já nasce com o administrador e a senha fica só no `.env` do servidor, nunca no Git. Não reutilize a senha do seed demonstrativo; se o usuário insistir, avise do risco e peça a troca após o primeiro acesso. Verifique se o front não traz credenciais pré-preenchidas (por exemplo `grep -rn "useState('.*@" src`) nem senha padrão no bundle.
