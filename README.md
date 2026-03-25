# DummyJSON Automation Project

Projeto de automacao de testes funcionais para a API DummyJSON, desenvolvido com **Robot Framework** e **RequestsLibrary**.

## Estrutura
- `tests/`: suites funcionais organizadas por dominio e por tipo de fluxo
- `resources/`: arquitetura desacoplada `Common -> Resource -> Suite`
- `data/`: massa de dados local usada para validacao de contrato
- `docs/`: casos de uso completos para Auth, Products, Users, Carts, Posts, Comments, Todos, Quotes e Recipes
- `scripts/`: utilitarios auxiliares

## Status Atual
- ✅ Autenticação (Login)
- ✅ Produtos (GET e CRUD completo)
- ✅ Carts (GET e CRUD completo)
- ✅ Users (GET e CRUD completo)
- ✅ Posts e Comments (GET e CRUD completo)
- ✅ Todos (GET e CRUD completo)
- ✅ Quotes (GET operations)
- ✅ Recipes (GET e CRUD completo)
- ✅ Validacao estrutural via camada Resource
- ✅ Fluxos principais, alternativos e de excecao documentados
- ✅ Guardas de validacao para payloads e identificadores invalidos

## Como Executar
```bash
# Instalar dependências
pip install -r requirements.txt

# Validar sintaxe e encadeamento das suites
python -m robot --dryrun tests/

# Executar todos os testes com chamadas reais
robot -d results tests/
```

## Observacoes
- As suites validam contratos contra a massa local em `data/`.
- As operacoes de escrita da DummyJSON sao simuladas pela propria API.
- Para execucao real, o ambiente precisa resolver `dummyjson.com`.

## Planejamento
Ver `PLANNING.md` para a visão estratégica completa.
