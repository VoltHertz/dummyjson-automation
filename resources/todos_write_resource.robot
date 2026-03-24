*** Settings ***
Resource    common.resource

*** Keywords ***
Gerar Título De Todo De Teste
    [Arguments]    ${prefix}=Todo Robot
    ${suffix}    Evaluate    str(__import__("time").time_ns())[-8:]
    RETURN    ${prefix} ${suffix}

Montar Payload De Todo
    [Arguments]    ${todo}    ${user_id}=${NONE}    ${completed}=${NONE}
    &{payload}    Create Dictionary    todo=${todo}
    IF    $user_id is not None
        Set To Dictionary    ${payload}    userId=${user_id}
    END
    IF    $completed is not None
        Set To Dictionary    ${payload}    completed=${completed}
    END
    RETURN    ${payload}

Adicionar Todo
    [Arguments]    ${todo}    ${user_id}    ${completed}=${NONE}
    ${payload}    Montar Payload De Todo    ${todo}    ${user_id}    ${completed}
    ${response}    Executar Requisição DummyJSON    POST    /todos/add    expected_status=any    body=${payload}
    RETURN    ${response}

Atualizar Todo
    [Arguments]    ${id}    ${data}
    ${response}    Executar Requisição DummyJSON    PUT    /todos/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Atualizar Todo Parcialmente
    [Arguments]    ${id}    ${data}
    ${response}    Executar Requisição DummyJSON    PATCH    /todos/${id}    expected_status=any    body=${data}
    RETURN    ${response}

Deletar Todo
    [Arguments]    ${id}
    ${response}    Executar Requisição DummyJSON    DELETE    /todos/${id}    expected_status=any
    RETURN    ${response}

Resposta De Escrita De Todo Deve Ser Válida
    [Arguments]    ${response}    ${expected_todo}    ${expected_user_id}=${NONE}    ${expected_completed}=${NONE}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    todo
    Should Be Equal As Strings    ${payload}[todo]    ${expected_todo}
    IF    $expected_user_id is not None
        Should Be Equal As Integers    ${payload}[userId]    ${expected_user_id}
    END
    IF    $expected_completed is not None
        Should Be Equal    ${payload}[completed]    ${expected_completed}
    END

Resposta De Exclusão De Todo Deve Ser Válida
    [Arguments]    ${response}    ${expected_todo}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    id    todo    isDeleted
    Should Be Equal As Strings    ${payload}[todo]    ${expected_todo}
    Should Be True    ${payload}[isDeleted]
