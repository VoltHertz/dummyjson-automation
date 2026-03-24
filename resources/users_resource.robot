*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Usuários
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /users    params=${params}
    RETURN    ${response}

Buscar Usuário Por ID
    [Arguments]    ${user_id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /users/${user_id}    expected_status=${expected_status}
    RETURN    ${response}

Pesquisar Usuário
    [Arguments]    ${query}
    ${params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /users/search    expected_status=any    params=${params}
    RETURN    ${response}

Montar Payload De Usuário
    [Arguments]    ${first_name}    ${last_name}    ${age}=${NONE}    ${email}=${NONE}
    &{payload}    Create Dictionary    firstName=${first_name}    lastName=${last_name}
    IF    $age is not None
        Set To Dictionary    ${payload}    age=${age}
    END
    IF    $email is not None
        Set To Dictionary    ${payload}    email=${email}
    END
    RETURN    ${payload}

Adicionar Usuário
    [Arguments]    ${first_name}    ${last_name}    ${age}=${NONE}    ${email}=${NONE}
    ${payload}    Montar Payload De Usuário    ${first_name}    ${last_name}    ${age}    ${email}
    ${response}    Executar Requisição DummyJSON    POST    /users/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Usuário
    [Arguments]    ${user_id}    ${data}
    ${response}    Executar Requisição DummyJSON    PUT    /users/${user_id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Usuário Parcialmente
    [Arguments]    ${user_id}    ${data}
    ${response}    Executar Requisição DummyJSON    PATCH    /users/${user_id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Usuário
    [Arguments]    ${user_id}
    ${response}    Executar Requisição DummyJSON    DELETE    /users/${user_id}    expected_status=any
    RETURN    ${response}

Obter Usuário Por ID Da Massa Local
    [Arguments]    ${user_id}
    ${users}    Carregar Json Da Massa    users.json
    ${user}    Evaluate    next((item for item in $users if item["id"] == int($user_id)), None)
    Should Not Be Equal    ${user}    ${NONE}
    RETURN    ${user}

Resposta De Lista De Usuários Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    users    total    skip    limit
    Should Not Be Empty    ${payload}[users]
    ${first_user}    Set Variable    ${payload}[users][0]
    Resposta Deve Conter Chaves    ${first_user}    id    firstName    lastName    email    username

Resposta De Usuário Deve Corresponder À Massa
    [Arguments]    ${response}    ${user_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Usuário Por ID Da Massa Local    ${user_id}
    Resposta Deve Conter Chaves    ${payload}    id    firstName    lastName    email    username
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[firstName]    ${expected}[firstName]
    Should Be Equal As Strings    ${payload}[lastName]    ${expected}[lastName]
    Should Be Equal As Strings    ${payload}[email]    ${expected}[email]
    Should Be Equal As Strings    ${payload}[username]    ${expected}[username]

Resultados Da Pesquisa De Usuário Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    users    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${matches_term}    Evaluate    any($term_lower in f"{item['firstName']} {item['lastName']} {item['username']} {item['email']}".lower() for item in $payload['users'])
    Should Be True    ${matches_term}

Resposta Da Pesquisa De Usuário Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    users    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[users]

Resposta De Escrita De Usuário Deve Ser Válida
    [Arguments]    ${response}    ${expected_first_name}    ${expected_last_name}    ${expected_age}=${NONE}    ${expected_email}=${NONE}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    firstName    lastName
    Should Be Equal As Strings    ${payload}[firstName]    ${expected_first_name}
    Should Be Equal As Strings    ${payload}[lastName]    ${expected_last_name}
    IF    $expected_age is not None
        Should Be Equal As Integers    ${payload}[age]    ${expected_age}
    END
    IF    $expected_email is not None
        Should Be Equal As Strings    ${payload}[email]    ${expected_email}
    END

Resposta De Exclusão De Usuário Deve Ser Válida
    [Arguments]    ${response}    ${expected_first_name}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    firstName    isDeleted
    Should Be Equal As Strings    ${payload}[firstName]    ${expected_first_name}
    Should Be True    ${payload}[isDeleted]

Resposta De Usuário Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
