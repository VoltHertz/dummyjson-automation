*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Comentários
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /comments    params=${params}
    RETURN    ${response}

Listar Comentários Por Post
    [Arguments]    ${post_id}
    Validar Inteiro Positivo    ${post_id}    post_id
    ${response}    Executar Requisição DummyJSON    GET    /comments/post/${post_id}
    RETURN    ${response}

Buscar Comentário Por ID
    [Arguments]    ${comment_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${comment_id}    comment_id
    ${response}    Executar Requisição DummyJSON    GET    /comments/${comment_id}    expected_status=${expected_status}
    RETURN    ${response}

Montar Payload De Comentário
    [Arguments]    ${body}    ${post_id}    ${user_id}
    Validar Texto Obrigatorio    ${body}    body
    Validar Inteiro Positivo    ${post_id}    post_id
    Validar Inteiro Positivo    ${user_id}    user_id
    &{payload}    Create Dictionary    body=${body}    postId=${post_id}    userId=${user_id}
    RETURN    ${payload}

Adicionar Comentário
    [Arguments]    ${body}    ${post_id}    ${user_id}
    ${payload}    Montar Payload De Comentário    ${body}    ${post_id}    ${user_id}
    ${response}    Executar Requisição DummyJSON    POST    /comments/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Comentário
    [Arguments]    ${comment_id}    ${data}
    Validar Inteiro Positivo    ${comment_id}    comment_id
    ${response}    Executar Requisição DummyJSON    PUT    /comments/${comment_id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Comentário Parcialmente
    [Arguments]    ${comment_id}    ${data}
    Validar Inteiro Positivo    ${comment_id}    comment_id
    ${response}    Executar Requisição DummyJSON    PATCH    /comments/${comment_id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Comentário
    [Arguments]    ${comment_id}
    Validar Inteiro Positivo    ${comment_id}    comment_id
    ${response}    Executar Requisição DummyJSON    DELETE    /comments/${comment_id}    expected_status=any
    RETURN    ${response}

Obter Comentário Da Massa Local
    [Arguments]    ${comment_id}
    ${comment}    Obter Registro Da Massa Local    comments.json    id    ${comment_id}
    RETURN    ${comment}

Resposta De Lista De Comentários Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    comments    ${TRUE}    id    body    postId    user
    RETURN    ${payload}

Coleção De Comentários Deve Pertencer Ao Post
    [Arguments]    ${payload}    ${post_id}
    Colecao Deve Conter Apenas Itens Com Campo Igual A    ${payload}    comments    postId    ${post_id}

Resposta De Comentário Deve Corresponder À Massa
    [Arguments]    ${response}    ${comment_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Comentário Da Massa Local    ${comment_id}
    Resposta Deve Conter Chaves    ${payload}    id    body    postId    user
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[body]    ${expected}[body]
    Should Be Equal As Integers    ${payload}[postId]    ${expected}[postId]
    Should Be Equal As Integers    ${payload}[user][id]    ${expected}[user][id]

Resposta De Escrita De Comentário Deve Ser Válida
    [Arguments]    ${response}    ${expected_body}    ${expected_post_id}=${NONE}
    Garantir Status Da Resposta Em    ${response}    200    201
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    body
    Should Be Equal As Strings    ${payload}[body]    ${expected_body}
    IF    $expected_post_id is not None
        Should Be Equal As Integers    ${payload}[postId]    ${expected_post_id}
    END

Resposta De Exclusão De Comentário Deve Ser Válida
    [Arguments]    ${response}    ${expected_body}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    body    isDeleted
    Should Be Equal As Strings    ${payload}[body]    ${expected_body}
    Should Be True    ${payload}[isDeleted]

Resposta De Comentário Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
