*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todas As Recipes
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /recipes    params=${params}
    RETURN    ${response}

Buscar Recipe Por ID
    [Arguments]    ${recipe_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${recipe_id}    recipe_id
    ${response}    Executar Requisição DummyJSON    GET    /recipes/${recipe_id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Recipes Por Busca
    [Arguments]    ${query}
    Validar Texto Obrigatorio    ${query}    query
    &{params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /recipes/search    expected_status=any    params=${params}
    RETURN    ${response}

Buscar Recipes Por Tag
    [Arguments]    ${tag}
    Validar Texto Obrigatorio    ${tag}    tag
    ${response}    Executar Requisição DummyJSON    GET    /recipes/tag/${tag}
    RETURN    ${response}

Buscar Recipes Por Meal
    [Arguments]    ${meal}
    Validar Texto Obrigatorio    ${meal}    meal
    ${response}    Executar Requisição DummyJSON    GET    /recipes/meal-type/${meal}
    RETURN    ${response}

Obter Recipe Da Massa Local
    [Arguments]    ${recipe_id}
    ${recipe}    Obter Registro Da Massa Local    recipes.json    id    ${recipe_id}
    RETURN    ${recipe}

Resposta De Lista De Recipes Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    recipes    ${TRUE}    id    name    cuisine    difficulty
    RETURN    ${payload}

Resposta De Recipe Deve Corresponder À Massa
    [Arguments]    ${response}    ${recipe_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Recipe Da Massa Local    ${recipe_id}
    Resposta Deve Conter Chaves    ${payload}    id    name    cuisine    difficulty
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[name]    ${expected}[name]
    Should Be Equal As Strings    ${payload}[cuisine]    ${expected}[cuisine]
    Should Be Equal As Strings    ${payload}[difficulty]    ${expected}[difficulty]

Resposta De Coleção De Recipes Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    recipes    ${TRUE}    id    name    cuisine    difficulty
    RETURN    ${payload}

Coleção De Recipes Deve Conter A Tag
    [Arguments]    ${payload}    ${expected_tag}
    ${recipes}    Get From Dictionary    ${payload}    recipes
    FOR    ${recipe}    IN    @{recipes}
        List Should Contain Value    ${recipe}[tags]    ${expected_tag}
    END

Coleção De Recipes Deve Conter O Meal Type
    [Arguments]    ${payload}    ${expected_meal}
    ${recipes}    Get From Dictionary    ${payload}    recipes
    FOR    ${recipe}    IN    @{recipes}
        List Should Contain Value    ${recipe}[mealType]    ${expected_meal}
    END

Resultados Da Busca De Recipes Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    recipes    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${found}    Set Variable    ${FALSE}
    ${recipes}    Get From Dictionary    ${payload}    recipes
    FOR    ${item}    IN    @{recipes}
        ${name_lower}    Convert To Lower Case    ${item}[name]
        ${cuisine_lower}    Convert To Lower Case    ${item}[cuisine]
        IF    '${term_lower}' in '${name_lower}' or '${term_lower}' in '${cuisine_lower}'
            ${found}    Set Variable    ${TRUE}
            BREAK
        END
    END
    Should Be True    ${found}    O termo '${term}' nao foi encontrado em nenhuma recipe retornada.
    RETURN    ${payload}

Resposta Da Busca De Recipes Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    recipes    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[recipes]
    RETURN    ${payload}

Resposta De Recipe Não Encontrada Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
