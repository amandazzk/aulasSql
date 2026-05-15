CREATE TABLE guildas(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    reputacao INT DEFAULT 0
)

CREATE TABLE herois(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    classe VARCHAR(100) NOT NULL,
    nivel INT DEFAULT 1,
    ouro INT DEFAULT 0,
    guilda_id INT DEFAULT NULL,
    FOREIGN KEY (guilda_id) REFERENCES guildas(id)
)

CREATE TABLE missoes(
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    dificuldade VARCHAR(50) NOT NULL,
    recompensa INT NOT NULL, 
    concluida TINYINT(1) DEFAULT 0
)

CREATE TABLE heroi_missao(
    heroi_id INT NOT NULL,
    missao_id INT NOT NULL,
    PRIMARY KEY (heroi_id, missao_id),
    FOREIGN KEY (heroi_id) REFERENCES herois(id),
    FOREIGN KEY (missao_id) REFERENCES missoes(id)
)

SELECT * FROM herois;

SELECT nome, classe FROM herois;

-- INSERINDO DADOS NAS TABELAS

INSERT INTO guildas (id, nome, cidade, reputacao) VALUES (1, 'Ordem da chama', 'Ignis', 9500)

INSERT INTO guildas (id, nome, cidade, reputacao) VALUES (2, 'Sombras da Lua', 'Noturnis', 7200)

INSERT INTO guildas (id, nome, cidade, reputacao) VALUES (3, 'Guardas do Norte', 'Glacius', 4100)

INSERT INTO guildas (id, nome, cidade, reputacao) VALUES (4, 'Viajantes Livres', 'Capital', 2000)

SELECT * FROM guildas

INSERT INTO herois (id, nome, classe, nivel, ouro, guilda_id) VALUES (1,'Luccas','Mago',100, 10000,4);

INSERT INTO herois (id, nome, classe, nivel, ouro, guilda_id) VALUES (2,'Huguinho','Guerreiro', 20, 200, 3);

INSERT INTO herois (id, nome, classe, nivel, ouro, guilda_id) VALUES (3,'Luisinho','Assassino',10, 4000, 1);

INSERT INTO herois (id, nome, classe, nivel, ouro, guilda_id) VALUES (4,'Zezezinho','Bardo', 4, 100, 2);

SELECT * FROM herois;

INSERT INTO missoes (id, titulo, dificuldade, recompensa, concluida) VALUES (1, 'Caçar lobos', 'rank 8', 200, 1);

INSERT INTO missoes (id, titulo, dificuldade, recompensa, concluida) VALUES (2, 'Matar troll', 'rank 4', 500, 0);

INSERT INTO missoes (id, titulo, dificuldade, recompensa, concluida) VALUES (3, 'Resgatar princesa', 'rank 5', 1500, 0);

INSERT INTO missoes (id, titulo, dificuldade, recompensa, concluida) VALUES (4, 'Salvar o rei', 'rank 55', 20000, 1);

SELECT * FROM missoes;

INSERT INTO heroi_missao (heroi_id, missao_id) VALUES (1, 4);

INSERT INTO heroi_missao (heroi_id, missao_id) VALUES (2, 3);

INSERT INTO heroi_missao (heroi_id, missao_id) VALUES (3, 2);

INSERT INTO heroi_missao (heroi_id, missao_id) VALUES (4, 1);

SELECT * FROM heroi_missao;