*** Settings ***
Resource    ../resources/common.resource
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Validar Integridade de Produtos
    [Documentation]    Valida se os dados retornados pela API são consistentes com a massa local
    [Tags]    data-validation
    ${response}    GET On Session    dummyjson    /products?limit=5
    Status Should Be    200    ${response}
    ${products}    Set Variable    ${response.json()}[products]
    Should Be True    ${len(${products})} > 0
    Dictionary Should Contain Key    ${products}[0]    id
    Dictionary Should Contain Key    ${products}[0]    title
    Dictionary Should Contain Key    ${products}[0]    price
    Dictionary Should Contain Key    ${products}[0]    category
    Dictionary Should Contain Key    ${products}[0]    stock

Validar Integridade de Usuários
    [Documentation]    Valida se os dados retornados pela API são consistentes com a massa local
    [Tags]    data-validation
    ${response}    GET On Session    dummyjson    /users?limit=3
    Status Should Be    200    ${response}
    ${users}    Set Variable    ${response.json()}[users]
    Should Be True    ${len(${users})} > 0
    Dictionary Should Contain Key    ${users}[0]    id
    Dictionary Should Contain Key    ${users}[0]    firstName
    Dictionary Should Contain Key    ${users}[0]    lastName
    Dictionary Should Contain Key    ${users}[0]    email
    Dictionary Should Contain Key    ${users}[0]    username

Validar Campos Obrigatórios em Todos os Recursos
    [Documentation]    Valida campos obrigatórios para todos os recursos testados
    [Tags]    data-validation
    ${response}    GET On Session    dummyjson    /carts?limit=2
    Status Should Be    200    ${response}
    ${carts}    Set Variable    ${response.json()}[carts]
    Should Be True    ${len(${carts})} > 0
    Dictionary Should Contain Key    ${carts}[0]    id
    Dictionary Should Contain Key    ${carts}[0]    userId

    ${response}    GET On Session    dummyjson    /posts?limit=2
    Status Should Be    200    ${response}
    ${posts}    Set Variable    ${response.json()}[posts]
    Should Be True    ${len(${posts})} > 0
    Dictionary Should Contain Key    ${posts}[0]    id
    Dictionary Should Contain Key    ${posts}[0]    title
    Dictionary Should Contain Key    ${posts}[0]    body
    Dictionary Should Contain Key    ${posts}[0]    userId

    ${response}    GET On Session    dummyjson    /todos?limit=2
    Status Should Be    200    ${response}
    ${todos}    Set Variable    ${response.json()}[todos]
    Should Be True    ${len(${todos})} > 0
    Dictionary Should Contain Key    ${todos}[0]    id
    Dictionary Should Contain Key    ${todos}[0]    todo
    Dictionary Should Contain Key    ${todos}[0]    completed

    ${response}    GET On Session    dummyjson    /quotes?limit=2
    Status Should Be    200    ${response}
    ${quotes}    Set Variable    ${response.json()}[quotes]
    Should Be True    ${len(${quotes})} > 0
    Dictionary Should Contain Key    ${quotes}[0]    id
    Dictionary Should Contain Key    ${quotes}[0]    quote
    Dictionary Should Contain Key    ${quotes}[0]    author

    ${response}    GET On Session    dummyjson    /recipes?limit=2
    Status Should Be    200    ${response}
    ${recipes}    Set Variable    ${response.json()}[recipes]
    Should Be True    ${len(${recipes})} > 0
    Dictionary Should Contain Key    ${recipes}[0]    id
    Dictionary Should Contain Key    ${recipes}[0]    name
    Dictionary Should Contain Key    ${recipes}[0]    instructions
