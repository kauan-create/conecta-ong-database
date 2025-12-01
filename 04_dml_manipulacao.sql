USE conecta_ong;
SET SQL_SAFE_UPDATES = 0;

-- UPDATES
-- Aumentar meta financeira
UPDATE projeto SET meta_financeira = 20000.00 WHERE id_projeto = 1;

-- Alterar função de voluntário
UPDATE vinculo_voluntario SET funcao = 'Engenheiro Civil' 
WHERE id_voluntario = 1 AND id_projeto = 1;

-- Alterar status de projetos antigos
UPDATE projeto SET status = 'Cancelado' WHERE id_projeto = 3;

-- DELETES
-- Estorno de doação
DELETE FROM doacao_financeira WHERE id_doacao = 3;

-- Limpeza de vínculos de projeto cancelado
DELETE FROM vinculo_voluntario WHERE id_projeto = 3;

-- Remover doadores inativos (Subquery)
DELETE FROM doador 
WHERE id_doador NOT IN (SELECT DISTINCT id_doador FROM doacao_financeira);

SET SQL_SAFE_UPDATES = 1;