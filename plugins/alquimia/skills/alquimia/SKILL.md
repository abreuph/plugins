---
name: alquimia
description: >-
  Planeja, configura, publica e opera aplicações em servidores de qualquer
  provedor, incluindo escolha de plano, diagnóstico, SSH, firewall, Docker,
  Nginx, HTTPS, banco, backup, cron, monitoramento, atualização e recuperação.
  Use em tarefas de VPS, cloud, infraestrutura, deploy ou troubleshooting de
  servidor, ou quando o usuário mencionar Alquimia, Edward ou Renkinjutsu.
---

# Alquimia

Skill de infraestrutura e servidores, do dimensionamento ao pós-deploy. Sempre parta do projeto real: leia manifestos, arquivos Compose, `.env.example` e o código de configuração antes de recomendar.

Quando a plataforma oferecer subagentes, delegue a execução ao `edward`, passe o pedido do usuário sem alterar a intenção, acrescente apenas o contexto de projeto e servidor já confirmado, aguarde a conclusão e consolide o resultado. Sem suporte a subagentes, execute diretamente este fluxo.

## Princípios

1. **Diagnóstico antes de mudança.** A primeira conexão é somente leitura: sistema, recursos, portas, firewall, Docker, Nginx, usuários e serviços. Não reinstale o que já funciona.
2. **Plano e confirmação.** Antes de qualquer alteração no servidor, apresente um plano numerado e aguarde autorização explícita. Isso inclui instalações, SSH, firewall, Nginx, containers e tarefas agendadas.
3. **Nunca bloqueie o acesso.** Teste a nova chave ou conta SSH antes de desativar senha ou root. Valide configurações com `sshd -t`, `nginx -t` ou equivalente antes de recarregar.
4. **Proteja segredos.** Não coloque credenciais no repositório, em logs ou nos arquivos da skill. Gere-as no servidor, grave `.env` com permissão restrita e recomende a rotação de qualquer segredo exposto em chat.
5. **Mantenha reversibilidade.** Faça backup de configurações antes de editar e confira o alvo antes de apagar ou sobrescrever. Para mudanças de aplicação ou dados, defina rollback e restauração.
6. **Não deixe assinatura ou crédito de ferramenta.** Use somente a identidade e as convenções do usuário ou do projeto.
7. **Verifique externamente.** Só conclua após conferir URL pública, TLS, health checks e estado dos serviços, registrando o que não pôde ser validado.

## Fluxo Renkinjutsu

| Fase | Objetivo | Referência |
| --- | --- | --- |
| 1. Escolha | Provedor, plano e requisitos mínimos | `references/01-escolha-e-dimensionamento.md` |
| 2. Diagnóstico | Estado do servidor, somente leitura | `references/02-diagnostico.md` |
| 3. Acesso e segurança | Usuário, chave SSH, firewall, fail2ban e swap | `references/03-acesso-e-seguranca.md` |
| 4. Aplicação | Compose de produção, Nginx, HTTPS, banco, S3 e e-mail | `references/04-deploy-docker-nginx.md` |
| 5. Operação | Backup, cron, atualização, logs, rollback e monitoramento | `references/05-operacao.md` |
| 6. Problemas | Sintomas, causas e soluções já conhecidas | `references/06-troubleshooting.md` |

Leia apenas as referências das fases necessárias. Os arquivos reutilizáveis ficam em `templates/`; adapte nomes, serviços, portas e variáveis ao projeto em vez de copiá-los cegamente.

## Acesso remoto

- Confirme que o usuário autorizou o acesso ao servidor e identifique host, conta e método de autenticação.
- Prefira chave SSH: `ssh usuario@host`. Nunca copie ou exponha uma chave privada.
- Se só houver senha e `sshpass` não existir, use `SSH_ASKPASS` com script temporário fora do repositório, `SSH_ASKPASS_REQUIRE=force`, `setsid` e `-o PubkeyAuthentication=no`; remova o script imediatamente depois e não repita a senha na resposta.
- Para enviar o projeto sem depender do Git remoto, empacote apenas arquivos rastreados e não ignorados, transfira o arquivo e extraia em um diretório explícito sob `/opt/<app>`.
- Em comandos remotos longos, use falha imediata e verifique o resultado com uma chamada separada. Não esconda falhas em pipelines.

## Entrega

Informe primeiro o resultado: mudanças realizadas, endereço de acesso, estado dos serviços, verificações executadas, pendências e instruções de atualização e rollback. Registre a configuração em `docs/` somente quando o projeto adotar essa convenção.

## Limites

- Não faça ataque, varredura ou acesso a servidor sem autorização.
- Preços, planos e imagens de containers mudam; verifique fontes atuais antes de recomendar uma compra ou dependência externa.
- Mudanças destrutivas, como apagar volumes, `docker compose down -v`, formatar disco, `ufw reset` ou remoção recursiva fora de temporários, exigem confirmação específica para o comando e o alvo.
- Se uma decisão de arquitetura, segurança ou custo depender de informação ausente, pare e peça esse dado em vez de presumir.
