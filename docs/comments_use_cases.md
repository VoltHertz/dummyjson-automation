# Comments

## Escopo
Documenta leitura e escrita simulada de comentarios, incluindo listagem global, filtro por post e validacao de payload.

## Endpoints Cobertos
- `GET /comments`
- `GET /comments/post/{postId}`
- `GET /comments/{id}`
- `POST /comments/add`
- `PUT /comments/{id}`
- `PATCH /comments/{id}`
- `DELETE /comments/{id}`

## Fluxos Principais (Happy Path)
### COMM-HP-01 - Listar comentarios com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/comments` com `limit=5` e `skip=0`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `comments`, `total`, `limit`, `skip` e itens com `body`, `postId` e `user`.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Listar Comentários Com Paginação Controlada`.

### COMM-HP-02 - Buscar comentario por ID
- Pre-condicoes: sessao HTTP criada; comentario `id=1` presente na massa local.
- Passos: consultar `/comments/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `body`, `postId` e `user.id` permanecem aderentes ao fixture.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Buscar Comentário Específico`.

## Fluxos Alternativos
### COMM-ALT-01 - Listar comentarios de um post
- Pre-condicoes: sessao HTTP criada; post `1` com comentarios conhecidos.
- Passos: consultar `/comments/post/1`; validar `200`; verificar que todos os comentarios pertencem ao post.
- Pos-condicoes: colecao retornada contem apenas comentarios do post informado.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Listar Comentários Por Post Com Sucesso`.

### COMM-ALT-02 - Criar comentario
- Pre-condicoes: sessao HTTP criada; `body`, `postId` e `userId` validos.
- Passos: enviar `POST /comments/add`.
- Pos-condicoes: resposta contem `id`, `body` e `postId`.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Adicionar Comentário Com Sucesso`.

### COMM-ALT-03 - Atualizar comentario completo
- Pre-condicoes: comentario criado no contexto do teste.
- Passos: enviar `PUT /comments/{id}` com `body` e `postId`.
- Pos-condicoes: resposta reflete a atualizacao completa.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Atualizar Comentário Completo`.

### COMM-ALT-04 - Atualizar comentario parcialmente
- Pre-condicoes: comentario criado no contexto do teste.
- Passos: enviar `PATCH /comments/{id}` alterando `body`.
- Pos-condicoes: resposta reflete a alteracao parcial.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Atualizar Comentário Parcialmente`.

### COMM-ALT-05 - Deletar comentario
- Pre-condicoes: comentario criado no contexto do teste.
- Passos: enviar `DELETE /comments/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Deletar Comentário E Validar`.

## Fluxos de Excecao
### COMM-EX-01 - Comentario nao encontrado
- Pre-condicoes: sessao HTTP criada; `comment_id` numerico inexistente.
- Passos: consultar `/comments/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Buscar Comentário Inexistente`.

### COMM-EX-02 - Payload sem body barrado na camada Resource
- Pre-condicoes: suite utiliza `Adicionar Comentário`.
- Passos: tentar criar comentario com `body` vazio.
- Pos-condicoes: request nao e enviado; a validacao falha localmente.
- Teste mapeado: `tests/07_comments_tests.robot` -> `Criar Comentário Sem Body Deve Falhar Na Camada Cliente`.
