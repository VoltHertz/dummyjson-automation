*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/products_resource.robot
Resource    ../resources/products_write_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Criar Produto com Sucesso
    [Documentation]    Valida a criação de um novo produto
    ${response}    Adicionar Produto    Produto Teste Robot Framework
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()}    id
    Should Be Equal As Strings    ${response.json()}[title]    Produto Teste Robot Framework
    Log    Produto criado com ID: ${response.json()}[id]

Atualizar Produto Completo
    [Documentation]    Valida a atualização completa de um produto
    ${create_res}    Adicionar Produto    Produto Antigo
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    title=Produto Atualizado Robot    price=199.99
    ${update_res}    Atualizar Produto    ${product_id}    ${update_data}
    Status Should Be    200    ${update_res}
    Should Be Equal As Strings    ${update_res.json()}[title]    Produto Atualizado Robot
    Should Be Equal As Numbers    ${update_res.json()}[price]    199.99

Atualizar Produto Parcialmente
    [Documentation]    Valida a atualização parcial de um produto (PATCH)
    ${create_res}    Adicionar Produto    Produto Original
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    price=299.99
    ${update_res}    Atualizar Produto Parcialmente    ${product_id}    ${update_data}
    Status Should Be    200    ${update_res}
    Should Be Equal As Strings    ${update_res.json()}[title]    Produto Original
    Should Be Equal As Numbers    ${update_res.json()}[price]    299.99

Deletar Produto e Validar
    [Documentation]    Valida a deleção de um produto e a flag isDeleted
    ${create_res}    Adicionar Produto    Produto Para Deletar
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Produto    ${product_id}
    Status Should Be    200    ${delete_res}
    Dictionary Should Contain Key    ${delete_res.json()}    isDeleted
    Should Be True    ${delete_res.json()}[isDeleted]
    Should Be Equal As Strings    ${delete_res.json()}[title]    Produto Para Deletar
