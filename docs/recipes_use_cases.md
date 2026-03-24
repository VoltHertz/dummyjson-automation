# Recipes

## Descrição Geral
Documenta a funcionalidade de receitas da DummyJSON, cobrindo leitura, filtros de busca, tag e meal type, validação contra massa local e operações simuladas de CRUD.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| RECIPE-01 | Positivo | Listar recipes | Sessão HTTP criada | Retorna `200` com coleção paginada de receitas | `tests/10_recipes_tests.robot` -> `Listar Recipes Com Sucesso` | Coberto |
| RECIPE-02 | Positivo | Buscar recipe por ID | Sessão HTTP criada e receita existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/10_recipes_tests.robot` -> `Buscar Recipe Específica` | Coberto |
| RECIPE-03 | Positivo | Buscar recipes por texto | Sessão HTTP criada | Retorna `200` com resultados coerentes com o termo pesquisado | `tests/10_recipes_tests.robot` -> `Buscar Recipes Por Busca` | Coberto |
| RECIPE-04 | Negativo | Buscar recipes sem resultado | Sessão HTTP criada | Retorna `200` com coleção vazia e `total=0` | `tests/10_recipes_tests.robot` -> `Buscar Recipes Sem Resultado` | Coberto |
| RECIPE-05 | Positivo | Buscar recipes por tag | Sessão HTTP criada | Retorna `200` com coleção filtrada por tag | `tests/10_recipes_tests.robot` -> `Buscar Recipes Por Tag` | Coberto |
| RECIPE-06 | Positivo | Buscar recipes por meal type | Sessão HTTP criada | Retorna `200` com coleção filtrada por tipo de refeição | `tests/10_recipes_tests.robot` -> `Buscar Recipes Por Meal` | Coberto |
| RECIPE-07 | Negativo | Buscar recipe inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/10_recipes_tests.robot` -> `Buscar Recipe Inexistente` | Coberto |
| RECIPE-08 | Positivo | Criar recipe | Sessão HTTP criada e payload válido | Retorna `200` com `id` e `name` | `tests/10_recipes_write_tests.robot` -> `Adicionar Recipe Com Sucesso` | Coberto |
| RECIPE-09 | Positivo | Atualizar recipe parcialmente | Recipe criada no contexto do teste | Retorna `200` com o campo alterado | `tests/10_recipes_write_tests.robot` -> `Atualizar Recipe Parcialmente` | Coberto |
| RECIPE-10 | Positivo | Atualizar recipe completa | Recipe criada no contexto do teste | Retorna `200` com `name` e `difficulty` atualizados | `tests/10_recipes_write_tests.robot` -> `Atualizar Recipe Completo` | Coberto |
| RECIPE-11 | Positivo | Deletar recipe | Recipe criada no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/10_recipes_write_tests.robot` -> `Deletar Recipe E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, faltavam cenário negativo por ID inexistente e busca sem resultados.
- As validações de leitura e escrita foram padronizadas e conectadas ao fixture local.
- Situação final: sem lacunas abertas para os casos de uso documentados.
