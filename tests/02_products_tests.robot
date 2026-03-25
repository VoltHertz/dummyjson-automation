*** Settings ***
Documentation    Suite de leitura de produtos cobrindo listagem, paginacao, busca e excecoes.
Resource    ../resources/products_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    products    read    regression

*** Test Cases ***
Listar Produtos Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de produtos com controle de limit e skip.
    ${response}    Listar Todos Os Produtos    5    10
    ${payload}    Resposta De Lista De Produtos Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    10

Buscar Produto Específico
    [Tags]    happy-path
    [Documentation]    Valida o contrato de um produto especifico contra a massa local.
    ${response}    Buscar Produto Por ID    1
    Resposta De Produto Deve Corresponder À Massa    ${response}    1

Pesquisar Produto Existente
    [Tags]    alternative
    [Documentation]    Valida a pesquisa textual com um termo existente.
    ${response}    Pesquisar Produto    Essence
    Resultados Da Pesquisa Devem Conter O Termo    ${response}    Essence

Pesquisar Produto Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida a busca sem correspondencia.
    ${response}    Pesquisar Produto    termo_que_nao_existe_dummyjson
    Resposta Da Pesquisa De Produtos Deve Estar Vazia    ${response}

Buscar Produto Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o tratamento para produto nao encontrado.
    ${response}    Buscar Produto Por ID    999999
    Resposta De Produto Não Encontrado Deve Ser Válida    ${response}

Buscar Produto Com ID Inválido Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que o identificador invalido e rejeitado na camada Resource.
    Run Keyword And Expect Error    *product_id deve ser um inteiro positivo.*    Buscar Produto Por ID    abc
