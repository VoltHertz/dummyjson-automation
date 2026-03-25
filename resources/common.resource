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

Garantir Status Da Resposta Em
    [Arguments]    ${response}    @{status_codes}
    ${actual_status}    Set Variable    ${response.status_code}
    ${matched}    Set Variable    ${FALSE}
    FOR    ${expected_status}    IN    @{status_codes}
        IF    ${actual_status} == ${expected_status}
            ${matched}    Set Variable    ${TRUE}
            BREAK
        END
    END
    Should Be True    ${matched}    Status inesperado: ${actual_status}. Esperado um dos status: ${status_codes}

Carregar Json Da Massa
    [Arguments]    ${file_name}
    ${path}    Normalize Path    ${DATA_DIR}${/}${file_name}
    ${content}    Get File    ${path}
    ${payload}    Evaluate    json.loads($content)    json
    RETURN    ${payload}

Montar Parametros De Consulta
    [Arguments]    ${limit}=${NONE}    ${skip}=${NONE}    &{extra_params}
    ${params}    Create Dictionary
    IF    $limit is not None
        Set To Dictionary    ${params}    limit    ${limit}
    END
    IF    $skip is not None
        Set To Dictionary    ${params}    skip    ${skip}
    END
    FOR    ${key}    ${value}    IN    &{extra_params}
        IF    $value is not None
            Set To Dictionary    ${params}    ${key}    ${value}
        END
    END
    RETURN    ${params}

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

Extrair Payload Da Resposta
    [Arguments]    ${response}
    ${payload}    Set Variable    ${response.json()}
    RETURN    ${payload}

Resposta Deve Conter Chaves
    [Arguments]    ${payload}    @{expected_keys}
    FOR    ${key}    IN    @{expected_keys}
        Dictionary Should Contain Key    ${payload}    ${key}
    END

Obter Registro Da Massa Local
    [Arguments]    ${file_name}    ${field_name}    ${expected_value}
    ${records}    Carregar Json Da Massa    ${file_name}
    ${expected_value_as_text}    Convert To String    ${expected_value}
    FOR    ${record}    IN    @{records}
        ${current_value}    Get From Dictionary    ${record}    ${field_name}
        ${current_value_as_text}    Convert To String    ${current_value}
        IF    '${current_value_as_text}' == '${expected_value_as_text}'    RETURN    ${record}
    END
    Fail    Registro com ${field_name}=${expected_value} nao encontrado em ${file_name}.

Validar Texto Obrigatorio
    [Arguments]    ${value}    ${field_name}=campo
    IF    $value is None
        Fail    ${field_name} e obrigatorio.
    END
    ${normalized_value}    Convert To String    ${value}
    ${normalized_value}    Strip String    ${normalized_value}
    Should Not Be Empty    ${normalized_value}    ${field_name} e obrigatorio.

Validar Inteiro Positivo
    [Arguments]    ${value}    ${field_name}=campo
    ${value_as_text}    Convert To String    ${value}
    Should Match Regexp    ${value_as_text}    ^[1-9][0-9]*$    ${field_name} deve ser um inteiro positivo.

Validar Numero Nao Negativo
    [Arguments]    ${value}    ${field_name}=campo
    IF    $value is None
        RETURN
    END
    ${value_as_text}    Convert To String    ${value}
    Should Match Regexp    ${value_as_text}    ^(?:0|[1-9][0-9]*)(?:\\.[0-9]+)?$    ${field_name} deve ser um numero nao negativo.

Validar Email Simples
    [Arguments]    ${value}    ${field_name}=email
    IF    $value is None
        RETURN
    END
    ${value_as_text}    Convert To String    ${value}
    Should Match Regexp    ${value_as_text}    ^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$    ${field_name} deve possuir formato valido.

Validar Lista Nao Vazia
    [Arguments]    ${items}    ${field_name}=lista
    ${items_count}    Get Length    ${items}
    Should Be True    ${items_count} > 0    ${field_name} deve conter ao menos um item.

Validar Booleano Opcional
    [Arguments]    ${value}    ${field_name}=campo
    IF    $value is None
        RETURN
    END
    ${is_true}    Run Keyword And Return Status    Should Be Equal    ${value}    ${TRUE}
    ${is_false}    Run Keyword And Return Status    Should Be Equal    ${value}    ${FALSE}
    IF    not ${is_true} and not ${is_false}
        Fail    ${field_name} deve ser booleano.
    END

Validar Estrutura De Colecao Paginada
    [Arguments]    ${response}    ${collection_key}    ${require_non_empty}=${TRUE}    @{required_item_keys}
    Garantir Status Da Resposta    ${response}    200
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    ${collection_key}    total    skip    limit
    ${items}    Get From Dictionary    ${payload}    ${collection_key}
    IF    ${require_non_empty}
        Validar Lista Nao Vazia    ${items}    ${collection_key}
    END
    ${items_count}    Get Length    ${items}
    IF    ${items_count} > 0
        ${first_item}    Get From List    ${items}    0
        Resposta Deve Conter Chaves    ${first_item}    @{required_item_keys}
    END
    RETURN    ${payload}

Resposta Deve Refletir Paginacao
    [Arguments]    ${payload}    ${expected_limit}=${NONE}    ${expected_skip}=${NONE}
    IF    $expected_limit is not None
        Should Be Equal As Integers    ${payload}[limit]    ${expected_limit}
    END
    IF    $expected_skip is not None
        Should Be Equal As Integers    ${payload}[skip]    ${expected_skip}
    END

Colecao Deve Conter Apenas Itens Com Campo Igual A
    [Arguments]    ${payload}    ${collection_key}    ${field_name}    ${expected_value}
    ${items}    Get From Dictionary    ${payload}    ${collection_key}
    FOR    ${item}    IN    @{items}
        ${current_value}    Get From Dictionary    ${item}    ${field_name}
        Should Be Equal As Strings    ${current_value}    ${expected_value}
    END

Resposta De Erro Deve Conter Texto
    [Arguments]    ${response}    ${status_code}    ${expected_text}
    Garantir Status Da Resposta    ${response}    ${status_code}
    ${payload}    Extrair Payload Da Resposta    ${response}
    Resposta Deve Conter Chaves    ${payload}    message
    Should Contain    ${payload}[message]    ${expected_text}
