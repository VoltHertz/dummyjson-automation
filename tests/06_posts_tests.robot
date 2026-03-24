*** Settings ***
Documentation    Suite de leitura e escrita de posts da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/posts_resource.robot
Resource    ../resources/posts_write_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    posts    regression

*** Test Cases ***
Listar Posts Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de posts.
    ${response}    Listar Todos Os Posts    10    0
    Resposta De Lista De Posts Deve Ser Válida    ${response}

Buscar Post Específico
    [Tags]    smoke    positive
    [Documentation]    Valida um post específico contra a massa local.
    ${response}    Buscar Post Por ID    1
    Resposta De Post Deve Corresponder À Massa    ${response}    1

Buscar Posts Por Usuário
    [Tags]    positive
    [Documentation]    Valida a recuperação de posts por usuário.
    ${response}    Buscar Posts Por Usuário    1
    Resposta De Coleção De Posts Deve Ser Válida    ${response}

Buscar Posts Por Tag
    [Tags]    positive
    [Documentation]    Valida a recuperação de posts por tag.
    ${response}    Buscar Posts Por Tag    life
    Resposta De Coleção De Posts Deve Ser Válida    ${response}

Buscar Posts Por Busca
    [Tags]    positive
    [Documentation]    Valida a busca textual de posts.
    ${response}    Buscar Posts Por Busca    love
    Resultados Da Busca De Posts Devem Conter O Termo    ${response}    love

Buscar Posts Sem Resultado
    [Tags]    negative
    [Documentation]    Valida a busca textual quando não existem correspondências.
    ${response}    Buscar Posts Por Busca    termo_que_nao_existe_dummyjson
    Resposta Da Busca De Posts Deve Estar Vazia    ${response}

Buscar Post Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para um post não cadastrado.
    ${response}    Buscar Post Por ID    999999
    Resposta De Post Não Encontrado Deve Ser Válida    ${response}

Adicionar Post Com Sucesso
    [Tags]    positive
    [Documentation]    Valida a criação de um novo post.
    ${title}    Gerar Título De Post De Teste    Test Robot Post
    ${response}    Adicionar Post    ${title}    1    Corpo do post de teste
    Resposta De Escrita De Post Deve Ser Válida    ${response}    ${title}    1    Corpo do post de teste

Atualizar Post Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de um post.
    ${title}    Gerar Título De Post De Teste    Post Completo
    ${create_res}    Adicionar Post    ${title}    1    Corpo inicial
    ${post_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Montar Payload De Post    Post Atualizado    1    Corpo atualizado
    ${update_res}    Atualizar Post    ${post_id}    ${update_data}
    Resposta De Escrita De Post Deve Ser Válida    ${update_res}    Post Atualizado    1    Corpo atualizado

Atualizar Post Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualização parcial de um post.
    ${title}    Gerar Título De Post De Teste    Post Parcial
    ${create_res}    Adicionar Post    ${title}    1    Corpo original
    ${post_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    title=Post Atualizado Parcialmente
    ${update_res}    Atualizar Post Parcialmente    ${post_id}    ${update_data}
    Resposta De Escrita De Post Deve Ser Válida    ${update_res}    Post Atualizado Parcialmente

Deletar Post E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção lógica de um post.
    ${title}    Gerar Título De Post De Teste    Post Para Deletar
    ${create_res}    Adicionar Post    ${title}    1
    ${post_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Post    ${post_id}
    Resposta De Exclusão De Post Deve Ser Válida    ${delete_res}    ${title}
