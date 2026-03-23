*** Settings ***
Resource    ../resources/common.resource
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Validar Integridade de Produtos
    [Documentation]    Valida se os dados retornados pela API têm a estrutura correta
    [Tags]    data-validation
    ${response}    GET On Session    dummyjson    /products?limit=5
    Status Should Be    200    ${response}
    ${products}    Set Variable    ${response.json()}[products]
    Should Be True    ${len(${products})} > 0
    Should Be True    $products[0].has_key('id')
    Should Be True    $products[0].has_key('title')
    Should Be True    $products[0].has_key('price')
    Should Be True    $products[0].has_key('category')

Validar Integridade de Usuários
    [Documentation]    Valida se os dados retornados pela API têm a estrutura correta
    [Tags]    data-validation
    ${response}    GET On Session    dummyjson    /users?limit=3
    Status Should Be    200    ${response}
    ${users}    Set Variable    ${response.json()}[users]
    Should Be True    ${len(${users})} > 0
    Should Be True    $users[0].has_key('id')
    Should Be True    $users[0].has_key('firstName')
    Should Be True    $users[0].has_key('lastName')
    Should Be True    $users[0].has_key('email')

Validar Campos Obrigatórios em Todos os Recursos
    [Documentation]    Valida campos obrigatórios para todos os recursos testados
    [Tags]    data-validation
    ${response}    GET On Session    dummyjson    /carts?limit=2
    Status Should Be    200    ${response}
    ${carts}    Set Variable    ${response.json()}[carts]
    Should Be True    ${len(${carts})} > 0
    Should Be True    $carts[0].has_key('id')
    Should Be True    $carts[0].has_key('userId')

    ${response}    GET On Session    dummyjson    /posts?limit=2
    Status Should Be    200    ${response}
    ${posts}    Set Variable    ${response.json()}[posts]
    Should Be True    ${len(${posts})} > 0
    Should Be True    $posts[0].has_key('id')
    Should Be True    $posts[0].has_key('title')
    Should Be True    $posts[0].has_key('body')

    ${response}    GET On Session    dummyjson    /todos?limit=2
    Status Should Be    200    ${response}
    ${todos}    Set Variable    ${response.json()}[todos]
    Should Be True    ${len(${todos})} > 0
    Should Be True    $todos[0].has_key('id')
    Should Be True    $todos[0].has_key('todo')
    Should Be True    $todos[0].has_key('completed')

    ${response}    GET On Session    dummyjson    /quotes?limit=2
    Status Should Be    200    ${response}
    ${quotes}    Set Variable    ${response.json()}[quotes]
    Should Be True    ${len(${quotes})} > 0
    Should Be True    $quotes[0].has_key('id')
    Should Be True    $quotes[0].has_key('quote')
    Should Be True    $quotes[0].has_key('author')

    ${response}    GET On Session    dummyjson    /recipes?limit=2
    Status Should Be    200    ${response}
    ${recipes}    Set Variable    ${response.json()}[recipes]
    Should Be True    ${len(${recipes})} > 0
    Should Be True    $recipes[0].has_key('id')
    Should Be True    $recipes[0].has_key('name')
    Should Be True    $recipes[0].has_key('instructions')
