*** Settings ***
Resource    common.resource

*** Keywords ***
Adicionar Recipe
    [Arguments]    ${name}
    &{body}    Create Dictionary    name=${name}
    ${response}    POST On Session    dummyjson    /recipes/add    json=${body}    expected_status=any
    RETURN    ${response}

Atualizar Recipe
    [Arguments]    ${id}    ${data}
    ${response}    PUT On Session    dummyjson    /recipes/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Atualizar Recipe Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    PATCH On Session    dummyjson    /recipes/${id}    json=${data}    expected_status=any
    RETURN    ${response}

Deletar Recipe
    [Arguments]    ${id}
    ${response}    DELETE On Session    dummyjson    /recipes/${id}    expected_status=any
    RETURN    ${response}
