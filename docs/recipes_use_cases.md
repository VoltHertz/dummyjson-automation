# Recipes

## Escopo
Documenta leitura e escrita simulada de recipes, incluindo filtros por busca, tag, meal type e guardas de payload.

## Endpoints Cobertos
- `GET /recipes`
- `GET /recipes/{id}`
- `GET /recipes/search?q={query}`
- `GET /recipes/tag/{tag}`
- `GET /recipes/meal-type/{mealType}`
- `POST /recipes/add`
- `PUT /recipes/{id}`
- `PATCH /recipes/{id}`
- `DELETE /recipes/{id}`

## Fluxos Principais (Happy Path)
### RECIPE-HP-01 - Listar recipes com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/recipes` com `limit=5` e `skip=5`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `recipes`, `total`, `limit`, `skip` e itens com `name`, `cuisine` e `difficulty`.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Listar Recipes Com Paginação Controlada`.

### RECIPE-HP-02 - Buscar recipe por ID
- Pre-condicoes: sessao HTTP criada; recipe `id=1` presente na massa local.
- Passos: consultar `/recipes/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `name`, `cuisine` e `difficulty` permanecem aderentes ao fixture.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipe Específica`.

## Fluxos Alternativos
### RECIPE-ALT-01 - Buscar recipes por termo textual
- Pre-condicoes: sessao HTTP criada; termo nao vazio.
- Passos: consultar `/recipes/search?q=Pizza`; validar `200`; verificar aderencia em `name` ou `cuisine`.
- Pos-condicoes: ao menos uma recipe coerente com o termo e retornada.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipes Por Busca`.

### RECIPE-ALT-02 - Filtrar recipes por tag
- Pre-condicoes: sessao HTTP criada; tag `Italian` existente.
- Passos: consultar `/recipes/tag/Italian`; validar `200`; verificar aderencia da tag.
- Pos-condicoes: todos os itens retornados contem a tag solicitada.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipes Por Tag`.

### RECIPE-ALT-03 - Filtrar recipes por meal type
- Pre-condicoes: sessao HTTP criada; meal type `Dinner` existente.
- Passos: consultar `/recipes/meal-type/Dinner`; validar `200`; verificar aderencia de `mealType`.
- Pos-condicoes: todos os itens retornados contem o meal type solicitado.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipes Por Meal`.

### RECIPE-ALT-04 - Criar recipe
- Pre-condicoes: sessao HTTP criada; `name` valido.
- Passos: enviar `POST /recipes/add`.
- Pos-condicoes: resposta contem `id` e `name`.
- Teste mapeado: `tests/10_recipes_write_tests.robot` -> `Adicionar Recipe Com Sucesso`.

### RECIPE-ALT-05 - Atualizar recipe parcialmente
- Pre-condicoes: recipe criada no contexto do teste.
- Passos: enviar `PATCH /recipes/{id}` alterando `name`.
- Pos-condicoes: resposta reflete a alteracao parcial.
- Teste mapeado: `tests/10_recipes_write_tests.robot` -> `Atualizar Recipe Parcialmente`.

### RECIPE-ALT-06 - Atualizar recipe completa
- Pre-condicoes: recipe criada no contexto do teste.
- Passos: enviar `PUT /recipes/{id}` com `name` e `difficulty`.
- Pos-condicoes: resposta reflete os campos atualizados.
- Teste mapeado: `tests/10_recipes_write_tests.robot` -> `Atualizar Recipe Completo`.

### RECIPE-ALT-07 - Deletar recipe
- Pre-condicoes: recipe criada no contexto do teste.
- Passos: enviar `DELETE /recipes/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/10_recipes_write_tests.robot` -> `Deletar Recipe E Validar`.

## Fluxos de Excecao
### RECIPE-EX-01 - Busca textual sem resultado
- Pre-condicoes: sessao HTTP criada; termo inexistente informado.
- Passos: consultar `/recipes/search` com termo sem correspondencia.
- Pos-condicoes: resposta `200` com `total=0` e `recipes=[]`.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipes Sem Resultado`.

### RECIPE-EX-02 - Recipe nao encontrada
- Pre-condicoes: sessao HTTP criada; `recipe_id` numerico inexistente.
- Passos: consultar `/recipes/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipe Inexistente`.

### RECIPE-EX-03 - Identificador invalido barrado na camada Resource
- Pre-condicoes: suite utiliza `Buscar Recipe Por ID`.
- Passos: chamar a keyword com `recipe_id` nao numerico.
- Pos-condicoes: request nao e enviado por validacao local.
- Teste mapeado: `tests/10_recipes_tests.robot` -> `Buscar Recipe Com ID Inválido Deve Falhar Na Camada Cliente`.

### RECIPE-EX-04 - Payload sem name barrado na camada Resource
- Pre-condicoes: suite utiliza `Adicionar Recipe`.
- Passos: tentar criar recipe com `name` vazio.
- Pos-condicoes: payload invalido nao e enviado.
- Teste mapeado: `tests/10_recipes_write_tests.robot` -> `Criar Recipe Sem Nome Deve Falhar Na Camada Cliente`.
