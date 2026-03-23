*** Settings ***
Resource    common.resource

*** Keywords ***
Adicionar Post
    [Arguments]    ${title}    ${userId}
    &{body}    Create Dictionary    title=${title}    userId=${userId}
    ${response}    POST On Session    dummyjson    /posts/add    json=${body}    expected_status=any
    RETURN    ${response}

Atualizar Post
    [Arguments]    ${id}    ${data}
    ${response}    PUT On Session    dummyjson    /posts/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Atualizar Post Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    PATCH On Session    dummyjson    /posts/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Deletar Post
    [Arguments]    ${id}
    ${response}    DELETE On Session    dummyjson    /posts/${id}    expected_status=any
    RETURN    ${response}
