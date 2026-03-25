# Carts

## Escopo
Documenta leitura e escrita simulada de carrinhos, incluindo paginacao, filtro por usuario e guardas de payload.

## Endpoints Cobertos
- `GET /carts`
- `GET /carts/{id}`
- `GET /carts/user/{userId}`
- `POST /carts/add`
- `PUT /carts/{id}`
- `PATCH /carts/{id}`
- `DELETE /carts/{id}`

## Fluxos Principais (Happy Path)
### CART-HP-01 - Listar carrinhos com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/carts` com `limit=5` e `skip=0`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `carts`, `total`, `limit`, `skip` e itens com `products`, `userId`, `totalProducts` e `totalQuantity`.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Listar Carrinhos Com Paginação Controlada`.

### CART-HP-02 - Buscar carrinho por ID
- Pre-condicoes: sessao HTTP criada; carrinho `id=1` presente na massa local.
- Passos: consultar `/carts/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `userId`, `totalProducts` e `totalQuantity` permanecem aderentes ao fixture.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Buscar Carrinho Específico`.

## Fluxos Alternativos
### CART-ALT-01 - Listar carrinhos de um usuario
- Pre-condicoes: sessao HTTP criada; usuario `33` com carrinhos conhecidos.
- Passos: consultar `/carts/user/33`; validar `200`; validar que todos os itens pertencem ao usuario.
- Pos-condicoes: colecao retornada contem apenas carrinhos do usuario informado.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Buscar Carrinhos Do Usuário`.

### CART-ALT-02 - Criar carrinho com multiplos produtos
- Pre-condicoes: sessao HTTP criada; `userId` valido; lista de produtos nao vazia.
- Passos: enviar `POST /carts/add` com dois produtos.
- Pos-condicoes: resposta retorna sucesso (`200` ou `201`) com `userId` e `totalProducts` coerentes.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Criar Carrinho Com Sucesso`.

### CART-ALT-03 - Atualizar carrinho completo
- Pre-condicoes: carrinho criado no contexto do teste; `cart_id` valido.
- Passos: enviar `PUT /carts/{id}` com nova composicao.
- Pos-condicoes: carrinho passa a refletir a nova lista de produtos.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Atualizar Carrinho Completo`.

### CART-ALT-04 - Atualizar carrinho parcialmente
- Pre-condicoes: carrinho criado no contexto do teste; `cart_id` valido.
- Passos: enviar `PATCH /carts/{id}` alterando apenas produtos.
- Pos-condicoes: resposta reflete a alteracao parcial.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Atualizar Carrinho Parcialmente`.

### CART-ALT-05 - Deletar carrinho
- Pre-condicoes: carrinho criado no contexto do teste; `cart_id` valido.
- Passos: enviar `DELETE /carts/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Deletar Carrinho E Validar`.

## Fluxos de Excecao
### CART-EX-01 - Carrinho nao encontrado
- Pre-condicoes: sessao HTTP criada; `cart_id` numerico inexistente.
- Passos: consultar `/carts/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Buscar Carrinho Inexistente`.

### CART-EX-02 - Payload sem produtos barrado na camada Resource
- Pre-condicoes: keyword `Montar Payload De Carrinho` utilizada pela suite.
- Passos: tentar montar carrinho sem itens.
- Pos-condicoes: a automacao falha antes do request; nenhum payload invalido e enviado.
- Teste mapeado: `tests/04_carts_tests.robot` -> `Criar Carrinho Sem Produtos Deve Falhar Na Camada Cliente`.
