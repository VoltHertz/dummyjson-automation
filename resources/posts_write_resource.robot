*** Settings ***
Resource    common.resource

*** Keywords ***
Gerar Título De Post De Teste
    [Arguments]    ${prefix}=Post Robot
    ${suffix}    Generate Random String    8    [NUMBERS]
    RETURN    ${prefix} ${suffix}

Montar Payload De Post
    [Arguments]    ${title}    ${user_id}    ${body}=${NONE}
    Validar Texto Obrigatorio    ${title}    title
    Validar Inteiro Positivo    ${user_id}    user_id
    IF    $body is not None
        Validar Texto Obrigatorio    ${body}    body
    END
    &{payload}    Create Dictionary    title=${title}    userId=${user_id}
    IF    $body is not None
        Set To Dictionary    ${payload}    body=${body}
    END
    RETURN    ${payload}

Adicionar Post
    [Arguments]    ${title}    ${user_id}    ${body}=${NONE}
    ${payload}    Montar Payload De Post    ${title}    ${user_id}    ${body}
    ${response}    Executar Requisição DummyJSON    POST    /posts/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Post
    [Arguments]    ${id}    ${data}
    Validar Inteiro Positivo    ${id}    post_id
    ${response}    Executar Requisição DummyJSON    PUT    /posts/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Post Parcialmente
    [Arguments]    ${id}    ${data}
    Validar Inteiro Positivo    ${id}    post_id
    ${response}    Executar Requisição DummyJSON    PATCH    /posts/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Post
    [Arguments]    ${id}
    Validar Inteiro Positivo    ${id}    post_id
    ${response}    Executar Requisição DummyJSON    DELETE    /posts/${id}    expected_status=any
    RETURN    ${response}

Resposta De Escrita De Post Deve Ser Válida
    [Arguments]    ${response}    ${expected_title}    ${expected_user_id}=${NONE}    ${expected_body}=${NONE}
    Garantir Status Da Resposta Em    ${response}    200    201
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    title
    Should Be Equal As Strings    ${payload}[title]    ${expected_title}
    IF    $expected_user_id is not None
        Should Be Equal As Integers    ${payload}[userId]    ${expected_user_id}
    END
    IF    $expected_body is not None
        Should Be Equal As Strings    ${payload}[body]    ${expected_body}
    END

Resposta De Exclusão De Post Deve Ser Válida
    [Arguments]    ${response}    ${expected_title}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    title    isDeleted
    Should Be Equal As Strings    ${payload}[title]    ${expected_title}
    Should Be True    ${payload}[isDeleted]
