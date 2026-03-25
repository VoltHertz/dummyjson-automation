*** Settings ***
Documentation    Suite de leitura de recipes cobrindo paginacao, filtros, busca e excecoes.
Resource    ../resources/recipes_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    recipes    read    regression

*** Test Cases ***
Listar Recipes Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de receitas.
    ${response}    Listar Todas As Recipes    5    5
    ${payload}    Resposta De Lista De Recipes Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    5

Buscar Recipe Específica
    [Tags]    happy-path
    [Documentation]    Valida uma recipe especifica contra a massa local.
    ${response}    Buscar Recipe Por ID    1
    Resposta De Recipe Deve Corresponder À Massa    ${response}    1

Buscar Recipes Por Busca
    [Tags]    alternative
    [Documentation]    Valida a busca textual de receitas.
    ${response}    Buscar Recipes Por Busca    Pizza
    Resultados Da Busca De Recipes Devem Conter O Termo    ${response}    Pizza

Buscar Recipes Sem Resultado
    [Tags]    exception    negative
    [Documentation]    Valida a busca de receitas sem correspondencias.
    ${response}    Buscar Recipes Por Busca    receita_que_nao_existe_dummyjson
    Resposta Da Busca De Recipes Deve Estar Vazia    ${response}

Buscar Recipes Por Tag
    [Tags]    alternative
    [Documentation]    Valida a busca de receitas por tag.
    ${response}    Buscar Recipes Por Tag    Italian
    ${payload}    Resposta De Coleção De Recipes Deve Ser Válida    ${response}
    Coleção De Recipes Deve Conter A Tag    ${payload}    Italian

Buscar Recipes Por Meal
    [Tags]    alternative
    [Documentation]    Valida a busca de receitas por meal type.
    ${response}    Buscar Recipes Por Meal    Dinner
    ${payload}    Resposta De Coleção De Recipes Deve Ser Válida    ${response}
    Coleção De Recipes Deve Conter O Meal Type    ${payload}    Dinner

Buscar Recipe Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o comportamento para recipe nao cadastrada.
    ${response}    Buscar Recipe Por ID    999999
    Resposta De Recipe Não Encontrada Deve Ser Válida    ${response}

Buscar Recipe Com ID Inválido Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante a validacao de identificador antes da chamada HTTP.
    Run Keyword And Expect Error    *recipe_id deve ser um inteiro positivo.*    Buscar Recipe Por ID    abc
