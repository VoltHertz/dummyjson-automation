*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Posts
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /posts    params=${params}
    RETURN    ${response}

Buscar Post Por ID
    [Arguments]    ${id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /posts/${id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Posts Por Usuário
    [Arguments]    ${user_id}
    ${response}    Executar Requisição DummyJSON    GET    /posts/user/${user_id}
    RETURN    ${response}

Buscar Posts Por Tag
    [Arguments]    ${tag}
    ${response}    Executar Requisição DummyJSON    GET    /posts/tag/${tag}
    RETURN    ${response}

Buscar Posts Por Busca
    [Arguments]    ${query}
    ${params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /posts/search    expected_status=any    params=${params}
    RETURN    ${response}

Obter Post Da Massa Local
    [Arguments]    ${post_id}
    ${posts}    Carregar Json Da Massa    posts.json
    ${post}    Evaluate    next((item for item in $posts if item["id"] == int($post_id)), None)
    Should Not Be Equal    ${post}    ${NONE}
    RETURN    ${post}

Resposta De Lista De Posts Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    posts    total    skip    limit
    Should Not Be Empty    ${payload}[posts]
    ${first_post}    Set Variable    ${payload}[posts][0]
    Resposta Deve Conter Chaves    ${first_post}    id    title    body    userId

Resposta De Post Deve Corresponder À Massa
    [Arguments]    ${response}    ${post_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Post Da Massa Local    ${post_id}
    Resposta Deve Conter Chaves    ${payload}    id    title    body    userId
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[title]    ${expected}[title]
    Should Be Equal As Strings    ${payload}[body]    ${expected}[body]
    Should Be Equal As Integers    ${payload}[userId]    ${expected}[userId]

Resposta De Coleção De Posts Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    posts    total    skip    limit
    ${posts}    Set Variable    ${payload}[posts]
    Should Be True    ${payload}[total] >= 0
    IF    ${payload}[total] > 0
        ${first_post}    Set Variable    ${posts}[0]
        Resposta Deve Conter Chaves    ${first_post}    id    title    body    userId
    END

Resultados Da Busca De Posts Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    posts    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${matches_term}    Evaluate    any($term_lower in f"{item['title']} {item['body']}".lower() for item in $payload['posts'])
    Should Be True    ${matches_term}

Resposta Da Busca De Posts Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    posts    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[posts]

Resposta De Post Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
