# 1. Escolha e dimensionamento

## Hospedagem compartilhada não serve para aplicações com processo próprio
Apps Python, Node, Go, Java ou qualquer stack com Docker, banco próprio ou fila exigem **VPS/Cloud com acesso root**. Hospedagem compartilhada (cPanel, PHP) só serve a sites estáticos ou PHP.

## Levantar requisitos pelo projeto
Leia `compose*.yaml`, `Dockerfile`, `.env.example`, README e o arquivo de configuração da aplicação. Responda:
- Quais serviços ficam sempre rodando (web, API, banco, cache, storage de objetos, workers)?
- O app recusa subir em produção sem algo (PostgreSQL, S3, SMTP, HTTPS)? Procure validações em `config.py`/`settings`.
- Há jobs periódicos que precisam de cron?
- Onde ficam arquivos enviados pelos usuários?

## Dimensionamento (ponto de partida)
| Perfil | vCPU | RAM | Disco |
|---|---|---|---|
| App + PostgreSQL + storage S3 local, poucos usuários | 2 | 4 GB | 40 GB+ |
| Apenas front estático + API leve | 1 | 1-2 GB | 20 GB |
| Muitos usuários ou muitas fotos/arquivos | 4+ | 8 GB+ | 100 GB+ ou S3 gerenciado |
RAM abaixo de 4 GB para app + Postgres + storage instabiliza build e banco; compense com swap, mas não substitui memória.

## Escolha de provedor
| Critério | Orientação |
|---|---|
| Dados de clientes brasileiros (LGPD) | Prefira datacenter no Brasil (Locaweb, AWS São Paulo) |
| Suporte e cobrança em reais, nota fiscal | Locaweb e provedores nacionais |
| Storage e e-mail gerenciados, escala | AWS (S3, SES) |
| Menor custo por recurso | Hetzner, DigitalOcean, Vultr (datacenter fora do Brasil, mais latência) |
Não cite preços de memória; mande conferir na página do provedor.

## Sistema operacional
Ubuntu LTS limpo. Evite imagens com painel (cPanel, Plesk) que disputam as portas 80/443 e consomem RAM. Confirme IPv4 fixo e opção de backup/snapshot.

## Domínio
- Necessário para HTTPS próprio, remetente de e-mail (SPF/DKIM) e endereço amigável.
- Muitos provedores entregam um hostname já com certificado válido (ex.: `vpsNNNN.provedor.com.br`); dá para publicar sem domínio e trocar depois.
- Recomende um subdomínio para o app (`app.dominio.com.br`) com registro A para o IP.
