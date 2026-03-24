*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todas As Quotes
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /quotes    params=${params}
    RETURN    ${response}

Buscar Quote Por ID
    [Arguments]    ${id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /quotes/${id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Quote Aleatória
    ${response}    Executar Requisição DummyJSON    GET    /quotes/random
    RETURN    ${response}

Obter Quote Da Massa Local
    [Arguments]    ${quote_id}
    ${quotes}    Carregar Json Da Massa    quotes.json
    ${quote}    Evaluate    next((item for item in $quotes if item["id"] == int($quote_id)), None)
    Should Not Be Equal    ${quote}    ${NONE}
    RETURN    ${quote}

Resposta De Lista De Quotes Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    quotes    total    skip    limit
    Should Not Be Empty    ${payload}[quotes]
    ${first_quote}    Set Variable    ${payload}[quotes][0]
    Resposta Deve Conter Chaves    ${first_quote}    id    quote    author

Resposta De Quote Deve Corresponder À Massa
    [Arguments]    ${response}    ${quote_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Quote Da Massa Local    ${quote_id}
    Resposta Deve Conter Chaves    ${payload}    id    quote    author
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[quote]    ${expected}[quote]
    Should Be Equal As Strings    ${payload}[author]    ${expected}[author]

Resposta De Quote Aleatória Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    quote    author

Resposta De Quote Não Encontrada Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
