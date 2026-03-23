*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/recipes_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Listar Recipes com Sucesso
    [Documentation]    Valida a listagem de todas as recipes
    ${res}    Listar Todas as Recipes
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] > 0

Buscar Recipe Específica
    [Documentation]    Valida a busca de uma recipe específica
    ${res}    Buscar Recipe Específica    1
    Status Should Be    200    ${res}
    Dictionary Should Contain Key    ${res.json()}[name]

Buscar Recipes por Busca
    [Documentation]    Valida a busca de recipes por termo
    ${res}    Buscar Recipes por Busca    Pizza
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0

Buscar Recipes por Tag
    [Documentation]    Valida a busca de recipes por tag
    ${res}    Buscar Recipes por Tag    Italian
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0

Buscar Recipes por Meal
    [Documentation]    Valida a busca de recipes por tipo de refeição
    ${res}    Buscar Recipes por Meal    Dinner
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0
