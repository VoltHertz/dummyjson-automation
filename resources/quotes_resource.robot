*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todas As Quotes
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /quotes    params=${params}
    RETURN    ${response}

Buscar Quote Por ID
    [Arguments]    ${quote_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${quote_id}    quote_id
    ${response}    Executar Requisição DummyJSON    GET    /quotes/${quote_id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Quote Aleatória
    ${response}    Executar Requisição DummyJSON    GET    /quotes/random
    RETURN    ${response}

Obter Quote Da Massa Local
    [Arguments]    ${quote_id}
    ${quote}    Obter Registro Da Massa Local    quotes.json    id    ${quote_id}
    RETURN    ${quote}

Resposta De Lista De Quotes Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    quotes    ${TRUE}    id    quote    author
    RETURN    ${payload}

Resposta De Quote Deve Corresponder À Massa
    [Arguments]    ${response}    ${quote_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Quote Da Massa Local    ${quote_id}
    Resposta Deve Conter Chaves    ${payload}    id    quote    author
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[quote]    ${expected}[quote]
    Should Be Equal As Strings    ${payload}[author]    ${expected}[author]

Resposta De Quote Aleatória Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    quote    author

Resposta De Quote Não Encontrada Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
