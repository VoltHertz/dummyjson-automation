# Auth

## Escopo
Documenta a autenticacao da DummyJSON via `POST /auth/login`.

## Endpoints Cobertos
- `POST /auth/login`

## Fluxos Principais (Happy Path)
### AUTH-HP-01 - Login com credenciais validas
- Pre-condicoes: sessao HTTP criada; usuario `emilys` disponivel na massa local.
- Passos: enviar `username` e `password` validos; validar `200`; validar dados basicos e tokens.
- Pos-condicoes: resposta contem `id`, `username`, `email`, `accessToken` e `refreshToken`.
- Teste mapeado: `tests/01_auth_tests.robot` -> `Login Com Credenciais Válidas`.

## Fluxos Alternativos
### AUTH-ALT-01 - Login com expiracao customizada
- Pre-condicoes: sessao HTTP criada; credenciais validas; valor de `expiresInMins` numerico positivo.
- Passos: enviar login com `expiresInMins=30`; validar `200`; confirmar que o contrato de autenticacao permanece valido.
- Pos-condicoes: autenticacao concluida com payload equivalente ao fluxo principal.
- Teste mapeado: `tests/01_auth_tests.robot` -> `Login Com Expiração Personalizada`.

## Fluxos de Excecao
### AUTH-EX-01 - Senha invalida
- Pre-condicoes: sessao HTTP criada; usuario existente.
- Passos: enviar senha incorreta; validar `400`.
- Pos-condicoes: resposta contem `message=Invalid credentials`; nenhum token valido e emitido.
- Teste mapeado: `tests/01_auth_tests.robot` -> `Login Com Senha Inválida`.

### AUTH-EX-02 - Usuario inexistente
- Pre-condicoes: sessao HTTP criada.
- Passos: enviar `username` inexistente; validar `400`.
- Pos-condicoes: resposta contem `message=Invalid credentials`.
- Teste mapeado: `tests/01_auth_tests.robot` -> `Login Com Usuário Inexistente`.

### AUTH-EX-03 - Payload sem password barrado na camada Resource
- Pre-condicoes: chamada iniciada pela suite; keyword `Fazer Login` utilizada.
- Passos: tentar autenticar com `password` vazio.
- Pos-condicoes: a camada Resource falha antes da chamada HTTP com erro de validacao; nenhum request e enviado.
- Teste mapeado: `tests/01_auth_tests.robot` -> `Login Sem Password Deve Falhar Na Camada Cliente`.
