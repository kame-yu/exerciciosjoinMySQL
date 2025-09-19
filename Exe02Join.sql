CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(200) NOT NULL
);

CREATE TABLE tb_pizzas (
    id_pizza INT PRIMARY KEY AUTO_INCREMENT,
    nome_pizza VARCHAR(100) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);


INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Tradicional', 'Pizzas mais econômicas. O simples porém bem feito.'),
('Especial', 'Combinações exclusivas e diferenciadas'),
('Premium', 'Ingredientes de alta qualidade e sabor marcante'),
('Vegetariana', 'Sem carne, apenas ingredientes vegetarianos'),
('Doce', 'Pizzas com recheios doces. Ótimo para sobremesa.');

INSERT INTO tb_pizzas (nome_pizza, tamanho, preco, borda_recheada, id_categoria) VALUES
('Marguerita', 'Média', 32.90, FALSE, 1),
('Calabresa', 'Média', 45.00, FALSE, 1),
('Frango /c Catupiry', 'Grande', 48.50, TRUE, 2),
('Quatro Queijos', 'Grande', 39.90, TRUE, 2),
('Camarão Gourmet', 'Família', 65.00, TRUE, 3),
('Vegetariana Mix', 'Família', 42.00, FALSE, 4),
('Chocolate com Morango', 'Média', 36.90, FALSE, 5),
('Romeu e Julieta', 'Pequena', 25.00, TRUE, 5);

SELECT *,    IF(borda_recheada = 1, 'Sim', 'Não') AS borda_recheada
FROM tb_pizzas WHERE preco > 45;

SELECT *,    IF(borda_recheada = 1, 'Sim', 'Não') AS borda_recheada
FROM tb_pizzas WHERE preco BETWEEN 50 AND 100;

SELECT *,    IF(borda_recheada = 1, 'Sim', 'Não') AS borda_recheada
FROM tb_pizzas WHERE nome_pizza LIKE '%M%';

SELECT p.nome_pizza AS sabor, p.tamanho, p.preco, IF(p.borda_recheada = 1, 'Sim', 'Não') AS borda_recheada,
nome_categoria AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c	
ON p.id_categoria = c.id_categoria;

SELECT p.nome_pizza AS sabor, p.tamanho, p.preco, IF(p.borda_recheada = 1, 'Sim', 'Não') AS borda_recheada,
nome_categoria AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c	
ON p.id_categoria = c.id_categoria
WHERE nome_categoria = 'Doce';
