*** Settings ***
Documentation    Suite de comentarios cobrindo colecoes, busca individual, escrita e excecoes.
Resource    ../resources/comments_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    comments    regression

*** Test Cases ***
Listar Comentários Com Paginação Controlada
    [Tags]    smoke    happy-path
    [Documentation]    Valida a listagem paginada global de comentarios.
    ${response}    Listar Todos Os Comentários    5    0
    ${payload}    Resposta De Lista De Comentários Deve Ser Válida    ${response}
    Resposta Deve Refletir Paginacao    ${payload}    5    0

Listar Comentários Por Post Com Sucesso
    [Tags]    alternative
    [Documentation]    Valida a listagem de comentarios de um post especifico.
    ${response}    Listar Comentários Por Post    1
    ${payload}    Resposta De Lista De Comentários Deve Ser Válida    ${response}
    Coleção De Comentários Deve Pertencer Ao Post    ${payload}    1

Buscar Comentário Específico
    [Tags]    happy-path
    [Documentation]    Valida um comentario especifico contra a massa local.
    ${response}    Buscar Comentário Por ID    1
    Resposta De Comentário Deve Corresponder À Massa    ${response}    1

Buscar Comentário Inexistente
    [Tags]    exception    negative
    [Documentation]    Valida o comportamento para comentario nao cadastrado.
    ${response}    Buscar Comentário Por ID    999999
    Resposta De Comentário Não Encontrado Deve Ser Válida    ${response}

Adicionar Comentário Com Sucesso
    [Tags]    alternative
    [Documentation]    Valida a criacao de um novo comentario.
    ${response}    Adicionar Comentário    Comentario criado pelo Robot    1    1
    Resposta De Escrita De Comentário Deve Ser Válida    ${response}    Comentario criado pelo Robot    1

Atualizar Comentário Completo
    [Tags]    alternative
    [Documentation]    Valida a atualizacao completa de um comentario.
    ${comment_id}    Set Variable    1
    ${update_data}    Create Dictionary    body=Comentario atualizado por PUT    postId=1
    ${update_res}    Atualizar Comentário    ${comment_id}    ${update_data}
    Resposta De Escrita De Comentário Deve Ser Válida    ${update_res}    Comentario atualizado por PUT    1

Atualizar Comentário Parcialmente
    [Tags]    alternative
    [Documentation]    Valida a atualizacao parcial de um comentario.
    ${comment_id}    Set Variable    1
    ${update_data}    Create Dictionary    body=Comentario atualizado por PATCH
    ${update_res}    Atualizar Comentário Parcialmente    ${comment_id}    ${update_data}
    Resposta De Escrita De Comentário Deve Ser Válida    ${update_res}    Comentario atualizado por PATCH

Deletar Comentário E Validar
    [Tags]    alternative
    [Documentation]    Valida a delecao logica de um comentario.
    ${comment_id}    Set Variable    1
    ${delete_res}    Deletar Comentário    ${comment_id}
    Resposta De Exclusão De Comentário Deve Ser Válida    ${delete_res}    This is some awesome thinking!

Criar Comentário Sem Body Deve Falhar Na Camada Cliente
    [Tags]    exception    guard
    [Documentation]    Garante que payload sem body nao e enviado.
    Run Keyword And Expect Error    *body e obrigatorio.*    Adicionar Comentário    ${EMPTY}    1    1
