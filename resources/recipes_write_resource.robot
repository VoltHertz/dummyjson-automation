*** Settings ***
Resource    common.resource

*** Keywords ***
Gerar Nome De Recipe De Teste
    [Arguments]    ${prefix}=Recipe Robot
    ${suffix}    Evaluate    str(__import__("time").time_ns())[-8:]
    RETURN    ${prefix} ${suffix}

Montar Payload De Recipe
    [Arguments]    ${name}    ${difficulty}=${NONE}
    &{payload}    Create Dictionary    name=${name}
    IF    $difficulty is not None
        Set To Dictionary    ${payload}    difficulty=${difficulty}
    END
    RETURN    ${payload}

Adicionar Recipe
    [Arguments]    ${name}    ${difficulty}=${NONE}
    ${payload}    Montar Payload De Recipe    ${name}    ${difficulty}
    ${response}    Executar Requisição DummyJSON    POST    /recipes/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Recipe
    [Arguments]    ${id}    ${data}
    ${response}    Executar Requisição DummyJSON    PUT    /recipes/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Recipe Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    Executar Requisição DummyJSON    PATCH    /recipes/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Recipe
    [Arguments]    ${id}
    ${response}    Executar Requisição DummyJSON    DELETE    /recipes/${id}    expected_status=any
    RETURN    ${response}

Resposta De Escrita De Recipe Deve Ser Válida
    [Arguments]    ${response}    ${expected_name}    ${expected_difficulty}=${NONE}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    name
    Should Be Equal As Strings    ${payload}[name]    ${expected_name}
    IF    $expected_difficulty is not None
        Should Be Equal As Strings    ${payload}[difficulty]    ${expected_difficulty}
    END

Resposta De Exclusão De Recipe Deve Ser Válida
    [Arguments]    ${response}    ${expected_name}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    name    isDeleted
    Should Be Equal As Strings    ${payload}[name]    ${expected_name}
    Should Be True    ${payload}[isDeleted]
