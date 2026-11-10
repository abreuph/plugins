# 2. Diagnóstico (somente leitura)

Rode primeiro e apresente o resumo ao usuário antes de propor mudanças.

```bash
lsb_release -ds; uname -r; nproc; free -h; df -h /
docker --version; docker compose version; docker ps -a
ss -tlnp                              # quem ocupa 80/443/22 e outras portas
ufw status verbose                    # firewall do SO
systemctl is-active nginx             # Nginx do host
ls /etc/nginx/sites-enabled /etc/nginx/conf.d
cat /etc/nginx/sites-enabled/*        # vhosts atuais, certificados
getent passwd | awk -F: '$3>=1000{print $1}'
which certbot fail2ban-client
curl -s ifconfig.me                   # IP público
```

## O que interpretar
- **Nginx do host já nas portas 80/443:** o app não deve publicar 80/443 em container; use o Nginx do host como proxy para `127.0.0.1:<porta>`.
- **Certificado Certbot em `/etc/letsencrypt/live/<host>`:** HTTPS já existe; reaproveite.
- **ufw ativo:** confira que 22, 80 e 443 estão liberadas; veja também firewall no painel do provedor.
- **Docker presente sem containers:** pronto para subir; não reinstale.
- **Memória visível menor que a contratada:** normal (kernel/reserva); planeje swap.
- Site de exemplo/placeholder (ex.: vhost genérico em `:3000`): é substituível, mas faça backup do arquivo antes.
