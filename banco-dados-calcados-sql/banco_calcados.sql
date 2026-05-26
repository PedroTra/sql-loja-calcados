CREATE DATABASE loja_calcados;
USE loja_calcados;

CREATE TABLE produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(100),
    categoria VARCHAR(50),
    preco DECIMAL(10,2),
    estoque INT
);

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(100),
    cidade VARCHAR(100)
);

CREATE TABLE vendas (
    id_venda INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_produto INT,
    quantidade INT,
    data_venda DATE,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

INSERT INTO produtos (nome_produto, categoria, preco, estoque) VALUES
('Mule Couro Café', 'Mule', 120.00, 25),
('Mocassim Marrom', 'Mocassim', 150.00, 18),
('Papete Brilho', 'Papete', 80.00, 30),
('Sandália Flat', 'Sandália', 90.00, 12),
('Mule Preto', 'Mule', 120.00, 20);

INSERT INTO clientes (nome_cliente, cidade) VALUES
('Ana Souza', 'Belo Horizonte'),
('Mariana Lima', 'Contagem'),
('Camila Rocha', 'Betim'),
('Juliana Alves', 'Belo Horizonte');

INSERT INTO vendas (id_cliente, id_produto, quantidade, data_venda) VALUES
(1, 1, 2, '2026-05-01'),
(2, 2, 1, '2026-05-03'),
(3, 3, 3, '2026-05-04'),
(1, 5, 1, '2026-05-05'),
(4, 4, 2, '2026-05-06'),
(2, 1, 1, '2026-05-08');