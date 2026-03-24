# Users

## Descrição Geral
Documenta a funcionalidade de usuários da DummyJSON, cobrindo listagem, busca, pesquisa textual, validação contra massa local e operações simuladas de CRUD.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| USER-01 | Positivo | Listar usuários | Sessão HTTP criada | Retorna `200` com coleção paginada de usuários | `tests/05_users_tests.robot` -> `Listar Usuários Com Sucesso` | Coberto |
| USER-02 | Positivo | Buscar usuário por ID | Sessão HTTP criada e usuário existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/05_users_tests.robot` -> `Buscar Usuário Específico` | Coberto |
| USER-03 | Positivo | Pesquisar usuário existente | Sessão HTTP criada | Retorna `200` com itens coerentes com o termo pesquisado | `tests/05_users_tests.robot` -> `Pesquisar Usuário Existente` | Coberto |
| USER-04 | Negativo | Pesquisar usuário inexistente | Sessão HTTP criada | Retorna `200` com coleção vazia e `total=0` | `tests/05_users_tests.robot` -> `Pesquisar Usuário Inexistente` | Coberto |
| USER-05 | Negativo | Buscar usuário inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/05_users_tests.robot` -> `Buscar Usuário Inexistente` | Coberto |
| USER-06 | Positivo | Criar usuário | Sessão HTTP criada e payload válido | Retorna `200` com identificador e campos básicos do usuário | `tests/05_users_tests.robot` -> `Criar Usuário Com Sucesso` | Coberto |
| USER-07 | Positivo | Atualizar usuário completo | Usuário criado no contexto do teste | Retorna `200` com os campos atualizados | `tests/05_users_tests.robot` -> `Atualizar Usuário Completo` | Coberto |
| USER-08 | Positivo | Atualizar usuário parcialmente | Usuário criado no contexto do teste | Retorna `200` com o campo alterado preservando os demais | `tests/05_users_tests.robot` -> `Atualizar Usuário Parcialmente` | Coberto |
| USER-09 | Positivo | Deletar usuário | Usuário criado no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/05_users_tests.robot` -> `Deletar Usuário E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, `Users` só aparecia em `README`, `TODO` e validação estrutural; não havia resource nem suite funcional.
- Foram criados resource, testes positivos, negativos e mapeamento por caso de uso.
- Situação final: sem lacunas abertas para os casos de uso documentados.
