# Documentação da API de Produtos (Referência Local)

## Endpoints

### GET /products
Retorna lista de produtos. Default: 30 itens.
- Params: `limit`, `skip`, `select`, `sortBy`, `order`.

### GET /products/{id}
Retorna um produto específico.

### GET /products/search?q={query}
Pesquisa produtos.

### POST /products/add
Simula a criação de um produto.
- Body: `{ title: '...' }`

### PUT/PATCH /products/{id}
Simula atualização.

### DELETE /products/{id}
Simula deleção. Retorna `isDeleted: true`.
