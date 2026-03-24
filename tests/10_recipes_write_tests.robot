*** Settings ***
Documentation    Suite de escrita e simulacao de CRUD de recipes na API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/recipes_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    recipes    write    regression

*** Test Cases ***
Adicionar Recipe Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a criação de uma nova receita.
    ${recipe_name}    Gerar Nome De Recipe De Teste    Test Robot Recipe
    ${response}    Adicionar Recipe    ${recipe_name}
    Resposta De Escrita De Recipe Deve Ser Válida    ${response}    ${recipe_name}

Atualizar Recipe Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualização parcial de uma recipe.
    ${recipe_name}    Gerar Nome De Recipe De Teste    Update Recipe
    ${create_res}    Adicionar Recipe    ${recipe_name}
    ${recipe_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    name=Recipe Atualizada
    ${update_res}    Atualizar Recipe Parcialmente    ${recipe_id}    ${update_data}
    Resposta De Escrita De Recipe Deve Ser Válida    ${update_res}    Recipe Atualizada

Atualizar Recipe Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de uma recipe.
    ${recipe_name}    Gerar Nome De Recipe De Teste    Old Recipe
    ${create_res}    Adicionar Recipe    ${recipe_name}
    ${recipe_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Montar Payload De Recipe    Nova Recipe Name    Easy
    ${update_res}    Atualizar Recipe    ${recipe_id}    ${update_data}
    Resposta De Escrita De Recipe Deve Ser Válida    ${update_res}    Nova Recipe Name    Easy

Deletar Recipe E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção lógica de uma recipe.
    ${recipe_name}    Gerar Nome De Recipe De Teste    Recipe Para Deletar
    ${create_res}    Adicionar Recipe    ${recipe_name}
    ${recipe_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Recipe    ${recipe_id}
    Resposta De Exclusão De Recipe Deve Ser Válida    ${delete_res}    ${recipe_name}
