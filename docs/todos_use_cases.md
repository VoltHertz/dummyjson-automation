# Todos

## Descrição Geral
Documenta a funcionalidade de tarefas da DummyJSON, cobrindo leitura por lista, busca individual, item aleatório, consulta por usuário e operações simuladas de CRUD.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| TODO-01 | Positivo | Listar todos | Sessão HTTP criada | Retorna `200` com coleção paginada de tarefas | `tests/08_todos_tests.robot` -> `Listar Todos Com Sucesso` | Coberto |
| TODO-02 | Positivo | Buscar todo por ID | Sessão HTTP criada e tarefa existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/08_todos_tests.robot` -> `Buscar Todo Específico` | Coberto |
| TODO-03 | Positivo | Buscar todo aleatório | Sessão HTTP criada | Retorna `200` com um item válido | `tests/08_todos_tests.robot` -> `Buscar Todo Aleatório` | Coberto |
| TODO-04 | Positivo | Buscar todos do usuário | Sessão HTTP criada | Retorna `200` com coleção de tarefas do usuário | `tests/08_todos_tests.robot` -> `Buscar Todos Do Usuário` | Coberto |
| TODO-05 | Negativo | Buscar todo inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/08_todos_tests.robot` -> `Buscar Todo Inexistente` | Coberto |
| TODO-06 | Positivo | Criar todo | Sessão HTTP criada e payload válido | Retorna `200` com `id`, `todo` e `userId` | `tests/08_todos_write_tests.robot` -> `Criar Todo Com Sucesso` | Coberto |
| TODO-07 | Positivo | Atualizar todo completo | Todo criado no contexto do teste | Retorna `200` com conteúdo e status atualizados | `tests/08_todos_write_tests.robot` -> `Atualizar Todo Completo` | Coberto |
| TODO-08 | Positivo | Atualizar status do todo | Todo criado no contexto do teste | Retorna `200` com `completed=true` | `tests/08_todos_write_tests.robot` -> `Atualizar Status Do Todo` | Coberto |
| TODO-09 | Positivo | Deletar todo | Todo criado no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/08_todos_write_tests.robot` -> `Deletar Todo E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, as duas suites de todos estavam duplicadas e sem separação clara entre leitura e escrita.
- A cobertura foi reorganizada e passou a incluir cenário negativo e update completo.
- Situação final: sem lacunas abertas para os casos de uso documentados.
