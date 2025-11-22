USE barbearia;

-- 1. Selecionar todos os clientes ordenados por nome
SELECT * FROM cliente
ORDER BY Nome ASC;

-- 2. Selecionar serviços com preço acima de 40 reais
SELECT * FROM servico
WHERE Preco > 40.00;

-- 3. Buscar agendamentos confirmados
SELECT * FROM agendamento
WHERE Status = 'Confirmado';

-- 4. JOIN entre cliente e agendamento
SELECT a.ID_Agendamento, c.Nome AS Cliente, a.Data, a.Horario
FROM agendamento a
JOIN cliente c ON c.ID_Cliente = a.ID_Cliente
ORDER BY a.Data, a.Horario;

-- 5. JOIN de 3 tabelas (cliente + barbeiro + serviço)
SELECT 
    a.ID_Agendamento,
    c.Nome AS Cliente,
    b.Nome AS Barbeiro,
    s.Nome AS Servico,
    a.Data, a.Horario, a.Status
FROM agendamento a
JOIN cliente c ON c.ID_Cliente = a.ID_Cliente
JOIN barbeiro b ON b.ID_Barbeiro = a.ID_Barbeiro
JOIN servico s ON s.ID_Servico = a.ID_Servico
ORDER BY a.Data
LIMIT 10;
