*** Settings ***
Documentation    Suite de leitura e escrita de carrinhos da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/carts_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    carts    regression

*** Test Cases ***
Listar Carrinhos Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de carrinhos.
    ${response}    Listar Todos Os Carrinhos    10    0
    Resposta De Lista De Carrinhos Deve Ser Válida    ${response}

Buscar Carrinho Específico
    [Tags]    smoke    positive
    [Documentation]    Valida um carrinho específico contra a massa local.
    ${response}    Buscar Carrinho Por ID    1
    Resposta De Carrinho Deve Corresponder À Massa    ${response}    1

Buscar Carrinhos Do Usuário
    [Tags]    positive
    [Documentation]    Valida a listagem de carrinhos associados a um usuário.
    ${response}    Buscar Carrinhos Do Usuário    33
    Resposta De Coleção De Carrinhos Deve Ser Válida    ${response}

Buscar Carrinho Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para um carrinho não cadastrado.
    ${response}    Buscar Carrinho Por ID    999999
    Resposta De Carrinho Não Encontrado Deve Ser Válida    ${response}

Criar Carrinho Com Sucesso
    [Tags]    positive
    [Documentation]    Valida a criação de um carrinho com dois produtos.
    ${product_1}    Montar Produto De Carrinho    1    2
    ${product_2}    Montar Produto De Carrinho    50    1
    ${response}    Adicionar Carrinho    1    ${product_1}    ${product_2}
    Resposta De Escrita De Carrinho Deve Ser Válida    ${response}    1    2

Atualizar Carrinho Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de um carrinho.
    ${product_1}    Montar Produto De Carrinho    1    2
    ${create_res}    Adicionar Carrinho    1    ${product_1}
    ${cart_id}    Set Variable    ${create_res.json()}[id]
    ${updated_product_1}    Montar Produto De Carrinho    1    4
    ${updated_product_2}    Montar Produto De Carrinho    2    1
    ${updated_products}    Create List    ${updated_product_1}    ${updated_product_2}
    ${update_data}    Create Dictionary    userId=1    products=${updated_products}
    ${update_res}    Atualizar Carrinho    ${cart_id}    ${update_data}
    Resposta De Escrita De Carrinho Deve Ser Válida    ${update_res}    1    2

Atualizar Carrinho Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualização parcial de um carrinho.
    ${product_1}    Montar Produto De Carrinho    3    1
    ${create_res}    Adicionar Carrinho    2    ${product_1}
    ${cart_id}    Set Variable    ${create_res.json()}[id]
    ${updated_product}    Montar Produto De Carrinho    3    5
    ${updated_products}    Create List    ${updated_product}
    ${update_data}    Create Dictionary    products=${updated_products}
    ${update_res}    Atualizar Carrinho Parcialmente    ${cart_id}    ${update_data}
    Resposta De Escrita De Carrinho Deve Ser Válida    ${update_res}    2    1

Deletar Carrinho E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção lógica de um carrinho.
    ${product_1}    Montar Produto De Carrinho    4    1
    ${create_res}    Adicionar Carrinho    7    ${product_1}
    ${cart_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Carrinho    ${cart_id}
    Resposta De Exclusão De Carrinho Deve Ser Válida    ${delete_res}    7
