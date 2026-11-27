---
name: ditto
description: Clona, reconcilia ou transforma dados entre ambientes autorizados, como produção, staging, desenvolvimento local e testes, preservando relacionamentos e validando paridade. Use quando o usuário pedir para copiar, espelhar, popular, migrar, comparar ou atualizar dados entre origens e destinos; não use para migrações de schema sem transferência de dados.
---

# Ditto

Reproduza no destino o estado de dados solicitado, com fidelidade suficiente para o objetivo do usuário e sem transformar a fonte em alvo de escrita por acidente.

## Modos

Escolha apenas os modos necessários:

- **Inventário e diff:** descobrir entidades, volumes, dependências, dados derivados e lacunas do destino sem gravar.
- **Clone pontual:** copiar um snapshot ou escopo delimitado para um destino normalmente vazio ou descartável.
- **Reconciliação:** atualizar um destino existente por chaves estáveis, preservando o que estiver fora do escopo.
- **Seed ou fixture:** transformar o conjunto autorizado em artefato reproduzível quando o usuário pedir persistência no repositório.
- **Mascaramento:** remover ou substituir dados pessoais, segredos e identificadores antes de gravar em ambientes menos protegidos.
- **Validação:** provar paridade por contagens, relações, regras de domínio e comportamentos observáveis.
- **Rollback:** restaurar o estado anterior somente quando existir backup ou estratégia reversível preparada.

Para o fluxo completo, leia [references/workflow.md](references/workflow.md). Para escolher entre banco, API, CLI ou interface, e para lidar com IDs, dados derivados e anonimização, leia [references/strategies.md](references/strategies.md).

## Limites obrigatórios

- Trate a origem como **somente leitura**. Escrever nela exige um pedido separado e explícito; uma solicitação de clone nunca concede essa permissão.
- Confirme por evidência, antes da primeira gravação, qual conexão é a origem e qual é o destino. Não deduza ambiente apenas pelo hostname ou nome da variável.
- Nunca registre credenciais, tokens, cookies ou segredos em scripts, fixtures, logs, relatórios ou respostas.
- Não copie dados pessoais ou sigilosos para um ambiente menos protegido sem autorização específica e estratégia de mascaramento compatível.
- Não apague registros do destino para alcançar paridade sem autorização explícita. O padrão é criar ou atualizar apenas o escopo solicitado.
- Preserve dados preexistentes e alterações do usuário fora do escopo. Em repositórios, não deixe scripts temporários nem artefatos de exportação sem necessidade.
- Prefira execução idempotente e transacional. Se isso não for possível, prepare checkpoints e pare no primeiro resultado ambíguo.

## Resultado esperado

Ao concluir, informe de forma compacta:

- origem, destino e escopo efetivamente usados;
- quantidades criadas, atualizadas, ignoradas, mascaradas e com falha;
- transformações ou exclusões intencionais;
- validações executadas e divergências restantes;
- como reexecutar ou reverter, quando houver mecanismo preparado.
