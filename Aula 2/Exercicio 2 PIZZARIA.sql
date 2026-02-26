CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
id bigint AUTO_INCREMENT,
tipo varchar(20) NOT NULL,
tamanho varchar(60) NOT NULL,
preco_base decimal(7,2) NOT NULL,
PRIMARY KEY (id)
);

CREATE TABLE tb_pizza(
id bigint AUTO_INCREMENT,
nome varchar(60) NOT NULL,
categoria_id bigint NOT NULL,
descricao VARCHAR(255) NOT NULL,
preco DECIMAL(8,2) NOT NULL,
disponivel BOOLEAN DEFAULT TRUE,
PRIMARY KEY (id),
FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, tamanho, preco_base) 
VALUES ('Salgada', 'Pequena', 35.00),
       ('Salgada', 'Média', 45.00),
       ('Salgada', 'Grande', 55.00),
	   ('Doce', 'Pequena', 30.00),
       ('Doce', 'Média', 40.00),
       ('Doce', 'Grande', 50.00);
       
       
INSERT INTO tb_pizza (nome, descricao, preco, disponivel, categoria_id) VALUES
('Calabresa', 'Molho de tomate, mussarela e calabresa fatiada', 49.90, TRUE, 2),
('Margherita', 'Molho de tomate, mussarela, tomate e manjericão', 47.00, TRUE, 2),
('Frango com Catupiry', 'Frango desfiado com catupiry e mussarela', 52.00, FALSE, 3),
('Portuguesa', 'Presunto, ovo, cebola, azeitona e mussarela', 53.00, TRUE, 3),
('Quatro Queijos', 'Mussarela, provolone, parmesão e gorgonzola', 54.90, FALSE, 3),
('Napolitana', 'Mussarela, tomate em rodelas e parmesão', 46.50, TRUE, 2),
('Atum', 'Atum sólido, cebola e mussarela', 60.00, FALSE, 3),
('Bacon', 'Mussarela com bacon crocante', 53.50, TRUE, 3),
('Vegetariana', 'Pimentão, cebola, tomate, azeitona e mussarela', 48.00, TRUE, 2),
('Camarão', 'Camarão temperado com catupiry', 69.90, TRUE, 3),
('Moda da Casa', 'Calabresa, frango, bacon e catupiry', 59.90, TRUE, 3),
('Prestígio', 'Chocolate ao leite com coco ralado', 45.00, TRUE, 5),
('Banana com Canela', 'Banana fatiada com açúcar e canela', 38.00, TRUE, 4),
('Oreo', 'Chocolate com pedaços de Oreo', 49.90, TRUE, 6),
('Brigadeiro', 'Chocolate com granulado de brigadeiro', 44.50, FALSE, 5),
('Doce de Leite', 'Doce de leite cremoso com açúcar de confeiteiro', 43.00, TRUE, 5),
('M&M''s', 'Chocolate ao leite com confeitos coloridos', 52.00, TRUE, 6),
('Chocolate', 'Chocolate ao leite derretido', 42.00, FALSE, 5),
('Chocolate com Morango', 'Chocolate ao leite com morangos frescos', 48.00, TRUE, 6),
('Romeu e Julieta', 'Queijo mussarela com goiabada', 44.00, FALSE, 5);   


SELECT * FROM tb_pizza WHERE nome LIKE "%M%"; 
SELECT * FROM tb_pizza WHERE preco > 45.00;
SELECT * FROM tb_pizza WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizza INNER JOIN tb_categorias
ON tb_pizza.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizza INNER JOIN tb_categorias
ON tb_pizza.categoria_id = tb_categorias.id
WHERE tb_categorias.tipo = "Doce";

SELECT COUNT(categoria_id) FROM tb_pizza;
SELECT AVG(preco) AS media_precos FROM tb_pizza;
SELECT categoria_id, AVG(preco) AS media_precos FROM tb_pizza GROUP BY categoria_id;

