# 📘 Sistema de Agendamento de Barbearia — Banco de Dados MySQL

Este repositório contém os scripts SQL desenvolvidos para o projeto de banco de dados de um sistema de agendamentos de uma barbearia.

Aqui você encontrará:

📌 Scripts de criação das tabelas  
📌 Scripts de inserção de dados (INSERT)  
📌 Consultas SQL (SELECT)  
📌 Comandos de atualização (UPDATE)  
📌 Comandos de exclusão (DELETE)  
📌 Diagrama lógico e instruções de uso

---

## 📂 Estrutura do Repositório

```
📁 modelage-bd-experiencia-pratica-4
   ├── create_tables.sql      # Script de criação das tabelas
   ├── insert_data.sql         # Script de inserção de dados
   ├── select_queries.sql      # Consultas SQL variadas
   ├── update_commands.sql     # Comandos de atualização
   ├── delete_commands.sql     # Comandos de exclusão
   └── README.md               # Este arquivo
```

---

## 🧱 Modelo Lógico

O banco de dados é composto por **quatro entidades principais**:

1. **CLIENTE** - Armazena os dados dos clientes da barbearia
2. **BARBEIRO** - Cadastro dos barbeiros e suas especialidades
3. **SERVIÇO** - Catálogo de serviços oferecidos (corte, barba, etc.)
4. **AGENDAMENTO** - Entidade central que relaciona cliente, barbeiro e serviço

### Relacionamentos:

- Um **cliente** possui vários **agendamentos** (1:N)
- Um **barbeiro** possui vários **agendamentos** (1:N)
- Um **serviço** pode constar em vários **agendamentos** (1:N)

### Estrutura das Tabelas:

#### Tabela CLIENTE
- `ID_Cliente` (PK, AUTO_INCREMENT)
- `Nome` (VARCHAR, NOT NULL)
- `Telefone` (VARCHAR)

#### Tabela BARBEIRO
- `ID_Barbeiro` (PK, AUTO_INCREMENT)
- `Nome` (VARCHAR, NOT NULL)
- `Especialidade` (VARCHAR)

#### Tabela SERVICO
- `ID_Servico` (PK, AUTO_INCREMENT)
- `Nome` (VARCHAR, NOT NULL)
- `Preco` (DECIMAL)
- `Duracao` (INT - em minutos)

#### Tabela AGENDAMENTO
- `ID_Agendamento` (PK, AUTO_INCREMENT)
- `Data` (DATE, NOT NULL)
- `Horario` (TIME, NOT NULL)
- `Status` (VARCHAR, DEFAULT 'Pendente')
- `ID_Cliente` (FK → cliente)
- `ID_Barbeiro` (FK → barbeiro)
- `ID_Servico` (FK → servico)

---

## 🛠️ Ambiente Necessário

Para executar os scripts você pode usar:

- **MySQL Workbench**
- **DBeaver**
- **TablePlus**
- **HeidiSQL**

**Versão recomendada:** MySQL 8.0+

---

## ▶️ Como Executar o Projeto

### 1. Clone este repositório:

```bash
git clone https://github.com/RafaGtrx/modelage-bd-experiencia-pratica-4.git
cd modelage-bd-experiencia-pratica-4
```

### 2. Abra o MySQL Workbench ou ferramenta de sua preferência

### 3. Execute os scripts na seguinte ordem:

```sql
1. create_tables.sql       -- Cria o banco e as tabelas
2. insert_data.sql         -- Popula as tabelas com dados
3. select_queries.sql      -- Executa consultas de teste
4. update_commands.sql     -- Testa atualizações
5. delete_commands.sql     -- Testa exclusões
```

---

## 📄 Scripts Incluídos

### ✅ 1. Criação das Tabelas
**Arquivo:** `create_tables.sql`

Inclui:
- Criação do banco de dados `barbearia`
- Definição de chaves primárias (PKs) e estrangeiras (FKs)
- Tipos de dados apropriados
- Relacionamentos 1:N
- Restrições `NOT NULL` e valores padrão

---

### ✅ 2. Inserção de Dados (Povoamento)
**Arquivo:** `insert_data.sql`

Inclui inserções coerentes para:
- **3 Clientes** (Rafael Mendes, Carlos Alberto, João Pedro)
- **3 Barbeiros** (Marcos Silva, Pedro Santos, Thiago Rocha)
- **3 Serviços** (Corte Masculino, Barba Completa, Corte + Barba)
- **4 Agendamentos** com relacionamentos válidos

---

### ✅ 3. Consultas SELECT
**Arquivo:** `select_queries.sql`

Contém **5 consultas** usando:
- `WHERE` - Filtragem de dados
- `JOIN` - Relacionamento entre tabelas
- `ORDER BY` - Ordenação de resultados
- `LIMIT` - Limitação de registros

**Exemplos de consultas:**
1. Listar todos os clientes ordenados por nome
2. Buscar serviços com preço acima de R$ 40,00
3. Filtrar agendamentos confirmados
4. JOIN entre cliente e agendamento
5. JOIN completo (cliente + barbeiro + serviço)

---

### ✅ 4. Comandos UPDATE
**Arquivo:** `update_commands.sql`

Inclui **3 atualizações**, como:
- Alterar status do agendamento para "Confirmado"
- Atualizar telefone do cliente
- Modificar preço de um serviço

Todas respeitando a **integridade referencial**.

---

### ✅ 5. Comandos DELETE
**Arquivo:** `delete_commands.sql`

Inclui **3 exclusões seguras**:
- Excluir agendamentos pendentes antigos
- Remover clientes sem agendamentos
- Excluir serviços nunca utilizados

Todas as exclusões verificam dependências para evitar erros de integridade.

---

## 🎯 Funcionalidades do Sistema

O sistema permite:
- ✅ Cadastro de clientes, barbeiros e serviços
- ✅ Agendamento de horários vinculando cliente, barbeiro e serviço
- ✅ Controle de status (Pendente, Confirmado)
- ✅ Consultas para visualizar agendamentos por data
- ✅ Atualização de informações cadastrais
- ✅ Exclusão segura de registros

---

## 📊 Exemplo de Dados

### Agendamentos cadastrados:

| Data       | Horário | Cliente         | Barbeiro       | Serviço           | Status     |
|------------|---------|-----------------|----------------|-------------------|------------|
| 2025-11-22 | 09:00   | Rafael Mendes   | Marcos Silva   | Corte Masculino   | Confirmado |
| 2025-11-22 | 10:00   | Carlos Alberto  | Pedro Santos   | Barba Completa    | Pendente   |
| 2025-11-22 | 11:00   | João Pedro      | Thiago Rocha   | Corte + Barba     | Pendente   |
| 2025-11-23 | 14:00   | Rafael Mendes   | Pedro Santos   | Corte + Barba     | Confirmado |

---

## 👨‍💻 Autor

Desenvolvido como projeto prático de **Modelagem de Banco de Dados**.

**Repositório:** [github.com/RafaGtrx/modelage-bd-experiencia-pratica-4](https://github.com/RafaGtrx/modelage-bd-experiencia-pratica-4)

---

## 📝 Licença

Este projeto é de código aberto e está disponível para fins educacionais.

---

## 🚀 Melhorias Futuras

Possíveis expansões do sistema:
- Adicionar histórico de atendimentos
- Implementar sistema de fidelidade/pontos
- Criar tabela de pagamentos
- Adicionar avaliações de clientes
- Implementar controle de produtos utilizados
