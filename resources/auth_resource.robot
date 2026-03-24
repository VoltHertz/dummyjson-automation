*** Settings ***
Resource    common.resource

*** Keywords ***
Fazer Login
    [Arguments]    ${username}    ${password}    ${expires_in_mins}=${NONE}
    &{body}    Create Dictionary    username=${username}    password=${password}
    IF    $expires_in_mins is not None
        Set To Dictionary    ${body}    expiresInMins=${expires_in_mins}
    END
    ${response}    Executar Requisição DummyJSON    POST    /auth/login    expected_status=any    body=${body}
    RETURN    ${response}

Obter Usuário Da Massa Local
    [Arguments]    ${username}
    ${users}    Carregar Json Da Massa    users.json
    FOR    ${user}    IN    @{users}
        IF    '${user}[username]' == '${username}'    RETURN    ${user}
    END
    Fail    Usuário ${username} não encontrado na massa local.

Resposta De Login Deve Ser Válida
    [Arguments]    ${response}    ${username}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected_user}    Obter Usuário Da Massa Local    ${username}
    Resposta Deve Conter Chaves    ${payload}    id    username    email    accessToken    refreshToken
    Should Be Equal As Strings    ${payload}[username]    ${expected_user}[username]
    Should Be Equal As Strings    ${payload}[email]    ${expected_user}[email]

Resposta De Erro Deve Conter Mensagem
    [Arguments]    ${response}    ${status_code}    ${expected_message}
    Garantir Status Da Resposta    ${response}    ${status_code}
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    message
    Should Be Equal As Strings    ${payload}[message]    ${expected_message}
