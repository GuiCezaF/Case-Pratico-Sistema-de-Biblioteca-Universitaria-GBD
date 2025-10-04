CREATE DATABASE library;
USE library;

-- Tabela de autores
CREATE TABLE IF NOT EXISTS author (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Tabela de categorias
CREATE TABLE IF NOT EXISTS category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Tabela de livros
CREATE TABLE IF NOT EXISTS book (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    publication_year INT,
    author_id INT,
    category_id INT,
    FOREIGN KEY (author_id) REFERENCES author(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE
);

-- Tabela de alunos
CREATE TABLE IF NOT EXISTS student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- Tabela de empréstimos (N:M entre book e student)
CREATE TABLE IF NOT EXISTS loan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    student_id INT,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES book(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES student(id) ON DELETE CASCADE
);

-- Autores (10)
INSERT INTO author (name) VALUES
('Machado de Assis'), 
('J. K. Rowling'), 
('George Orwell'),
('Clarice Lispector'), 
('Stephen King'), 
('Paulo Coelho'),
('Jane Austen'), 
('J. R. R. Tolkien'), 
('Agatha Christie'),
('Gabriel García Márquez');

-- Categorias (5)
INSERT INTO category (name) VALUES
('Romance'), ('Fantasia'), ('Distopia'), ('Tecnologia'), ('Ciências');

-- Livros (30)
INSERT INTO book (title, publication_year, author_id, category_id) VALUES
('Dom Casmurro', 1899, 1, 1),
('Memórias Póstumas de Brás Cubas', 1881, 1, 1),
('Quincas Borba', 1891, 1, 1),

('Harry Potter e a Pedra Filosofal', 1997, 2, 2),
('Harry Potter e a Câmara Secreta', 1998, 2, 2),
('Harry Potter e o Prisioneiro de Azkaban', 1999, 2, 2),

('1984', 1949, 3, 3),
('A Revolução dos Bichos', 1945, 3, 3),
('Dentro da Baleia', 1940, 3, 3),

('A Hora da Estrela', 1977, 4, 1),
('Laços de Família', 1960, 4, 1),
('Perto do Coração Selvagem', 1943, 4, 1),

('It - A Coisa', 1986, 5, 2),
('O Iluminado', 1977, 5, 2),
('Carrie, a Estranha', 1974, 5, 2),

('O Alquimista', 1988, 6, 1),
('Brida', 1990, 6, 1),
('Veronika Decide Morrer', 1998, 6, 1),

('Orgulho e Preconceito', 1813, 7, 1),
('Razão e Sensibilidade', 1811, 7, 1),
('Emma', 1815, 7, 1),

('O Senhor dos Anéis', 1954, 8, 2),
('O Hobbit', 1937, 8, 2),
('Silmarillion', 1977, 8, 2),

('Assassinato no Expresso Oriente', 1934, 9, 1),
('O Caso dos Dez Negrinhos', 1939, 9, 1),
('Morte no Nilo', 1937, 9, 1),

('Cem Anos de Solidão', 1967, 10, 1),
('O Amor nos Tempos do Cólera', 1985, 10, 1),
('Crônica de uma Morte Anunciada', 1981, 10, 1);

-- Alunos (30)
INSERT INTO student (name, email) VALUES
('Ana Souza', 'ana@email.com'),
('Bruno Lima', 'bruno@email.com'),
('Carla Torres', 'carla@email.com'),
('Daniel Alves', 'daniel@email.com'),
('Eduardo Martins', 'eduardo@email.com'),
('Fernanda Oliveira', 'fernanda@email.com'),
('Gabriel Costa', 'gabriel@email.com'),
('Helena Duarte', 'helena@email.com'),
('Igor Fernandes', 'igor@email.com'),
('Juliana Silva', 'juliana@email.com'),
('Karla Mendes', 'karla@email.com'),
('Lucas Rocha', 'lucas@email.com'),
('Mariana Teixeira', 'mariana@email.com'),
('Natália Gomes', 'natalia@email.com'),
('Otávio Reis', 'otavio@email.com'),
('Patrícia Barros', 'patricia@email.com'),
('Rafael Campos', 'rafael@email.com'),
('Sofia Carvalho', 'sofia@email.com'),
('Thiago Monteiro', 'thiago@email.com'),
('Ursula Lima', 'ursula@email.com'),
('Vinícius Moura', 'vinicius@email.com'),
('Wesley Pinto', 'wesley@email.com'),
('Xavier Moreira', 'xavier@email.com'),
('Yasmin Faria', 'yasmin@email.com'),
('Zeca Nogueira', 'zeca@email.com'),
('Bianca Prado', 'bianca@email.com'),
('Caio Nascimento', 'caio@email.com'),
('Diego Ferreira', 'diego@email.com'),
('Evelyn Pires', 'evelyn@email.com'),
('Felipe Barbosa', 'felipe@email.com');

-- Empréstimos (20)
INSERT INTO loan (book_id, student_id, loan_date, due_date, return_date) VALUES
(1, 1, '2025-09-01', '2025-09-15', '2025-09-14'),
(2, 2, '2025-09-05', '2025-09-20', NULL),
(3, 3, '2025-09-10', '2025-09-25', '2025-09-28'),
(4, 4, '2025-09-12', '2025-09-27', NULL),
(5, 5, '2025-09-15', '2025-09-30', '2025-09-29'),
(6, 6, '2025-09-18', '2025-10-03', NULL),
(7, 7, '2025-09-20', '2025-10-05', NULL),
(8, 8, '2025-09-22', '2025-10-07', '2025-10-06'),
(9, 9, '2025-09-23', '2025-10-08', NULL),
(10, 10, '2025-09-24', '2025-10-09', NULL),
(11, 11, '2025-09-25', '2025-10-10', '2025-10-09'),
(12, 12, '2025-09-26', '2025-10-11', NULL),
(13, 13, '2025-09-27', '2025-10-12', NULL),
(14, 14, '2025-09-28', '2025-10-13', '2025-10-12'),
(15, 15, '2025-09-29', '2025-10-14', NULL),
(16, 16, '2025-09-30', '2025-10-15', NULL),
(17, 17, '2025-10-01', '2025-10-16', NULL),
(18, 18, '2025-10-02', '2025-10-17', '2025-10-16'),
(19, 19, '2025-10-03', '2025-10-18', NULL),
(20, 20, '2025-10-04', '2025-10-19', NULL);


-- Listar livros com autores e categorias
SELECT b.title, a.name AS author, c.name AS category
FROM book b
JOIN author a ON b.author_id = a.id
JOIN category c ON b.category_id = c.id;

-- Listar empréstimos (aluno, livro e datas)
SELECT s.name AS student, b.title AS book, l.loan_date, l.due_date, l.return_date
FROM loan l
JOIN student s ON l.student_id = s.id
JOIN book b ON l.book_id = b.id;

-- Listar empréstimos atrasados
SELECT s.name, b.title, l.due_date, l.return_date
FROM loan l
JOIN student s ON l.student_id = s.id
JOIN book b ON l.book_id = b.id
WHERE l.return_date > l.due_date;

-- Autores com mais de um livro
SELECT a.name, COUNT(b.id) AS total_books
FROM author a
JOIN book b ON a.id = b.author_id
GROUP BY a.name
HAVING COUNT(b.id) > 1;


-- Atualizar categoria de um livro
UPDATE book SET category_id = 5 WHERE title = 'Dom Casmurro';

-- Alterar email de um aluno
UPDATE student SET email = 'novoemail@email.com' WHERE id = 1;

-- Excluir um autor (os livros dele também serão removidos por CASCADE)
DELETE FROM author WHERE id = 1;


CREATE VIEW vw_loans AS
SELECT 
    b.title AS book,
    s.name AS student,
    l.due_date,
    CASE
        WHEN l.return_date IS NULL OR l.return_date <= l.due_date THEN 'Em dia'
        ELSE 'Atrasado'
    END AS status
FROM loan l
JOIN book b ON l.book_id = b.id
JOIN student s ON l.student_id = s.id;

select * from vw_loans;

SELECT c.name AS category, COUNT(l.id) AS total_loans
FROM loan l
JOIN book b ON l.book_id = b.id
JOIN category c ON b.category_id = c.id
GROUP BY c.name;

