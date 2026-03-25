*** Settings ***
Documentation    Suite de usuarios cobrindo listagem, busca, escrita e validacao defensiva.
Resource    ../resources/users_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    users    regression

*** Test Cases ***
Listar Usuários Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de usuarios.
    ${response}    Listar Todos Os Usuários    5    5
    ${payload}    Resposta De Lista De Usuários Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    5

Buscar Usuário Específico
    [Tags]    happy-path
    [Documentation]    Valida um usuario especifico contra a massa local.
    ${response}    Buscar Usuário Por ID    1
    Resposta De Usuário Deve Corresponder À Massa    ${response}    1

Pesquisar Usuário Existente
    [Tags]    alternative
    [Documentation]    Valida a pesquisa textual por usuarios.
    ${response}    Pesquisar Usuário    emily
    Resultados Da Pesquisa De Usuário Devem Conter O Termo    ${response}    emily

Pesquisar Usuário Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida a busca sem correspondencia.
    ${response}    Pesquisar Usuário    usuario_que_nao_existe_dummyjson
    Resposta Da Pesquisa De Usuário Deve Estar Vazia    ${response}

Buscar Usuário Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o tratamento para usuario nao encontrado.
    ${response}    Buscar Usuário Por ID    999999
    Resposta De Usuário Não Encontrado Deve Ser Válida    ${response}

Criar Usuário Com Sucesso
    [Tags]    alternative
    [Documentation]    Valida a criacao de um usuario com payload valido.
    ${response}    Adicionar Usuário    Robot    User    30    robot.user@example.com
    Resposta De Escrita De Usuário Deve Ser Válida    ${response}    Robot    User    30    robot.user@example.com

Atualizar Usuário Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de um usuario.
    ${user_id}    Set Variable    1
    ${update_data}    Montar Payload De Usuário    Novo    Nome    31    novo.nome@example.com
    ${update_res}    Atualizar Usuário    ${user_id}    ${update_data}
    Resposta De Escrita De Usuário Deve Ser Válida    ${update_res}    Novo    Nome    31    novo.nome@example.com

Atualizar Usuário Parcialmente
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial de um usuario.
    ${user_id}    Set Variable    1
    ${update_data}    Create Dictionary    age=32
    ${update_res}    Atualizar Usuário Parcialmente    ${user_id}    ${update_data}
    Resposta De Escrita De Usuário Deve Ser Válida    ${update_res}    Emily    Johnson    32

Deletar Usuário E Validar
    [Tags]    alternative
    [Documentation]    Valida a delecao logica de um usuario.
    ${user_id}    Set Variable    1
    ${delete_res}    Deletar Usuário    ${user_id}
    Resposta De Exclusão De Usuário Deve Ser Válida    ${delete_res}    Emily

Criar Usuário Com Email Inválido Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que emails invalidos sao bloqueados antes da chamada HTTP.
    Run Keyword And Expect Error    *email deve possuir formato valido.*    Adicionar Usuário    Robot    User    30    email-invalido
