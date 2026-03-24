*** Settings ***
Library    Collections
Library    OperatingSystem
Library    RequestsLibrary
Library    String

*** Variables ***
${BASE_URL}         https://dummyjson.com
${SESSION_ALIAS}    dummyjson
${DATA_DIR}         ${CURDIR}${/}..${/}data

*** Keywords ***
Criar Sessão DummyJSON
    Delete All Sessions
    ${headers}    Create Dictionary    Accept=application/json    Content-Type=application/json
    Create Session    ${SESSION_ALIAS}    ${BASE_URL}    headers=${headers}

Garantir Status Da Resposta
    [Arguments]    ${response}    ${status_code}
    Status Should Be    ${status_code}    ${response}

Carregar Json Da Massa
    [Arguments]    ${file_name}
    ${path}    Normalize Path    ${DATA_DIR}${/}${file_name}
    ${content}    Get File    ${path}
    ${payload}    Evaluate    json.loads($content)    json
    RETURN    ${payload}

Executar Requisição DummyJSON
    [Arguments]    ${method}    ${endpoint}    ${expected_status}=any    ${params}=${NONE}    ${body}=${NONE}
    ${method}    Convert To Upper Case    ${method}
    IF    '${method}' == 'GET'
        ${response}    GET On Session    ${SESSION_ALIAS}    ${endpoint}    params=${params}    expected_status=${expected_status}
    ELSE IF    '${method}' == 'POST'
        ${response}    POST On Session    ${SESSION_ALIAS}    ${endpoint}    json=${body}    expected_status=${expected_status}
    ELSE IF    '${method}' == 'PUT'
        ${response}    PUT On Session    ${SESSION_ALIAS}    ${endpoint}    json=${body}    expected_status=${expected_status}
    ELSE IF    '${method}' == 'PATCH'
        ${response}    PATCH On Session    ${SESSION_ALIAS}    ${endpoint}    json=${body}    expected_status=${expected_status}
    ELSE IF    '${method}' == 'DELETE'
        ${response}    DELETE On Session    ${SESSION_ALIAS}    ${endpoint}    expected_status=${expected_status}
    ELSE
        Fail    Metodo HTTP nao suportado: ${method}
    END
    RETURN    ${response}

Resposta Deve Conter Chaves
    [Arguments]    ${payload}    @{expected_keys}
    FOR    ${key}    IN    @{expected_keys}
        Dictionary Should Contain Key    ${payload}    ${key}
    END

Resposta De Erro Deve Conter Texto
    [Arguments]    ${response}    ${status_code}    ${expected_text}
    Garantir Status Da Resposta    ${response}    ${status_code}
    ${payload}    Set Variable    ${response.json()}
    Resposta Deve Conter Chaves    ${payload}    message
    Should Contain    ${payload}[message]    ${expected_text}
