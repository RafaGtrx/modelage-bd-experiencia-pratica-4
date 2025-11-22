USE barbearia;

-- 1. Atualizar o status de um agendamento
UPDATE agendamento
SET Status = 'Confirmado'
WHERE ID_Agendamento = 2;

-- 2. Atualizar telefone de um cliente
UPDATE cliente
SET Telefone = '21 99999-0000'
WHERE ID_Cliente = 3;

-- 3. Alterar o preço de um serviço
UPDATE servico
SET Preco = 45.00
WHERE ID_Servico = 1;
