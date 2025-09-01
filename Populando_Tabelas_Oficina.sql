-- Persistindo os dados nas tabelas.

-- Inserindo dados na tabela Cliente
INSERT INTO Cliente (PrimeiroNome, UltimoNome, Telefone, Endereco, Email, CPF) VALUES
('João', 'Silva', '(11) 99999-1111', 'Rua A, 123 - São Paulo', 'joao.silva@email.com', '111.222.333-44'),
('Maria', 'Santos', '(11) 99999-2222', 'Av. B, 456 - São Paulo', 'maria.santos@email.com', '222.333.444-55'),
('Pedro', 'Oliveira', '(11) 99999-3333', 'Rua C, 789 - São Paulo', 'pedro.oliveira@email.com', '333.444.555-66'),
('Ana', 'Costa', '(11) 99999-4444', 'Av. D, 101 - São Paulo', 'ana.costa@email.com', '444.555.666-77'),
('Carlos', 'Pereira', '(11) 99999-5555', 'Rua E, 202 - São Paulo', 'carlos.pereira@email.com', '555.666.777-88');

-- Inserindo dados na tabela Veiculo
INSERT INTO Veiculo (Modelo, Marca, Ano, Placa, kmAtual, Cliente_idCliente) VALUES
('Civic', 'Honda', 2020, 'ABC1D23', 45000.50, 1),
('Corolla', 'Toyota', 2019, 'DEF4G56', 38000.75, 2),
('Gol', 'Volkswagen', 2021, 'GHI7J89', 25000.25, 3),
('Onix', 'Chevrolet', 2022, 'KLM0N12', 15000.00, 4),
('HB20', 'Hyundai', 2020, 'OPQ3R45', 42000.80, 5);

-- Inserindo dados na tabela Equipe
INSERT INTO Equipe (nomeEquipe, Descricao) VALUES
('Equipe A', 'Especializada em motores'),
('Equipe B', 'Especializada em suspensão'),
('Equipe C', 'Especializada em elétrica');

-- Inserindo dados na tabela Mecanico
INSERT INTO Mecanico (Nome, Endereco, Especialidade, CPF, Telefone, Email, Equipe_idEquipe, dataContratacao, Situacao) VALUES
('José Almeida', 'Rua X, 100 - São Paulo', 'Mecânica de motores', '111.222.333-00', '(11) 98888-1111', 'jose.almeida@oficina.com', 1, '2020-01-15', 'Ativo'),
('Antônio Silva', 'Av. Y, 200 - São Paulo', 'Suspensão', '222.333.444-00', '(11) 98888-2222', 'antonio.silva@oficina.com', 2, '2019-03-20', 'Ativo'),
('Francisco Costa', 'Rua Z, 300 - São Paulo', 'Elétrica automotiva', '333.444.555-00', '(11) 98888-3333', 'francisco.costa@oficina.com', 3, '2021-05-10', 'Ativo'),
('Paulo Oliveira', 'Av. W, 400 - São Paulo', 'Injeção eletrônica', '444.555.666-00', '(11) 98888-4444', 'paulo.oliveira@oficina.com', 1, '2022-02-01', 'Ativo');

-- Inserindo dados na tabela PecaCatalogo
INSERT INTO PecaCatalogo (Nome, Fabricante, Codigo, valorPadrao, estoqueAtual, estoqueMinimo, Situacao) VALUES
('Filtro de Óleo', 'Bosch', 'BOS-FO123', 25.90, 50, 10, 'Em estoque'),
('Pastilha de Freio', 'TRW', 'TRW-PF456', 120.00, 30, 5, 'Em estoque'),
('Velas de Ignição', 'NGK', 'NGK-VI789', 45.00, 100, 20, 'Em estoque'),
('Óleo Motor 5W30', 'Mobil', 'MOB-OM012', 35.00, 80, 15, 'Em estoque'),
('Amortecedor Dianteiro', 'Monroe', 'MON-AD345', 280.00, 15, 3, 'Faltando');

-- Inserindo dados na tabela ReferenciaServico
INSERT INTO ReferenciaServico (descricaoServico, tempoEstimado, valorMaoDeObra, categoria, Situacao) VALUES
('Troca de óleo e filtro', '00:45:00', 80.00, 'Manutenção', 'Ativo'),
('Troca de pastilhas de freio', '01:30:00', 150.00, 'Reparo', 'Ativo'),
('Troca de velas de ignição', '00:30:00', 60.00, 'Manutenção', 'Ativo'),
('Alinhamento e balanceamento', '01:00:00', 120.00, 'Revisão', 'Ativo'),
('Diagnóstico elétrico', '00:30:00', 90.00, 'Reparo', 'Ativo');

