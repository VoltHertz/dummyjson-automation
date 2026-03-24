# Carts

## Descrição Geral
Documenta a funcionalidade de carrinhos da DummyJSON, cobrindo leitura por lista, busca individual, consulta por usuário e operações simuladas de CRUD.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| CART-01 | Positivo | Listar carrinhos | Sessão HTTP criada | Retorna `200` com coleção paginada de carrinhos | `tests/04_carts_tests.robot` -> `Listar Carrinhos Com Sucesso` | Coberto |
| CART-02 | Positivo | Buscar carrinho por ID | Sessão HTTP criada e carrinho existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/04_carts_tests.robot` -> `Buscar Carrinho Específico` | Coberto |
| CART-03 | Positivo | Buscar carrinhos do usuário | Sessão HTTP criada e usuário com carrinhos conhecidos | Retorna `200` com coleção de carrinhos do usuário | `tests/04_carts_tests.robot` -> `Buscar Carrinhos Do Usuário` | Coberto |
| CART-04 | Negativo | Buscar carrinho inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/04_carts_tests.robot` -> `Buscar Carrinho Inexistente` | Coberto |
| CART-05 | Positivo | Criar carrinho | Sessão HTTP criada e payload com produtos válido | Retorna `200` com `userId` e `totalProducts` coerentes | `tests/04_carts_tests.robot` -> `Criar Carrinho Com Sucesso` | Coberto |
| CART-06 | Positivo | Atualizar carrinho completo | Carrinho criado no contexto do teste | Retorna `200` com a nova composição do carrinho | `tests/04_carts_tests.robot` -> `Atualizar Carrinho Completo` | Coberto |
| CART-07 | Positivo | Atualizar carrinho parcialmente | Carrinho criado no contexto do teste | Retorna `200` com os produtos atualizados | `tests/04_carts_tests.robot` -> `Atualizar Carrinho Parcialmente` | Coberto |
| CART-08 | Positivo | Deletar carrinho | Carrinho criado no contexto do teste | Retorna `200` com `isDeleted=true` | `tests/04_carts_tests.robot` -> `Deletar Carrinho E Validar` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, `Carts` aparecia apenas em documentação e validação estrutural; não havia suite funcional dedicada.
- Foram criados resource, casos positivos, cenário negativo e mapeamento completo.
- Situação final: sem lacunas abertas para os casos de uso documentados.
