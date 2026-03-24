# Posts

## Descrição Geral
Documenta a funcionalidade de posts da DummyJSON, cobrindo leitura por lista, busca por ID, filtros por usuário e tag, pesquisa textual e operações simuladas de CRUD.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| POST-01 | Positivo | Listar posts | Sessão HTTP criada | Retorna `200` com coleção paginada de posts | `tests/06_posts_tests.robot` -> `Listar Posts Com Sucesso` | Coberto |
| POST-02 | Positivo | Buscar post por ID | Sessão HTTP criada e post existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/06_posts_tests.robot` -> `Buscar Post Específico` | Coberto |
| POST-03 | Positivo | Buscar posts por usuário | Sessão HTTP criada | Retorna `200` com coleção de posts do usuário | `tests/06_posts_tests.robot` -> `Buscar Posts Por Usuário` | Coberto |
| POST-04 | Positivo | Buscar posts por tag | Sessão HTTP criada | Retorna `200` com coleção de posts filtrados por tag | `tests/06_posts_tests.robot` -> `Buscar Posts Por Tag` | Coberto |
| POST-05 | Positivo | Pesquisar posts por texto | Sessão HTTP criada | Retorna `200` com posts coerentes com o termo pesquisado | `tests/06_posts_tests.robot` -> `Buscar Posts Por Busca` | Coberto |
| POST-06 | Negativo | Pesquisar posts sem resultado | Sessão HTTP criada | Retorna `200` com coleção vazia e `total=0` | `tests/06_posts_tests.robot` -> `Buscar Posts Sem Resultado` | Coberto |
| POST-07 | Negativo | Buscar post inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/06_posts_tests.robot` -> `Buscar Post Inexistente` | Coberto |
| POST-08 | Positivo | Criar post | Sessão HTTP criada e payload válido | Retorna `200` com `id`, `title` e dados enviados | `tests/06_posts_tests.robot` -> `Adicionar Post Com Sucesso` | Coberto |
| POST-09 | Positivo | Atualizar post completo | Post criado no contexto do teste | Retorna `200` com o post atualizado | `tests/06_posts_tests.robot` -> `Atualizar Post Completo` | Coberto |
| POST-10 | Positivo | Atualizar post parcialmente | Post criado no contexto do teste | Retorna `200` com o campo alterado | `tests/06_posts_tests.robot` -> `Atualizar Post Parcialmente` | Coberto |
| POST-11 | Positivo | Deletar post | Post criado no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/06_posts_tests.robot` -> `Deletar Post E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, a suite tinha asserções sintaticamente inválidas e faltavam cenário negativo, busca vazia e update completo.
- As validações foram extraídas para resources reutilizáveis e a suite foi reescrita.
- Situação final: sem lacunas abertas para os casos de uso documentados.
