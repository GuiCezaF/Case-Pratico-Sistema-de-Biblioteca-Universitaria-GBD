#  Sistema de Biblioteca - SQL

Este projeto implementa um **banco de dados relacional** para gerenciar uma biblioteca, incluindo **autores, categorias, livros, alunos e empréstimos**. Ele utiliza **MySQL** e já contém dados de exemplo para facilitar testes e consultas.

Desenvolvido pelos alunos:
- Guilherme Cezarino Felipe
- Gabriel Eduardo Alves da Silva
- Felipe Zamariolli Lacerda Guedes

---

##  Estrutura do Banco de Dados

* **author**: tabela de autores.
* **category**: tabela de categorias de livros.
* **book**: tabela de livros, relacionando autor e categoria.
* **student**: tabela de alunos cadastrados.
* **loan**: tabela de empréstimos (relacionamento N:M entre `book` e `student`).

### Relacionamentos

* Um **autor** pode ter vários **livros**.
* Um **livro** pertence a uma única **categoria**.
* Um **aluno** pode pegar vários **livros emprestados**.
* Cada **empréstimo** registra as datas de retirada, devolução e prazo.

---

##  Scripts Incluídos

1. **Criação do banco e tabelas**

   * Estrutura normalizada com **chaves estrangeiras** e **ON DELETE CASCADE**.

2. **Inserção de dados**

   * 10 autores
   * 5 categorias
   * 30 livros
   * 30 alunos
   * 20 empréstimos

3. **Consultas úteis**

   * Listar livros com autores e categorias.
   * Listar empréstimos (aluno, livro, datas).
   * Listar empréstimos atrasados.
   * Autores com mais de um livro publicado.

4. **Manipulação de dados**

   * Atualizar categoria de um livro.
   * Alterar e-mail de um aluno.
   * Excluir um autor (livros associados também são removidos).

5. **View criada**

   * `vw_loans`: mostra status dos empréstimos (**Em dia** ou **Atrasado**).

6. **Consulta agregada**

   * Total de empréstimos por categoria.

---

## 📊 Exemplos de Consultas

* **Livros e seus autores/categorias**:

  ```sql
  SELECT b.title, a.name AS author, c.name AS category
  FROM book b
  JOIN author a ON b.author_id = a.id
  JOIN category c ON b.category_id = c.id;
  ```

* **Empréstimos atrasados**:

  ```sql
  SELECT s.name, b.title, l.due_date, l.return_date
  FROM loan l
  JOIN student s ON l.student_id = s.id
  JOIN book b ON l.book_id = b.id
  WHERE l.return_date > l.due_date;
  ```

* **Relatório por categoria**:

  ```sql
  SELECT c.name AS category, COUNT(l.id) AS total_loans
  FROM loan l
  JOIN book b ON l.book_id = b.id
  JOIN category c ON b.category_id = c.id
  GROUP BY c.name;
  ```

---