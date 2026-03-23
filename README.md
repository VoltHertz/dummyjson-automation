# DummyJSON Automation Project

Projeto de automacao de testes funcionais para a API [DummyJSON](https://dummyjson.com/), desenvolvido com **Robot Framework** e **RequestsLibrary**.

## Estrutura
- `tests/`: suites Robot Framework organizadas por dominio
- `resources/`: keywords compartilhadas, setup HTTP e abstractions de negocio
- `data/`: massa local usada para validacoes de contrato minimamente versionadas
- `docs/`: documentacao de apoio e relatorios de qualidade
- `.github/workflows/`: pipeline de CI

## Cobertura Atual
- Autenticacao: login positivo e negativo
- Produtos leitura: listagem, busca por ID e pesquisa
- Produtos escrita: POST, PUT, PATCH e DELETE simulados pela API

## Como Executar
```bash
pip install -r requirements.txt
robot -d results tests/
```

Para validar somente a integridade da suite sem chamar a API:

```bash
robot --dryrun tests/
```

Observacao: a execucao real depende de acesso de rede e resolucao DNS para `dummyjson.com`.

## Qualidade
- Setup comum centralizado em `resources/common.resource`
- Validacoes reutilizaveis para status e payload
- Uso da massa local versionada para reduzir acoplamento a valores obsoletos

## Planejamento
Ver `PLANNING.md` e `docs/code_quality_review.md`.
