*** Settings ***
Documentation    Suite de leitura de todos da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/todos_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    todos    read    regression

*** Test Cases ***
Listar Todos Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de tarefas.
    ${response}    Listar Todos Os Todos    10    0
    Resposta De Lista De Todos Deve Ser Válida    ${response}

Buscar Todo Específico
    [Tags]    smoke    positive
    [Documentation]    Valida uma tarefa específica contra a massa local.
    ${response}    Buscar Todo Por ID    1
    Resposta De Todo Deve Corresponder À Massa    ${response}    1

Buscar Todo Aleatório
    [Tags]    positive
    [Documentation]    Valida o retorno de uma tarefa aleatória.
    ${response}    Buscar Todo Aleatório
    Resposta De Todo Aleatório Deve Ser Válida    ${response}

Buscar Todos Do Usuário
    [Tags]    positive
    [Documentation]    Valida a listagem de tarefas por usuário.
    ${response}    Buscar Todos Do Usuário    1
    Resposta De Coleção De Todos Deve Ser Válida    ${response}

Buscar Todo Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para tarefa não cadastrada.
    ${response}    Buscar Todo Por ID    999999
    Resposta De Todo Não Encontrado Deve Ser Válida    ${response}
