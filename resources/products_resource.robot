*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Produtos
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /products    params=${params}
    RETURN    ${response}

Buscar Produto Por ID
    [Arguments]    ${product_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${product_id}    product_id
    ${response}    Executar Requisição DummyJSON    GET    /products/${product_id}    expected_status=${expected_status}
    RETURN    ${response}

Pesquisar Produto
    [Arguments]    ${query}
    Validar Texto Obrigatorio    ${query}    query
    &{params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /products/search    expected_status=any    params=${params}
    RETURN    ${response}

Obter Produto Da Massa Local
    [Arguments]    ${product_id}
    ${product}    Obter Registro Da Massa Local    products.json    id    ${product_id}
    RETURN    ${product}

Resposta De Lista De Produtos Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    products    ${TRUE}    id    title    category    price
    RETURN    ${payload}

Resposta De Produto Deve Corresponder À Massa
    [Arguments]    ${response}    ${product_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Produto Da Massa Local    ${product_id}
    Resposta Deve Conter Chaves    ${payload}    id    title    category    price
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[title]    ${expected}[title]
    Should Be Equal As Strings    ${payload}[category]    ${expected}[category]

Resultados Da Pesquisa Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    products    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${found}    Set Variable    ${FALSE}
    ${products}    Get From Dictionary    ${payload}    products
    FOR    ${item}    IN    @{products}
        ${title_lower}    Convert To Lower Case    ${item}[title]
        ${description_lower}    Convert To Lower Case    ${item}[description]
        IF    $term_lower in $title_lower or $term_lower in $description_lower
            ${found}    Set Variable    ${TRUE}
            BREAK
        END
    END
    Should Be True    ${found}    O termo '${term}' não foi encontrado em nenhum produto retornado.
    RETURN    ${payload}

Resposta Da Pesquisa De Produtos Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    products    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[products]
    RETURN    ${payload}

Resposta De Produto Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
