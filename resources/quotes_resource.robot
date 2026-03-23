*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todas as Quotes
    ${response}    GET On Session    dummyjson    /quotes
    RETURN    ${response}

Buscar Quote Específico
    [Arguments]    ${id}
    ${response}    GET On Session    dummyjson    /quotes/${id}
    RETURN    ${response}

Buscar Quote Aleatório
    ${response}    GET On Session    dummyjson    /quotes/random
    RETURN    ${response}