-- Inserindo dados na tabela OrdemServico
INSERT INTO OrdemServico (numeroOS, dataEmissao, dataPrevisao, valorTotal, Situacao, dataConclusao, observacoes, Veiculo_idVeiculo, Equipe_idEquipe) VALUES
('OS-2024-0001', '2024-01-10', '2024-01-12', 0, 'Concluída', '2024-01-12', 'Veículo com ruído no motor', 1, 1),
('OS-2024-0002', '2024-01-15', '2024-01-17', 0, 'Em andamento', NULL, 'Freios rangendo', 2, 2),
('OS-2024-0003', '2024-01-20', '2024-01-22', 0, 'Aguardando aprovação', NULL, 'Troca de velas', 3, 1),
('OS-2024-0004', '2024-01-25', '2024-01-27', 0, 'Aprovada', NULL, 'Revisão completa', 4, 3),
('OS-2024-0005', '2024-02-01', '2024-02-03', 0, 'Cancelada', NULL, 'Cliente desistiu', 5, 2);

-- Inserindo dados na tabela OS_PecaItem
INSERT INTO OS_PecaItem (Quantidade, valorUnitario, OrdemServico_idOrdemServico, PecaCatalogo_idPecaCatalogo) VALUES
(2, 25.90, 1, 1),
(1, 120.00, 2, 2),
(4, 45.00, 3, 3),
(1, 35.00, 4, 4),
(2, 280.00, 5, 5);

-- Inserindo dados na tabela OS_ServicoItem
INSERT INTO OS_ServicoItem (Quantidade, valorUnitarioMaoDeObra, ReferenciaServico_idReferenciaServico, OrdemServico_idOrdemServico, Observacoes) VALUES
(1, 80.00, 1, 1, 'Troca realizada com sucesso'),
(1, 150.00, 2, 2, 'Pastilhas desgastadas'),
(1, 60.00, 3, 3, 'Velas carbonizadas'),
(1, 120.00, 4, 4, 'Alinhamento necessário'),
(1, 90.00, 5, 5, 'Problema no sistema elétrico');

-- Inserindo dados na tabela HistoricoDeStatus
INSERT INTO HistoricoDeStatus (Situacao, dataHora, Usuario, Observacoes, OrdemServico_idOrdemServico) VALUES
('Aguardando aprovação', '2024-01-10 09:00:00', 'sistema', 'OS criada', 1),
('Aprovada', '2024-01-10 10:30:00', 'joao.silva', 'Cliente aprovou orçamento', 1),
('Em andamento', '2024-01-11 08:00:00', 'jose.almeida', 'Iniciado serviço', 1),
('Concluída', '2024-01-12 16:00:00', 'jose.almeida', 'Serviço finalizado', 1),
('Aguardando aprovação', '2024-01-15 14:00:00', 'sistema', 'OS criada', 2);

-- Inserindo dados na tabela Agendamento
INSERT INTO Agendamento (numeroAgendamento, dataAgendamento, tipoServico, Situacao, Observacoes, Cliente_idCliente, Veiculo_idVeiculo, OrdemServico_idOrdemServico) VALUES
('AG-2024-0001', '2024-01-10 09:00:00', 'Troca de óleo', 'Concluído', 'Cliente pontual', 1, 1, 1),
('AG-2024-0002', '2024-01-15 10:00:00', 'Revisão de freios', 'Confirmado', 'Verificar pastilhas', 2, 2, 2),
('AG-2024-0003', '2024-01-20 11:00:00', 'Troca de velas', 'Agendado', 'Manutenção preventiva', 3, 3, 3),
('AG-2024-0004', '2024-01-25 14:00:00', 'Revisão completa', 'Agendado', 'Veículo novo', 4, 4, 4),
('AG-2024-0005', '2024-02-01 15:00:00', 'Diagnóstico', 'Cancelado', 'Cliente cancelou', 5, 5, 5);

-- Inserindo dados na tabela Pagamento
INSERT INTO Pagamento (numeroParcela, Valor, dataPagamento, dataVencimento, formaPagamento, Situacao, OrdemServico_idOrdemServico) VALUES
(1, 131.80, '2024-01-12', '2024-01-12', 'PIX', 'Pago', 1),
(1, 270.00, '2024-01-17', '2024-01-17', 'Cartão Crédito', 'Pago', 2),
(1, 240.00, '2024-01-22', '2024-01-22', 'Dinheiro', 'Pendente', 3),
(1, 155.00, '2024-01-27', '2024-01-27', 'Transferência', 'Pendente', 4),
(1, 650.00, '2024-02-03', '2024-02-03', 'Cartão Débito', 'Cancelado', 5);