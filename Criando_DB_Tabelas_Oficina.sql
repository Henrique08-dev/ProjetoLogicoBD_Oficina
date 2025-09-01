-- Criando banco de dados Oficina
CREATE DATABASE Oficina;
USE Oficina;

-- Criando tabelas 
-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    PrimeiroNome VARCHAR(20) NOT NULL,
    UltimoNome VARCHAR(20) NOT NULL,
    Telefone VARCHAR(20) NOT NULL,
    Endereco VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Tabela Veículo
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Modelo VARCHAR(60) NOT NULL,
    Marca VARCHAR(60) NOT NULL,
    Ano INT NOT NULL,
    Placa VARCHAR(10) UNIQUE NOT NULL,
    kmAtual DECIMAL(10,2) NOT NULL DEFAULT 0,
    Cliente_idCliente INT NOT NULL,
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_veiculo_cliente 
        FOREIGN KEY (Cliente_idCliente) 
        REFERENCES Cliente(idCliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
-- Tabela Equipe
CREATE TABLE Equipe (
    idEquipe INT AUTO_INCREMENT PRIMARY KEY,
    nomeEquipe VARCHAR(50) NOT NULL UNIQUE,
    Descricao VARCHAR(200),
    dataCriacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Tabela Mecanico
CREATE TABLE Mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Endereco VARCHAR(100) NOT NULL,
    Especialidade VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(100),
    Equipe_idEquipe INT NOT NULL,
    dataContratacao DATE,
    Situacao ENUM('Ativo', 'Inativo') DEFAULT 'Ativo',
    CONSTRAINT fk_mecanico_equipe 
        FOREIGN KEY (Equipe_idEquipe) 
        REFERENCES Equipe(idEquipe)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
-- Tabela PecaCatalogo
CREATE TABLE PecaCatalogo (
    idPecaCatalogo INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Fabricante VARCHAR(100) NOT NULL,
    Codigo VARCHAR(50) UNIQUE NOT NULL,
    valorPadrao DECIMAL(10,2) NOT NULL CHECK (valorPadrao >= 0),
    estoqueAtual INT CHECK (estoqueAtual >= 0),
    estoqueMinimo INT DEFAULT 0 CHECK (estoqueMinimo >= 0),
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Situacao ENUM('Em estoque', 'Faltando') 
);
-- Tabela ReferenciaServico
CREATE TABLE ReferenciaServico (
    idReferenciaServico INT AUTO_INCREMENT PRIMARY KEY,
    descricaoServico VARCHAR(200) NOT NULL,
    tempoEstimado TIME,
    valorMaoDeObra DECIMAL(10,2) NOT NULL CHECK (valorMaoDeObra >= 0),
    categoria ENUM('Manutenção', 'Reparo', 'Revisão', 'Outros') DEFAULT 'Outros',
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Situacao ENUM('Ativo', 'Inativo') DEFAULT 'Ativo'
);
-- Tabela OrdemServico
CREATE TABLE OrdemServico (
    idOrdemServico INT AUTO_INCREMENT PRIMARY KEY,
    numeroOS VARCHAR(20) UNIQUE NOT NULL,
    dataEmissao DATE NOT NULL,
    dataPrevisao DATE,
    valorTotal DECIMAL(12,2) DEFAULT 0 CHECK (valorTotal >= 0),
    Situacao ENUM('Aguardando aprovação', 'Aprovada', 'Em andamento', 'Aguardando peças', 'Concluída', 'Cancelada') DEFAULT 'Aguardando aprovação',
    dataConclusao DATE,
    observacoes TEXT,
    Veiculo_idVeiculo INT NOT NULL,
    Equipe_idEquipe INT NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_os_veiculo 
        FOREIGN KEY (Veiculo_idVeiculo) 
        REFERENCES Veiculo(idVeiculo)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_os_equipe 
        FOREIGN KEY (Equipe_idEquipe) 
        REFERENCES Equipe(idEquipe)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
-- Tabela OS_PecaItem
CREATE TABLE OS_PecaItem (
    idOS_PecaItem INT AUTO_INCREMENT PRIMARY KEY,
    Quantidade INT NOT NULL CHECK (Quantidade > 0),
    valorUnitario DECIMAL(10,2) NOT NULL CHECK (valorUnitario >= 0),
    valorTotal DECIMAL(10,2) GENERATED ALWAYS AS (Quantidade * valorUnitario) STORED,
    OrdemServico_idOrdemServico INT NOT NULL,
    PecaCatalogo_idPecaCatalogo INT NOT NULL,
    dataInclusao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ospeca_os 
        FOREIGN KEY (OrdemServico_idOrdemServico) 
        REFERENCES OrdemServico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_ospeca_peca 
        FOREIGN KEY (PecaCatalogo_idPecaCatalogo) 
        REFERENCES PecaCatalogo(idPecaCatalogo)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
-- TabelaOS_ServicoItem
CREATE TABLE OS_ServicoItem (
    idOS_ServicoItem INT AUTO_INCREMENT PRIMARY KEY,
    Quantidade INT NOT NULL CHECK (Quantidade > 0),
    valorUnitarioMaoDeObra DECIMAL(10,2) NOT NULL CHECK (valorUnitarioMaoDeObra >= 0),
    valorTotal DECIMAL(10,2) GENERATED ALWAYS AS (Quantidade * valorUnitarioMaoDeObra) STORED,
    ReferenciaServico_idReferenciaServico INT NOT NULL,
    OrdemServico_idOrdemServico INT NOT NULL,
    dataInclusao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Observacoes TEXT,
    CONSTRAINT fk_osservico_servico 
        FOREIGN KEY (ReferenciaServico_idReferenciaServico) 
        REFERENCES ReferenciaServico(idReferenciaServico)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_osservico_os 
        FOREIGN KEY (OrdemServico_idOrdemServico) 
        REFERENCES OrdemServico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
-- Tabela HistoricoDeStatus
CREATE TABLE HistoricoDeStatus (
    idHistoricoDeStatus INT AUTO_INCREMENT PRIMARY KEY,
    Situacao ENUM('Aguardando aprovação', 'Aprovada', 'Em andamento', 'Aguardando peças', 'Concluída', 'Cancelada') NOT NULL,
    dataHora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Usuario VARCHAR(100) NOT NULL,
    Observacoes TEXT,
    OrdemServico_idOrdemServico INT NOT NULL,
    CONSTRAINT fk_historico_os 
        FOREIGN KEY (OrdemServico_idOrdemServico) 
        REFERENCES OrdemServico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
-- Tabela Agendamento
CREATE TABLE Agendamento (
    idAgendamento INT AUTO_INCREMENT PRIMARY KEY,
    numeroAgendamento VARCHAR(20) UNIQUE NOT NULL,
    dataAgendamento DATETIME NOT NULL,
    dataCadastroAgendamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipoServico VARCHAR(200) NOT NULL,
    Situacao ENUM('Agendado', 'Confirmado', 'Cancelado', 'Concluído', 'Não compareceu') DEFAULT 'Agendado',
    Observacoes TEXT,
    Cliente_idCliente INT NOT NULL,
    Veiculo_idVeiculo INT NOT NULL,
    OrdemServico_idOrdemServico INT NULL,
    CONSTRAINT fk_agendamento_cliente 
        FOREIGN KEY (Cliente_idCliente) 
        REFERENCES Cliente(idCliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_agendamento_veiculo 
        FOREIGN KEY (Veiculo_idVeiculo) 
        REFERENCES Veiculo(idVeiculo)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_agendamento_os 
        FOREIGN KEY (OrdemServico_idOrdemServico) 
        REFERENCES OrdemServico(idOrdemServico)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);
-- Tabela Pagamento
CREATE TABLE Pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    numeroParcela INT DEFAULT 1,
    Valor DECIMAL(12,2) NOT NULL CHECK (Valor > 0),
    dataPagamento DATE NOT NULL,
    dataVencimento DATE NOT NULL,
    formaPagamento ENUM('Dinheiro', 'Cartão Débito', 'Cartão Crédito', 'PIX', 'Transferência') NOT NULL,
    Situacao ENUM('Pendente', 'Pago', 'Atrasado', 'Cancelado') DEFAULT 'Pendente',
    OrdemServico_idOrdemServico INT NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pagamento_os 
        FOREIGN KEY (OrdemServico_idOrdemServico) 
        REFERENCES OrdemServico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
-- Criação dos triggers para o calculo automático da Ordem de Serviço (OS), para insert, update e delete, respectivamente.
DELIMITER //

CREATE TRIGGER atualizar_valor_total_os_insert
AFTER INSERT ON OS_PecaItem
FOR EACH ROW
BEGIN
    UPDATE OrdemServico os
    SET os.valorTotal = (
        SELECT COALESCE(SUM(pi.valorTotal), 0) + COALESCE(SUM(si.valorTotal), 0)
        FROM OS_PecaItem pi
        LEFT JOIN OS_ServicoItem si ON pi.OrdemServico_idOrdemServico = si.OrdemServico_idOrdemServico
        WHERE pi.OrdemServico_idOrdemServico = NEW.OrdemServico_idOrdemServico
    )
    WHERE os.idOrdemServico = NEW.OrdemServico_idOrdemServico;
END//

CREATE TRIGGER atualizar_valor_total_os_update
AFTER UPDATE ON OS_PecaItem
FOR EACH ROW
BEGIN
    UPDATE OrdemServico os
    SET os.valorTotal = (
        SELECT COALESCE(SUM(pi.valorTotal), 0) + COALESCE(SUM(si.valorTotal), 0)
        FROM OS_PecaItem pi
        LEFT JOIN OS_ServicoItem si ON pi.OrdemServico_idOrdemServico = si.OrdemServico_idOrdemServico
        WHERE pi.OrdemServico_idOrdemServico = NEW.OrdemServico_idOrdemServico
    )
    WHERE os.idOrdemServico = NEW.OrdemServico_idOrdemServico;
END//

CREATE TRIGGER atualizar_valor_total_os_delete
AFTER DELETE ON OS_PecaItem
FOR EACH ROW
BEGIN
    UPDATE OrdemServico os
    SET os.valorTotal = (
        SELECT COALESCE(SUM(pi.valorTotal), 0) + COALESCE(SUM(si.valorTotal), 0)
        FROM OS_PecaItem pi
        LEFT JOIN OS_ServicoItem si ON pi.OrdemServico_idOrdemServico = si.OrdemServico_idOrdemServico
        WHERE pi.OrdemServico_idOrdemServico = OLD.OrdemServico_idOrdemServico
    )
    WHERE os.idOrdemServico = OLD.OrdemServico_idOrdemServico;
END//

DELIMITER ;

