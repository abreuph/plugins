# 3. Acesso e segurança

Ordem importa. Peça confirmação do plano antes de executar.

## 1. Usuário de deploy e chave SSH

```bash
adduser --disabled-password --gecos '' deploy
usermod -aG sudo,docker deploy
echo 'deploy ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/90-deploy && chmod 440 /etc/sudoers.d/90-deploy
install -d -m 700 -o deploy -g deploy /home/deploy/.ssh
# colar a CHAVE PÚBLICA do usuário em /home/deploy/.ssh/authorized_keys (chmod 600, dono deploy)
```

Use uma chave existente em `~/.ssh/*.pub` (confirme qual com o usuário) ou gere uma nova com `ssh-keygen -t ed25519`. Nunca copie chave privada.

**Teste antes de seguir:**

```bash
ssh -o PasswordAuthentication=no -o BatchMode=yes deploy@HOST 'whoami; docker ps >/dev/null && echo docker-ok; sudo -n true && echo sudo-ok'
```

## 2. Desativar senha e root no SSH

Use um drop-in com prefixo `00-` (o primeiro valor vence; `50-cloud-init.conf` costuma habilitar senha). Conteúdo de `/etc/ssh/sshd_config.d/00-hardening.conf`:

```text
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
```

Valide e aplique:

```bash
sudo sshd -t && sudo systemctl reload ssh
sudo sshd -T | grep -E '^(permitrootlogin|passwordauthentication)'
```

Confira em outra sessão: o login por chave funciona e o login do root por senha retorna `Permission denied (publickey)`.

## 3. Firewall

```bash
sudo ufw allow OpenSSH && sudo ufw allow 80 && sudo ufw allow 443 && sudo ufw enable
```

Banco, storage e API ficam em rede Docker interna, sem porta publicada. Portas de app publicadas só em `127.0.0.1`.

## 4. fail2ban e atualizações automáticas

```bash
sudo apt update && sudo apt install -y fail2ban unattended-upgrades
```

## 5. Swap (servidores com 4 GB ou menos)

```bash
sudo fallocate -l 2G /swapfile && sudo chmod 600 /swapfile && sudo mkswap /swapfile && sudo swapon /swapfile
grep -q swapfile /etc/fstab || echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
swapon --show
```

## 6. Credenciais expostas

Se a senha do root passou por chat ou e-mail, peça a troca no painel do provedor, mesmo com o login por senha desativado.
