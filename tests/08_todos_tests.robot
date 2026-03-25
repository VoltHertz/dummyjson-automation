*** Settings ***
Documentation    Suite de leitura de todos cobrindo paginacao, filtros e excecoes.
Resource    ../resources/todos_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    todos    read    regression

*** Test Cases ***
Listar Todos Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de tarefas.
    ${response}    Listar Todos Os Todos    5    5
    ${payload}    Resposta De Lista De Todos Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    5

Buscar Todo Específico
    [Tags]    happy-path
    [Documentation]    Valida uma tarefa especifica contra a massa local.
    ${response}    Buscar Todo Por ID    1
    Resposta De Todo Deve Corresponder À Massa    ${response}    1

Buscar Todo Aleatório
    [Tags]    alternative
    [Documentation]    Valida o retorno de uma tarefa aleatoria.
    ${response}    Buscar Todo Aleatório
    Resposta De Todo Aleatório Deve Ser Válida    ${response}

Buscar Todos Do Usuário
    [Tags]    alternative
    [Documentation]    Valida a listagem de tarefas por usuario.
    ${response}    Buscar Todos Do Usuário    13
    ${payload}    Resposta De Coleção De Todos Deve Ser Válida    ${response}
    Coleção De Todos Deve Pertencer Ao Usuário    ${payload}    13

Buscar Todo Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o comportamento para tarefa nao cadastrada.
    ${response}    Buscar Todo Por ID    999999
    Resposta De Todo Não Encontrado Deve Ser Válida    ${response}

Buscar Todo Com ID Inválido Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante a validacao de identificador antes da chamada HTTP.
    Run Keyword And Expect Error    *todo_id deve ser um inteiro positivo.*    Buscar Todo Por ID    abc
