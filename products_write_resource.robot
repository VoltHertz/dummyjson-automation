*** Settings ***
Resource    common.resource

*** Keywords ***
Adicionar Produto
    [Arguments]    ${title}
    &{body}    Create Dictionary    title=${title}
    ${response}    POST On Session    dummyjson    /products/add    json=${body}    expected_status=any
    RETURN    ${response}

Atualizar Produto
    [Arguments]    ${id}    ${data}
    ${response}    PUT On Session    dummyjson    /products/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Atualizar Produto Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    PATCH On Session    dummyjson    /products/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Deletar Produto
    [Arguments]    ${id}
    ${response}    DELETE On Session    dummyjson    /products/${id}    expected_status=any
    RETURN    ${response}
