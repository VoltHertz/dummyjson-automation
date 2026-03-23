*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/comments_resource.robot
Suite Setup    Criar Sessão DummyJSON

*** Test Cases ***
Listar Comentários por Post com Sucesso
    [Documentation]    Valida a listagem de comentários de um post específico
    ${res}    Listar Comentários por Post    1
    Status Should Be    200    ${res}
    Should Be True    ${res.json()}[total] >= 0
    Dictionary Should Contain Key    ${res.json()}[comments]
