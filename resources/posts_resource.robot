*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Posts
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /posts    params=${params}
    RETURN    ${response}

Buscar Post Por ID
    [Arguments]    ${post_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${post_id}    post_id
    ${response}    Executar Requisição DummyJSON    GET    /posts/${post_id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Posts Por Usuário
    [Arguments]    ${user_id}
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    GET    /posts/user/${user_id}
    RETURN    ${response}

Buscar Posts Por Tag
    [Arguments]    ${tag}
    Validar Texto Obrigatorio    ${tag}    tag
    ${response}    Executar Requisição DummyJSON    GET    /posts/tag/${tag}
    RETURN    ${response}

Buscar Posts Por Busca
    [Arguments]    ${query}
    Validar Texto Obrigatorio    ${query}    query
    &{params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /posts/search    expected_status=any    params=${params}
    RETURN    ${response}

Obter Post Da Massa Local
    [Arguments]    ${post_id}
    ${post}    Obter Registro Da Massa Local    posts.json    id    ${post_id}
    RETURN    ${post}

Resposta De Lista De Posts Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    posts    ${TRUE}    id    title    body    userId
    RETURN    ${payload}

Resposta De Post Deve Corresponder À Massa
    [Arguments]    ${response}    ${post_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Post Da Massa Local    ${post_id}
    Resposta Deve Conter Chaves    ${payload}    id    title    body    userId
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[title]    ${expected}[title]
    Should Be Equal As Strings    ${payload}[body]    ${expected}[body]
    Should Be Equal As Integers    ${payload}[userId]    ${expected}[userId]

Resposta De Coleção De Posts Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    posts    ${TRUE}    id    title    body    userId
    RETURN    ${payload}

Coleção De Posts Deve Pertencer Ao Usuário
    [Arguments]    ${payload}    ${user_id}
    Colecao Deve Conter Apenas Itens Com Campo Igual A    ${payload}    posts    userId    ${user_id}

Coleção De Posts Deve Conter A Tag
    [Arguments]    ${payload}    ${expected_tag}
    ${posts}    Get From Dictionary    ${payload}    posts
    FOR    ${post}    IN    @{posts}
        List Should Contain Value    ${post}[tags]    ${expected_tag}
    END

Resultados Da Busca De Posts Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    posts    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${found}    Set Variable    ${FALSE}
    ${posts}    Get From Dictionary    ${payload}    posts
    FOR    ${item}    IN    @{posts}
        ${title_lower}    Convert To Lower Case    ${item}[title]
        ${body_lower}    Convert To Lower Case    ${item}[body]
        IF    $term_lower in $title_lower or $term_lower in $body_lower
            ${found}    Set Variable    ${TRUE}
            BREAK
        END
    END
    Should Be True    ${found}    O termo '${term}' nao foi encontrado em nenhum post retornado.
    RETURN    ${payload}

Resposta Da Busca De Posts Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    posts    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[posts]
    RETURN    ${payload}

Resposta De Post Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
