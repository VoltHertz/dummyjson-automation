*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todas as Recipes
    ${response}    GET On Session    dummyjson    /recipes
    RETURN    ${response}

Buscar Recipe Específica
    [Arguments]    ${id}
    ${response}    GET On Session    dummyjson    /recipes/${id}
    RETURN    ${response}

Buscar Recipes por Busca
    [Arguments]    ${query}
    ${response}    GET On Session    dummyjson    /recipes/search?q=${query}
    RETURN    ${response}

Buscar Recipes por Tag
    [Arguments]    ${tag}
    ${response}    GET On Session    dummyjson    /recipes/tag/${tag}
    RETURN    ${response}

Buscar Recipes por Meal
    [Arguments]    ${meal}
    ${response}    GET On Session    dummyjson    /recipes/meal-type/${meal}
    RETURN    ${response}
