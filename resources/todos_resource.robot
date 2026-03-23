*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos os Todos
    ${response}    GET On Session    dummyjson    /todos
    RETURN    ${response}

Buscar Todo Específico
    [Arguments]    ${id}
    ${response}    GET On Session    dummyjson    /todos/${id}
    RETURN    ${response}

Buscar Todo Aleatório
    ${response}    GET On Session    dummyjson    /todos/random
    RETURN    ${response}

Buscar Todos do Usuário
    [Arguments]    ${userId}
    ${response}    GET On Session    dummyjson    /todos/user/${userId}
    RETURN    ${response}
