# Auth

## Descrição Geral
Documenta o fluxo de autenticação da DummyJSON via `/auth/login`, cobrindo sucesso, parâmetro opcional de expiração e falhas por credenciais inválidas.

## Casos de Uso
| ID | Tipo | Caso de uso | Pré-condições | Pós-condições | Testes mapeados | Cobertura |
| --- | --- | --- | --- | --- | --- | --- |
| AUTH-01 | Positivo | Autenticar com credenciais válidas | Sessão HTTP criada e usuário existente na massa local | Retorna `200`, dados do usuário e tokens de acesso/refresh | `tests/01_auth_tests.robot` -> `Login Com Credenciais Válidas` | Coberto |
| AUTH-02 | Positivo | Autenticar com `expiresInMins` customizado | Sessão HTTP criada e usuário válido | Retorna `200` e mantém o contrato de login | `tests/01_auth_tests.robot` -> `Login Com Expiração Personalizada` | Coberto |
| AUTH-03 | Negativo | Rejeitar login com senha inválida | Sessão HTTP criada e usuário existente | Retorna `400` com mensagem `Invalid credentials` | `tests/01_auth_tests.robot` -> `Login Com Senha Inválida` | Coberto |
| AUTH-04 | Negativo | Rejeitar login com usuário inexistente | Sessão HTTP criada | Retorna `400` com mensagem `Invalid credentials` | `tests/01_auth_tests.robot` -> `Login Com Usuário Inexistente` | Coberto |

## Lacunas Identificadas na Revisão
- Antes da revisão, só havia cobertura para sucesso simples e senha inválida.
- A suite foi ampliada para incluir expiração personalizada e usuário inexistente.
- Situação final: sem lacunas abertas para os casos de uso documentados.
