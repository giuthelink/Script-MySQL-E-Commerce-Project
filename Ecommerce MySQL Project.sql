-- create database Ecommerce;
use Ecommerce;


CREATE TABLE Produto(
  idproduto INT NOT NULL AUTO_INCREMENT,
  categoria ENUM('Eletrônicos', 'Eletrodomésticos', 'Móveis', 'Moda', 'Alimentos') NOT NULL,
  Descricao VARCHAR(100) NULL,
  Valor VARCHAR(45) NOT NULL,
  PRIMARY KEY (idproduto)
  );

CREATE TABLE Fornecedor(
  idFornecedor INT NOT NULL AUTO_INCREMENT,
  razao_social VARCHAR(45) NOT NULL,
  CNPJ VARCHAR(45) NOT NULL,
  PRIMARY KEY (idFornecedor));

ALTER TABLE Pedido
ADD CONSTRAINT fk_pedido_forma_pagamento
FOREIGN KEY (idForma_de_Pagamento_FK) REFERENCES Forma_de_Pagamento(idForma_de_Pagamento)
ON DELETE CASCADE;

CREATE TABLE Forma_de_Pagamento (
  idForma_de_Pagamento INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  Tipo_de_pagamento ENUM('PIX', 'Dinheiro', 'Débito', 'Crédito') NOT NULL,
  Detalhes VARCHAR(75),
  idCliente_FK INT NOT NULL,
  FOREIGN KEY (idCliente_FK) REFERENCES Cliente(idCliente) ON DELETE CASCADE
);

drop table Pedido;
CREATE TABLE Pedido(
  idPedido INT NOT NULL AUTO_INCREMENT primary key,
  Status_do_pedido ENUM('Em processamento', 'A caminho', 'Entregue') NOT NULL,
  descricao VARCHAR(75),
 idForma_de_Pagamento_FK INT NOT NULL,
 idCliente_FK INT NOT NULL,
FOREIGN KEY (idForma_de_Pagamento_FK) references Forma_de_Pagamento(idForma_de_Pagamento) on delete cascade,
FOREIGN KEY (idCliente_FK) references Cliente(idCliente) on delete cascade
 );
 
desc pedido;

CREATE TABLE Cliente(
  idCliente INT NOT NULL AUTO_INCREMENT primary key,
  nome VARCHAR(45) NOT NULL,
  Endereco VARCHAR(45) NOT NULL
  );

CREATE TABLE Disponibiliza(
  idFornecedor_FK INT NOT NULL,
  idproduto_FK INT NOT NULL,
  foreign key (idFornecedor_FK) references Fornecedor(idFornecedor) on delete cascade,
  foreign key (idproduto_FK) references Produto(idproduto) on delete cascade
 );
 
 show tables;
 
CREATE TABLE Estoque(
  idEstoque INT NOT NULL AUTO_INCREMENT primary key,
  local VARCHAR(65) NOT NULL
);

CREATE TABLE Produto_Estoque(
  idproduto_FK INT NOT NULL,
  idEstoque_FK INT NOT NULL,
  Quantidade INT NULL DEFAULT 1,
 foreign key (idproduto_FK) references Produto(idproduto) on delete cascade,
 foreign key (idEstoque_FK) references Estoque(idEstoque) on delete cascade
 );

CREATE TABLE Produto_Pedido(
  idproduto_FK INT NOT NULL,
  idPedido_FK INT NOT NULL,
  Quantidade INT NOT NULL DEFAULT 1,
  foreign key (idproduto_FK) REFERENCES Produto(idproduto) on delete cascade,
  FOREIGN KEY (idPedido_FK) REFERENCES Pedido(idPedido) on delete cascade 
  );

CREATE TABLE Terceiro_Vendedor(
  idTerceiro_Vendedor INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  Razao_Social VARCHAR(45) NOT NULL,
  localizacao VARCHAR(45) NOT NULL
  );

