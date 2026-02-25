CREATE DATABASE db_RH;

USE db_RH;



CREATE TABLE tb_departamento(
id bigint auto_increment,
nome varchar(100) NOT NULL,
PRIMARY KEY (id)
);

CREATE TABLE tb_funcionario (
id bigint auto_increment,
nome VARCHAR(100) NOT NULL,
telefone VARCHAR(20),
salario DECIMAL(9,2) NOT NULL CHECK (salario >= 0),
data_admissao DATE NOT NULL,
ativo BOOLEAN DEFAULT TRUE,
departamento_id BIGINT NOT NULL,
FOREIGN KEY (departamento_id) REFERENCES tb_departamento(id),
PRIMARY KEY(id)
);

INSERT INTO tb_departamento(nome)
VALUE ("Administracao"),
	   ("RH"),
       ("Juridico"),
       ("Tecnologia");

select * from tb_departamento;

INSERT INTO tb_funcionario(nome, departamento_id, telefone, salario, data_admissao)
VALUE("Patrick", 1, "998875641", 2500.80, '2022-05-10'),
     ("Vanessa", 2, "98945216", 1500.00, '2023-01-15'),
     ("Otavio", 3, "94521698", 10000.80, '2021-09-01'),
     ("Julia", 4, "92158660", 2000.00, '2024-03-20'),
     ("Victoria", 1, "98756982", 4500.80, '2020-11-30'),
     ("Carlos", 4, "999112233", 3800.50, '2023-03-15'),
	 ("Fernanda", 2, "988776655", 2200.00, '2022-11-20'),
     ("Marcos", 1, "977665544", 5000.75, '2021-06-10'),
     ("Larissa", 4, "966554433", 7200.90, '2020-01-05'),
     ("Bruno", 3, "955443322", 8500.30, '2019-09-18'),
     ("Camila", 2, "944332211", 1800.00, '2024-02-01'),
     ("Renato", 4, "933221100", 4100.40, '2023-08-12'),
     ("Aline", 1, "922110099", 2700.00, '2022-04-25');
     
     
-- Select
select * from tb_funcionario;
select * from tb_funcionario WHERE salario > 2000;
select * from tb_funcionario WHERE salario < 2000;
select * from tb_funcionario WHERE nome LIKE "%A%";
select * from tb_funcionario WHERE NOT nome LIKE "%R%";

select * from tb_funcionario INNER JOIN tb_departamento
ON tb_funcionario.departamento_id = tb_departamento.id;

-- Update
UPDATE tb_funcionario SET salario = 1800.00 WHERE id = 4;
