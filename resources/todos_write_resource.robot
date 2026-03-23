*** Settings ***
Resource    common.resource

*** Keywords ***
Adicionar Todo
    [Arguments]    ${todo}    ${userId}
    &{body}    Create Dictionary    todo=${todo}    userId=${userId}
    ${response}    POST On Session    dummyjson    /todos/add    json=${body}    expected_status=any
    RETURN    ${response}

Atualizar Todo
    [Arguments]    ${id}    ${data}
    ${response}    PUT On Session    dummyjson    /todos/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Atualizar Todo Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    PATCH On Session    dummyjson    /todos/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Deletar Todo
    [Arguments]    ${id}
    ${response}    DELETE On Session    dummyjson    /todos/${id}    expected_status=any
    RETURN    ${response}
