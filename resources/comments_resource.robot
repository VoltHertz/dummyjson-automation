*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Comentários Por Post
    [Arguments]    ${post_id}
    ${response}    Executar Requisição DummyJSON    GET    /comments/post/${post_id}
    RETURN    ${response}

Buscar Comentário Por ID
    [Arguments]    ${comment_id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /comments/${comment_id}    expected_status=${expected_status}
    RETURN    ${response}

Adicionar Comentário
    [Arguments]    ${body}    ${post_id}    ${user_id}
    &{payload}    Create Dictionary    body=${body}    postId=${post_id}    userId=${user_id}
    ${response}    Executar Requisição DummyJSON    POST    /comments/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Comentário
    [Arguments]    ${comment_id}    ${data}
    ${response}    Executar Requisição DummyJSON    PUT    /comments/${comment_id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Comentário Parcialmente
    [Arguments]    ${comment_id}    ${data}
    ${response}    Executar Requisição DummyJSON    PATCH    /comments/${comment_id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Comentário
    [Arguments]    ${comment_id}
    ${response}    Executar Requisição DummyJSON    DELETE    /comments/${comment_id}    expected_status=any
    RETURN    ${response}

Obter Comentário Da Massa Local
    [Arguments]    ${comment_id}
    ${comments}    Carregar Json Da Massa    comments.json
    ${comment}    Evaluate    next((item for item in $comments if item["id"] == int($comment_id)), None)
    Should Not Be Equal    ${comment}    ${NONE}
    RETURN    ${comment}

Resposta De Lista De Comentários Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    comments    total    skip    limit
    ${comments}    Set Variable    ${payload}[comments]
    Should Be True    ${payload}[total] >= 0
    IF    ${payload}[total] > 0
        ${first_comment}    Set Variable    ${comments}[0]
        Resposta Deve Conter Chaves    ${first_comment}    id    body    postId    user
    END

Resposta De Comentário Deve Corresponder À Massa
    [Arguments]    ${response}    ${comment_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Comentário Da Massa Local    ${comment_id}
    Resposta Deve Conter Chaves    ${payload}    id    body    postId    user
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[body]    ${expected}[body]
    Should Be Equal As Integers    ${payload}[postId]    ${expected}[postId]
    Should Be Equal As Integers    ${payload}[user][id]    ${expected}[user][id]

Resposta De Escrita De Comentário Deve Ser Válida
    [Arguments]    ${response}    ${expected_body}    ${expected_post_id}=${NONE}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    body
    Should Be Equal As Strings    ${payload}[body]    ${expected_body}
    IF    $expected_post_id is not None
        Should Be Equal As Integers    ${payload}[postId]    ${expected_post_id}
    END

Resposta De Exclusão De Comentário Deve Ser Válida
    [Arguments]    ${response}    ${expected_body}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    body    isDeleted
    Should Be Equal As Strings    ${payload}[body]    ${expected_body}
    Should Be True    ${payload}[isDeleted]

Resposta De Comentário Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
