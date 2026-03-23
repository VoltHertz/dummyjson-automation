*** Settings ***
Documentation    Suite de escrita e simulacao de CRUD de produtos na API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/products_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    products    write    regression

*** Test Cases ***
Criar Produto com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a criacao de um novo produto.
    ${title}    Gerar Título De Produto De Teste    Produto Teste Robot Framework
    ${response}    Adicionar Produto    ${title}
    Resposta De Escrita De Produto Deve Ser Válida    ${response}    ${title}

Atualizar Produto Completo
    [Tags]    positive
    [Documentation]    Valida a atualizacao completa de um produto.
    ${original_title}    Gerar Título De Produto De Teste    Produto Antigo
    ${create_res}    Adicionar Produto    ${original_title}
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Montar Payload De Produto    Produto Atualizado Robot    199.99
    ${update_res}    Atualizar Produto    ${product_id}    ${update_data}
    Resposta De Escrita De Produto Deve Ser Válida    ${update_res}    Produto Atualizado Robot    199.99

Atualizar Produto Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualizacao parcial de um produto.
    ${original_title}    Gerar Título De Produto De Teste    Produto Original
    ${create_res}    Adicionar Produto    ${original_title}
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    price=299.99
    ${update_res}    Atualizar Produto Parcialmente    ${product_id}    ${update_data}
    Resposta De Escrita De Produto Deve Ser Válida    ${update_res}    ${original_title}    299.99

Deletar Produto e Validar
    [Tags]    positive
    [Documentation]    Valida a delecao de um produto e a flag isDeleted.
    ${title}    Gerar Título De Produto De Teste    Produto Para Deletar
    ${create_res}    Adicionar Produto    ${title}
    ${product_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Produto    ${product_id}
    Resposta De Exclusão De Produto Deve Ser Válida    ${delete_res}    ${title}
