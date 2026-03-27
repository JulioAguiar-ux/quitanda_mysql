-- Criar banco apenas se não existir
CREATE DATABASE IF NOT EXISTS db_produtos;

-- Usar o banco
USE db_produtos;


-- TABELA DE CATEGORIAS

CREATE TABLE IF NOT EXISTS tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	descricao VARCHAR(255) NOT NULL
);

INSERT INTO tb_categorias (descricao) VALUES
("Frutas"),
("Verduras"),
("Legumes"),
("Temperos"),
("Ovos"),
("Outros");

-- TABELA DE PRODUTOS

CREATE TABLE IF NOT EXISTS tb_quitanda(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	quantidade INT,
    datavalidade DATE,
	preco DECIMAL(6,2) NOT NULL,
    categoriaid BIGINT,
    CONSTRAINT fk_produtos_categorias 
    FOREIGN KEY (categoriaid) REFERENCES tb_categorias(id)
);

-- INSERÇÃO DE PRODUTOS

INSERT INTO tb_quitanda (nome, quantidade, datavalidade, preco, categoriaid) VALUES
("Tomate",100,"2023-12-15",8.00,3),
("Maçã",20,"2023-12-15",5.00,1),
("Laranja",50,"2023-12-15",10.00,1),
("Banana",200,"2023-12-15",12.00,1),
("Uva",1200,"2023-12-15",30.00,1),
("Pêra",500,"2023-12-15",2.99,1),
("Batata doce",2000,"2022-03-09",10.00,3),
("Alface",300,"2022-03-10",7.00,2),
("Cebola",1020,"2022-03-08",5.00,3),
("Ovo Branco",1000,"2022-03-07",15.00,5),
("Agrião",1500,"2022-03-06",3.00,2),
("Cenoura",1800,"2022-03-09",3.50,3),
("Pimenta",1100,"2022-03-15",10.00,4),
("Alecrim",130,"2022-03-10",5.00,4),
("Manga",200,"2022-03-07",5.49,1),
("Couve",100,"2022-03-12",1.50,2),
("Rabanete",1200,"2022-03-15",13.00,3),
("Grapefruit",3000,"2022-03-13",50.00,1),
("Sacola Cinza",1118,NULL,0.50,6),
("Sacola Verde",1118,NULL,0.50,6);


-- Ver todos os produtos
SELECT * FROM tb_quitanda;

-- Ver com categorias 
SELECT 
	q.id,
	q.nome,
	q.quantidade,
	q.preco,
	q.datavalidade,
	c.descricao AS categoria
FROM tb_quitanda q
LEFT JOIN tb_categorias c
ON q.categoriaid = c.id;

-- Ordenação
SELECT * FROM tb_quitanda ORDER BY quantidade DESC;

-- Filtro por preço
SELECT * FROM tb_quitanda WHERE preco BETWEEN 5 AND 15;

-- Busca por nome
SELECT * FROM tb_quitanda WHERE nome LIKE "%ma%";

-- Funções
SELECT AVG(quantidade) AS media FROM tb_quitanda;
SELECT SUM(quantidade) AS total FROM tb_quitanda;