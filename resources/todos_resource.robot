*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Todos Os Todos
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}
    ${params}    Montar Parametros De Consulta    ${limit}    ${skip}
    ${response}    Executar Requisição DummyJSON    GET    /todos    params=${params}
    RETURN    ${response}

Buscar Todo Por ID
    [Arguments]    ${todo_id}    ${expected_status}=any
    Validar Inteiro Positivo    ${todo_id}    todo_id
    ${response}    Executar Requisição DummyJSON    GET    /todos/${todo_id}    expected_status=${expected_status}
    RETURN    ${response}

Buscar Todo Aleatório
    ${response}    Executar Requisição DummyJSON    GET    /todos/random
    RETURN    ${response}

Buscar Todos Do Usuário
    [Arguments]    ${user_id}
    Validar Inteiro Positivo    ${user_id}    user_id
    ${response}    Executar Requisição DummyJSON    GET    /todos/user/${user_id}
    RETURN    ${response}

Obter Todo Da Massa Local
    [Arguments]    ${todo_id}
    ${todo}    Obter Registro Da Massa Local    todos.json    id    ${todo_id}
    RETURN    ${todo}

Resposta De Lista De Todos Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    todos    ${TRUE}    id    todo    completed    userId
    RETURN    ${payload}

Resposta De Todo Deve Corresponder À Massa
    [Arguments]    ${response}    ${todo_id}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    ${expected}    Obter Todo Da Massa Local    ${todo_id}
    Resposta Deve Conter Chaves    ${payload}    id    todo    completed    userId
    Should Be Equal As Integers    ${payload}[id]    ${expected}[id]
    Should Be Equal As Strings    ${payload}[todo]    ${expected}[todo]
    Should Be Equal    ${payload}[completed]    ${expected}[completed]
    Should Be Equal As Integers    ${payload}[userId]    ${expected}[userId]

Resposta De Coleção De Todos Deve Ser Válida
    [Arguments]    ${response}
    ${payload}    Validar Estrutura De Colecao Paginada    ${response}    todos    ${TRUE}    id    todo    completed    userId
    RETURN    ${payload}

Coleção De Todos Deve Pertencer Ao Usuário
    [Arguments]    ${payload}    ${user_id}
    Colecao Deve Conter Apenas Itens Com Campo Igual A    ${payload}    todos    userId    ${user_id}

Resposta De Todo Aleatório Deve Ser Válida
    [Arguments]    ${response}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    id    todo    completed    userId

Resposta De Todo Não Encontrado Deve Ser Válida
    [Arguments]    ${response}
    Resposta De Erro Deve Conter Texto    ${response}    404    not found
