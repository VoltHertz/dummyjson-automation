# Planejamento Estratégico de Automação - DummyJSON

## Visão Geral
Criar uma suite de testes de alta qualidade, desacoplada e escalável para a API DummyJSON, servindo como benchmark de excelência em Robot Framework.

## Estratégia de Massa de Dados
- **Massa Estática:** Utilizar os arquivos JSON baixados do repositório oficial (`data/*.json`) para validações de contrato e integridade.
- **Massa Dinâmica:** Implementar a biblioteca `Faker` para geração de dados em testes de criação (POST) para evitar colisões e garantir variabilidade.

## Arquitetura de Testes (Layers)
1. **Service Layer (Resources):** Keywords de baixo nível que realizam as chamadas HTTP.
2. **Business Layer (Keywords):** Lógica de negócio e abstrações (ex: "Criar Produto Válido").
3. **Test Layer (Tests):** Casos de teste focados em comportamento e asserções.

## Roadmap de Desenvolvimento
### Fase 1: Fundação (Concluída)
- Estrutura base, Autenticação e GET de Produtos.

### Fase 2: Escrita e Gerenciamento (Em andamento)
- Implementação de POST, PUT, PATCH e DELETE para todas as entidades.
- Foco inicial: Produtos e Usuários.

### Fase 3: Integração e Fluxos Completos
- Testes de ponta a ponta (ex: Login -> Adicionar ao Carrinho -> Checkout).

### Fase 4: Refinamento e CI/CD Avançado
- Relatórios detalhados, execução paralela e integração total com GitHub Actions.

## Melhores Práticas
- Nomes de keywords em Português para legibilidade de negócio (ou Inglês se preferir padronização técnica).
- Tags em todos os testes para execução seletiva.
- Setup e Teardown rigorosos para manter a independência dos testes.
