CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id_classe INT PRIMARY KEY AUTO_INCREMENT,
    nome_classe VARCHAR(50) NOT NULL,
    descricao VARCHAR(200) NOT NULL
);

CREATE TABLE tb_personagens (
    id_personagem INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nivel INT NOT NULL,
    pontos_vida INT NOT NULL,
    poder_ataque INT NOT NULL,
    poder_magia INT NOT NULL,
    id_classe INT,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);

INSERT INTO tb_classes (nome_classe, descricao)VALUES
('Lutador', 'Ataques corpo a corpo, equilíbrio entre resistência e dano.'),
('Mago', 'Feitiços versáteis de cura, dano em área ou controle de grupo.'),
('Atirador', 'Ataques físicos de longa distância com alta taxa de dano por segundo.'),
('Assassino', 'Muita mobilidade e dano corpo a corpo, baixa resistência.'),
('Tanque', 'Brutamontes com muita vida, resistência e controle de grupo.');

INSERT INTO tb_personagens (nome, nivel, pontos_vida, poder_ataque, poder_magia, id_classe) VALUES
('Darius', 25, 1500, 2500, 0, 1),
('Lux', 30, 800, 0, 3500, 2),
('Ashe', 22, 1200, 1800, 0, 3),
('Katarina', 27, 1000, 500, 2000, 4),
('Malphite', 35, 5000, 1000, 1000, 5),
('Garen', 28, 1800, 2100, 300, 1),
('Morgana', 40, 900, 0, 4000, 2),
('Miss Fortune', 20, 1100, 1600, 400, 3);

-- SELECT * FROM tb_classes;
-- SELECT * FROM tb_personagens;

SELECT * FROM tb_personagens WHERE poder_ataque >= 2000;
SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;
SELECT * FROM tb_personagens WHERE nome LIKE '%C%';
SELECT p.id_personagem,
       p.nome,
       p.nivel,
       p.poder_defesa,
       p.poder_ataque,
       p.poder_magia,
       c.nome_classe,
       c.descricao
FROM tb_personagens p INNER JOIN tb_classes c 
ON p.id_classe = c.id_classe;

SELECT p.id_personagem,
       p.nome,
       p.nivel,
       p.poder_defesa,
       p.poder_ataque,
       p.poder_magia,
       c.nome_classe,
       c.descricao
FROM tb_personagens p INNER JOIN tb_classes c
ON p.id_classe = c.id_classe
WHERE c.nome_classe = 'Mago';



