*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/quotes_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Listar Quotes com Sucesso
    [Documentation]    Valida a listagem de todas as quotes
    ${res}    Listar Todas as Quotes
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] > 0

Buscar Quote Específico
    [Documentation]    Valida a busca de uma quote específica
    ${res}    Buscar Quote Específico    1
    Status Should Be    200    ${res}
    Dictionary Should Contain Key    ${res.json()}[quote]
    Dictionary Should Contain Key    ${res.json()}[author]

Buscar Quote Aleatória
    [Documentation]    Valida a busca de uma quote aleatória
    ${res}    Buscar Quote Aleatória
    Status Should Be    200    ${res}
    Dictionary Should Contain Key    ${res.json()}[quote]
    Dictionary Should Contain Key    ${res.json()}[author]
