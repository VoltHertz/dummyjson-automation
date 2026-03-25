*** Settings ***
Documentation    Suite de escrita de recipes cobrindo criacao, atualizacao, delecao e guardas.
Resource    ../resources/recipes_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    recipes    write    regression

*** Test Cases ***
Adicionar Recipe Com Sucesso
    [Tags]    smoke    happy-path
    [Documentation]    Valida a criacao de uma nova recipe.
    ${recipe_name}    Gerar Nome De Recipe De Teste    Test Robot Recipe
    ${response}    Adicionar Recipe    ${recipe_name}
    Resposta De Escrita De Recipe Deve Ser Válida    ${response}    ${recipe_name}

Atualizar Recipe Parcialmente
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial de uma recipe.
    ${recipe_id}    Set Variable    1
    ${update_data}    Create Dictionary    name=Recipe Atualizada
    ${update_res}    Atualizar Recipe Parcialmente    ${recipe_id}    ${update_data}
    Resposta De Escrita De Recipe Deve Ser Válida    ${update_res}    Recipe Atualizada

Atualizar Recipe Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de uma recipe.
    ${recipe_id}    Set Variable    1
    ${update_data}    Montar Payload De Recipe    Nova Recipe Name    Easy
    ${update_res}    Atualizar Recipe    ${recipe_id}    ${update_data}
    Resposta De Escrita De Recipe Deve Ser Válida    ${update_res}    Nova Recipe Name    Easy

Deletar Recipe E Validar
    [Tags]    alternative
    [Documentation]    Valida a delecao logica de uma recipe.
    ${recipe_id}    Set Variable    1
    ${delete_res}    Deletar Recipe    ${recipe_id}
    Resposta De Exclusão De Recipe Deve Ser Válida    ${delete_res}    Classic Margherita Pizza

Criar Recipe Sem Nome Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que payload sem name nao e enviado.
    Run Keyword And Expect Error    *name e obrigatorio.*    Adicionar Recipe    ${EMPTY}
