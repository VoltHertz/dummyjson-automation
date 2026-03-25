*** Settings ***
Documentation    Suite de validacao estrutural utilizando apenas a camada Resource.
Resource    ../resources/products_resource.robot
Resource    ../resources/users_resource.robot
Resource    ../resources/carts_resource.robot
Resource    ../resources/posts_resource.robot
Resource    ../resources/comments_resource.robot
Resource    ../resources/todos_resource.robot
Resource    ../resources/quotes_resource.robot
Resource    ../resources/recipes_resource.robot
Suite Setup    Criar Sessão DummyJSON
Test Tags    data-validation    regression

*** Test Cases ***
Validar Contrato Das Coleções Principais
    [Documentation]    Valida a estrutura basica das colecoes principais expostas pela API.
    ${products_res}    Listar Todos Os Produtos    3    0
    Resposta De Lista De Produtos Deve Ser Válida    ${products_res}
    ${users_res}    Listar Todos Os Usuários    3    0
    Resposta De Lista De Usuários Deve Ser Válida    ${users_res}
    ${carts_res}    Listar Todos Os Carrinhos    3    0
    Resposta De Lista De Carrinhos Deve Ser Válida    ${carts_res}
    ${posts_res}    Listar Todos Os Posts    3    0
    Resposta De Lista De Posts Deve Ser Válida    ${posts_res}

Validar Contrato Das Coleções Complementares
    [Documentation]    Valida a estrutura basica das colecoes complementares e filtros principais.
    ${comments_res}    Listar Comentários Por Post    1
    ${comments_payload}    Resposta De Lista De Comentários Deve Ser Válida    ${comments_res}
    Coleção De Comentários Deve Pertencer Ao Post    ${comments_payload}    1
    ${todos_res}    Listar Todos Os Todos    3    0
    Resposta De Lista De Todos Deve Ser Válida    ${todos_res}
    ${quotes_res}    Listar Todas As Quotes    3    0
    Resposta De Lista De Quotes Deve Ser Válida    ${quotes_res}
    ${recipes_res}    Listar Todas As Recipes    3    0
    Resposta De Lista De Recipes Deve Ser Válida    ${recipes_res}

Validar Contratos Individuais Contra Massa Local
    [Documentation]    Valida alguns recursos individuais contra os fixtures locais.
    ${product_res}    Buscar Produto Por ID    1
    Resposta De Produto Deve Corresponder À Massa    ${product_res}    1
    ${user_res}    Buscar Usuário Por ID    1
    Resposta De Usuário Deve Corresponder À Massa    ${user_res}    1
    ${post_res}    Buscar Post Por ID    1
    Resposta De Post Deve Corresponder À Massa    ${post_res}    1
    ${todo_res}    Buscar Todo Por ID    1
    Resposta De Todo Deve Corresponder À Massa    ${todo_res}    1
    ${quote_res}    Buscar Quote Por ID    1
    Resposta De Quote Deve Corresponder À Massa    ${quote_res}    1
    ${recipe_res}    Buscar Recipe Por ID    1
    Resposta De Recipe Deve Corresponder À Massa    ${recipe_res}    1