CREATE TABLE Produto_Vendedor(
  idproduto_FK INT NOT NULL,
  idTerceiro_Vendedor_FK INT NOT NULL,
  Quantidade INT NOT NULL DEFAULT 1,
  foreign key (idproduto_FK) REFERENCES Produto(idproduto) on delete cascade,
  foreign key (idTerceiro_Vendedor_FK) references Terceiro_Vendedor(idTerceiro_Vendedor)
 );

CREATE TABLE Cliente_PF(
  idCliente_FK INT NOT NULL AUTO_INCREMENT,
  CPF VARCHAR(45) NOT NULL,
  FOREIGN KEY (idCliente_FK) REFERENCES Cliente(idCliente) on delete cascade
  );

CREATE TABLE Cliente_PJ(
  idCliente_FK INT NOT NULL AUTO_INCREMENT,
  CNPJ VARCHAR(45) NOT NULL,
  Razao_Social VARCHAR(45) NOT NULL,
  FOREIGN KEY (idCliente_FK) REFERENCES Cliente(idCliente) on delete cascade
  );

CREATE TABLE Entrega(
  idEntrega INT NOT NULL AUTO_INCREMENT primary key,
  status_Entrega VARCHAR(45) NOT NULL,
  codigo_rastreio VARCHAR(45) NOT NULL,
  idPedido_FK INT NOT NULL,
  FOREIGN KEY (idPedido_FK) REFERENCES Pedido(idPedido) on delete cascade
 );

INSERT INTO Cliente (nome, Endereco) VALUES ('João da Silva', 'Rua A, 123');
INSERT INTO Cliente_PF (idCliente_FK, CPF) VALUES (1, '123.456.789-00');
INSERT INTO Cliente_PJ (idCliente_FK, CNPJ, Razao_Social) VALUES (1, '12.345.678/0001-99', 'João LTDA');

INSERT INTO Produto (categoria, Descricao, Valor) VALUES
('Eletrônicos', 'Smartphone Samsung Galaxy', '1500'),
('Eletrônicos', 'Notebook Dell Inspiron', '3500'),
('Eletrodomésticos', 'Geladeira Brastemp', '2800'),
('Eletrodomésticos', 'Micro-ondas LG', '600'),
('Móveis', 'Mesa de Escritório', '900'),
('Móveis', 'Sofá Retrátil 3 lugares', '2000'),
('Moda', 'Tênis Nike Air', '450'),
('Moda', 'Camiseta Polo', '120'),
('Alimentos', 'Arroz 5kg', '30'),
('Alimentos', 'Pacote de Café 500g', '25');

INSERT INTO Fornecedor (razao_social, CNPJ) VALUES
('Tech Import LTDA', '12.345.678/0001-11'),
('Moveis Sob Medida SA', '98.765.432/0001-22'),
('Super Eletros LTDA', '55.666.777/0001-33'),
('Global Fashion SA', '44.555.666/0001-44'),
('Alimentos Brasil ME', '77.888.999/0001-55'),
('Mundo Gamer Ltda', '22.111.333/0001-66'),
('Casa Ideal SA', '88.999.000/0001-77'),
('Tech & Tech ME', '99.111.222/0001-88'),
('Moda Store Ltda', '66.444.222/0001-99'),
('Food Distribuidora LTDA', '11.222.333/0001-00');

INSERT INTO Cliente (nome, Endereco) VALUES
('João da Silva', 'Rua A, 123'),
('Maria Oliveira', 'Rua B, 456'),
('Carlos Souza', 'Rua C, 789'),
('Fernanda Lima', 'Rua D, 321'),
('Paula Martins', 'Av. Paulista, 200'),
('Lucas Rocha', 'Rua E, 876'),
('Juliana Alves', 'Rua F, 543'),
('Roberto Costa', 'Rua G, 654'),
('André Santos', 'Rua H, 321'),
('Beatriz Gomes', 'Rua I, 987'),
('XPTO LTDA', 'Av. Central, 999'),
('Alpha SA', 'Av. Brasil, 1500'),
('Construtora Beta LTDA', 'Av. Bandeirantes, 300'),
('Techno Plus SA', 'Av. Industrial, 400'),
('Food Distribuidora', 'Av. Gastronomia, 123'),
('Moda Fashion ME', 'Rua da Moda, 555'),
('Global Market Ltda', 'Av. Comércio, 700'),
('Auto Peças Brasil SA', 'Av. Automotiva, 101'),
('Casa Ideal Distribuidora', 'Rua Móveis, 202'),
('Moveis Alpha LTDA', 'Av. Madeira, 303');

