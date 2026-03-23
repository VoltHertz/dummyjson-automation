*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/recipes_resource.robot
Resource    ../resources/recipes_write_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Adicionar Recipe com Sucesso
    [Documentation]    Valida a criação de uma nova recipe
    ${response}    Adicionar Recipe    Test Robot Recipe
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()}[id]
    Should Be Equal As Strings    ${response.json()}[name]    Test Robot Recipe

Atualizar Recipe Parcialmente
    [Documentation]    Valida a atualização parcial de uma recipe (PATCH)
    ${create_res}    Adicionar Recipe    Update Recipe
    ${recipe_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    name=Recipe Atualizada
    ${update_res}    Atualizar Recipe Parcialmente    ${recipe_id}    ${update_data}
    Status Should Be    200    ${update_res}
    Should Be Equal As Strings    ${update_res.json()}[name]    Recipe Atualizada

Atualizar Recipe Completo
    [Documentation]    Valida a atualização completa de uma recipe (PUT)
    ${create_res}    Adicionar Recipe    Old Recipe
    ${recipe_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    name=Nova Recipe Name difficulty=Easy
    ${update_res}    Atualizar Recipe    ${recipe_id}    ${update_data}
    Status Should Be    200    ${update_res}
    Should Be Equal As Strings    ${update_res.json()}[name]    Nova Recipe Name

Deletar Recipe e Validar
    [Documentation]    Valida a deleção de uma recipe e a flag isDeleted
    ${create_res}    Adicionar Recipe    Recipe Para Deletar
    ${recipe_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Recipe    ${recipe_id}
    Status Should Be    200    ${delete_res}
    Dictionary Should Contain Key    ${delete_res.json()}[isDeleted]
    Should Be True    ${delete_res.json()}[isDeleted]
