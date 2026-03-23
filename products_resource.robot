*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos os Produtos
    ${response}    GET On Session    dummyjson    /products
    RETURN    ${response}

Buscar Produto por ID
    [Arguments]    ${id}
    ${response}    GET On Session    dummyjson    /products/${id}
    RETURN    ${response}

Pesquisar Produto
    [Arguments]    ${query}
    ${response}    GET On Session    dummyjson    /products/search?q=${query}
    RETURN    ${response}
