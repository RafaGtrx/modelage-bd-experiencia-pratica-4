USE barbearia;

-- 1. Excluir um agendamento pendente antigo
DELETE FROM agendamento
WHERE Status = 'Pendente'
AND Data < '2025-11-22';

-- 2. Excluir um cliente sem agendamentos
DELETE FROM cliente
WHERE ID_Cliente NOT IN (SELECT ID_Cliente FROM agendamento);

-- 3. Excluir um serviço nunca utilizado
DELETE FROM servico
WHERE ID_Servico NOT IN (SELECT ID_Servico FROM agendamento);
