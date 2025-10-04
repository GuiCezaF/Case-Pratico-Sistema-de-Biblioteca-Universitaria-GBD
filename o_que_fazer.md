Grupo: 2 a 3
Contexto
A biblioteca de uma universidade precisa organizar informações sobre livros, autores, alunos e empréstimos. Você foi contratado para criar o banco de dados relacional que dará suporte a esse sistema.

Vocês irão treinar:

CRUD → cadastro de autores, livros e alunos

Relacionamentos 1:N → autor ↔ livros, categoria ↔ livros

Relacionamento N:M → livros ↔ alunos via empréstimos

Consultas complexas → JOINs, condições, agrupamentos

📂 Entrega (obrigatória)
Um arquivo chamado biblioteca.sql contendo todos os comandos utilizados para criar e manipular o banco de dados. O script deve estar comentado e organizado por etapas (criação, inserção, consultas, etc.).

Uma apresentação curta (5 min) mostrando:

A estrutura do banco criada.

Um exemplo de consulta usando JOIN.

Uma VIEW criada no banco.

Uma dificuldade encontrada e como resolveram.

📝 Regras de Negócio
Cada autor pode escrever vários livros (1:N).

Cada livro pertence a uma única categoria (ex: Romance, Tecnologia, Ciências).

Um aluno pode pegar emprestado vários livros, e um livro pode ser emprestado por vários alunos em momentos diferentes (N:M).

Cada empréstimo deve registrar:

data de retirada

data de devolução prevista

data de devolução real

🏗️ Estrutura esperada
author (id, nome)

category (id, nome)

book (id, título, ano_publicacao, autor_id, categoria_id)

student (id, nome, email)

loan (id, book_id, student_id, data_retirada, data_prevista, data_devolucao)

⚠️ Observação: mantenham a nomenclatura das tabelas consistente (todo em inglês ou todo em português).

🚀 Atividade Guiada
Passo 1 – Criando o banco
Crie o banco de dados biblioteca.

Passo 2 – Criando tabelas
Implemente as tabelas author, category, book, student, loan.

Inclua:

chaves primárias (id)

restrição de unicidade em email (student) e nome (category)

chaves estrangeiras com ON DELETE CASCADE em book e loan

👉 Reflexão: Por que o uso de ON DELETE CASCADE pode ser perigoso em alguns cenários?

Passo 3 – Inserindo dados
Cadastre 10 autores (ex: Machado de Assis, J. K. Rowling, George Orwell).

Cadastre 5 categorias (ex: Romance, Fantasia, Distopia).

Cadastre 30 livros, cada um associado a um autor e a uma categoria.

Cadastre 30 alunos.

Registre 20 empréstimos de livros para alunos diferentes.

Passo 4 – Consultando dados
Liste todos os livros com seus autores e categorias.

Liste os empréstimos mostrando: aluno, título do livro e datas.

Liste apenas os empréstimos atrasados (onde data_devolucao > data_prevista).

Mostre os autores que têm mais de um livro na biblioteca.

👉 Reflexão: Por que precisamos de JOINs para responder a algumas consultas?

Passo 5 – Atualizações e exclusões
Atualize a categoria de um livro (ex: mudar de "Romance" para "Clássico").

Altere o e-mail de um aluno.

Exclua um autor e observe o que acontece com seus livros.

Passo 6 – Desafio extra
Pesquise: o que é uma VIEW em SQL e como criá-la.

Crie uma VIEW chamada vw_loans que mostre: título do livro, aluno, data prevista e status (Em dia ou Atrasado).

Crie uma consulta que mostre a quantidade de livros emprestados por categoria.