INSERT INTO Cliente_PF (idCliente_FK, CPF) VALUES
(1, '123.456.789-00'),
(2, '987.654.321-00'),
(3, '111.222.333-44'),
(4, '555.666.777-88'),
(5, '999.888.777-66'),
(6, '222.333.444-55'),
(7, '444.555.666-77'),
(8, '333.222.111-99'),
(9, '123.123.123-12'),
(10, '456.456.456-45');

INSERT INTO Cliente_PJ (idCliente_FK, CNPJ, Razao_Social) VALUES
(11, '11.222.333/0001-44', 'XPTO LTDA'),
(12, '22.333.444/0001-55', 'Alpha SA'),
(13, '33.444.555/0001-66', 'Construtora Beta LTDA'),
(14, '44.555.666/0001-77', 'Techno Plus SA'),
(15, '55.666.777/0001-88', 'Food Distribuidora'),
(16, '66.777.888/0001-99', 'Moda Fashion ME'),
(17, '77.888.999/0001-00', 'Global Market Ltda'),
(18, '88.999.000/0001-11', 'Auto Peças Brasil SA'),
(19, '99.111.222/0001-22', 'Casa Ideal Distribuidora'),
(20, '10.111.222/0001-33', 'Moveis Alpha LTDA');

INSERT INTO Pedido (Status_do_pedido, descricao, idForma_de_Pagamento_FK, idCliente_FK) VALUES
('Em processamento', 'Celular para João', 1, 1),
('A caminho', 'Notebook para Maria', 2, 2),
('Entregue', 'Geladeira para Carlos', 3, 3),
('Em processamento', 'Tênis para Fernanda', 4, 4),
('Entregue', 'Pedido corporativo XPTO', 5, 5),
('A caminho', 'Camiseta para Paula', 6, 6),
('Entregue', 'Sofá para Lucas', 7, 7),
('Em processamento', 'Arroz para Juliana', 8, 8),
('A caminho', 'Pedido Alpha SA', 9, 9),
('Entregue', 'Café para Roberto', 10, 10);

select * from Forma_de_Pagamento; -- ok
INSERT INTO Forma_de_Pagamento (Tipo_de_pagamento, Detalhes, idCliente_FK) VALUES
('PIX',       'Chave PIX: joao@email.com', 1),
('Dinheiro',  'Pagamento em espécie',      2),
('Crédito',   'Cartão Visa final 1234',    3),
('Débito',    'Cartão Mastercard final 5678', 4),
('PIX',       'Chave CPF: 123.456.789-00', 5),
('Crédito',   'Cartão Amex final 1111',    6),
('Dinheiro',  'Pagamento no ato da entrega', 7),
('Débito',    'Cartão Nubank final 2222',  8),
('PIX',       'Chave PIX: maria@email.com', 9),
('Crédito',   'Cartão Santander final 9999', 10);

INSERT INTO Disponibiliza (idFornecedor_FK, idproduto_FK) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

select * from Estoque;

INSERT INTO Estoque (local) VALUES
('Armazém SP'),
('Centro RJ'),
('Filial BH'),
('Filial Curitiba'),
('Armazém Salvador'),
('Filial Porto Alegre'),
('Centro Recife'),
('Hub Manaus'),
('Armazém Goiânia'),
('Centro Belém');

select * from Produto_Estoque;

INSERT INTO Produto_Estoque (idproduto_FK, idEstoque_FK, Quantidade) VALUES
(1,1,50),(2,2,30),(3,3,15),(4,4,25),(5,5,10),
(6,6,40),(7,7,100),(8,8,75),(9,9,200),(10,10,150);

