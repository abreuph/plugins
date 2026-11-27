# Estratégias de transferência

## Escolha do canal

Use o canal que preserve melhor as invariantes do escopo autorizado:

1. **Backup/restore nativo:** adequado para cópia integral entre instâncias compatíveis e isoladas. Evite quando o destino contém dados que precisam coexistir.
2. **API, CLI ou casos de uso da aplicação:** preferível quando validações, eventos e invariantes dependem da camada de domínio.
3. **ORM ou SQL direto:** útil para destinos locais, grandes volumes ou dados sem endpoint, desde que schema, chaves e efeitos derivados sejam compreendidos.
4. **Interface gráfica:** use quando for o único canal autorizado ou quando a interação visual fizer parte da validação; evite para operações repetitivas se houver caminho determinístico.

Uma mesma clonagem pode combinar canais: ler a fonte pela interface autenticada, comparar o destino pelo banco e validar o resultado pelo caso de uso da aplicação.

## Dados persistidos e derivados

Classifique cada dado:

- **Autoritativo:** deve ser copiado ou reconstruído fielmente.
- **Referência externa:** preserve o identificador apenas se o destino puder resolver a mesma origem; caso contrário, crie representação local coerente.
- **Derivado:** regenere a partir das fontes autoritativas quando possível.
- **Cache/snapshot:** copie somente se necessário para operação offline ou se a regeneração não estiver disponível.
- **Efêmero:** normalmente omita sessões, locks, filas em andamento e telemetria.

Quando a origem exibir valores derivados, valide que o destino chega aos mesmos resultados a partir dos dados base. Não grave percentuais, totais ou estados calculados como substituto para entidades ausentes.

## IDs e relacionamentos

- Preserve IDs quando eles forem estáveis, não secretos e compatíveis com o destino.
- Gere IDs determinísticos ou mantenha mapa origem → destino quando houver colisão.
- Reconcilie por chaves naturais somente quando a unicidade estiver garantida.
- Verifique relacionamentos opcionais, órfãos, self-references e hierarquias antes de concluir.
- Para integrações, diferencie ID local, ID remoto e chave de negócio.

## Privacidade e mascaramento

O mascaramento precisa preservar as propriedades relevantes ao teste:

- unicidade e formato;
- relações entre registros;
- domínio de valores e distribuição aproximada quando necessário;
- datas relativas e estados de negócio;
- determinismo entre reexecuções.

Prefira pseudônimos determinísticos com salt configurado fora do repositório. Remova segredos em vez de mascará-los. Não copie senhas, tokens, chaves, cookies, documentos pessoais ou dados financeiros/saúde sem necessidade e autorização inequívocas.

## Compatibilidade

Quando os schemas divergirem:

- identifique renomes, campos obrigatórios novos, enums e mudanças de tipo;
- aplique transformação explícita e testável;
- não descarte silenciosamente dados que alterem comportamento;
- bloqueie a execução se a transformação não puder preservar as invariantes relevantes.

## Reconciliação recorrente

Para atualizações repetidas, registre cursor ou timestamp confiável somente quando a origem oferecer ordenação estável. Caso contrário, use snapshot completo do escopo e diff por chave. Trate exclusões separadamente: ausência na origem pode significar filtro, permissão, falha parcial ou exclusão real.
