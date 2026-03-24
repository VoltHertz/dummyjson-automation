*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Carrinhos
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /carts    params=${params}
    RETURN    ${response}

Buscar Carrinho Por ID
    [Arguments]    ${cart_id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /carts/${cart_id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Carrinhos Do Usuário
    [Arguments]    ${user_id}
    ${response}    Executar Requisição DummyJSON    GET    /carts/user/${user_id}
    RETURN    ${response}

Montar Produto De Carrinho
    [Arguments]    ${product_id}    ${quantity}
    &{product}    Create Dictionary    id=${product_id}    quantity=${quantity}
    RETURN    ${product}

Montar Payload De Carrinho
    [Arguments]    ${user_id}    @{products}
    ${products_list}    Create List    @{products}
    &{payload}    Create Dictionary    userId=${user_id}    products=${products_list}
    RETURN    ${payload}

Adicionar Carrinho
    [Arguments]    ${user_id}    @{products}
    ${payload}    Montar Payload De Carrinho    ${user_id}    @{products}
    ${response}    Executar Requisição DummyJSON    POST    /carts/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Carrinho
    [Arguments]    ${cart_id}    ${data}
    ${response}    Executar Requisição DummyJSON    PUT    /carts/${cart_id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Carrinho Parcialmente
    [Arguments]    ${cart_id}    ${data}
    ${response}    Executar Requisição DummyJSON    PATCH    /carts/${cart_id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Carrinho
    [Arguments]    ${cart_id}
    ${response}    Executar Requisição DummyJSON    DELETE    /carts/${cart_id}    expected_status=any
    RETURN    ${response}

Obter Carrinho Da Massa Local
    [Arguments]    ${cart_id}
    ${carts}    Carregar Json Da Massa    carts.json
    ${cart}    Evaluate    next((item for item in $carts if item["id"] == int($cart_id)), None)
    Should Not Be Equal    ${cart}    ${NONE}
    RETURN    ${cart}

Resposta De Lista De Carrinhos Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    carts    total    skip    limit
    Should Not Be Empty    ${payload}[carts]
    ${first_cart}    Set Variable    ${payload}[carts][0]
    Resposta Deve Conter Chaves    ${first_cart}    id    products    total    userId    totalProducts    totalQuantity

Resposta De Carrinho Deve Corresponder À Massa
    [Arguments]    ${response}    ${cart_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Carrinho Da Massa Local    ${cart_id}
    Resposta Deve Conter Chaves    ${payload}    id    products    total    userId    totalProducts    totalQuantity
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Integers    ${payload}[userId]    ${expected}[userId]
    Should Be Equal As Integers    ${payload}[totalProducts]    ${expected}[totalProducts]
    Should Be Equal As Integers    ${payload}[totalQuantity]    ${expected}[totalQuantity]

Resposta De Coleção De Carrinhos Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    carts    total    skip    limit
    ${carts}    Set Variable    ${payload}[carts]
    Should Be True    ${payload}[total] >= 0
    IF    ${payload}[total] > 0
        ${first_cart}    Set Variable    ${carts}[0]
        Resposta Deve Conter Chaves    ${first_cart}    id    products    total    userId
    END

Resposta De Escrita De Carrinho Deve Ser Válida
    [Arguments]    ${response}    ${expected_user_id}    ${expected_total_products}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    products    totalProducts    userId
    Should Be Equal As Integers    ${payload}[userId]    ${expected_user_id}
    Should Be Equal As Integers    ${payload}[totalProducts]    ${expected_total_products}

Resposta De Exclusão De Carrinho Deve Ser Válida
    [Arguments]    ${response}    ${expected_user_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    userId    isDeleted
    Should Be Equal As Integers    ${payload}[userId]    ${expected_user_id}
    Should Be True    ${payload}[isDeleted]

Resposta De Carrinho Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
