*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Carrinhos
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /carts    params=${params}
    RETURN    ${response}

Buscar Carrinho Por ID
    [Arguments]    ${cart_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${cart_id}    cart_id
    ${response}    Executar Requisição DummyJSON    GET    /carts/${cart_id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Carrinhos Do Usuário
    [Arguments]    ${user_id}
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    GET    /carts/user/${user_id}
    RETURN    ${response}

Montar Produto De Carrinho
    [Arguments]    ${product_id}    ${quantity}
    Validar Inteiro Positivo    ${product_id}    product_id
    Validar Inteiro Positivo    ${quantity}    quantity
    &{product}    Create Dictionary    id=${product_id}    quantity=${quantity}
    RETURN    ${product}

Montar Payload De Carrinho
    [Arguments]    ${user_id}    @{products}
    Validar Inteiro Positivo    ${user_id}    user_id
    Validar Lista Nao Vazia    ${products}    products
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
    Validar Inteiro Positivo    ${cart_id}    cart_id
    ${response}    Executar Requisição DummyJSON    PUT    /carts/${cart_id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Carrinho Parcialmente
    [Arguments]    ${cart_id}    ${data}
    Validar Inteiro Positivo    ${cart_id}    cart_id
    ${response}    Executar Requisição DummyJSON    PATCH    /carts/${cart_id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Carrinho
    [Arguments]    ${cart_id}
    Validar Inteiro Positivo    ${cart_id}    cart_id
    ${response}    Executar Requisição DummyJSON    DELETE    /carts/${cart_id}    expected_status=any
    RETURN    ${response}

Obter Carrinho Da Massa Local
    [Arguments]    ${cart_id}
    ${cart}    Obter Registro Da Massa Local    carts.json    id    ${cart_id}
    RETURN    ${cart}

Resposta De Lista De Carrinhos Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    carts    ${TRUE}    id    products    total    userId    totalProducts    totalQuantity
    RETURN    ${payload}

Resposta De Carrinho Deve Corresponder À Massa
    [Arguments]    ${response}    ${cart_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Carrinho Da Massa Local    ${cart_id}
    Resposta Deve Conter Chaves    ${payload}    id    products    total    userId    totalProducts    totalQuantity
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Integers    ${payload}[userId]    ${expected}[userId]
    Should Be Equal As Integers    ${payload}[totalProducts]    ${expected}[totalProducts]
    Should Be Equal As Integers    ${payload}[totalQuantity]    ${expected}[totalQuantity]

Resposta De Coleção De Carrinhos Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    carts    ${FALSE}    id    products    total    userId
    RETURN    ${payload}

Coleção De Carrinhos Deve Pertencer Ao Usuário
    [Arguments]    ${payload}    ${user_id}
    Colecao Deve Conter Apenas Itens Com Campo Igual A    ${payload}    carts    userId    ${user_id}

Resposta De Escrita De Carrinho Deve Ser Válida
    [Arguments]    ${response}    ${expected_user_id}    ${expected_total_products}
    Garantir Status Da Resposta Em    ${response}    200    201
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    products    totalProducts    userId
    Should Be Equal As Integers    ${payload}[userId]    ${expected_user_id}
    Should Be Equal As Integers    ${payload}[totalProducts]    ${expected_total_products}

Resposta De Exclusão De Carrinho Deve Ser Válida
    [Arguments]    ${response}    ${expected_user_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    userId    isDeleted
    Should Be Equal As Integers    ${payload}[userId]    ${expected_user_id}
    Should Be True    ${payload}[isDeleted]

Resposta De Carrinho Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
