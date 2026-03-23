*** Settings ***
Resource    common.resource

*** Keywords ***
Gerar Título De Produto De Teste
    [Arguments]    ${prefix}=Produto Robot
    ${suffix}    Evaluate    str(__import__("time").time_ns())[-8:]
    RETURN    ${prefix} ${suffix}

Montar Payload De Produto
    [Arguments]    ${title}    ${price}=${NONE}
    &{payload}    Create Dictionary    title=${title}
    IF    $price is not None
        Set To Dictionary    ${payload}    price=${price}
    END
    RETURN    ${payload}

Adicionar Produto
    [Arguments]    ${title}    ${price}=${NONE}
    ${payload}    Montar Payload De Produto    ${title}    ${price}
    ${response}    Executar Requisição DummyJSON    POST    /products/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Produto
    [Arguments]    ${id}    ${data}
    ${response}    Executar Requisição DummyJSON    PUT    /products/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Produto Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    Executar Requisição DummyJSON    PATCH    /products/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Produto
    [Arguments]    ${id}
    ${response}    Executar Requisição DummyJSON    DELETE    /products/${id}    expected_status=any
    RETURN    ${response}

Resposta De Escrita De Produto Deve Ser Válida
    [Arguments]    ${response}    ${expected_title}    ${expected_price}=${NONE}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    title
    Should Be Equal As Strings    ${payload}[title]    ${expected_title}
    IF    $expected_price is not None
        Should Be Equal As Numbers    ${payload}[price]    ${expected_price}
    END

Resposta De Exclusão De Produto Deve Ser Válida
    [Arguments]    ${response}    ${expected_title}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    title    isDeleted
    Should Be True    ${payload}[isDeleted]
    Should Be Equal As Strings    ${payload}[title]    ${expected_title}
