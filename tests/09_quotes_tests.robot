*** Settings ***
Documentation    Suite de quotes cobrindo listagem, consulta individual, item aleatorio e excecoes.
Resource    ../resources/quotes_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    quotes    regression

*** Test Cases ***
Listar Quotes Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de quotes.
    ${response}    Listar Todas As Quotes    5    10
    ${payload}    Resposta De Lista De Quotes Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    10

Buscar Quote Específica
    [Tags]    happy-path
    [Documentation]    Valida uma quote especifica contra a massa local.
    ${response}    Buscar Quote Por ID    1
    Resposta De Quote Deve Corresponder À Massa    ${response}    1

Buscar Quote Aleatória
    [Tags]    alternative
    [Documentation]    Valida o retorno de uma quote aleatoria.
    ${response}    Buscar Quote Aleatória
    Resposta De Quote Aleatória Deve Ser Válida    ${response}

Buscar Quote Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o comportamento para quote nao cadastrada.
    ${response}    Buscar Quote Por ID    999999
    Resposta De Quote Não Encontrada Deve Ser Válida    ${response}

Buscar Quote Com ID Inválido Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que o identificador deve ser numerico positivo.
    Run Keyword And Expect Error    *quote_id deve ser um inteiro positivo.*    Buscar Quote Por ID    abc
