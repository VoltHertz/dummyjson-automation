# Comments

## Descrição Geral
Documenta a funcionalidade de comentários da DummyJSON, cobrindo listagem por post, busca individual, validação contra massa local e operações simuladas de CRUD.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| COMM-01 | Positivo | Listar comentários por post | Sessão HTTP criada | Retorna `200` com coleção paginada de comentários | `tests/07_comments_tests.robot` -> `Listar Comentários Por Post Com Sucesso` | Coberto |
| COMM-02 | Positivo | Buscar comentário por ID | Sessão HTTP criada e comentário existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/07_comments_tests.robot` -> `Buscar Comentário Específico` | Coberto |
| COMM-03 | Negativo | Buscar comentário inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/07_comments_tests.robot` -> `Buscar Comentário Inexistente` | Coberto |
| COMM-04 | Positivo | Criar comentário | Sessão HTTP criada e payload válido | Retorna `200` com `id`, `body` e `postId` informados | `tests/07_comments_tests.robot` -> `Adicionar Comentário Com Sucesso` | Coberto |
| COMM-05 | Positivo | Atualizar comentário completo | Comentário criado no contexto do teste | Retorna `200` com os campos atualizados | `tests/07_comments_tests.robot` -> `Atualizar Comentário Completo` | Coberto |
| COMM-06 | Positivo | Atualizar comentário parcialmente | Comentário criado no contexto do teste | Retorna `200` com o campo alterado | `tests/07_comments_tests.robot` -> `Atualizar Comentário Parcialmente` | Coberto |
| COMM-07 | Positivo | Deletar comentário | Comentário criado no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/07_comments_tests.robot` -> `Deletar Comentário E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, havia apenas um teste de listagem por post e nenhuma cobertura real de CRUD.
- Foram criados cenários de busca individual, negativo, criação, atualização e deleção.
- Situação final: sem lacunas abertas para os casos de uso documentados.
