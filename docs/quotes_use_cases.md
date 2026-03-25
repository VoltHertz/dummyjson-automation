# Quotes

## Escopo
Documenta leitura de quotes na DummyJSON, incluindo paginacao, consulta individual e item aleatorio.

## Endpoints Cobertos
- `GET /quotes`
- `GET /quotes/{id}`
- `GET /quotes/random`

## Fluxos Principais (Happy Path)
### QUOTE-HP-01 - Listar quotes com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/quotes` com `limit=5` e `skip=10`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `quotes`, `total`, `limit`, `skip` e itens com `quote` e `author`.
- Teste mapeado: `tests/09_quotes_tests.robot` -> `Listar Quotes Com Paginação Controlada`.

### QUOTE-HP-02 - Buscar quote por ID
- Pre-condicoes: sessao HTTP criada; quote `id=1` presente na massa local.
- Passos: consultar `/quotes/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `quote` e `author` permanecem aderentes ao fixture.
- Teste mapeado: `tests/09_quotes_tests.robot` -> `Buscar Quote Específica`.

## Fluxos Alternativos
### QUOTE-ALT-01 - Buscar quote aleatoria
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/quotes/random`; validar `200`.
- Pos-condicoes: resposta retorna uma quote valida com `id`, `quote` e `author`.
- Teste mapeado: `tests/09_quotes_tests.robot` -> `Buscar Quote Aleatória`.

## Fluxos de Excecao
### QUOTE-EX-01 - Quote nao encontrada
- Pre-condicoes: sessao HTTP criada; `quote_id` numerico inexistente.
- Passos: consultar `/quotes/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/09_quotes_tests.robot` -> `Buscar Quote Inexistente`.

### QUOTE-EX-02 - Identificador invalido barrado na camada Resource
- Pre-condicoes: suite utiliza `Buscar Quote Por ID`.
- Passos: chamar a keyword com `quote_id` nao numerico.
- Pos-condicoes: request nao e enviado por falha de validacao local.
- Teste mapeado: `tests/09_quotes_tests.robot` -> `Buscar Quote Com ID Inválido Deve Falhar Na Camada Cliente`.
