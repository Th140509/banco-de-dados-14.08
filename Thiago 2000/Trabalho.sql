#Parte 1 – Criando o banco e a tabela
 --Crie um banco de dados chamado Escola.
create database escola;
 --Crie uma tabela chamada alunos com os seguintes campos:
CREATE TABLE alunos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    idade INT NOT NULL,
    turma VARCHAR(10) NOT NULL,
    nota DECIMAL(4,2) NOT NULL
);

 --Exemplo para inserir alguns alunos:
Insert into alunos(nome, idade, turma, nota) values
('Ana Carolina', 15, '1A', 8.5),
('Carlos Eduardo', 16, '1B', 7.2),
('Fernanda Campos', 15, '1A', 9.0),
('João Pereira', 17, '2A', 6.8),
('Mariana Costa', 16, '2B', 7.9),
('Pedro Silva', 15, '1B', 8.1),
('Luiza Rocha', 17, '2A', 9.4),
('Bruno Santos', 16, '2B', 5.5);

delimiter$
#Parte 2 – Criando as Procedures
 --Agora crie 3 procedures simples:
 --1. Procedure para listar todos os alunos:
create procedure alunos()
begin
    select * from alunos;
end
$
 --2. Procedure para buscar alunos de uma turma específica:
CREATE PROCEDURE buscar_na_turma(IN turma_busca VARCHAR(10))
BEGIN
    SELECT * FROM alunos
    WHERE turma = turma_busca;
END $
CALL buscar_na_turma('1A')$
 --3. Procedure para atualizar a nota de um aluno pelo ID
#Desafios Extras
CREATE PROCEDURE modificar_nota(IN aluno_id INT, IN nova_nota DECIMAL(4,2))
BEGIN
    UPDATE alunos
    SET nota = nova_nota
    WHERE id = aluno_id;
END $
CALL modificar_nota(1, 9.5)$

 --Procedure para listar alunos com nota acima de 8:
CREATE PROCEDURE listar_alunos_notas_altas()
BEGIN
    SELECT * FROM alunos WHERE nota > 8;
END $

CALL listar_alunos_notas_altas()$

 --Procedure para mostrar a média das notas de uma turma

CREATE PROCEDURE media_turma(IN turma_param VARCHAR(10))
BEGIN
    SELECT AVG(nota) AS media_notas FROM alunos WHERE turma = turma_param;
END $

CALL media_turma('1A')$

 --Procedure para excluir um aluno pelo ID

CREATE PROCEDURE excluir_aluno(IN aluno_id INT)
BEGIN
    DELETE FROM alunos WHERE id = aluno_id;
END $


CALL excluir_aluno(3)$





