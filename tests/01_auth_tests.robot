*** Settings ***
Documentation    Suite de autenticacao da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/auth_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    auth    regression

*** Test Cases ***
Login Com Credenciais Válidas
    [Tags]    smoke    positive
    [Documentation]    Valida o login com credenciais existentes na massa local.
    ${response}    Fazer Login    emilys    emilyspass
    Resposta De Login Deve Ser Válida    ${response}    emilys

Login Com Expiração Personalizada
    [Tags]    positive
    [Documentation]    Valida que o endpoint aceita o parâmetro opcional de expiração do token.
    ${response}    Fazer Login    emilys    emilyspass    30
    Resposta De Login Deve Ser Válida    ${response}    emilys

Login Com Senha Inválida
    [Tags]    negative
    [Documentation]    Valida a falha de autenticação quando a senha é incorreta.
    ${response}    Fazer Login    emilys    senha_errada
    Resposta De Erro Deve Conter Mensagem    ${response}    400    Invalid credentials

Login Com Usuário Inexistente
    [Tags]    negative
    [Documentation]    Valida a falha de autenticação quando o usuário não existe.
    ${response}    Fazer Login    usuario_inexistente    qualquer_senha
    Resposta De Erro Deve Conter Mensagem    ${response}    400    Invalid credentials
