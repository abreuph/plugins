# Módulo — qualidade, bugs e riscos

## Procurar

- caminhos sem tratamento de erro;
- nulos, limites e entradas inesperadas;
- duplicidade e reprocessamento;
- concorrência/race conditions;
- estado parcial;
- retry sem idempotência;
- timeout/circuit breaker ausentes ou incoerentes;
- acoplamento excessivo;
- comportamento divergente entre ambientes;
- logs insuficientes ou ruidosos;
- código morto e caminhos legados conflitantes.

Para cada achado, registrar evidência, cenário de falha, impacto, probabilidade quando inferível, correção e forma de validação.
