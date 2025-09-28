CREATE DATABASE IF NOT EXISTS EmpresaDeReciclagem;
USE EmpresaDeReciclagem;

-- tabela fornecedor
CREATE TABLE IF NOT EXISTS FORNECEDOR (
  id_fornecedor INT PRIMARY KEY AUTO_INCREMENT,
  cpf_cnpj VARCHAR(20) NOT NULL UNIQUE,
  nome VARCHAR(255) NOT NULL,
  telefone VARCHAR(20),
  tipo_fornecedor VARCHAR(50)
);

-- tabela material
CREATE TABLE IF NOT EXISTS MATERIAL (
  id_material INT PRIMARY KEY AUTO_INCREMENT,
  tipo VARCHAR(30) NOT NULL,
  descricao VARCHAR(255),
  preco_kg DECIMAL(10,2) NOT NULL
);

-- tabela estoque
CREATE TABLE IF NOT EXISTS ESTOQUE (
  id_estoque INT PRIMARY KEY AUTO_INCREMENT,
  localizacao VARCHAR(255) NOT NULL,
  capacidade INT NOT NULL,
  nivel_atual INT,
  nivel_minimo INT
);

-- tabela estoque armazena material
CREATE TABLE IF NOT EXISTS ESTOQUE_ARMAZENA_MATERIAL (
  id_estoque INT NOT NULL,
  id_material INT NOT NULL,
  data_entrega DATE NOT NULL,
  PRIMARY KEY (id_estoque, id_material),
  CONSTRAINT fk_estoque FOREIGN KEY (id_estoque)
    REFERENCES ESTOQUE(id_estoque)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_mat_armazenado FOREIGN KEY (id_material)
    REFERENCES MATERIAL(id_material)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- tabela funcionario
CREATE TABLE IF NOT EXISTS FUNCIONARIO (
  id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(255) NOT NULL,
  cargo VARCHAR(100) NOT NULL,
  endereco VARCHAR(255),
  cpf_cnpj VARCHAR(20) NOT NULL UNIQUE,
  salario DECIMAL(10,2) NOT NULL,
  idade INT,
  data_nascimento DATE,
  telefone VARCHAR(20),
  email VARCHAR(255)
);

-- tabela cliente
CREATE TABLE IF NOT EXISTS CLIENTE (
  id_cliente INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(255) NOT NULL,
  cpf_cnpj VARCHAR(20) NOT NULL UNIQUE,
  telefone VARCHAR(20),
  email VARCHAR(255)
);

-- tabela documento coleta
CREATE TABLE IF NOT EXISTS DOCUMENTO_COLETA (
  id_doc_coleta INT PRIMARY KEY AUTO_INCREMENT,
  data DATE NOT NULL,
  local VARCHAR(255) NOT NULL,
  id_funcionario INT NOT NULL,
  id_fornecedor INT NOT NULL,
  CONSTRAINT fk_doc_coleta_func FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_doc_coleta_forn FOREIGN KEY (id_fornecedor)
    REFERENCES FORNECEDOR(id_fornecedor)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

-- tabela doc_coleta contem material (RELACIONAMENTO TERNÁRIO)
CREATE TABLE IF NOT EXISTS DOC_COLETA_CONTEM_MATERIAL (
  id_doc_coleta INT NOT NULL,
  id_material INT NOT NULL,
  id_funcionario INT NOT NULL,   
  quantidade INT NOT NULL,
  PRIMARY KEY (id_doc_coleta, id_material, id_funcionario),
  CONSTRAINT fk_dc_mat_doc FOREIGN KEY (id_doc_coleta)
    REFERENCES DOCUMENTO_COLETA(id_doc_coleta)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_dc_mat_mat FOREIGN KEY (id_material)
    REFERENCES MATERIAL(id_material)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_dc_mat_func FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- tabela fornecedor fornece material
CREATE TABLE IF NOT EXISTS FORNECEDOR_FORNECE_MATERIAL (
  id_fornecedor INT NOT NULL,
  id_material INT NOT NULL,
  id_doc_coleta INT NOT NULL,
  PRIMARY KEY (id_fornecedor, id_material, id_doc_coleta),
  CONSTRAINT fk_fornec FOREIGN KEY (id_fornecedor)
    REFERENCES FORNECEDOR(id_fornecedor)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_material FOREIGN KEY (id_material)
    REFERENCES MATERIAL(id_material)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_doc_coleta FOREIGN KEY (id_doc_coleta)
    REFERENCES DOCUMENTO_COLETA(id_doc_coleta)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- tabela tipo pagamento
CREATE TABLE IF NOT EXISTS TIPO_PAGAMENTO (
  id_tipo_pagamento INT PRIMARY KEY AUTO_INCREMENT,
  descricao VARCHAR(100) NOT NULL,
  parcelamento BOOLEAN DEFAULT FALSE,
  num_parcelas INT
);

-- tabela documento venda
CREATE TABLE IF NOT EXISTS DOCUMENTO_VENDA (
  id_doc_venda INT PRIMARY KEY AUTO_INCREMENT,
  data DATE NOT NULL,
  valor DECIMAL(10,2) NOT NULL,
  id_cliente INT NOT NULL,
  id_funcionario INT NOT NULL,
  id_tipo_pagamento INT NOT NULL,
  CONSTRAINT fk_doc_venda_cliente FOREIGN KEY (id_cliente)
    REFERENCES CLIENTE(id_cliente)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_doc_venda_func FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_doc_venda_pag FOREIGN KEY (id_tipo_pagamento)
    REFERENCES TIPO_PAGAMENTO(id_tipo_pagamento)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

-- tabela item venda (documento venda contem material)
CREATE TABLE IF NOT EXISTS ITEM_VENDA (
  id_doc_venda INT NOT NULL,
  id_material INT NOT NULL,
  quantidade INT NOT NULL,
  preco_kg DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_doc_venda, id_material),
  CONSTRAINT fk_item_venda_doc FOREIGN KEY (id_doc_venda)
    REFERENCES DOCUMENTO_VENDA(id_doc_venda)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_item_venda_mat FOREIGN KEY (id_material)
    REFERENCES MATERIAL(id_material)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- tabela funcionario atende cliente
CREATE TABLE IF NOT EXISTS FUNCIONARIO_ATENDE_CLIENTE (
  id_funcionario INT NOT NULL,
  id_cliente INT NOT NULL,
  PRIMARY KEY (id_funcionario, id_cliente),
  CONSTRAINT fk_atende_func FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_atende_cliente FOREIGN KEY (id_cliente)
    REFERENCES CLIENTE(id_cliente)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- tabela funcionario recebe material
CREATE TABLE IF NOT EXISTS FUNCIONARIO_RECEBE_MATERIAL (
  id_funcionario INT NOT NULL,
  id_material INT NOT NULL,
  PRIMARY KEY (id_funcionario, id_material),
  CONSTRAINT fk_recebe_func FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_recebe_mat FOREIGN KEY (id_material)
    REFERENCES MATERIAL(id_material)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- tabela funcionario separa material
CREATE TABLE IF NOT EXISTS FUNCIONARIO_SEPARA_MATERIAL (
  id_funcionario INT NOT NULL,
  id_material INT NOT NULL,
  PRIMARY KEY (id_funcionario, id_material),
  CONSTRAINT fk_separa_func FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_separa_mat FOREIGN KEY (id_material)
    REFERENCES MATERIAL(id_material)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- inserts
INSERT INTO FORNECEDOR (cpf_cnpj, nome, telefone, tipo_fornecedor) VALUES
('123.456.789-01', 'Reciclagem Brasil LTDA', '11987654321', 'Empresa'),
('987.654.321-00', 'Coleta Sustentável', '11912345678', 'Empresa'),
('111.222.333-44', 'João da Silva', '11955554444', 'Pessoa Física'),
('222.333.444-55', 'EcoMateriais', '11966667777', 'Empresa'),
('333.444.555-66', 'Maria Oliveira', '11977778888', 'Pessoa Física');
SELECT * FROM FORNECEDOR;

INSERT INTO MATERIAL (tipo, descricao, preco_kg) VALUES
('Plástico', 'Plástico PET transparente', 2.50),
('Papel', 'Papelão ondulado', 1.20),
('Metal', 'Alumínio de latas', 5.00),
('Vidro', 'Vidro verde', 3.00),
('Orgânico', 'Restos de comida', 0.80);
SELECT * FROM MATERIAL;

INSERT INTO ESTOQUE (localizacao, capacidade, nivel_atual, nivel_minimo) VALUES
('Galpão Central', 1000, 500, 100),
('Depósito Norte', 500, 200, 50),
('Depósito Sul', 300, 100, 30),
('Armazém Leste', 600, 250, 60),
('Armazém Oeste', 400, 150, 40);
SELECT * FROM ESTOQUE;

INSERT INTO ESTOQUE_ARMAZENA_MATERIAL (id_estoque, id_material, data_entrega) VALUES
(1, 1, '2025-09-20'),
(1, 2, '2025-09-20'),
(2, 3, '2025-09-21'),
(2, 4, '2025-09-21'),
(3, 5, '2025-09-22'),
(4, 1, '2025-09-22'),
(4, 3, '2025-09-23'),
(5, 2, '2025-09-23'),
(5, 4, '2025-09-24'),
(5, 5, '2025-09-24');
SELECT * FROM ESTOQUE_ARMAZENA_MATERIAL;

INSERT INTO FUNCIONARIO (nome, cargo, endereco, cpf_cnpj, salario, idade, data_nascimento, telefone, email) VALUES
('Carlos Pereira', 'Gerente', 'Rua A, 100', '555.666.777-88', 5000.00, 40, '1985-05-15', '11999990000', 'carlos@empresa.com'),
('Ana Souza', 'Coletora', 'Rua B, 200', '666.777.888-99', 2500.00, 30, '1993-02-10', '11988881111', 'ana@empresa.com'),
('Roberto Lima', 'Separador', 'Rua C, 300', '777.888.999-00', 2200.00, 28, '1995-07-22', '11977772222', 'roberto@empresa.com'),
('Fernanda Costa', 'Atendente', 'Rua D, 400', '888.999.000-11', 2100.00, 35, '1988-11-05', '11966663333', 'fernanda@empresa.com'),
('Marcos Pinto', 'Motorista', 'Rua E, 500', '999.000.111-22', 2300.00, 33, '1990-09-12', '11955554444', 'marcos@empresa.com');
SELECT * FROM FUNCIONARIO;

INSERT INTO CLIENTE (nome, cpf_cnpj, telefone, email) VALUES
('Empresa Verde LTDA', '111.222.333/0001-44', '11911112222', 'contato@empresaverde.com'),
('João Martins', '222.333.444-55', '11922223333', 'joao@gmail.com'),
('Lara Gomes', '333.444.555-66', '11933334444', 'lara@gmail.com'),
('Eco Brasil', '444.555.666/0001-77', '11944445555', 'vendas@ecobrasil.com'),
('Carlos Nunes', '555.666.777-88', '11955556666', 'carlos@gmail.com');
SELECT * FROM CLIENTE;

INSERT INTO DOCUMENTO_COLETA (data, local, id_funcionario, id_fornecedor) VALUES
('2025-09-20', 'Galpão Central', 2, 1),
('2025-09-21', 'Depósito Norte', 3, 2),
('2025-09-22', 'Depósito Sul', 4, 3),
('2025-09-23', 'Armazém Leste', 2, 4),
('2025-09-24', 'Armazém Oeste', 5, 5);
SELECT * FROM DOCUMENTO_COLETA;

INSERT INTO FORNECEDOR_FORNECE_MATERIAL (id_fornecedor, id_material, id_doc_coleta) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 2),
(2, 4, 2),
(3, 5, 3),
(4, 1, 4),
(4, 3, 4),
(5, 2, 5),
(5, 4, 5),
(5, 5, 5);
SELECT * FROM FORNECEDOR_FORNECE_MATERIAL;

INSERT INTO DOC_COLETA_CONTEM_MATERIAL (id_doc_coleta, id_material, id_funcionario, quantidade) VALUES
(1, 1, 2, 100),
(1, 2, 2, 200),
(2, 3, 3, 150),
(2, 4, 3, 80),
(3, 5, 4, 50),
(4, 1, 2, 120),
(4, 3, 2, 90),
(5, 2, 5, 60),
(5, 4, 5, 70),
(5, 5, 5, 40);
SELECT * FROM DOC_COLETA_CONTEM_MATERIAL;

INSERT INTO TIPO_PAGAMENTO (descricao, parcelamento, num_parcelas) VALUES
('Dinheiro', FALSE, NULL),
('Cartão de Crédito', TRUE, 3),
('Boleto', FALSE, NULL),
('Pix', FALSE, NULL),
('Cartão Débito', FALSE, NULL);
SELECT * FROM TIPO_PAGAMENTO;

INSERT INTO DOCUMENTO_VENDA (data, valor, id_cliente, id_funcionario, id_tipo_pagamento) VALUES
('2025-09-21', 500.00, 1, 4, 1),
('2025-09-22', 300.00, 2, 4, 2),
('2025-09-23', 450.00, 3, 5, 3),
('2025-09-24', 600.00, 4, 2, 4),
('2025-09-25', 350.00, 5, 3, 5);
SELECT * FROM DOCUMENTO_VENDA;


INSERT INTO ITEM_VENDA (id_doc_venda, id_material, quantidade, preco_kg) VALUES
(1, 1, 50, 2.50),
(1, 2, 100, 1.20),
(2, 3, 60, 5.00),
(2, 4, 40, 3.00),
(3, 5, 50, 0.80),
(4, 1, 70, 2.50),
(4, 3, 50, 5.00),
(5, 2, 80, 1.20),
(5, 4, 60, 3.00),
(5, 5, 30, 0.80);
SELECT * FROM ITEM_VENDA;

INSERT INTO FUNCIONARIO_ATENDE_CLIENTE (id_funcionario, id_cliente) VALUES
(4, 1),
(4, 2),
(5, 3),
(2, 4),
(3, 5);
SELECT * FROM FUNCIONARIO_ATENDE_CLIENTE;

INSERT INTO FUNCIONARIO_RECEBE_MATERIAL (id_funcionario, id_material) VALUES
(2, 1),
(3, 3),
(2, 2),
(5, 4),
(4, 5);
SELECT * FROM FUNCIONARIO_RECEBE_MATERIAL;

INSERT INTO FUNCIONARIO_SEPARA_MATERIAL (id_funcionario, id_material) VALUES
(3, 1),
(3, 2),
(2, 3),
(4, 4),
(5, 5);
SELECT * FROM FUNCIONARIO_SEPARA_MATERIAL;

-- consultas
SELECT nome, telefone
FROM FORNECEDOR
WHERE tipo_fornecedor = 'Empresa';

SELECT localizacao, nivel_atual, nivel_minimo
FROM ESTOQUE
WHERE nivel_atual < nivel_minimo;

SELECT dc.id_doc_coleta, dc.data, f.nome AS funcionario, fr.nome AS fornecedor
FROM DOCUMENTO_COLETA dc
JOIN FUNCIONARIO f ON dc.id_funcionario = f.id_funcionario
JOIN FORNECEDOR fr ON dc.id_fornecedor = fr.id_fornecedor;

SELECT c.nome AS cliente, m.tipo AS material, iv.quantidade, iv.preco_kg
FROM ITEM_VENDA iv
JOIN DOCUMENTO_VENDA dv ON iv.id_doc_venda = dv.id_doc_venda
JOIN CLIENTE c ON dv.id_cliente = c.id_cliente
JOIN MATERIAL m ON iv.id_material = m.id_material;

SELECT c.nome AS cliente, SUM(dv.valor) AS total_gasto
FROM DOCUMENTO_VENDA dv
JOIN CLIENTE c ON dv.id_cliente = c.id_cliente
GROUP BY c.nome;

-- atualizações
UPDATE FORNECEDOR
SET telefone = '11999998888'
WHERE id_fornecedor = 3;

UPDATE FUNCIONARIO
SET salario = salario * 1.10
WHERE id_funcionario = 2;

UPDATE ITEM_VENDA
SET quantidade = 120
WHERE id_doc_venda = 1 AND id_material = 2;

UPDATE MATERIAL
SET preco_kg = preco_kg * 0.8
WHERE id_material = 1;

-- verificacoes apos updates
SELECT * FROM FORNECEDOR;
SELECT nome, cargo, salario FROM FUNCIONARIO;
SELECT * FROM ITEM_VENDA;
SELECT * FROM MATERIAL;
