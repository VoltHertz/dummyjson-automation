*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos os Posts
    ${response}    GET On Session    dummyjson    /posts
    RETURN    ${response}

Buscar Post Específico
    [Arguments]    ${id}
    ${response}    GET On Session    dummyjson    /posts/${id}
    RETURN    ${response}

Buscar Posts por Usuário
    [Arguments]    ${userId}
    ${response}    GET On Session    dummyjson    /posts/user/${userId}
    RETURN    ${response}

Buscar Posts por Tag
    [Arguments]    ${tag}
    ${response}    GET On Session    dummyjson    /posts/tag/${tag}
    RETURN    ${response}

Buscar Tags de Posts
    ${response}    GET On Session    dummyjson    /posts/tags
    RETURN    ${response}

Buscar Lista de Tags de Posts
    ${response}    GET On Session    dummyjson    /posts/tag-list
    RETURN    ${response}

Buscar Posts por Busca
    [Arguments]    ${query}
    ${response}    GET On Session    dummyjson    /posts/search?q=${query}
    RETURN    ${response}
