*** Settings ***
Documentation    Suite de leitura de produtos da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/products_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    products    read    regression

*** Test Cases ***
Listar Produtos Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem paginada de produtos.
    ${response}    Listar Todos Os Produtos    10    0
    Resposta De Lista De Produtos Deve Ser Válida    ${response}

Buscar Produto Específico
    [Tags]    smoke    positive
    [Documentation]    Valida o contrato de um produto específico contra a massa local.
    ${response}    Buscar Produto Por ID    1
    Resposta De Produto Deve Corresponder À Massa    ${response}    1

Pesquisar Produto Existente
    [Tags]    positive
    [Documentation]    Valida que a pesquisa retorna itens coerentes com o termo informado.
    ${response}    Pesquisar Produto    phone
    Resultados Da Pesquisa Devem Conter O Termo    ${response}    phone

Pesquisar Produto Inexistente
    [Tags]    negative
    [Documentation]    Valida que uma pesquisa sem correspondência retorna coleção vazia.
    ${response}    Pesquisar Produto    termo_que_nao_existe_dummyjson
    Resposta Da Pesquisa De Produtos Deve Estar Vazia    ${response}

Buscar Produto Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento de produto inexistente.
    ${response}    Buscar Produto Por ID    999999
    Resposta De Produto Não Encontrado Deve Ser Válida    ${response}
