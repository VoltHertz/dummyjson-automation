*** Settings ***
Documentation    Suite de escrita de todos cobrindo criacao, atualizacao, delecao e guardas.
Resource    ../resources/todos_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    todos    write    regression

*** Test Cases ***
Criar Todo Com Sucesso
    [Tags]    smoke    happy-path
    [Documentation]    Valida a criacao de um novo todo.
    ${todo_title}    Gerar Título De Todo De Teste    Test Robot Todo
    ${response}    Adicionar Todo    ${todo_title}    1
    Resposta De Escrita De Todo Deve Ser Válida    ${response}    ${todo_title}    1

Atualizar Todo Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de uma tarefa.
    ${todo_id}    Set Variable    1
    ${update_data}    Montar Payload De Todo    Todo Completo Atualizado    1    ${TRUE}
    ${update_res}    Atualizar Todo    ${todo_id}    ${update_data}
    Resposta De Escrita De Todo Deve Ser Válida    ${update_res}    Todo Completo Atualizado    1    ${TRUE}

Atualizar Status Do Todo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial do status completed.
    ${todo_id}    Set Variable    1
    ${update_data}    Create Dictionary    completed=${TRUE}
    ${update_res}    Atualizar Todo Parcialmente    ${todo_id}    ${update_data}
    Resposta De Escrita De Todo Deve Ser Válida    ${update_res}    Do something nice for someone you care about    ${NONE}    ${TRUE}

Deletar Todo E Validar
    [Tags]    alternative
    [Documentation]    Valida a delecao logica de uma tarefa.
    ${todo_id}    Set Variable    1
    ${delete_res}    Deletar Todo    ${todo_id}
    Resposta De Exclusão De Todo Deve Ser Válida    ${delete_res}    Do something nice for someone you care about

Criar Todo Sem Texto Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que payload sem descricao nao e enviado.
    Run Keyword And Expect Error    *todo e obrigatorio.*    Adicionar Todo    ${EMPTY}    1
