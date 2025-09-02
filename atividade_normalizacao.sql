CREATE DATABASE atividade_normalizacao;
USE atividade_normalizacao;

CREATE TABLE endereco (
   id_cidade INT AUTO_INCREMENT PRIMARY KEY,
   nome_cidade VARCHAR(100) NOT NULL
   );
   
SHOW TABLES;

DESCRIBE endereco;

INSERT INTO endereco (nome_cidade) VALUES ('São Paulo'),('Mogi das Cruzes'),('Belo Horizonte'),('Ribeirão Preto'),('Osasco'),('Bauru'),('Campinas'),('Santo André'),('São Bernado'),('Sorocaba'),('Maceió'),('Cuiabá'),('Suzano'),('Guarulhos'),('Biritiba-Mirim');

SELECT * FROM endereco;

DROP TABLE endereco;

CREATE TABLE fornecedor (
   id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
   nome_fornecedor VARCHAR(150) NOT NULL,
   id_cidade INT,
   FOREIGN KEY (id_cidade) REFERENCES 
   endereco(id_cidade)
   );
   
SHOW TABLES;

DESCRIBE fornecedor;

INSERT INTO fornecedor (nome_fornecedor, id_cidade) VALUES ('Trigos Golden',1),('Aço forte',7),('Magia Distribuidora',3),
('Global center',4),('Vonder',5),('Black Decker',6),('Big bang',2),('Donos da massa',8),('Picolé atacado',9),
('Laboratório do Grove',11),('Guitas Insanas',10),('Super Polo',15),('Fanáticos',13),('Center Fertin',14),('Golden Distribuidora',12);

SELECT * FROM fornecedor;

DROP TABLE fornecedor;

CREATE TABLE produto (
   id_produto INT AUTO_INCREMENT PRIMARY KEY,
   nome_produto VARCHAR(100) NOT NULL
   );
   
SHOW TABLES;

DESCRIBE produto;

INSERT INTO produto (nome_produto) VALUES ('Trigo fermentado'),('Barra de Ferro'),('Alicate de Pressão'),('Prego Ardox 17 x 21'),
('Toalha Micro Fibra'),('Esmerilhadeira'),('Violão Tagima'),('Massa De pastel'),('Picolé de Leite Condensado'),('Contra-baixo Tagima'),('Guitarra Ouro Golden'),
('Camiseta Polo Lacoste'),('Camiseta SPFC 1'),('Chalheira Elétrica'),
('Ração Golden');

SELECT * FROM produto;

DROP TABLE produto;


CREATE TABLE encomenda (
   id_encomenda INT AUTO_INCREMENT PRIMARY KEY,
   data_encomenda DATE NOT NULL,
   id_fornecedor INT,
   FOREIGN KEY (id_fornecedor) REFERENCES
   fornecedor(id_fornecedor)
   );
   
SHOW TABLES;

DESCRIBE encomenda;

INSERT INTO encomenda (data_encomenda, id_fornecedor) VALUES ('2025-08-01',1),('2025-09-07',2),('2025-08-28',3),('2025-09-20',4),('2025-09-25',5),
('2025-10-01',6),('2025-10-21',7),('2025-10-05',8),('2025-10-09',9),('2025-11-09',10),('2025-11-15',11),
('2025-12-07',12),('2025-11-25',13),('2025-08-31',14),('2025-12-25',15);

SELECT * FROM encomenda;

DROP TABLE endereco;


CREATE TABLE item_encomenda (
    id_encomenda INT,
    id_produto INT,
    quantidade INT NOT NULL,

    PRIMARY KEY (id_encomenda, id_produto), -- chave composta

    FOREIGN KEY (id_encomenda) REFERENCES encomenda(id_encomenda),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

SHOW TABLES;

DESCRIBE item_encomenda;

INSERT INTO item_encomenda (id_encomenda, id_produto, quantidade) VALUES
(1, 1, 10),
(2, 2, 5),
(3, 3, 3),
(4, 7, 1),
(5, 15, 7),
(6, 12, 9),
(7, 9, 5),
(8, 11, 55),
(9, 14, 2),
(10, 13, 32),
(11, 10, 1),
(12, 8, 20),
(13, 5, 23),
(14, 6, 3),
(15, 4, 17);

SELECT * FROM item_encomenda;

DROP TABLE item_encomenda;


