*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/products_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Listar Produtos com Sucesso
    ${res}    Listar Todos os Produtos
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] > 0

Buscar Produto Específico
    ${res}    Buscar Produto por ID    1
    Status Should Be    200    ${res}
    Should Be Equal As Strings    ${res.json()}[title]    Essence Mascara Cream Lash

Pesquisar Produto Existente
    ${res}    Pesquisar Produto    phone
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] > 0
