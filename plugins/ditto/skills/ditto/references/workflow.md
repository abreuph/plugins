# Fluxo de clonagem e reconciliação

## 1. Delimitar

Identifique por evidência:

- origem e destino;
- escopo funcional e entidades incluídas;
- se o objetivo é snapshot, reconciliação, fixture ou somente comparação;
- se o destino pode conter dados que precisam ser preservados;
- restrições de privacidade e mascaramento;
- critérios observáveis de sucesso.

Se a solicitação indicar claramente uma fonte de produção e um destino local/dev, prossiga considerando produção somente leitura. Pergunte apenas quando a identidade do destino, o escopo de sobrescrita ou o tratamento de dados sensíveis puder mudar materialmente o resultado.

## 2. Inventariar

Descubra antes de gravar:

- entidades persistidas e seus relacionamentos;
- configurações por escopo, dicionários, políticas e mapeamentos que alteram a interpretação dos registros;
- chaves naturais, IDs remotos e restrições de unicidade;
- ordem de dependências;
- dados já existentes no destino;
- campos calculados, caches e snapshots que podem ser regenerados;
- diferenças de schema ou versão entre os ambientes.

Compare por escopo e não apenas por tabela. Uma tela pode combinar cadastro local, integração externa, configurações interpretativas e valores derivados; copiar o HTML visível ou apenas as entidades principais não garante paridade funcional.

## 3. Planejar a escrita

Monte uma correspondência origem → destino para cada entidade:

- chave de correspondência;
- campos copiados;
- campos transformados ou mascarados;
- campos regenerados;
- dependências que devem existir primeiro;
- comportamento quando o registro já existe.

Use upsert quando houver chave estável e semântica inequívoca. Quando IDs precisarem mudar, mantenha um mapa explícito e aplique-o em todas as chaves estrangeiras. Não use nomes humanos como chave se puderem repetir ou mudar.

Antes de sobrescrever dados preexistentes, crie backup ou snapshot recuperável proporcional ao risco. Para bancos locais descartáveis e tabelas vazias, uma transação com validação pode ser suficiente.

## 4. Executar

- Grave na ordem de dependências e associe filhos somente depois que os pais estiverem resolvidos.
- Agrupe a operação em transação quando o datastore permitir.
- Torne a reexecução segura: o mesmo input deve convergir para o mesmo estado sem duplicar registros.
- Não remova registros excedentes por padrão. Trate limpeza destrutiva como operação separada.
- Interrompa se a escrita ocorrer no ambiente errado, se uma relação não puder ser resolvida ou se o resultado ficar ambíguo.

Scripts temporários devem ficar fora do produto ou ser removidos ao final. Se o usuário pedir seed/fixture versionado, transforme o utilitário em artefato mantível, sem credenciais e com entradas configuráveis.

## 5. Validar

Valide em camadas:

1. **Estrutural:** contagens, unicidade, nulos inesperados e integridade referencial.
2. **Semântica:** campos-chave, distribuições, totais e relações por entidade.
3. **Domínio:** indicadores, regras, estados derivados e warnings devem coincidir dentro da tolerância definida.
4. **Aplicativa:** carregamento da tela/API, estados de erro/vazio/sucesso e fluxos principais.

Não declare sucesso apenas porque o comando terminou. Compare os valores que o usuário realmente pretende testar. Registre divergências conhecidas, inclusive dados intencionalmente omitidos ou mascarados.

## 6. Encerrar

Remova artefatos temporários, preserve mudanças alheias no repositório e apresente o resumo operacional. Se a clonagem for recorrente, sugira converter o processo validado em seed, comando ou automação somente quando isso trouxer benefício concreto.
