*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Usuários
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /users    params=${params}
    RETURN    ${response}

Buscar Usuário Por ID
    [Arguments]    ${user_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    GET    /users/${user_id}    expected_status=${expected_status}
    RETURN    ${response}

Pesquisar Usuário
    [Arguments]    ${query}
    Validar Texto Obrigatorio    ${query}    query
    &{params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /users/search    expected_status=any    params=${params}
    RETURN    ${response}

Montar Payload De Usuário
    [Arguments]    ${first_name}    ${last_name}    ${age}=${NONE}    ${email}=${NONE}
    Validar Texto Obrigatorio    ${first_name}    first_name
    Validar Texto Obrigatorio    ${last_name}    last_name
    IF    $age is not None
        Validar Inteiro Positivo    ${age}    age
    END
    Validar Email Simples    ${email}    email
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
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    PUT    /users/${user_id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Usuário Parcialmente
    [Arguments]    ${user_id}    ${data}
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    PATCH    /users/${user_id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Usuário
    [Arguments]    ${user_id}
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    DELETE    /users/${user_id}    expected_status=any
    RETURN    ${response}

Obter Usuário Por ID Da Massa Local
    [Arguments]    ${user_id}
    ${user}    Obter Registro Da Massa Local    users.json    id    ${user_id}
    RETURN    ${user}

Resposta De Lista De Usuários Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    users    ${TRUE}    id    firstName    lastName    email    username
    RETURN    ${payload}

Resposta De Usuário Deve Corresponder À Massa
    [Arguments]    ${response}    ${user_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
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
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    users    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${found}    Set Variable    ${FALSE}
    ${users}    Get From Dictionary    ${payload}    users
    FOR    ${item}    IN    @{users}
        ${first_name_lower}    Convert To Lower Case    ${item}[firstName]
        ${last_name_lower}    Convert To Lower Case    ${item}[lastName]
        ${username_lower}    Convert To Lower Case    ${item}[username]
        ${email_lower}    Convert To Lower Case    ${item}[email]
        IF    '${term_lower}' in '${first_name_lower}' or '${term_lower}' in '${last_name_lower}' or '${term_lower}' in '${username_lower}' or '${term_lower}' in '${email_lower}'
            ${found}    Set Variable    ${TRUE}
            BREAK
        END
    END
    Should Be True    ${found}    O termo '${term}' não foi encontrado em nenhum usuário retornado.
    RETURN    ${payload}

Resposta Da Pesquisa De Usuário Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    users    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[users]
    RETURN    ${payload}

Resposta De Escrita De Usuário Deve Ser Válida
    [Arguments]    ${response}    ${expected_first_name}    ${expected_last_name}    ${expected_age}=${NONE}    ${expected_email}=${NONE}
    Garantir Status Da Resposta Em    ${response}    200    201
    ${payload}    Extrair Payload Da Resposta    ${response}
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
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    firstName    isDeleted
    Should Be Equal As Strings    ${payload}[firstName]    ${expected_first_name}
    Should Be True    ${payload}[isDeleted]

Resposta De Usuário Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
