*** Settings ***
Documentation    Suite de leitura e escrita de usuários da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/users_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    users    regression

*** Test Cases ***
Listar Usuários Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de usuários.
    ${response}    Listar Todos Os Usuários    10    0
    Resposta De Lista De Usuários Deve Ser Válida    ${response}

Buscar Usuário Específico
    [Tags]    smoke    positive
    [Documentation]    Valida um usuário específico contra a massa local.
    ${response}    Buscar Usuário Por ID    1
    Resposta De Usuário Deve Corresponder À Massa    ${response}    1

Pesquisar Usuário Existente
    [Tags]    positive
    [Documentation]    Valida a busca de usuários por termo existente.
    ${response}    Pesquisar Usuário    emily
    Resultados Da Pesquisa De Usuário Devem Conter O Termo    ${response}    emily

Pesquisar Usuário Inexistente
    [Tags]    negative
    [Documentation]    Valida que a busca sem correspondência retorna coleção vazia.
    ${response}    Pesquisar Usuário    usuario_que_nao_existe_dummyjson
    Resposta Da Pesquisa De Usuário Deve Estar Vazia    ${response}

Buscar Usuário Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para usuário não cadastrado.
    ${response}    Buscar Usuário Por ID    999999
    Resposta De Usuário Não Encontrado Deve Ser Válida    ${response}

Criar Usuário Com Sucesso
    [Tags]    positive
    [Documentation]    Valida a criação de um usuário com dados válidos.
    ${response}    Adicionar Usuário    Robot    User    30    robot.user@example.com
    Resposta De Escrita De Usuário Deve Ser Válida    ${response}    Robot    User    30    robot.user@example.com

Atualizar Usuário Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de um usuário.
    ${create_res}    Adicionar Usuário    Old    Name    25    old.name@example.com
    ${user_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Montar Payload De Usuário    Novo    Nome    31    novo.nome@example.com
    ${update_res}    Atualizar Usuário    ${user_id}    ${update_data}
    Resposta De Escrita De Usuário Deve Ser Válida    ${update_res}    Novo    Nome    31    novo.nome@example.com

Atualizar Usuário Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualização parcial de um usuário.
    ${create_res}    Adicionar Usuário    Partial    User    29    partial.user@example.com
    ${user_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    age=32
    ${update_res}    Atualizar Usuário Parcialmente    ${user_id}    ${update_data}
    Resposta De Escrita De Usuário Deve Ser Válida    ${update_res}    Partial    User    32

Deletar Usuário E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção lógica de um usuário.
    ${create_res}    Adicionar Usuário    Delete    Me    28    delete.me@example.com
    ${user_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Usuário    ${user_id}
    Resposta De Exclusão De Usuário Deve Ser Válida    ${delete_res}    Delete
