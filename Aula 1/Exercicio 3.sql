CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE tb_turma(
id bigint AUTO_INCREMENT,
nome VARCHAR(60),
PRIMARY KEY (id)
);

CREATE TABLE tb_aluno(
id bigint auto_increment,
nome varchar(100),
endereco varchar(60),
nota decimal (6,2) NOT NULL,
turma_id bigint NOT NULL,
PRIMARY KEY(id),
FOREIGN KEY (turma_id) REFERENCES tb_turma(id)
);

INSERT INTO tb_turma(nome)
VALUE ("1 Ano"),
	  ("2 Ano"),
      ("3 Ano"),
      ("4 Ano"),
      ("5 Ano");
      
INSERT INTO tb_aluno(nome, endereco, nota, turma_id)
VALUE("Joyce Arruda", "Rua Jardim das Flores", 8.9, 2),
	 ("Melissa Duarte", "Rua Estrada da Mandigueira", 8.0, 1),
     ("Matheus Freitas", "Rua Princesa Isabel", 7.5, 1),
     ("Victor Hugo", "AV Estacio de Sa", 7.5, 3),
     ("Giovanni Ferraz", "Estrada do Cortume", 6.0, 4),
	 ("Roberta Novaz", "Rua Alberto Sodré", 5.0, 4),    
     ("Leonardo Marciel", "Rua Vasconcelos", 9.0, 2),    
	 ("Miguel Ferreira", "Rua André Farontis", 6.5, 5),
	 ("Kelly Madson", "AV Negraluna", 5.0, 3);
     
SELECT * from tb_aluno;
SELECT * FROM tb_aluno Where nota > 7.0;
SELECT * FROM tb_aluno Where nota < 7.0;
SELECT * FROM tb_aluno INNER JOIN tb_turma
     ON tb_aluno.turma_id = tb_turma.id;
     
SELECT * FROM tb_aluno INNER JOIN tb_turma
     ON tb_aluno.turma_id = tb_turma.id
     WHERE tb_turma.id = 1;
     
SELECT * FROM tb_aluno INNER JOIN tb_turma
	ON tb_aluno.turma_id = tb_turma.id
    WHERE tb_aluno.turma_id = 2
	ORDER BY tb_turma.nome;
    
UPDATE tb_aluno SET turma_id = 3 where id = 4;