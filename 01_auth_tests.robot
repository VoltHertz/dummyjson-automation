*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/auth_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Login com Sucesso
    [Documentation]    Valida o login com um usuário válido (Emily Johnson)
    ${res}    Fazer Login    emilys    emilyspass
    Should Be Equal As Integers    ${res.status_code}    200
    Dictionary Should Contain Key    ${res.json()}    token

Login com Senha Inválida
    [Documentation]    Valida a falha de login com senha incorreta
    ${res}    Fazer Login    emilys    senha_errada
    Should Be Equal As Integers    ${res.status_code}    400
    Should Be Equal As Strings    ${res.json()}[message]    Invalid credentials
