CREATE DATABASE db_generation_game_online;
drop database  db_generation_game_online;
USE db_generation_game_online;

-- Criação da tabela Classe
CREATE TABLE tb_classe(
id bigint AUTO_INCREMENT,
descricao varchar(20) NOT NULL UNIQUE,
PRIMARY KEY (id)
);

-- Criação de tabela Personagem
CREATE TABLE tb_personagem(
id bigint AUTO_INCREMENT,
nome varchar(20) NOT NULL,
poder decimal (7,2) NOT NULL,
raca ENUM('Night Elf', 'Blood Elf', 'Human', 'Pandaren', 'Worgen', 'Tauren', 'Troll', 'Draneie') NOT NULL,
nivel int NOT NULL DEFAULT 1 CHECK (nivel>= 1),
faccao ENUM('Alianca', 'Horda') NOT NULL,
PRIMARY KEY (id),
classe_id bigint NOT NULL,
FOREIGN KEY (classe_id) REFERENCES tb_classe(id)
);

ALTER TABLE tb_personagem 
MODIFY COLUMN raca ENUM(
    'Human',
    'Night Elf',
    'Blood Elf',
    'Draenei',
    'Troll',
    'Worgen',
    'Pandaren'
) NOT NULL;

-- Inserido classes
INSERT INTO tb_classe(descricao)
VALUE("Demon Hunter"),
	 ("Paladin"),
     ("Death Knight"),
     ("Mage"),
     ("Monk"),
     ("Shaman"),
     ("Druid");
INSERT INTO tb_classe(descricao)
VALUE("Hunter");


-- Inserido personagens
INSERT INTO tb_personagem (nome, poder, nivel, faccao, raca, classe_id)
VALUES
("Kabby", 4360, 80, "Alianca", 'Night Elf', 1),
("Madison", 1000, 20, "Horda", 'Blood Elf', 1),
("Bellarke", 3500, 80, "Alianca", 'Night Elf', 7),
("Ceylin", 2000, 80, "Alianca", 'Troll', 7),
("Basak", 500, 20, "Horda", 'Troll', 7),
("Strange", 2500, 70, "Alianca", 'Human', 4),
("Fahriye", 1235, 45, "Alianca", 'Blood Elf', 4),
("Neptun", 1500, 50, "Horda", 'Human', 2),
("Mazikeen", 1800, 60, "Alianca", 'Draenei', 2),
("Colucci", 2000, 80, "Horda", 'Pandaren', 5),
("Urganci", 3000, 80, "Alianca", 'Troll', 6),
("Suspense", 2860, 80, "Alianca", 'Worgen', 3),
("Airenn", 1999, 72, "Alianca", 'Night Elf', 8);
 
 -- SELECT
     SELECT * FROM tb_personagem;
     SELECT * FROM tb_personagem WHERE poder > 2000;
     SELECT * FROM tb_personagem WHERE poder BETWEEN 1000 AND 2000;
     SELECT * FROM tb_personagem WHERE nome LIKE "%C%";
     
     SELECT * FROM tb_personagem INNER JOIN tb_classe
     ON tb_personagem.classe_id = tb_classe.id;
     
     SELECT * FROM tb_personagem INNER JOIN tb_classe
     ON tb_personagem.classe_id = tb_classe.id
     WHERE tb_personagem.classe_id = 8;

