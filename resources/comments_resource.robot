*** Settings ***
Resource    common.resource

*** Keywords ***
Listar Comentários por Post
    [Arguments]    ${postId}
    ${response}    GET On Session    dummyjson    /comments/post/${postId}
    RETURN    ${response}
