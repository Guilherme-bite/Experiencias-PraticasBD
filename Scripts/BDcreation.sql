-- BD HopeLink - Criaçao do banco de dados e tabelas.

DROP DATABASE IF EXISTS hopelink_db;
CREATE DATABASE hopelink_db;
USE hopelink_db;

-- Tabela categorias de projetos
CREATE TABLE categorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) UNIQUE NOT NULL,
    descricao TEXT,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela status dos projetos
CREATE TABLE status_projeto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(30) UNIQUE NOT NULL,
    descricao VARCHAR(100),
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela usuarios
CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    tipo ENUM('gestor', 'voluntario', 'doador') NOT NULL,
    nome VARCHAR(80) NOT NULL,
    email VARCHAR(60) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(15),
    cidade VARCHAR(50),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    ativo BOOLEAN DEFAULT TRUE
);

-- Tabela projetos
CREATE TABLE projetos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_criador INT NOT NULL,
    id_categoria INT NOT NULL,
    id_status INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    meta_quantidade DECIMAL(15,2),
    meta_unidade VARCHAR(20),
    localizacao VARCHAR(100),
    data_inicio DATE,
    data_fim DATE,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_criador) REFERENCES usuarios(id),
    FOREIGN KEY (id_categoria) REFERENCES categorias(id),
    FOREIGN KEY (id_status) REFERENCES status_projeto(id)
);

-- Tabela attividades
CREATE TABLE atividades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_projeto INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    data_atividade DATE,
    local VARCHAR(100),
    vagas INT,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_projeto) REFERENCES projetos(id)
);

-- Tabela de voluntarios nos projetos
CREATE TABLE voluntarios_projetos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_voluntario INT NOT NULL,
    id_projeto INT NOT NULL,
    data_inscricao DATETIME DEFAULT CURRENT_TIMESTAMP,
    horas_trabalhadas INT DEFAULT 0,
    status ENUM('inscrito', 'participando', 'concluiu') DEFAULT 'inscrito',
    UNIQUE KEY unique_voluntario_projeto (id_voluntario, id_projeto),
    FOREIGN KEY (id_voluntario) REFERENCES usuarios(id),
    FOREIGN KEY (id_projeto) REFERENCES projetos(id)
);

-- Tabela doaçoes
CREATE TABLE doacoes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_doador INT NOT NULL,
    id_projeto INT NOT NULL,
    tipo_doacao ENUM('dinheiro', 'roupas', 'alimentos', 'outros') NOT NULL,
    quantidade INT,
    unidade VARCHAR(20),
    descricao TEXT,
    data_doacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    anonima BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_doador) REFERENCES usuarios(id),
    FOREIGN KEY (id_projeto) REFERENCES projetos(id)
);