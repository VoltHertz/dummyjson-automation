*** Settings ***
Resource    common.resource

*** Keywords ***
Fazer Login
    [Arguments]    ${username}    ${password}
    &{body}    Create Dictionary    username=${username}    password=${password}
    ${response}    POST On Session    dummyjson    /auth/login    json=${body}    expected_status=any
    RETURN    ${response}
