*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Produtos
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /products    params=${params}
    RETURN    ${response}

Buscar Produto Por ID
    [Arguments]    ${id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /products/${id}    expected_status=${expected_status}
    RETURN    ${response}

Pesquisar Produto
    [Arguments]    ${query}
    ${params}    Create Dictionary    q=${query}
    ${response}    Executar Requisição DummyJSON    GET    /products/search    expected_status=any    params=${params}
    RETURN    ${response}

Obter Produto Da Massa Local
    [Arguments]    ${product_id}
    ${products}    Carregar Json Da Massa    products.json
    FOR    ${product}    IN    @{products}
        IF    '${product}[id]' == '${product_id}'    RETURN    ${product}
    END
    Fail    Produto ${product_id} não encontrado na massa local.

Resposta De Lista De Produtos Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    products    total    skip    limit
    ${products}    Set Variable    ${payload}[products]
    Should Not Be Empty    ${products}
    ${first_product}    Set Variable    ${products}[0]
    Resposta Deve Conter Chaves    ${first_product}    id    title    category    price

Resposta De Produto Deve Corresponder À Massa
    [Arguments]    ${response}    ${product_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Produto Da Massa Local    ${product_id}
    Resposta Deve Conter Chaves    ${payload}    id    title    category    price
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[title]    ${expected}[title]
    Should Be Equal As Strings    ${payload}[category]    ${expected}[category]

Resultados Da Pesquisa Devem Conter O Termo
    [Arguments]    ${response}    ${term}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    products    total
    Should Be True    ${payload}[total] > 0
    ${term_lower}    Convert To Lower Case    ${term}
    ${found}    Set Variable    ${FALSE}
    FOR    ${item}    IN    @{payload}[products]
        ${title_lower}    Convert To Lower Case    ${item}[title]
        ${desc}    Get From Dictionary    ${item}    description    default=${EMPTY}
        ${desc_lower}    Convert To Lower Case    ${desc}
        IF    '${term_lower}' in '${title_lower}' or '${term_lower}' in '${desc_lower}'
            ${found}    Set Variable    ${TRUE}
            BREAK
        END
    END
    Should Be True    ${found}    O termo '${term}' não foi encontrado em nenhum produto retornado.

Resposta Da Pesquisa De Produtos Deve Estar Vazia
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    products    total    skip    limit
    Should Be Equal As Integers    ${payload}[total]    0
    Should Be Empty    ${payload}[products]

Resposta De Produto Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
