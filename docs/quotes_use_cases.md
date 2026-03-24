# Quotes

## Descrição Geral
Documenta a funcionalidade de quotes da DummyJSON, cobrindo listagem, busca por ID, item aleatório e tratamento para registros inexistentes.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| QUOTE-01 | Positivo | Listar quotes | Sessão HTTP criada | Retorna `200` com coleção paginada de quotes | `tests/09_quotes_tests.robot` -> `Listar Quotes Com Sucesso` | Coberto |
| QUOTE-02 | Positivo | Buscar quote por ID | Sessão HTTP criada e quote existente na massa local | Retorna `200` com dados aderentes ao fixture | `tests/09_quotes_tests.robot` -> `Buscar Quote Específica` | Coberto |
| QUOTE-03 | Positivo | Buscar quote aleatória | Sessão HTTP criada | Retorna `200` com um item válido | `tests/09_quotes_tests.robot` -> `Buscar Quote Aleatória` | Coberto |
| QUOTE-04 | Negativo | Buscar quote inexistente | Sessão HTTP criada | Retorna `404` com mensagem de não encontrado | `tests/09_quotes_tests.robot` -> `Buscar Quote Inexistente` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, havia erro de nomenclatura no cenário aleatório e não existia caso negativo.
- A suite e o resource foram padronizados com validações reutilizáveis.
- Situação final: sem lacunas abertas para os casos de uso documentados.
