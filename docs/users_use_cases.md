# Users

## Escopo
Documenta leitura e escrita simulada de usuarios, incluindo pesquisa textual e validacao defensiva de payload.

## Endpoints Cobertos
- `GET /users`
- `GET /users/{id}`
- `GET /users/search?q={query}`
- `POST /users/add`
- `PUT /users/{id}`
- `PATCH /users/{id}`
- `DELETE /users/{id}`

## Fluxos Principais (Happy Path)
### USER-HP-01 - Listar usuarios com paginacao controlada
- Pre-condicoes: sessao HTTP criada.
- Passos: consultar `/users` com `limit=5` e `skip=5`; validar `200`; validar estrutura.
- Pos-condicoes: resposta contem `users`, `total`, `limit`, `skip` e campos basicos do usuario.
- Teste mapeado: `tests/05_users_tests.robot` -> `Listar Usuários Com Paginação Controlada`.

### USER-HP-02 - Buscar usuario por ID
- Pre-condicoes: sessao HTTP criada; usuario `id=1` presente na massa local.
- Passos: consultar `/users/1`; validar `200`; comparar com fixture local.
- Pos-condicoes: `firstName`, `lastName`, `email` e `username` aderentes ao fixture.
- Teste mapeado: `tests/05_users_tests.robot` -> `Buscar Usuário Específico`.

## Fluxos Alternativos
### USER-ALT-01 - Pesquisar usuario por termo textual
- Pre-condicoes: sessao HTTP criada; termo nao vazio.
- Passos: consultar `/users/search?q=emily`; validar `200`; verificar o termo em nome, username ou email.
- Pos-condicoes: ao menos um usuario aderente ao termo e retornado.
- Teste mapeado: `tests/05_users_tests.robot` -> `Pesquisar Usuário Existente`.

### USER-ALT-02 - Criar usuario
- Pre-condicoes: sessao HTTP criada; `firstName` e `lastName` validos; email em formato valido.
- Passos: enviar `POST /users/add`.
- Pos-condicoes: resposta contem `id`, `firstName` e `lastName` do novo usuario.
- Teste mapeado: `tests/05_users_tests.robot` -> `Criar Usuário Com Sucesso`.

### USER-ALT-03 - Atualizar usuario completo
- Pre-condicoes: usuario criado no contexto do teste.
- Passos: enviar `PUT /users/{id}` com nome, idade e email.
- Pos-condicoes: resposta reflete todos os campos atualizados.
- Teste mapeado: `tests/05_users_tests.robot` -> `Atualizar Usuário Completo`.

### USER-ALT-04 - Atualizar usuario parcialmente
- Pre-condicoes: usuario criado no contexto do teste.
- Passos: enviar `PATCH /users/{id}` alterando apenas `age`.
- Pos-condicoes: `age` e atualizado mantendo a identidade do usuario criado.
- Teste mapeado: `tests/05_users_tests.robot` -> `Atualizar Usuário Parcialmente`.

### USER-ALT-05 - Deletar usuario
- Pre-condicoes: usuario criado no contexto do teste.
- Passos: enviar `DELETE /users/{id}`.
- Pos-condicoes: resposta contem `isDeleted=true`.
- Teste mapeado: `tests/05_users_tests.robot` -> `Deletar Usuário E Validar`.

## Fluxos de Excecao
### USER-EX-01 - Pesquisa sem resultado
- Pre-condicoes: sessao HTTP criada; termo inexistente informado.
- Passos: consultar `/users/search` com termo sem correspondencia.
- Pos-condicoes: resposta `200` com `total=0` e `users=[]`.
- Teste mapeado: `tests/05_users_tests.robot` -> `Pesquisar Usuário Inexistente`.

### USER-EX-02 - Usuario nao encontrado
- Pre-condicoes: sessao HTTP criada; `user_id` numerico inexistente.
- Passos: consultar `/users/999999`.
- Pos-condicoes: resposta `404` com mensagem de nao encontrado.
- Teste mapeado: `tests/05_users_tests.robot` -> `Buscar Usuário Inexistente`.

### USER-EX-03 - Email invalido barrado na camada Resource
- Pre-condicoes: suite utiliza `Adicionar Usuário`.
- Passos: tentar criar usuario com email fora do formato esperado.
- Pos-condicoes: a validacao falha antes do request HTTP.
- Teste mapeado: `tests/05_users_tests.robot` -> `Criar Usuário Com Email Inválido Deve Falhar Na Camada Cliente`.
