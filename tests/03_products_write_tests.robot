*** Settings ***
Documentation    Suite de escrita de produtos cobrindo criacao, atualizacao, delecao e guardas de payload.
Resource    ../resources/products_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    products    write    regression

*** Test Cases ***
Criar Produto Com Sucesso
    [Tags]    smoke    happy-path
    [Documentation]    Valida a criacao de um novo produto com payload minimo.
    ${title}    Gerar Título De Produto De Teste    Produto Teste Robot Framework
    ${response}    Adicionar Produto    ${title}
    Resposta De Escrita De Produto Deve Ser Válida    ${response}    ${title}

Atualizar Produto Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de um produto.
    ${original_title}    Gerar Título De Produto De Teste    Produto Antigo
    ${create_res}    Adicionar Produto    ${original_title}
    ${product_id}    Set Variable    1
    ${update_data}    Montar Payload De Produto    Produto Atualizado Robot    199.99
    ${update_res}    Atualizar Produto    ${product_id}    ${update_data}
    Resposta De Escrita De Produto Deve Ser Válida    ${update_res}    Produto Atualizado Robot    199.99

Atualizar Produto Parcialmente
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial de um produto.
    ${product_id}    Set Variable    1
    ${update_data}    Create Dictionary    price=299.99
    ${update_res}    Atualizar Produto Parcialmente    ${product_id}    ${update_data}
    Resposta De Escrita De Produto Deve Ser Válida    ${update_res}    Essence Mascara Lash Princess    299.99

Deletar Produto E Validar
    [Tags]    alternative
    [Documentation]    Valida a remocao logica de um produto.
    ${product_id}    Set Variable    1
    ${delete_res}    Deletar Produto    ${product_id}
    Resposta De Exclusão De Produto Deve Ser Válida    ${delete_res}    Essence Mascara Lash Princess

Criar Produto Sem Título Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que payload sem title nao sai da camada Resource.
    Run Keyword And Expect Error    *title e obrigatorio.*    Adicionar Produto    ${EMPTY}

Atualizar Produto Com ID Inválido Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que a atualizacao exige um identificador numerico positivo.
    ${update_data}    Montar Payload De Produto    Produto Valido    10
    Run Keyword And Expect Error    *product_id deve ser um inteiro positivo.*    Atualizar Produto    invalido    ${update_data}
