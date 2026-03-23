*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/todos_resource.robot
Resource    ../resources/todos_write_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Listar Todos com Sucesso
    ${res}    Listar Todos os Todos
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] > 0

Buscar Todo Específico
    ${res}    Buscar Todo Específico    1
    Status Should Be    200    ${res}
    Dictionary Should Contain Key    ${res.json()}[todo]

Buscar Todo Aleatório
    ${res}    Buscar Todo Aleatório
    Status Should Be    200    ${res}
    Dictionary Should Contain Key    ${res.json()}[todo]

Buscar Todos do Usuário
    ${res}    Buscar Todos do Usuário    1
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0

Adicionar Todo com Sucesso
    [Documentation]    Valida a criação de um novo todo
    ${response}    Adicionar Todo    Test Robot Todo    1
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()}[id]
    Should Be Equal As Strings    ${response.json()}[todo]    Test Robot Todo
    Should Be Equal As Numbers    ${response.json()}[userId]    1

Atualizar Status do Todo
    [Documentation]    Valida a atualização do status completed de um todo
    ${create_res}    Adicionar Todo    Todo Incompleto    1
    ${todo_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    completed=true
    ${update_res}    Atualizar Todo Parcialmente    ${todo_id}    ${update_data}
    Status Should Be    200    ${update_res}
    Should Be True    ${update_res.json()}[completed]

Deletar Todo e Validar
    [Documentation]    Valida a deleção de um todo e a flag isDeleted
    ${create_res}    Adicionar Todo    Todo Para Deletar    1
    ${todo_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Todo    ${todo_id}
    Status Should Be    200    ${delete_res}
    Dictionary Should Contain Key    ${delete_res.json()}[isDeleted]
    Should Be True    ${delete_res.json()}[isDeleted]
