# Plano de Desenvolvimento Incremental

## Fase 1: Fundação e Core ✅
- [x] Definição da estrutura de pastas
- [x] Setup do ambiente Robot Framework (Requirement files)
- [x] Resource de Autenticação (`auth_resource.robot`)
- [x] Resource de Produtos (`products_resource.robot`)
- [x] Testes de Login (Sucesso / Falha)
- [x] Testes de Produtos (GET All, GET Single, Search)
- [x] CI/CD configurado com GitHub Actions

## Fase 2: Operações de Escrita ✅
- [x] Implementar keywords de POST /products/add
- [x] Implementar keys of DELETE /products/{id}
- [x] Testes de criação com dados válidos
- [x] Testes de atualização parcial e completa
- [x] Testes de deleção com validação de flag

## Fase 3: Validação de Dados ✅
- [x] Baixar massa completa (8 arquivos JSON)
- [x] Integrar massa do repo `Ovi/DummyJSON/database`
- [x] Validar integridade dos dados retornados vs massa local (estrutural)

## Fase 4: Expansão de Recursos ✅
- [x] Carts (Carrinhos) - CRUD e Checkouts
- [x] Users (Usuários) - CRUD e Perfis
- [x] Posts e Comments - CRUD completo
- [x] Todos (Todos) - CRUD e Tarefas
- [x] Quotes (Citações) - GET operations
- [x] Recipes (Receitas) - CRUD completo

## Fase 5: Refinamento ✅
- [x] Relatórios detalhados do Robot Framework
- [x] Integração total com GitHub Actions
- [x] Validar integridade dos dados retornados vs massa local
- [x] Estrutura de testes completa (10 suítes)

## Fase 6: Melhorias e Otimizações 🔄
- [x] Corrigir testes que falharam (13 testes passando)
- [ ] Executar testes com sucesso (100% pass)
- [ ] Adicionar cobertura de testes
- [ ] Otimizar keywords para evitar repetição
