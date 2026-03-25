# Products

## Escopo
Documenta leitura e escrita simulada de produtos na DummyJSON. As operacoes de escrita sao simuladas pela API e tratadas na automacao via `products_resource` e `products_write_resource`.

## Endpoints Cobertos
- `GET /products`
- `GET /products/{id}`
- `GET /products/search?q={query}`
- `POST /products/add`
- `PUT /products/{id}`
- `PATCH /products/{id}`
- `DELETE /products/{id}`

## Fluxos Principais (Happy Path)
### PROD-HP-01 - Listar produtos com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/products` com `limit=5` e `skip=10`; validar `200`; validar estrutura da colecao.
- Pos-condicoes: resposta contem `products`, `total`, `limit`, `skip` e itens com `id`, `title`, `category` e `price`.
- Teste mapeado: `tests/02_products_tests.robot` -> `Listar Produtos Com Paginação Controlada`.

### PROD-HP-02 - Buscar produto por ID
- Pre-condicoes: sessao HTTP criada; produto `id=1` presente na massa local.
- Passos: consultar `/products/1`; validar `200`; comparar com o fixture local.
- Pos-condicoes: dados retornados permanecem aderentes a `data/products.json`.
- Teste mapeado: `tests/02_products_tests.robot` -> `Buscar Produto Específico`.

## Fluxos Alternativos
### PROD-ALT-01 - Pesquisar produto por termo textual
- Pre-condicoes: sessao HTTP criada; termo de busca nao vazio.
- Passos: consultar `/products/search?q=Essence`; validar `200`; verificar aderencia do termo em `title` ou `description`.
- Pos-condicoes: ao menos um item correspondente e retornado.
- Teste mapeado: `tests/02_products_tests.robot` -> `Pesquisar Produto Existente`.

### PROD-ALT-02 - Criar produto com payload minimo
- Pre-condicoes: sessao HTTP criada; `title` informado.
- Passos: enviar `POST /products/add`; validar sucesso (`200` ou `201`).
- Pos-condicoes: resposta contem `id` e `title` do novo produto.
- Teste mapeado: `tests/03_products_write_tests.robot` -> `Criar Produto Com Sucesso`.

### PROD-ALT-03 - Atualizar produto completo
- Pre-condicoes: produto criado no contexto do teste; `product_id` valido.
- Passos: enviar `PUT /products/{id}` com `title` e `price`; validar resposta.
- Pos-condicoes: campos atualizados sao refletidos na resposta.
- Teste mapeado: `tests/03_products_write_tests.robot` -> `Atualizar Produto Completo`.

### PROD-ALT-04 - Atualizar produto parcialmente
- Pre-condicoes: produto criado no contexto do teste; `product_id` valido.
- Passos: enviar `PATCH /products/{id}` alterando apenas `price`.
- Pos-condicoes: `price` e atualizado e `title` original e preservado.
- Teste mapeado: `tests/03_products_write_tests.robot` -> `Atualizar Produto Parcialmente`.

### PROD-ALT-05 - Deletar produto
- Pre-condicoes: produto criado no contexto do teste; `product_id` valido.
- Passos: enviar `DELETE /products/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/03_products_write_tests.robot` -> `Deletar Produto E Validar`.

## Fluxos de Excecao
### PROD-EX-01 - Busca sem resultado
- Pre-condicoes: sessao HTTP criada; termo inexistente informado.
- Passos: consultar `/products/search` com termo inexistente.
- Pos-condicoes: resposta `200` com `total=0` e `products=[]`.
- Teste mapeado: `tests/02_products_tests.robot` -> `Pesquisar Produto Inexistente`.

### PROD-EX-02 - Produto nao encontrado
- Pre-condicoes: sessao HTTP criada; `product_id` numerico inexistente.
- Passos: consultar `/products/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/02_products_tests.robot` -> `Buscar Produto Inexistente`.

### PROD-EX-03 - Identificador invalido barrado na camada Resource
- Pre-condicoes: suite utiliza keywords de Resource.
- Passos: chamar busca com `product_id` nao numerico.
- Pos-condicoes: a automacao falha antes do request com erro de validacao.
- Teste mapeado: `tests/02_products_tests.robot` -> `Buscar Produto Com ID Inválido Deve Falhar Na Camada Cliente`.

### PROD-EX-04 - Criacao sem title barrada na camada Resource
- Pre-condicoes: suite utiliza `Adicionar Produto`.
- Passos: tentar criar produto com `title` vazio.
- Pos-condicoes: payload invalido nao e enviado.
- Teste mapeado: `tests/03_products_write_tests.robot` -> `Criar Produto Sem Título Deve Falhar Na Camada Cliente`.

### PROD-EX-05 - Atualizacao com ID invalido barrada na camada Resource
- Pre-condicoes: keyword de escrita utilizada.
- Passos: tentar executar `PUT` com identificador invalido.
- Pos-condicoes: a chamada e interrompida por validacao local.
- Teste mapeado: `tests/03_products_write_tests.robot` -> `Atualizar Produto Com ID Inválido Deve Falhar Na Camada Cliente`.
