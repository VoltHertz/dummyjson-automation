*** Settings ***
Documentation    Suite de posts cobrindo listagem, filtros, escrita e excecoes.
Resource    ../resources/posts_resource.robot
Resource    ../resources/posts_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    posts    regression

*** Test Cases ***
Listar Posts Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada de posts.
    ${response}    Listar Todos Os Posts    5    5
    ${payload}    Resposta De Lista De Posts Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    5

Buscar Post Específico
    [Tags]    happy-path
    [Documentation]    Valida um post especifico contra a massa local.
    ${response}    Buscar Post Por ID    1
    Resposta De Post Deve Corresponder À Massa    ${response}    1

Buscar Posts Por Usuário
    [Tags]    alternative
    [Documentation]    Valida o filtro de posts por usuario.
    ${response}    Buscar Posts Por Usuário    6
    ${payload}    Resposta De Coleção De Posts Deve Ser Válida    ${response}
    Coleção De Posts Deve Pertencer Ao Usuário    ${payload}    6

Buscar Posts Por Tag
    [Tags]    alternative
    [Documentation]    Valida o filtro de posts por tag.
    ${response}    Buscar Posts Por Tag    history
    ${payload}    Resposta De Coleção De Posts Deve Ser Válida    ${response}
    Coleção De Posts Deve Conter A Tag    ${payload}    history

Buscar Posts Por Busca
    [Tags]    alternative
    [Documentation]    Valida a busca textual de posts.
    ${response}    Buscar Posts Por Busca    mother
    Resultados Da Busca De Posts Devem Conter O Termo    ${response}    mother

Buscar Posts Sem Resultado
    [Tags]    exception    negative
    [Documentation]    Valida a busca textual quando nao existem correspondencias.
    ${response}    Buscar Posts Por Busca    termo_que_nao_existe_dummyjson
    Resposta Da Busca De Posts Deve Estar Vazia    ${response}

Buscar Post Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o comportamento para um post nao cadastrado.
    ${response}    Buscar Post Por ID    999999
    Resposta De Post Não Encontrado Deve Ser Válida    ${response}

Adicionar Post Com Sucesso
    [Tags]    alternative
    [Documentation]    Valida a criacao de um novo post.
    ${title}    Gerar Título De Post De Teste    Test Robot Post
    ${response}    Adicionar Post    ${title}    1    Corpo do post de teste
    Resposta De Escrita De Post Deve Ser Válida    ${response}    ${title}    1    Corpo do post de teste

Atualizar Post Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de um post.
    ${title}    Gerar Título De Post De Teste    Post Completo
    ${create_res}    Adicionar Post    ${title}    1    Corpo inicial
    ${post_id}    Set Variable    1
    ${update_data}    Montar Payload De Post    Post Atualizado    1    Corpo atualizado
    ${update_res}    Atualizar Post    ${post_id}    ${update_data}
    Resposta De Escrita De Post Deve Ser Válida    ${update_res}    Post Atualizado    1    Corpo atualizado

Atualizar Post Parcialmente
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial de um post.
    ${post_id}    Set Variable    1
    ${update_data}    Create Dictionary    title=Post Atualizado Parcialmente
    ${update_res}    Atualizar Post Parcialmente    ${post_id}    ${update_data}
    Resposta De Escrita De Post Deve Ser Válida    ${update_res}    Post Atualizado Parcialmente

Deletar Post E Validar
    [Tags]    alternative
    [Documentation]    Valida a delecao logica de um post.
    ${post_id}    Set Variable    1
    ${delete_res}    Deletar Post    ${post_id}
    Resposta De Exclusão De Post Deve Ser Válida    ${delete_res}    His mother had always taught him

Criar Post Sem Título Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que payload sem title nao sai da camada Resource.
    Run Keyword And Expect Error    *title e obrigatorio.*    Adicionar Post    ${EMPTY}    1    Corpo valido
