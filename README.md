# DummyJSON Automation Project 🚀

Projeto de automação de testes funcionais para a API [DummyJSON](https://dummyjson.com/), desenvolvido com **Robot Framework** e **RequestsLibrary**.

## Estrutura
- `tests/`: Suítes de testes funcionais (positivos e negativos)
- `resources/`: Keywords compartilhadas, configurações de API e lógica de negócio
- `data/`: Massa de dados (JSON) extraída do repositório oficial
- `docs/`: Documentação da API e guias
- `.github/workflows/`: Pipeline de CI/CD

## Como Executar
```bash
pip install -r requirements.txt
robot -d results tests/
```

## Status
- ✅ Autenticação (Login)
- ✅ Produtos (GET All, GET Single, Search)
- 🔄 Produtos (POST, PUT, PATCH, DELETE)
- ⏳ Carts, Users, Posts, etc.
