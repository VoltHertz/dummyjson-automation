*** Settings ***
Documentation    Suite de leitura de quotes da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/quotes_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    quotes    regression

*** Test Cases ***
Listar Quotes Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de quotes.
    ${response}    Listar Todas As Quotes    10    0
    Resposta De Lista De Quotes Deve Ser Válida    ${response}

Buscar Quote Específica
    [Tags]    smoke    positive
    [Documentation]    Valida uma quote específica contra a massa local.
    ${response}    Buscar Quote Por ID    1
    Resposta De Quote Deve Corresponder À Massa    ${response}    1

Buscar Quote Aleatória
    [Tags]    positive
    [Documentation]    Valida o retorno de uma quote aleatória.
    ${response}    Buscar Quote Aleatória
    Resposta De Quote Aleatória Deve Ser Válida    ${response}

Buscar Quote Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para quote não cadastrada.
    ${response}    Buscar Quote Por ID    999999
    Resposta De Quote Não Encontrada Deve Ser Válida    ${response}
