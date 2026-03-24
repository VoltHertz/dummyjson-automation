*** Settings ***
Documentation    Suite de leitura e escrita de comentários da API DummyJSON.
Resource    ../resources/common.resource
Resource    ../resources/comments_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    comments    regression

*** Test Cases ***
Listar Comentários Por Post Com Sucesso
    [Tags]    smoke    positive
    [Documentation]    Valida a listagem de comentários de um post específico.
    ${response}    Listar Comentários Por Post    1
    Resposta De Lista De Comentários Deve Ser Válida    ${response}

Buscar Comentário Específico
    [Tags]    smoke    positive
    [Documentation]    Valida um comentário específico contra a massa local.
    ${response}    Buscar Comentário Por ID    1
    Resposta De Comentário Deve Corresponder À Massa    ${response}    1

Buscar Comentário Inexistente
    [Tags]    negative
    [Documentation]    Valida o comportamento para comentário não cadastrado.
    ${response}    Buscar Comentário Por ID    999999
    Resposta De Comentário Não Encontrado Deve Ser Válida    ${response}

Adicionar Comentário Com Sucesso
    [Tags]    positive
    [Documentation]    Valida a criação de um novo comentário.
    ${response}    Adicionar Comentário    Comentário criado pelo Robot    1    1
    Resposta De Escrita De Comentário Deve Ser Válida    ${response}    Comentário criado pelo Robot    1

Atualizar Comentário Completo
    [Tags]    positive
    [Documentation]    Valida a atualização completa de um comentário.
    ${create_res}    Adicionar Comentário    Comentário original    1    1
    ${comment_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    body=Comentário atualizado por PUT    postId=1
    ${update_res}    Atualizar Comentário    ${comment_id}    ${update_data}
    Resposta De Escrita De Comentário Deve Ser Válida    ${update_res}    Comentário atualizado por PUT    1

Atualizar Comentário Parcialmente
    [Tags]    positive
    [Documentation]    Valida a atualização parcial de um comentário.
    ${create_res}    Adicionar Comentário    Comentário parcial    1    1
    ${comment_id}    Set Variable    ${create_res.json()}[id]
    ${update_data}    Create Dictionary    body=Comentário atualizado por PATCH
    ${update_res}    Atualizar Comentário Parcialmente    ${comment_id}    ${update_data}
    Resposta De Escrita De Comentário Deve Ser Válida    ${update_res}    Comentário atualizado por PATCH

Deletar Comentário E Validar
    [Tags]    positive
    [Documentation]    Valida a deleção lógica de um comentário.
    ${create_res}    Adicionar Comentário    Comentário para deletar    1    1
    ${comment_id}    Set Variable    ${create_res.json()}[id]
    ${delete_res}    Deletar Comentário    ${comment_id}
    Resposta De Exclusão De Comentário Deve Ser Válida    ${delete_res}    Comentário para deletar
