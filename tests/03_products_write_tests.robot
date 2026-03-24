*** Settings ***
Documentation    Suite de escrita e simulacao de CRUD de produtos na API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/products_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    products    write    regression

*** Test Cases ***
Criar Produto Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a criação de um novo produto com payload mínimo.
    ${title}    Gerar Título De Produto De Teste    Produto Teste Robot Framework
    ${response}    Adicionar Produto    ${title}
    Resposta De Escrita De Produto Deve Ser Válida    ${response}    ${title}

Atualizar Produto Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de um produto.
    ${original_title}    Gerar Título De Produto De Teste    Produto Antigo
    ${create_res}    Adicionar Produto    ${original_title}
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Montar Payload De Produto    Produto Atualizado Robot    199.99
    ${update_res}    Atualizar Produto    ${product_id}    ${update_data}
    Resposta De Escrita De Produto Deve Ser Válida    ${update_res}    Produto Atualizado Robot    199.99

Atualizar Produto Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualização parcial de um produto.
    ${original_title}    Gerar Título De Produto De Teste    Produto Original
    ${create_res}    Adicionar Produto    ${original_title}
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    price=299.99
    ${update_res}    Atualizar Produto Parcialmente    ${product_id}    ${update_data}
    Resposta De Escrita De Produto Deve Ser Válida    ${update_res}    ${original_title}    299.99

Deletar Produto E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção de um produto e a flag de remoção lógica.
    ${title}    Gerar Título De Produto De Teste    Produto Para Deletar
    ${create_res}    Adicionar Produto    ${title}
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Produto    ${product_id}
    Resposta De Exclusão De Produto Deve Ser Válida    ${delete_res}    ${title}
