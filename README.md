# DummyJSON Automation Project 🚀

Projeto de automação de testes funcionais para a API [DummyJSON](https://dummyjson.com/), desenvolvido com **Robot Framework** e **RequestsLibrary**.

## Estrutura
- `tests/`: Suítes de testes funcionais (positivos e negativos)
- `resources/`: Keywords compartilhadas, configurações de API e lógica de negócio
- `data/`: Massa de dados (JSON) extraída do repositório oficial
- `docs/`: Documentação da API e guias
- `.github/workflows/`: Pipeline de CI/CD
- `scripts/`: Scripts auxiliares e ferramentas de validação

## Status Atual
- ✅ Autenticação (Login)
- ✅ Produtos (GET e CRUD completo)
- ✅ Carts (GET e CRUD completo)
- ✅ Users (GET e CRUD completo)
- ✅ Posts e Comments (GET e CRUD completo)
- ✅ Todos (GET e CRUD completo)
- ✅ Quotes (GET operations)
- ✅ Recipes (GET e CRUD completo)
- ✅ Validação de integridade de dados (estrutural)
- 🔄 Relatórios detalhados do Robot Framework
- 🔄 Execução paralela de testes

## Como Executar
```bash
# Instalar dependências
pip install -r requirements.txt

# Executar todos os testes
robot -d results tests/

# Gerar relatório HTML
robot -d results --outputdir results tests/
```

## Planejamento
Ver `PLANNING.md` para a visão estratégica completa.
