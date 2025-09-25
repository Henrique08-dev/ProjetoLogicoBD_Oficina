📁 Projeto Lógico de Banco de Dados para Oficina Mecânica

📋 Descrição do Projeto

Este projeto consiste na modelagem e implementação de um banco de dados relacional para gerenciamento completo de uma oficina mecânica. O sistema foi desenvolvido para controlar todas as operações, desde o agendamento de serviços até o faturamento e histórico de manutenções.

🎯 Objetivo

Criar um sistema robusto que permita:
- Gerenciar clientes e seus veículos
- Controlar ordens de serviço e equipes de mecânicos
- Administrar estoque de peças e serviços
- Monitorar agendamentos e pagamentos
- Gerar relatórios e análises de desempenho

🗃️ Estrutura do Banco de Dados

Principais Tabelas

| Tabela | Descrição |
|--------|-----------|
| `Cliente` | Cadastro de clientes da oficina |
| `Veiculo` | Veículos dos clientes |
| `Equipe` | Equipes de trabalho |
| `Mecanico` | Mecânicos e suas especialidades |
| `PecaCatalogo` | Catálogo de peças em estoque |
| `ReferenciaServico` | Serviços disponíveis |
| `OrdemServico` | Ordens de serviço |
| `OS_PecaItem` | Itens de peças utilizadas nas OS |
| `OS_ServicoItem` | Serviços realizados nas OS |
| `Agendamento` | Agendamentos de serviços |
| `Pagamento` | Controle financeiro |
| `HistoricoDeStatus` | Histórico de status das OS |

⚙️ Funcionalidades Implementadas

✅ Controle de Clientes e Veículos
- Cadastro completo de clientes com dados de contato
- Controle de múltiplos veículos por cliente
- Histórico de serviços por veículo

✅ Gestão de Ordens de Serviço
- Criação e acompanhamento de OS
- Múltiplos status (Aguardando aprovação, Em andamento, Concluída, etc.)
- Histórico completo de alterações de status

✅ Controle de Estoque
- Catálogo de peças com fabricantes e códigos
- Controle de estoque mínimo e atual
- Situação automática (Em estoque/Faltando)

✅ Agendamento e Calendarização
- Agendamento de serviços com horários
- Status de agendamento (Agendado, Confirmado, Concluído)
- Vinculação com ordens de serviço

✅ Gestão Financeira
- Controle de pagamentos por OS
- Múltiplas formas de pagamento
- Status financeiro (Pago, Pendente, Atrasado)

✅ Relatórios e Análises
- Faturamento por período
- Serviços mais realizados
- Desempenho de equipes
- Clientes fiéis

🛠️ Tecnologias Utilizadas

- **MySQL** 8.0+
- **SQL** para queries e procedures
- **Triggers** para cálculos automáticos
- **Constraints** para integridade dos dados
- **JOINs** para consultas complexas

📊 Principais Consultas Implementadas

Consultas Básicas
- Listagem de clientes, veículos e ordens de serviço
- Filtros por marca, status e período

Análises Avançadas
- Faturamento mensal e ticket médio
- Peças mais vendidas e estoque crítico
- Desempenho por equipe e mecânico
- Tempo médio de conclusão de serviços

Relatórios Gerenciais
- Clientes com maior volume de serviços
- Serviços por categoria e especialidade
- Controle de agendamentos e comparecimento
- Situação financeira e inadimplência

📈 Benefícios do Sistema

- **Centralização** de todas as informações da oficina
- **Automatização** de processos manuais
- **Melhoria** no atendimento ao cliente
- **Otimização** do controle de estoque
- **Aumento** da produtividade das equipes
- **Melhor** tomada de decisão através de relatórios

---

Desenvolvido como parte da Formação Suzano - Análise de Dados com Power BI - Digital Innovation One
