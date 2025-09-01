-- Realizando as consultas
-- Consultas simples utilizando o select
-- Listar todos os clientes
SELECT * FROM Cliente;

-- Listar todos os veiculos
SELECT * FROM Veiculo;

-- Listar todas as ordens de serviço
SELECT * FROM OrdemServico;

-- Utilizando filtros com WHERE Statement
-- Clientes que possuem @gmail.com (todos os inserts foram com @email.com)
SELECT * FROM Cliente WHERE Email LIKE '%@gmail.com';

-- Veiculos da marca Honda
SELECT * FROM Veiculo WHERE Marca = 'Honda';

-- Ordens de serviço já concluidas
SELECT * FROM OrdemServico WHERE Situacao = 'Concluída';

-- Verificar se todas as peças estão com o estoque maior que o estoque minimo
SELECT * FROM PecaCatalogo WHERE estoqueAtual > estoqueMinimo;

-- Expressões para gerar atributos derivados
-- Valor total por ordem de serviço com detalhes
SELECT 
    os.numeroOS,
    os.dataEmissao,
    COALESCE(SUM(pi.valorTotal), 0) AS TotalPecas,
    COALESCE(SUM(si.valorTotal), 0) AS TotalServicos,
    (COALESCE(SUM(pi.valorTotal), 0) + COALESCE(SUM(si.valorTotal), 0)) AS ValorTotal
FROM OrdemServico os
LEFT JOIN OS_PecaItem pi ON os.idOrdemServico = pi.OrdemServico_idOrdemServico
LEFT JOIN OS_ServicoItem si ON os.idOrdemServico = si.OrdemServico_idOrdemServico
GROUP BY os.idOrdemServico;

-- Nome completo do cliente e tempo do veículo
SELECT 
    CONCAT(PrimeiroNome, ' ', UltimoNome) AS NomeCompleto,
    Modelo,
    Marca,
    (YEAR(CURDATE()) - Ano) AS TempoVeiculo
FROM Cliente c
JOIN Veiculo v ON c.idCliente = v.Cliente_idCliente;

-- Ordenação dos dados com ORDER BY
-- Clientes ordenados por nome
SELECT * FROM Cliente ORDER BY PrimeiroNome, UltimoNome;

-- Veiculos ordenados por ano, do maior para o menor DESC
SELECT * FROM Veiculo ORDER BY Ano DESC;

-- Ordens de serviço por valor total, também decrescente
SELECT 
    os.numeroOS,
    os.dataEmissao,
    os.valorTotal
FROM OrdemServico os
ORDER BY os.valorTotal DESC;

-- Condições de filtros ao grupo HAVING Statement
-- Cliente com 1 ou mais veículos
SELECT 
    c.idCliente,
    CONCAT(c.PrimeiroNome, ' ', c.UltimoNome) AS Cliente,
    COUNT(v.idVeiculo) AS TotalVeiculos
FROM Cliente c
JOIN Veiculo v ON c.idCliente = v.Cliente_idCliente
GROUP BY c.idCliente
HAVING COUNT(v.idVeiculo) >= 1;

-- Equipes com mais de 1 mecânico
SELECT 
    e.nomeEquipe,
    COUNT(m.idMecanico) AS TotalMecanicos
FROM Equipe e
JOIN Mecanico m ON e.idEquipe = m.Equipe_idEquipe
GROUP BY e.idEquipe
HAVING COUNT(m.idMecanico) > 1;

-- Serviços que tem a mão de obra acima da média
SELECT 
    descricaoServico,
    valorMaoDeObra
FROM ReferenciaServico
GROUP BY idReferenciaServico
HAVING valorMaoDeObra > (SELECT AVG(valorMaoDeObra) FROM ReferenciaServico);

-- Junção entre tabelas para uma perspectiva mais complexa
-- Quais as peças utilizadas em cada ordem de serviço?
SELECT 
    os.numeroOS,
    os.dataEmissao,
    pc.Nome AS Peca,
    pc.Fabricante,
    pc.Codigo,
    opi.Quantidade,
    opi.valorUnitario,
    opi.valorTotal AS TotalPeca,
    CONCAT(c.PrimeiroNome, ' ', c.UltimoNome) AS Cliente,
    v.Modelo,
    v.Placa
FROM OS_PecaItem opi
JOIN OrdemServico os ON opi.OrdemServico_idOrdemServico = os.idOrdemServico
JOIN PecaCatalogo pc ON opi.PecaCatalogo_idPecaCatalogo = pc.idPecaCatalogo
JOIN Veiculo v ON os.Veiculo_idVeiculo = v.idVeiculo
JOIN Cliente c ON v.Cliente_idCliente = c.idCliente
ORDER BY os.numeroOS, pc.Nome;

-- Histórico de Status com detalhes completos da OS
SELECT 
    os.numeroOS,
    hs.Situacao AS Status,
    hs.dataHora,
    hs.Usuario,
    hs.Observacoes,
    CONCAT(c.PrimeiroNome, ' ', c.UltimoNome) AS Cliente,
    v.Modelo,
    v.Placa,
    e.nomeEquipe AS Equipe,
    DATEDIFF(hs.dataHora, os.dataEmissao) AS DiasDesdeEmissao
FROM HistoricoDeStatus hs
JOIN OrdemServico os ON hs.OrdemServico_idOrdemServico = os.idOrdemServico
JOIN Veiculo v ON os.Veiculo_idVeiculo = v.idVeiculo
JOIN Cliente c ON v.Cliente_idCliente = c.idCliente
JOIN Equipe e ON os.Equipe_idEquipe = e.idEquipe
ORDER BY hs.dataHora DESC;

-- Agendamentos com detalhes e status da OS
SELECT 
    a.numeroAgendamento,
    a.dataAgendamento,
    a.tipoServico,
    a.Situacao AS StatusAgendamento,
    a.Observacoes AS ObsAgendamento,
    CONCAT(c.PrimeiroNome, ' ', c.UltimoNome) AS Cliente,
    c.Telefone,
    c.Email,
    v.Modelo,
    v.Placa,
    os.numeroOS,
    os.Situacao AS StatusOS,
    os.observacoes AS ObsOS
FROM Agendamento a
JOIN Cliente c ON a.Cliente_idCliente = c.idCliente
JOIN Veiculo v ON a.Veiculo_idVeiculo = v.idVeiculo
LEFT JOIN OrdemServico os ON a.OrdemServico_idOrdemServico = os.idOrdemServico
ORDER BY a.dataAgendamento;
