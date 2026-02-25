CREATE DATABASE db_ecommerce;
USE db_ecommerce;

CREATE TABLE tb_tipo(
id bigint auto_increment,
nome VARCHAR(60) NOT NULL,
PRIMARY KEY (id)
);

CREATE TABLE tb_produto(
id bigint auto_increment,
nome VARCHAR(100) NOT NULL,
preco DECIMAL(6,2) NOT NULL CHECK (preco >= 0),
quantidade INT NOT NULL DEFAULT 0 CHECK (quantidade >= 0),
UNIQUE(nome),
PRIMARY KEY(id),
tipo_id bigint NOT NULL,
FOREIGN KEY (tipo_id) REFERENCES tb_tipo(id)
);

INSERT INTO tb_tipo(nome)
VALUE ("Action Figure"),
	  ("Poster"),
	  ("Games"),
      ("Outros");


INSERT INTO tb_produto(nome, tipo_id, preco, quantidade)
VALUE("Naruto", 2, 60.90, 50),
	 ("Superman", 1, 500.99, 20),
     ("GTA V", 3, 120.50, 200),
     ("Spiderman", 4, 600.00, 10),
     ("Harry Potter", 1, 829.90, 50),
     ("Espada Lendaria", 1, 349.90, 5),
	 ("Camiseta Aliança", 4, 89.90, 20),
	 ("Caneca Horda", 4, 49.90, 30);
 
SELECT * FROM tb_produto; 
SELECT * FROM tb_produto Where preco > 500;
SELECT * FROM tb_produto Where preco < 500;


SELECT * FROM tb_produto INNER JOIN tb_tipo
     ON tb_produto.tipo_id = tb_tipo.id;

SELECT * FROM tb_produto INNER JOIN tb_tipo
     ON tb_produto.tipo_id = tb_tipo.id
     WHERE tb_tipo.id = 1;
     
UPDATE tb_produto SET preco = 100.99 where id = 3;