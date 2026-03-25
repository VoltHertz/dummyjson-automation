# Todos

## Escopo
Documenta leitura e escrita simulada de tarefas, incluindo item aleatorio, filtro por usuario e guardas de payload.

## Endpoints Cobertos
- `GET /todos`
- `GET /todos/{id}`
- `GET /todos/random`
- `GET /todos/user/{userId}`
- `POST /todos/add`
- `PUT /todos/{id}`
- `PATCH /todos/{id}`
- `DELETE /todos/{id}`

## Fluxos Principais (Happy Path)
### TODO-HP-01 - Listar tarefas com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/todos` com `limit=5` e `skip=5`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `todos`, `total`, `limit`, `skip` e itens com `todo`, `completed` e `userId`.
- Teste mapeado: `tests/08_todos_tests.robot` -> `Listar Todos Com Paginação Controlada`.

### TODO-HP-02 - Buscar tarefa por ID
- Pre-condicoes: sessao HTTP criada; todo `id=1` presente na massa local.
- Passos: consultar `/todos/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `todo`, `completed` e `userId` permanecem aderentes ao fixture.
- Teste mapeado: `tests/08_todos_tests.robot` -> `Buscar Todo Específico`.

## Fluxos Alternativos
### TODO-ALT-01 - Buscar item aleatorio
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/todos/random`; validar `200`.
- Pos-condicoes: resposta contem um item valido com os campos obrigatorios.
- Teste mapeado: `tests/08_todos_tests.robot` -> `Buscar Todo Aleatório`.

### TODO-ALT-02 - Filtrar tarefas por usuario
- Pre-condicoes: sessao HTTP criada; usuario `13` com tarefas conhecidas.
- Passos: consultar `/todos/user/13`; validar `200`; validar que todos os itens pertencem ao usuario.
- Pos-condicoes: a colecao retornada e coerente com o filtro por usuario.
- Teste mapeado: `tests/08_todos_tests.robot` -> `Buscar Todos Do Usuário`.

### TODO-ALT-03 - Criar todo
- Pre-condicoes: sessao HTTP criada; `todo` valido; `userId` positivo.
- Passos: enviar `POST /todos/add`.
- Pos-condicoes: resposta contem `id`, `todo` e `userId`.
- Teste mapeado: `tests/08_todos_write_tests.robot` -> `Criar Todo Com Sucesso`.

### TODO-ALT-04 - Atualizar todo completo
- Pre-condicoes: todo criado no contexto do teste.
- Passos: enviar `PUT /todos/{id}` com texto e `completed`.
- Pos-condicoes: resposta reflete o conteudo atualizado e o novo status.
- Teste mapeado: `tests/08_todos_write_tests.robot` -> `Atualizar Todo Completo`.

### TODO-ALT-05 - Atualizar apenas o status
- Pre-condicoes: todo criado no contexto do teste.
- Passos: enviar `PATCH /todos/{id}` com `completed=true`.
- Pos-condicoes: resposta reflete somente a alteracao parcial esperada.
- Teste mapeado: `tests/08_todos_write_tests.robot` -> `Atualizar Status Do Todo`.

### TODO-ALT-06 - Deletar todo
- Pre-condicoes: todo criado no contexto do teste.
- Passos: enviar `DELETE /todos/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/08_todos_write_tests.robot` -> `Deletar Todo E Validar`.

## Fluxos de Excecao
### TODO-EX-01 - Todo nao encontrado
- Pre-condicoes: sessao HTTP criada; `todo_id` numerico inexistente.
- Passos: consultar `/todos/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/08_todos_tests.robot` -> `Buscar Todo Inexistente`.

### TODO-EX-02 - Identificador invalido barrado na camada Resource
- Pre-condicoes: suite utiliza `Buscar Todo Por ID`.
- Passos: chamar a keyword com `todo_id` nao numerico.
- Pos-condicoes: request nao e enviado por falha de validacao local.
- Teste mapeado: `tests/08_todos_tests.robot` -> `Buscar Todo Com ID Inválido Deve Falhar Na Camada Cliente`.

### TODO-EX-03 - Payload sem texto barrado na camada Resource
- Pre-condicoes: suite utiliza `Adicionar Todo`.
- Passos: tentar criar tarefa com `todo` vazio.
- Pos-condicoes: payload invalido nao e enviado.
- Teste mapeado: `tests/08_todos_write_tests.robot` -> `Criar Todo Sem Texto Deve Falhar Na Camada Cliente`.
