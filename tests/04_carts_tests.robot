*** Settings ***
Documentation    Suite de carrinhos cobrindo leitura, filtros, escrita e excecoes.
Resource    ../resources/carts_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    carts    regression

*** Test Cases ***
Listar Carrinhos Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de carrinhos.
    ${response}    Listar Todos Os Carrinhos    5    0
    ${payload}    Resposta De Lista De Carrinhos Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    0

Buscar Carrinho Específico
    [Tags]    happy-path
    [Documentation]    Valida um carrinho especifico contra a massa local.
    ${response}    Buscar Carrinho Por ID    1
    Resposta De Carrinho Deve Corresponder À Massa    ${response}    1

Buscar Carrinhos Do Usuário
    [Tags]    alternative
    [Documentation]    Valida o filtro de carrinhos por usuario.
    ${response}    Buscar Carrinhos Do Usuário    33
    ${payload}    Resposta De Coleção De Carrinhos Deve Ser Válida    ${response}
    Coleção De Carrinhos Deve Pertencer Ao Usuário    ${payload}    33

Criar Carrinho Com Sucesso
    [Tags]    alternative
    [Documentation]    Valida a criacao de um carrinho com dois produtos.
    ${product_1}    Montar Produto De Carrinho    1    2
    ${product_2}    Montar Produto De Carrinho    50    1
    ${response}    Adicionar Carrinho    1    ${product_1}    ${product_2}
    Resposta De Escrita De Carrinho Deve Ser Válida    ${response}    1    2

Atualizar Carrinho Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de um carrinho.
    ${cart_id}    Set Variable    1
    ${updated_product_1}    Montar Produto De Carrinho    1    4
    ${updated_product_2}    Montar Produto De Carrinho    2    1
    ${updated_products}    Create List    ${updated_product_1}    ${updated_product_2}
    ${update_data}    Create Dictionary    userId=1    products=${updated_products}
    ${update_res}    Atualizar Carrinho    ${cart_id}    ${update_data}
    Resposta De Escrita De Carrinho Deve Ser Válida    ${update_res}    1    2

Atualizar Carrinho Parcialmente
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial de um carrinho.
    ${cart_id}    Set Variable    1
    ${updated_product}    Montar Produto De Carrinho    3    5
    ${updated_products}    Create List    ${updated_product}
    ${update_data}    Create Dictionary    products=${updated_products}
    ${update_res}    Atualizar Carrinho Parcialmente    ${cart_id}    ${update_data}
    Resposta De Escrita De Carrinho Deve Ser Válida    ${update_res}    33    1

Deletar Carrinho E Validar
    [Tags]    alternative
    [Documentation]    Valida a delecao logica de um carrinho.
    ${cart_id}    Set Variable    1
    ${delete_res}    Deletar Carrinho    ${cart_id}
    Resposta De Exclusão De Carrinho Deve Ser Válida    ${delete_res}    33

Buscar Carrinho Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o tratamento de carrinho nao encontrado.
    ${response}    Buscar Carrinho Por ID    999999
    Resposta De Carrinho Não Encontrado Deve Ser Válida    ${response}

Criar Carrinho Sem Produtos Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que a camada Resource nao envia carrinhos sem itens.
    Run Keyword And Expect Error    *products deve conter ao menos um item.*    Montar Payload De Carrinho    1
