*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Todos
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit=${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip=${skip}
    END
    ${response}    Executar Requisição DummyJSON    GET    /todos    params=${params}
    RETURN    ${response}

Buscar Todo Por ID
    [Arguments]    ${id}    ${expected_status}=any
    ${response}    Executar Requisição DummyJSON    GET    /todos/${id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Todo Aleatório
    ${response}    Executar Requisição DummyJSON    GET    /todos/random
    RETURN    ${response}

Buscar Todos Do Usuário
    [Arguments]    ${user_id}
    ${response}    Executar Requisição DummyJSON    GET    /todos/user/${user_id}
    RETURN    ${response}

Obter Todo Da Massa Local
    [Arguments]    ${todo_id}
    ${todos}    Carregar Json Da Massa    todos.json
    ${todo}    Evaluate    next((item for item in $todos if item["id"] == int($todo_id)), None)
    Should Not Be Equal    ${todo}    ${NONE}
    RETURN    ${todo}

Resposta De Lista De Todos Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    todos    total    skip    limit
    Should Not Be Empty    ${payload}[todos]
    ${first_todo}    Set Variable    ${payload}[todos][0]
    Resposta Deve Conter Chaves    ${first_todo}    id    todo    completed    userId

Resposta De Todo Deve Corresponder À Massa
    [Arguments]    ${response}    ${todo_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    ${expected}    Obter Todo Da Massa Local    ${todo_id}
    Resposta Deve Conter Chaves    ${payload}    id    todo    completed    userId
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[todo]    ${expected}[todo]
    Should Be Equal    ${payload}[completed]    ${expected}[completed]
    Should Be Equal As Integers    ${payload}[userId]    ${expected}[userId]

Resposta De Coleção De Todos Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    todos    total    skip    limit
    ${todos}    Set Variable    ${payload}[todos]
    Should Be True    ${payload}[total] >= 0
    IF    ${payload}[total] > 0
        ${first_todo}    Set Variable    ${todos}[0]
        Resposta Deve Conter Chaves    ${first_todo}    id    todo    completed    userId
    END

Resposta De Todo Aleatório Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    todo    completed    userId

Resposta De Todo Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
