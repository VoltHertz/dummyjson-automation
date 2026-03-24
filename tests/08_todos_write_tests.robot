*** Settings ***
Documentation    Suite de escrita e simulacao de CRUD de todos na API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/todos_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    todos    write    regression

*** Test Cases ***
Criar Todo Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a criação de um novo todo.
    ${todo_title}    Gerar Título De Todo De Teste    Test Robot Todo
    ${response}    Adicionar Todo    ${todo_title}    1
    Resposta De Escrita De Todo Deve Ser Válida    ${response}    ${todo_title}    1

Atualizar Todo Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de uma tarefa.
    ${todo_title}    Gerar Título De Todo De Teste    Todo Completo
    ${create_res}    Adicionar Todo    ${todo_title}    1    ${FALSE}
    ${todo_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Montar Payload De Todo    Todo Completo Atualizado    1    ${TRUE}
    ${update_res}    Atualizar Todo    ${todo_id}    ${update_data}
    Resposta De Escrita De Todo Deve Ser Válida    ${update_res}    Todo Completo Atualizado    1    ${TRUE}

Atualizar Status Do Todo
    [Tags]    positive
    [Documentation]    Valida a atualização parcial do status completed.
    ${todo_title}    Gerar Título De Todo De Teste    Todo Incompleto
    ${create_res}    Adicionar Todo    ${todo_title}    1    ${FALSE}
    ${todo_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    completed=${TRUE}
    ${update_res}    Atualizar Todo Parcialmente    ${todo_id}    ${update_data}
    Resposta De Escrita De Todo Deve Ser Válida    ${update_res}    ${todo_title}    ${NONE}    ${TRUE}

Deletar Todo E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção lógica de uma tarefa.
    ${todo_title}    Gerar Título De Todo De Teste    Todo Para Deletar
    ${create_res}    Adicionar Todo    ${todo_title}    1
    ${todo_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Todo    ${todo_id}
    Resposta De Exclusão De Todo Deve Ser Válida    ${delete_res}    ${todo_title}
