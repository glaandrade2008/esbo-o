DROP DATABASE IF EXISTS saep_db;
CREATE DATABASE saep_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE saep_db;

CREATE TABLE tb_usuarios (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    senha      VARCHAR(15) NOT NULL
);

CREATE TABLE tb_tutores (
    id_tutor INT PRIMARY KEY AUTO_INCREMENT,
    nome     VARCHAR(100) NOT NULL,
    cpf      VARCHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(11) NOT NULL,
    email    VARCHAR(100) NOT NULL
);

CREATE TABLE tb_pets (
    id_pet  INT PRIMARY KEY AUTO_INCREMENT,
    nome    VARCHAR(100) NOT NULL,
    especie VARCHAR(100) NOT NULL,
    idade   INT NOT NULL,
    tutor   INT NOT NULL,
    FOREIGN KEY (tutor) REFERENCES tb_tutores (id_tutor)
);

CREATE TABLE tb_agendamento (
    id_agendamento INT PRIMARY KEY AUTO_INCREMENT,
    dt_agendamento DATE NOT NULL,
    usuario        INT NOT NULL,
    tutor          INT NOT NULL,
    pet            INT NOT NULL,
    FOREIGN KEY (usuario) REFERENCES tb_usuarios (id_usuario),
    FOREIGN KEY (tutor)   REFERENCES tb_tutores (id_tutor),
    FOREIGN KEY (pet)     REFERENCES tb_pets (id_pet)
);

INSERT INTO tb_usuarios (nome, email, senha) VALUES
    ('Jeferson', 'jefinhoparafal@gmail.com', '242526'),
    ('Gabriela', 'gabiznhal@gmail.com', '272829'),
    ('Mario', 'mariogalera@gmail.com', '666777');

INSERT INTO tb_tutores (nome, cpf, telefone, email) VALUES
    ('Fabricio', '44422233322', '27999332288', 'fab28@gmail.com'),
    ('Guilherme', '55566688877', '28555007788', 'gui30@gmail.com'),
    ('Gabriel', '22288877733', '31666445522', 'gab66@gmail.com');

INSERT INTO tb_pets (nome, especie, idade, tutor) VALUES
    ('Thor', 'Cachorro', 10, 1),
    ('Rosangela', 'Gato', 15, 2),
    ('Valeria', 'Cabra', 4, 3);

INSERT INTO tb_agendamento (dt_agendamento, usuario, tutor, pet) VALUES
    ('2026-12-10', 1, 1, 1),
    ('2026-12-03', 2, 2, 2),
    ('2026-12-07', 3, 3, 3);

SELECT * FROM tb_usuarios;
SELECT * FROM tb_tutores;
SELECT * FROM tb_pets;
SELECT * FROM tb_agendamento;