CREATE DATABASE IF NOT EXISTS barbearia;
USE barbearia;

-- Tabela CLIENTE
CREATE TABLE cliente (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20)
);

-- Tabela BARBEIRO
CREATE TABLE barbeiro (
    ID_Barbeiro INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Especialidade VARCHAR(100)
);

-- Tabela SERVICO
CREATE TABLE servico (
    ID_Servico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Preco DECIMAL(10,2) NOT NULL,
    Duracao INT NOT NULL
);

-- Tabela AGENDAMENTO
CREATE TABLE agendamento (
    ID_Agendamento INT AUTO_INCREMENT PRIMARY KEY,
    Data DATE NOT NULL,
    Horario TIME NOT NULL,
    Status VARCHAR(20) DEFAULT 'Pendente',

    ID_Cliente INT,
    ID_Barbeiro INT,
    ID_Servico INT,

    FOREIGN KEY (ID_Cliente) REFERENCES cliente(ID_Cliente),
    FOREIGN KEY (ID_Barbeiro) REFERENCES barbeiro(ID_Barbeiro),
    FOREIGN KEY (ID_Servico) REFERENCES servico(ID_Servico)
);