INSERT INTO Produto_Pedido (idproduto_FK, idPedido_FK, Quantidade) VALUES
(1, 31, 1),
(2, 32, 1),
(3, 33, 1),
(4, 34, 2),
(5, 35, 3),
(6, 36, 1),
(7, 37, 2),
(8, 38, 5),
(9, 39, 10),
(10, 40, 20);

INSERT INTO Terceiro_Vendedor (Razao_Social, localizacao) VALUES
('Loja Parceira A', 'São Paulo'),
('Loja Parceira B', 'Rio de Janeiro'),
('Importadora C', 'Curitiba'),
('Revenda D', 'Salvador'),
('Atacado E', 'Fortaleza'),
('Distribuidora F', 'Porto Alegre'),
('Comércio G', 'Belo Horizonte'),
('Marketplace H', 'Recife'),
('Parceiro I', 'Manaus'),
('Revendedor J', 'Brasília');

select * from Produto_Vendedor;

INSERT INTO Produto_Vendedor (idproduto_FK, idTerceiro_Vendedor_FK, Quantidade) VALUES
(1,1,20),(2,2,15),(3,3,5),(4,4,30),(5,5,25),
(6,6,10),(7,7,50),(8,8,40),(9,9,60),(10,10,70);

select * from Entrega;
INSERT INTO Entrega (status_Entrega, codigo_rastreio, idPedido_FK) VALUES
('A caminho', 'BR123456789SP', 31),
('Entregue', 'BR987654321RJ', 32),
('Em processamento', 'BR111222333SP', 33),
('A caminho', 'BR444555666SP', 34),
('Entregue', 'BR777888999RJ', 35),
('A caminho', 'BR000111222SP', 36),
('Entregue', 'BR333444555RJ', 37),
('Em processamento', 'BR666777888SP', 38),
('A caminho', 'BR999000111SP', 39),
('Entregue', 'BR222333444RJ', 40);

-- Comandos Select para Consulta

-- Quais são todos os produtos disponíveis?
SELECT * FROM Produto;
-- Quem são todos os clientes cadastrados?
SELECT nome, Endereco FROM Cliente;
-- Qual é a quantidade de produtos em cada estoque?
SELECT idproduto_FK, Quantidade FROM Produto_Estoque;

-- Consultas utilizando o filtro WHERE


-- Quais produtos custam mais de R$1000?
SELECT * FROM Produto WHERE Valor > 1000;
-- Quais clientes moram na “Rua B”?
SELECT * FROM Cliente WHERE Endereco LIKE 'Rua B%';
-- Quais pedidos estão “Em processamento”?
SELECT * FROM Pedido WHERE Status_do_pedido = 'Em processamento';

-- Realizando Consultas utilizando atributos derivados

-- Qual o valor dos produtos com acréscimo dos impostos?
SELECT Descricao, Valor, Round(Valor * 1.1, 3) AS Valor_Com_Imposto FROM Produto;
-- Qual a quantidade total de produtos por estoque?
SELECT idEstoque_FK, SUM(Quantidade) AS Total_Itens FROM Produto_Estoque GROUP BY idEstoque_FK;
-- Qual o nome completo do cliente (nome + endereço)?	
SELECT CONCAT(nome, ' - ', Endereco) AS Cliente_Completo FROM Cliente;

-- Realizando Consultas com Ordenacao 

-- Quais produtos têm o maior valor?
SELECT * FROM Produto ORDER BY Valor ASC;
-- Quais clientes vêm em ordem alfabética?
SELECT * FROM Cliente ORDER BY nome DESC;
-- Qual estoque tem mais unidades?
SELECT * FROM Produto_Estoque ORDER BY Quantidade DESC;

-- Realizando Consultas com a Condicao HAVING

