USE conecta_ong;

-- Categorias e Domínios
INSERT INTO categoria_projeto (nome_categoria, descricao) VALUES 
('Educação', 'Ensino e capacitação'),
('Saúde', 'Ações de saúde pública'),
('Meio Ambiente', 'Sustentabilidade');

-- Entidades Fortes
INSERT INTO voluntario (nome, email, telefone) VALUES
('Ana Silva', 'ana@email.com', '(11) 99999-0001'),
('Carlos Souza', 'carlos@email.com', '(11) 99999-0002'),
('Beatriz Costa', 'bia@email.com', '(21) 98888-0003');

INSERT INTO doador (nome, cpf_cnpj) VALUES
('Tech Solutions', '12.345.678/0001-90'),
('João Paulo', '123.456.789-00');

INSERT INTO projeto (nome, descricao, data_inicio, meta_financeira, status, id_categoria) VALUES
('Reforma Escola', 'Reforma estrutural.', '2025-01-10', 15000.00, 'Ativo', 1),
('Vacinação Pet', 'Animais de rua.', '2025-02-01', 5000.00, 'Ativo', 2),
('Horta Urbana', 'Hortas comunitárias.', '2024-11-20', 2000.00, 'Concluido', 3);

-- Relacionamentos
INSERT INTO vinculo_voluntario (id_projeto, id_voluntario, funcao, data_inicio) VALUES
(1, 1, 'Arquiteta', '2025-01-15'),
(1, 2, 'Pedreiro', '2025-01-16'),
(2, 3, 'Veterinária', '2025-02-01');

INSERT INTO doacao_financeira (id_projeto, id_doador, valor, data_doacao) VALUES
(1, 1, 5000.00, '2025-01-20'),
(1, 2, 200.00, '2025-01-22'),
(2, 2, 150.00, '2025-02-05');