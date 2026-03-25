*** Settings ***
Documentation    Suite de autenticacao da API DummyJSON com fluxos principal, alternativos e de excecao.
Resource    ../resources/auth_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    auth    regression

*** Test Cases ***
Login Com Credenciais Válidas
    [Tags]    smoke    happy-path
    [Documentation]    Valida o login com credenciais existentes na massa local.
    ${response}    Fazer Login    emilys    emilyspass
    Resposta De Login Deve Ser Válida    ${response}    emilys

Login Com Expiração Personalizada
    [Tags]    alternative
    [Documentation]    Valida o fluxo alternativo com expiracao customizada do token.
    ${response}    Fazer Login    emilys    emilyspass    30
    Resposta De Login Deve Ser Válida    ${response}    emilys

Login Com Senha Inválida
    [Tags]    exception    negative
    [Documentation]    Valida a resposta de negocio quando a senha informada esta incorreta.
    ${response}    Fazer Login    emilys    senha_errada
    Resposta De Erro Deve Conter Mensagem    ${response}    400    Invalid credentials

Login Com Usuário Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida a resposta da API quando o usuario nao existe.
    ${response}    Fazer Login    usuario_inexistente    qualquer_senha
    Resposta De Erro Deve Conter Mensagem    ${response}    400    Invalid credentials

Login Sem Password Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que a camada Resource rejeita payload sem password antes da chamada HTTP.
    Run Keyword And Expect Error    *password e obrigatorio.*    Fazer Login    emilys    ${EMPTY}
