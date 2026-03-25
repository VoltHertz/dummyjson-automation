# Posts

## Escopo
Documenta leitura e escrita simulada de posts com filtros por usuario, tag, busca textual e guardas de payload.

## Endpoints Cobertos
- `GET /posts`
- `GET /posts/{id}`
- `GET /posts/user/{userId}`
- `GET /posts/tag/{tag}`
- `GET /posts/search?q={query}`
- `POST /posts/add`
- `PUT /posts/{id}`
- `PATCH /posts/{id}`
- `DELETE /posts/{id}`

## Fluxos Principais (Happy Path)
### POST-HP-01 - Listar posts com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/posts` com `limit=5` e `skip=5`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `posts`, `total`, `limit`, `skip` e itens com `title`, `body` e `userId`.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Listar Posts Com Paginação Controlada`.

### POST-HP-02 - Buscar post por ID
- Pre-condicoes: sessao HTTP criada; post `id=1` presente na massa local.
- Passos: consultar `/posts/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `title`, `body` e `userId` permanecem aderentes ao fixture.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Buscar Post Específico`.

## Fluxos Alternativos
### POST-ALT-01 - Filtrar posts por usuario
- Pre-condicoes: sessao HTTP criada; usuario `6` com posts conhecidos.
- Passos: consultar `/posts/user/6`; validar `200`; verificar que todos os itens pertencem ao usuario.
- Pos-condicoes: colecao retornada contem apenas posts do usuario.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Buscar Posts Por Usuário`.

### POST-ALT-02 - Filtrar posts por tag
- Pre-condicoes: sessao HTTP criada; tag `history` existente.
- Passos: consultar `/posts/tag/history`; validar `200`; verificar aderencia da tag.
- Pos-condicoes: todos os posts retornados contem a tag solicitada.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Buscar Posts Por Tag`.

### POST-ALT-03 - Buscar posts por termo textual
- Pre-condicoes: sessao HTTP criada; termo de busca nao vazio.
- Passos: consultar `/posts/search?q=mother`; validar `200`; verificar o termo em `title` ou `body`.
- Pos-condicoes: ao menos um post coerente com o termo e retornado.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Buscar Posts Por Busca`.

### POST-ALT-04 - Criar post
- Pre-condicoes: sessao HTTP criada; `title` valido; `userId` positivo.
- Passos: enviar `POST /posts/add`.
- Pos-condicoes: resposta contem `id`, `title`, `userId` e, quando enviado, `body`.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Adicionar Post Com Sucesso`.

### POST-ALT-05 - Atualizar post completo
- Pre-condicoes: post criado no contexto do teste.
- Passos: enviar `PUT /posts/{id}` com `title`, `userId` e `body`.
- Pos-condicoes: resposta reflete todos os campos atualizados.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Atualizar Post Completo`.

### POST-ALT-06 - Atualizar post parcialmente
- Pre-condicoes: post criado no contexto do teste.
- Passos: enviar `PATCH /posts/{id}` alterando `title`.
- Pos-condicoes: resposta reflete a alteracao parcial.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Atualizar Post Parcialmente`.

### POST-ALT-07 - Deletar post
- Pre-condicoes: post criado no contexto do teste.
- Passos: enviar `DELETE /posts/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Deletar Post E Validar`.

## Fluxos de Excecao
### POST-EX-01 - Busca textual sem resultado
- Pre-condicoes: sessao HTTP criada; termo inexistente informado.
- Passos: consultar `/posts/search` com termo sem correspondencia.
- Pos-condicoes: resposta `200` com `total=0` e `posts=[]`.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Buscar Posts Sem Resultado`.

### POST-EX-02 - Post nao encontrado
- Pre-condicoes: sessao HTTP criada; `post_id` numerico inexistente.
- Passos: consultar `/posts/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Buscar Post Inexistente`.

### POST-EX-03 - Criacao sem title barrada na camada Resource
- Pre-condicoes: suite utiliza `Adicionar Post`.
- Passos: tentar criar post com `title` vazio.
- Pos-condicoes: request nao e enviado por falha de validacao local.
- Teste mapeado: `tests/06_posts_tests.robot` -> `Criar Post Sem Título Deve Falhar Na Camada Cliente`.
