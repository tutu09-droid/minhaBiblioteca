
CREATE TABLE biblioteca(
ID SERIAL PRIMARY KEY,
localizacao VARCHAR(100) NOT NULL,
abertura TIME,
fechamento TIME
);

CREATE TABLE livro(
ID SERIAL PRIMARY KEY,
titulo VARCHAR(100) NOT NULL,
editora VARCHAR(100) NOT NULL,
ano DATE,
autor VARCHAR(100) NOT NULL,
biblioteca INTEGER NOT NULL,
CONSTRAINT fk_livro_biblioteca FOREIGN KEY (biblioteca) REFERENCES biblioteca(id)
);

CREATE TABLE emprestimo(
data_emprestimo DATE,
data_devolucao DATE,
livro INTEGER NOT NULL,
aluno INTEGER NOT NULL,
CONSTRAINT fk_livro FOREIGN KEY (livro) REFERENCES livro(id),
CONSTRAINT fk_aluno FOREIGN KEY (aluno) REFERENCES aluno(id)
);

CREATE TABLE aluno (
ID SERIAL PRIMARY KEY,
nome VARCHAR(100),
email VARCHAR(100),
matricula INTEGER
);

INSERT INTO biblioteca (localizacao, abertura, fechamento) VALUES

('Campus Monteiro', '08:00', '18:00'),
( 'Campus Campina Grande', '07:30', '21:00'),
('Biblioteca Municipal', '08:00', '17:00');

INSERT INTO livro (titulo, editora, ano, autor, biblioteca) VALUES

('Dom Casmurro', 'Ática', '2018-05-05', 'Machado de Assis', '1'),
('O Pequeno Príncipe', 'Agir', '2015-04-04', 'Antoine de Saint-Exupéry', '1'),
('Java: Como Programar', 'Pearson', '2021-03-03', 'Paul Deitel', '2'),
('Banco de Dados', 'Bookman', '2020-01-01', 'Carlos Heuser', '2'),
('Clean Code', 'Alta Books', '2019-07-07', 'Robert C. Martin', '2'),
('Algoritmos', 'Novatec', '2017-09-09', 'Thomas Cormen', '3'),
('O Hobbit', 'HarperCollins', '2020-02-02', 'J. R. R. Tolkien', '3'),
('Engenharia de Software', 'Pearson', '2022-02-14', 'Ian Sommerville', '2');

SELECT * FROM biblioteca;

SELECT * FROM aluno WHERE nome LIKE 'A%';

SELECT titulo, autor, editora, ano FROM livro WHERE ano BETWEEN '2025-01-01' AND '2025-12-31';

SELECT b.localizacao 
FROM biblioteca b, livro l 
WHERE l.biblioteca = b.id AND l.editora = 'Saraiva';

SELECT a.nome, l.titulo, e.data_emprestimo, e.data_devolucao 
FROM aluno a, livro l, emprestimo e;
