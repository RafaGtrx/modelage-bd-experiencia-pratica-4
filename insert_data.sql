USE barbearia;

-- Inserindo clientes
INSERT INTO cliente (Nome, Telefone) VALUES
('Rafael Mendes', '21 98888-1111'),
('Carlos Alberto', '21 97777-2222'),
('João Pedro', '21 96666-3333');

-- Inserindo barbeiros
INSERT INTO barbeiro (Nome, Especialidade) VALUES
('Marcos Silva', 'Fade e Navalhado'),
('Pedro Santos', 'Corte clássico e barba'),
('Thiago Rocha', 'Tintura e design');

-- Inserindo serviços
INSERT INTO servico (Nome, Preco, Duracao) VALUES
('Corte Masculino', 40.00, 30),
('Barba Completa', 30.00, 20),
('Corte + Barba', 60.00, 50);

-- Inserindo agendamentos
INSERT INTO agendamento (Data, Horario, Status, ID_Cliente, ID_Barbeiro, ID_Servico) VALUES
('2025-11-22', '09:00:00', 'Confirmado', 1, 1, 1),
('2025-11-22', '10:00:00', 'Pendente', 2, 2, 2),
('2025-11-22', '11:00:00', 'Pendente', 3, 3, 3),
('2025-11-23', '14:00:00', 'Confirmado', 1, 2, 3);
