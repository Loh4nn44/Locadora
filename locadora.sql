DROP DATABASE locadora_filmes;

CREATE DATABASE locadora_filmes;

USE locadora_filmes;

CREATE TABLE cliente(
id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

INSERT cliente(nome, cpf, telefone) VALUES ("Grazy","890.876.543-89","84 999223173");
INSERT cliente(nome, cpf, telefone) VALUES ("Clara","256.832.893-10","84 999900290");
INSERT cliente(nome, cpf, telefone) VALUES ("Lohanna","709.645.732-30","84 999203456");
INSERT cliente(nome, cpf, telefone) VALUES ("Kalleo","243.056.123-56","84 999930090");
INSERT cliente(nome, cpf, telefone) VALUES ("Miguel","256.004.987-34","84 999900090");


CREATE TABLE filme(
id_filme INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(120) NOT NULL,
    genero VARCHAR(120)
);

INSERT filme(titulo, genero) VALUES ("As Branquelas", "Comédia");
INSERT filme(titulo, genero) VALUES ("Karate Kid", "Ação");
INSERT filme(titulo, genero) VALUES ("Harry Potter", "Fantasia");
INSERT filme(titulo, genero) VALUES ("Invocação do Mal", "Terror");
INSERT filme(titulo, genero) VALUES ("Diário de uma paixão", "Romance");

CREATE TABLE locacao(
id_locacao INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    data_locacao DATETIME NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

INSERT locacao(id_cliente, data_locacao) VALUES (1, "2026-01-26");
INSERT locacao(id_cliente, data_locacao) VALUES (2, "2025-12-31");
INSERT locacao(id_cliente, data_locacao) VALUES (3, "2026-01-01");
INSERT locacao(id_cliente, data_locacao) VALUES (4, "2025-11-13");
INSERT locacao(id_cliente, data_locacao) VALUES (5, "2026-01-22");

CREATE TABLE itens_locacao(
id_item INT PRIMARY KEY AUTO_INCREMENT,
    id_locacao INT,
    id_filme INT,
    valor_locacao DECIMAL(10,2) NOT NULL,
    data_devolucao DATETIME NOT NULL,
    multa DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_locacao) REFERENCES locacao (id_locacao),
    FOREIGN KEY (id_filme) REFERENCES filme (id_filme)
);

INSERT itens_locacao(id_locacao, id_filme, valor_locacao, data_devolucao, multa) VALUES (1, 5, 5, "2026-01-29", 5);
INSERT itens_locacao(id_locacao, id_filme, valor_locacao, data_devolucao, multa) VALUES (2, 3, 10, "2026-01-03", 10);
INSERT itens_locacao(id_locacao, id_filme, valor_locacao, data_devolucao, multa) VALUES (3, 4, 15, "2026-01-04", 6);
INSERT itens_locacao(id_locacao, id_filme, valor_locacao, data_devolucao, multa) VALUES (4, 2, 5, "2025-11-16", 7);
INSERT itens_locacao(id_locacao, id_filme, valor_locacao, data_devolucao, multa) VALUES (5, 1, 10, "2026-01-25", 9);

CREATE TABLE pagamento(
id_pagamento INT PRIMARY KEY AUTO_INCREMENT,
    id_locacao INT,
    valor_total DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(120) NOT NULL,
    data_pagamento DATETIME NOT NULL,
    FOREIGN KEY (id_locacao) REFERENCES locacao (id_locacao)
);

INSERT pagamento(id_locacao, valor_total, forma_pagamento, data_pagamento) VALUES (1, 5, "Dinheiro", "2026-01-28");
INSERT pagamento(id_locacao, valor_total, forma_pagamento, data_pagamento) VALUES (2, 20, "Dinheiro", "2026-01-04");
INSERT pagamento(id_locacao, valor_total, forma_pagamento, data_pagamento) VALUES (3, 15, "Cartão", "2026-01-02");
INSERT pagamento(id_locacao, valor_total, forma_pagamento, data_pagamento) VALUES (4, 5, "Pix", "2026-11-15");
INSERT pagamento(id_locacao, valor_total, forma_pagamento, data_pagamento) VALUES (5, 19, "Pix", "2026-01-26");


#consultas 

select nome, cpf, telefone  from cliente WHERE nome LIKE '%a';
#consulta para selecionar os clientes que o nome termina com "a"

select titulo, data_devolucao FROM itens_locacao i JOIN filme f  ON f.id_filme = i.id_filme JOIN locacao l ON l.id_locacao = i.id_locacao;
#consultar os títulos e suas datas de devolução

select nome, data_locacao FROM locacao l JOIN cliente c ON l.id_cliente = c.id_cliente;
#consultar os cliente e as datas em que realizaram a locação

select forma_pagamento, SUM(valor_total) AS total_pago FROM pagamento GROUP BY forma_pagamento;
#consultar o total pago em cada locação organizando por forma de pagamento

select nome, COUNT(id_locacao) AS total_locacoes FROM cliente c JOIN locacao l ON c.id_cliente = l.id_cliente GROUP BY c.nome;
#consultar a quantidade de locações que cada cliente realizou

select nome, multa FROM cliente c JOIN locacao l ON c.id_cliente = l.id_cliente JOIN itens_locacao i ON l.id_locacao = i.id_locacao WHERE i.multa > 5;
#consultar os cliente que tiveram uma multa maior que 5 reais

select nome FROM cliente WHERE id_cliente IN (select id_cliente FROM locacao);
#consultar os nomes dos clientes que já fizeram pelo menos uma locação

select titulo, genero FROM filme WHERE genero = 'Comédia';
#consultar os filmes do gênero "Comédia"
