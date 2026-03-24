# Products

## Descrição Geral
Documenta a funcionalidade de produtos da DummyJSON, cobrindo leitura, pesquisa, validação contra massa local e operações simuladas de criação, atualização e deleção.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| PROD-01 | Positivo | Listar produtos | Sessão HTTP criada | Retorna `200` com coleção paginada e campos obrigatórios | `tests/02_products_tests.robot` -> `Listar Produtos Com Sucesso` | Coberto |
| PROD-02 | Positivo | Buscar produto por ID | Sessão HTTP criada e produto existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/02_products_tests.robot` -> `Buscar Produto Específico` | Coberto |
| PROD-03 | Positivo | Pesquisar produto existente | Sessão HTTP criada | Retorna `200` com itens coerentes com o termo buscado | `tests/02_products_tests.robot` -> `Pesquisar Produto Existente` | Coberto |
| PROD-04 | Negativo | Pesquisar produto inexistente | Sessão HTTP criada | Retorna `200` com coleção vazia e `total=0` | `tests/02_products_tests.robot` -> `Pesquisar Produto Inexistente` | Coberto |
| PROD-05 | Negativo | Buscar produto inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/02_products_tests.robot` -> `Buscar Produto Inexistente` | Coberto |
| PROD-06 | Positivo | Criar produto | Sessão HTTP criada | Retorna `200` com `id` e `title` do produto criado | `tests/03_products_write_tests.robot` -> `Criar Produto Com Sucesso` | Coberto |
| PROD-07 | Positivo | Atualizar produto completo | Produto criado no contexto do teste | Retorna `200` com os campos atualizados | `tests/03_products_write_tests.robot` -> `Atualizar Produto Completo` | Coberto |
| PROD-08 | Positivo | Atualizar produto parcialmente | Produto criado no contexto do teste | Retorna `200` com o campo alterado preservando o título esperado | `tests/03_products_write_tests.robot` -> `Atualizar Produto Parcialmente` | Coberto |
| PROD-09 | Positivo | Deletar produto | Produto criado no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/03_products_write_tests.robot` -> `Deletar Produto E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, faltavam cenários negativos de busca sem resultado e produto inexistente.
- Os testes de escrita já existiam e foram mantidos, com o mapeamento formalizado nesta documentação.
- Situação final: sem lacunas abertas para os casos de uso documentados.
