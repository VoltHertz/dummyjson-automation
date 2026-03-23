*** Settings ***
Documentation    Suite de autenticacao da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/auth_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    auth    regression

*** Test Cases ***
Login com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida o login com credenciais validas usando a massa local como referencia.
    ${res}    Fazer Login    emilys    emilyspass
    Resposta De Login Deve Ser Válida    ${res}    emilys

Login com Senha Inválida
    [Tags]    negative
    [Documentation]    Valida a falha de login com senha incorreta.
    ${res}    Fazer Login    emilys    senha_errada
    Resposta De Erro Deve Conter Mensagem    ${res}    400    Invalid credentials
