*** Settings ***
Documentation    Suite de leitura de recipes da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/recipes_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    recipes    read    regression

*** Test Cases ***
Listar Recipes Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de receitas.
    ${response}    Listar Todas As Recipes    10    0
    Resposta De Lista De Recipes Deve Ser Válida    ${response}

Buscar Recipe Específica
    [Tags]    smoke    positive
    [Documentation]    Valida uma receita específica contra a massa local.
    ${response}    Buscar Recipe Por ID    1
    Resposta De Recipe Deve Corresponder À Massa    ${response}    1

Buscar Recipes Por Busca
    [Tags]    positive
    [Documentation]    Valida a busca de receitas por termo.
    ${response}    Buscar Recipes Por Busca    Pizza
    Resultados Da Busca De Recipes Devem Conter O Termo    ${response}    Pizza

Buscar Recipes Sem Resultado
    [Tags]    negative
    [Documentation]    Valida a busca de receitas sem correspondências.
    ${response}    Buscar Recipes Por Busca    receita_que_nao_existe_dummyjson
    Resposta Da Busca De Recipes Deve Estar Vazia    ${response}

Buscar Recipes Por Tag
    [Tags]    positive
    [Documentation]    Valida a busca de receitas por tag.
    ${response}    Buscar Recipes Por Tag    Italian
    Resposta De Coleção De Recipes Deve Ser Válida    ${response}

Buscar Recipes Por Meal
    [Tags]    positive
    [Documentation]    Valida a busca de receitas por tipo de refeição.
    ${response}    Buscar Recipes Por Meal    Dinner
    Resposta De Coleção De Recipes Deve Ser Válida    ${response}

Buscar Recipe Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para receita não cadastrada.
    ${response}    Buscar Recipe Por ID    999999
    Resposta De Recipe Não Encontrada Deve Ser Válida    ${response}