-- Quais estoques têm mais de 50 itens?
SELECT idEstoque_FK, SUM(Quantidade) AS Total_Itens
FROM Produto_Estoque
GROUP BY idEstoque_FK
HAVING Total_Itens > 50;
-- Quais produtos foram vendidos mais de 5 unidades no total?
SELECT idproduto_FK, SUM(Quantidade) AS Total_Vendido
FROM Produto_Pedido
GROUP BY idproduto_FK
HAVING Total_Vendido > 5;
-- Clientes com pedidos cujo valor total ultrapassa R$2000
SELECT idProduto_FK, SUM(Quantidade * (SELECT Valor FROM Produto WHERE Produto.idproduto = Produto_Pedido.idproduto_FK)) AS Total_Pedido
FROM Produto_Pedido
GROUP BY idProduto_FK
HAVING Total_Pedido > 2000;

-- Utilizando o Comando JOIN para unir Informacoes de varias tabelas em uma unica Consulta

-- Quais produtos têm fornecedores associados?
SELECT p.Descricao, f.razao_social
FROM Produto p
INNER JOIN Disponibiliza d ON p.idproduto = d.idproduto_FK
INNER JOIN Fornecedor f ON d.idFornecedor_FK = f.idFornecedor;

-- Quais pedidos pertencem a quais clientes?
SELECT pe.idPedido, c.nome, c.Endereco
FROM Pedido pe
INNER JOIN Cliente c ON pe.idCliente_FK = c.idCliente;

-- Todos os produtos com seus estoques (mesmo que não tenham estoque)
SELECT p.Descricao, e.local, peq.Quantidade
FROM Produto p
LEFT JOIN Produto_Estoque peq ON p.idproduto = peq.idproduto_FK
LEFT JOIN Estoque e ON peq.idEstoque_FK = e.idEstoque;

--  Mostrar todos os produtos e todos os pedidos (mesmo sem correspondência)
SELECT p.Descricao AS Produto, pp.idPedido_FK AS Pedido, pp.Quantidade
FROM Produto p
LEFT JOIN Produto_Pedido pp ON p.idproduto = pp.idproduto_FK
UNION
SELECT p.Descricao AS Produto, pp.idPedido_FK AS Pedido, pp.Quantidade
FROM Produto p
RIGHT JOIN Produto_Pedido pp ON p.idproduto = pp.idproduto_FK;


-- EXTRA: Criei Views para automatizar e facilitar processos de Consulta

-- 1. Produtos e seus fornecedores
CREATE VIEW vw_Produto_Fornecedor AS
SELECT p.idproduto, p.Descricao, p.categoria, f.razao_social AS Fornecedor
FROM Produto p
INNER JOIN Disponibiliza d ON p.idproduto = d.idproduto_FK
INNER JOIN Fornecedor f ON d.idFornecedor_FK = f.idFornecedor;

SELECT * FROM vw_Produto_Fornecedor;

-- 2. Todos os Produtos com Estoque
CREATE VIEW vw_Produto_Estoque AS
SELECT p.Descricao AS Produto, e.local AS Local_Estoque, IFNULL(peq.Quantidade,0) AS Quantidade
FROM Produto p
LEFT JOIN Produto_Estoque peq ON p.idproduto = peq.idproduto_FK
LEFT JOIN Estoque e ON peq.idEstoque_FK = e.idEstoque;

SELECT * FROM vw_Produto_Estoque;


-- 3. Estoque Total por Localidade
CREATE OR REPLACE VIEW vw_Total_Estoque AS
SELECT e.local AS Local_Estoque, SUM(peq.Quantidade) AS Total_Itens
FROM Estoque e
LEFT JOIN Produto_Estoque peq ON e.idEstoque = peq.idEstoque_FK
GROUP BY e.local;

SELECT * FROM vw_Total_Estoque;

CREATE TABLE backup_Pedido_Cliente (
    idBackup INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    idPedido INT,
    Status_do_pedido ENUM('Em processamento', 'A caminho', 'Entregue'),
    Descricao_Pedido VARCHAR(75),
    idCliente INT,
    Cliente VARCHAR(45),
    Endereco VARCHAR(45),
    operacao ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    data_backup TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
