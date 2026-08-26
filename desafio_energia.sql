CREATE SCHEMA energia_renovavel;
USE energia_renovavel;
CREATE TABLE regioes (
 id_regiao INT NOT NULL,
 nome VARCHAR(120) NOT NULL,
 estado VARCHAR(100) NOT NULL,
 cidade VARCHAR(100) NOT NULL,
 potencial_energetico DECIMAL(10,2) NOT NULL,
 PRIMARY KEY (id_regiao)
 );

 CREATE TABLE usinas (
 id_usina INT NOT NULL,
 tipo VARCHAR (100) NOT NULL,
 capacidade DECIMAL (10,2) NOT NULL,
 id_regiao INT NOT NULL,
 PRIMARY KEY (id_usina),
 FOREIGN KEY (id_regiao) REFERENCES regioes(id_regiao)
 );
 
 CREATE TABLE geracao (
 id_geracao INT NOT NULL,
 id_usina INT NOT NULL,
 energia_produzida DECIMAL (10,2) NOT NULL,
 data_geracao DATE NOT NULL,
 PRIMARY KEY (id_geracao),
 FOREIGN KEY (id_usina) REFERENCES usinas (id_usina)
);
 
 INSERT INTO regioes
 (id_regiao, regiao, estado, cidade, potencial_energetico)
 VALUES
 (1, 'Nordeste', 'Paraiba', 'joao pessoa', 32843.98),
 (2, 'Nordeste', 'Bahia', 'salvador', 35562.43),
 (3, 'norte', 'Amazonas', 'manaus', 2994.98),
 (4, 'sudeste', 'Sao paulo', 'Campinas', 85732.98),
 (5, 'sudeste', 'Minas gerais', 'Belo horizonte', 52877.98);
  
  INSERT INTO regioes
 (id_regiao, regiao, estado, cidade, potencial_energetico)
 VALUES
 (6, 'Nordeste', 'Pernambuco', 'Recife', 42150.30),
 (7, 'Sul', 'Santa Catarina', 'Florianopolis', 38920.45),
 (8, 'Sul', 'Rio Grande do Sul', 'Porto Alegre', 45210.80),
 (9, 'Centro-Oeste', 'Goias', 'Goiania', 51340.25),
 (10, 'Centro-Oeste', 'Mato Grosso', 'Cuiaba', 47890.60);
 SELECT * FROM regioes;

INSERT INTO usinas
(id_usina, tipo, capacidade, id_regiao)
VALUES
(11, 'heolica', 321.50, 1),
(12, 'heolica', 123.50, 2),
(13, 'solar', 225.07, 3),
(14, 'hidreletrica', 720.73, 4),
(15, 'hidreletrica', 1148.99, 5);

INSERT INTO usinas
(id_usina, tipo, capacidade, id_regiao)
VALUES
(16, 'Solar', 450.75, 6),
(17, 'Eolica', 620.40, 7),
(18, 'Hidreletrica', 850.90, 8),
(19, 'Solar', 510.25, 9),
(20, 'Eolica', 735.60, 10);
SELECT *FROM usinas;

INSERT INTO geracao
(id_geracao, id_usina, energia_produzida, data_geracao)
VALUES
(111, 11, 223.02, '2023-08-08'),
(222, 12, 70.09, '2020-01-30'),
(333, 13, 189.55, '2025-07-09'),
(444, 14, 700.34, '2025-12-23'),
(555, 15, 998.92, '2026-12-23');

INSERT INTO geracao
(id_geracao, id_usina, energia_produzida, data_geracao)
VALUES
(666, 16, 1450.80, '2026-01-15'),
(777, 17, 1890.45, '2026-02-20'),
(888, 18, 2350.70, '2026-03-18'),
(999, 19, 1625.35, '2026-04-22'),
(1000, 20, 2100.90, '2026-05-30');
SELECT * FROM geracao;

UPDATE usinas
SET capacidade = 500.00
WHERE id_usina = 13;

SELECT * FROM regioes 
WHERE regiao='sudeste';
SELECT * FROM usinas
WHERE capacidade > 500;
SELECT * FROM geracao
WHERE energia_produzida > 1000;

SELECT SUM(energia_produzida) AS energia_total
FROM geracao;

SELECT AVG(capacidade) AS capacidade 
FROM usinas;

SELECT MAX(potencial_energetico) AS potencial_energetico
FROM regioes;

SELECT tipo, 
 SUM(capacidade) AS capacidade_total_das_usinas
 FROM usinas
 GROUP BY tipo;

SELECT tipo,
 SUM(capacidade) AS capacidade_total
FROM usinas
GROUP BY tipo
HAVING SUM(capacidade) > 2000;

SELECT
    usinas.id_usina,
    usinas.tipo,
    usinas.capacidade,
    regioes.regiao,
     regioes.estado,
     regioes.cidade
FROM usinas 
JOIN regioes 
    ON usinas.id_regiao = regioes.id_regiao;
