DROP DATABASE IF EXISTS conecta_ong;
CREATE DATABASE conecta_ong;
USE conecta_ong;

CREATE TABLE categoria_projeto (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL,
    descricao TEXT
);

CREATE TABLE voluntario (
    id_voluntario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE doador (
    id_doador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf_cnpj VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE projeto (
    id_projeto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    data_inicio DATE,
    meta_financeira DECIMAL(10,2),
    status ENUM('Ativo', 'Concluido', 'Cancelado') DEFAULT 'Ativo',
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria_projeto(id_categoria)
);

CREATE TABLE vinculo_voluntario (
    id_vinculo INT AUTO_INCREMENT PRIMARY KEY,
    id_projeto INT,
    id_voluntario INT,
    funcao VARCHAR(100),
    data_inicio DATE,
    FOREIGN KEY (id_projeto) REFERENCES projeto(id_projeto),
    FOREIGN KEY (id_voluntario) REFERENCES voluntario(id_voluntario)
);

CREATE TABLE doacao_financeira (
    id_doacao INT AUTO_INCREMENT PRIMARY KEY,
    id_projeto INT,
    id_doador INT,
    valor DECIMAL(10,2) NOT NULL,
    data_doacao DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (id_projeto) REFERENCES projeto(id_projeto),
    FOREIGN KEY (id_doador) REFERENCES doador(id_doador)
);