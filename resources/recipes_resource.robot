*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todas As Recipes
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /recipes    params=${params}
    RETURN    ${response}

Buscar Recipe Por ID
    [Arguments]    ${id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /recipes/${id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Recipes Por Busca
    [Arguments]    ${query}
    ${params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /recipes/search    expected_status=any    params=${params}
    RETURN    ${response}

Buscar Recipes Por Tag
    [Arguments]    ${tag}
    ${response}    Executar Requisição DummyJSON    GET    /recipes/tag/${tag}
    RETURN    ${response}

Buscar Recipes Por Meal
    [Arguments]    ${meal}
    ${response}    Executar Requisição DummyJSON    GET    /recipes/meal-type/${meal}
    RETURN    ${response}

Obter Recipe Da Massa Local
    [Arguments]    ${recipe_id}
    ${recipes}    Carregar Json Da Massa    recipes.json
    ${recipe}    Evaluate    next((item for item in $recipes if item["id"] == int($recipe_id)), None)
    Should Not Be Equal    ${recipe}    ${NONE}
    RETURN    ${recipe}

Resposta De Lista De Recipes Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    recipes    total    skip    limit
    Should Not Be Empty    ${payload}[recipes]
    ${first_recipe}    Set Variable    ${payload}[recipes][0]
    Resposta Deve Conter Chaves    ${first_recipe}    id    name    cuisine    difficulty

Resposta De Recipe Deve Corresponder À Massa
    [Arguments]    ${response}    ${recipe_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Recipe Da Massa Local    ${recipe_id}
    Resposta Deve Conter Chaves    ${payload}    id    name    cuisine    difficulty
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[name]    ${expected}[name]
    Should Be Equal As Strings    ${payload}[cuisine]    ${expected}[cuisine]
    Should Be Equal As Strings    ${payload}[difficulty]    ${expected}[difficulty]

Resposta De Coleção De Recipes Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    recipes    total    skip    limit
    ${recipes}    Set Variable    ${payload}[recipes]
    Should Be True    ${payload}[total] >= 0
    IF    ${payload}[total] > 0
        ${first_recipe}    Set Variable    ${recipes}[0]
        Resposta Deve Conter Chaves    ${first_recipe}    id    name    cuisine    difficulty
    END

Resultados Da Busca De Recipes Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    recipes    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${matches_term}    Evaluate    any($term_lower in f"{item['name']} {item['cuisine']}".lower() for item in $payload['recipes'])
    Should Be True    ${matches_term}

Resposta Da Busca De Recipes Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    recipes    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[recipes]

Resposta De Recipe Não Encontrada Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
