# Módulo — segurança

Fazer revisão defensiva e baseada em evidências.

## Verificar

- autenticação e autorização;
- validação de entrada/saída;
- injeção e execução indevida;
- exposição de segredos;
- permissões excessivas;
- armazenamento/transporte de dados sensíveis;
- CORS/CSRF/sessão/cookies quando aplicável;
- upload e path traversal;
- SSRF e chamadas externas;
- dependências vulneráveis quando houver evidência atual;
- logs com dados sensíveis;
- defaults inseguros;
- separação de ambientes.

Nunca imprimir valor de segredo. Distinguir vulnerabilidade confirmada, configuração arriscada e hipótese que precisa de teste adicional.
