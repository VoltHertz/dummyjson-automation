*** Settings ***
Documentation    Suite de leitura de produtos da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/products_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    products    read    regression

*** Test Cases ***
Listar Produtos com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a estrutura basica da listagem de produtos.
    ${res}    Listar Todos Os Produtos
    Resposta De Lista De Produtos Deve Ser Válida    ${res}

Buscar Produto Específico
    [Tags]    smoke    positive
    [Documentation]    Compara o produto retornado pela API com a massa local versionada.
    ${res}    Buscar Produto Por ID    1
    Resposta De Produto Deve Corresponder À Massa    ${res}    1

Pesquisar Produto Existente
    [Tags]    positive
    [Documentation]    Valida que a pesquisa retorna itens coerentes com o termo informado.
    ${res}    Pesquisar Produto    phone
    Resultados Da Pesquisa Devem Conter O Termo    ${res}    phone
