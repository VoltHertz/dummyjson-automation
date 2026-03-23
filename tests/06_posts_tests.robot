*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/posts_resource.robot
Resource    ../resources/posts_write_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Listar Posts com Sucesso
    ${res}    Listar Todos os Posts
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] > 0

Buscar Post Específico
    ${res}    Buscar Post Específico    1
    Status Should Be    200    ${res}
    Dictionary Should Contain Key    ${res.json()}[title]

Buscar Posts por Usuário
    ${res}    Buscar Posts por Usuário    1
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0

Buscar Posts por Tag
    ${res}    Buscar Posts por Tag    life
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0

Buscar Posts por Busca
    ${res}    Buscar Posts por Busca    love
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0

Adicionar Post com Sucesso
    [Documentation]    Valida a criação de um novo post
    ${response}    Adicionar Post    Test Robot Post    1
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()}[id]
    Should Be Equal As Strings    ${response.json()}[title]    Test Robot Post
    Should Be Equal As Numbers    ${response.json()}[userId]    1

Atualizar Post Parcialmente
    [Documentation]    Valida a atualização parcial de um post (PATCH)
    ${create_res}    Adicionar Post    Update Post    1
    ${post_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    title=Post Atualizado
    ${update_res}    Atualizar Post Parcialmente    ${post_id}    ${update_data}
    Status Should Be    200    ${update_res}
    Should Be Equal As Strings    ${update_res.json()}[title]    Post Atualizado

Deletar Post e Validar
    [Documentation]    Valida a deleção de um post e a flag isDeleted
    ${create_res}    Adicionar Post    Post Para Deletar    1
    ${post_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Post    ${post_id}
    Status Should Be    200    ${delete_res}
    Dictionary Should Contain Key    ${delete_res.json()}[isDeleted]
    Should Be True    ${delete_res.json()}[isDeleted]
