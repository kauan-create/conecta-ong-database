USE conecta_ong;

-- 1. Projetos Ativos e suas Metas
SELECT nome, meta_financeira, status 
FROM projeto WHERE status = 'Ativo';

-- 2. Total Arrecadado por Projeto (JOIN + Agregação)
SELECT p.nome AS Projeto, SUM(d.valor) AS Total
FROM projeto p
JOIN doacao_financeira d ON p.id_projeto = d.id_projeto
GROUP BY p.nome;

-- 3. Voluntários alocados no Projeto 1 (JOIN Triplo)
SELECT v.nome, vv.funcao
FROM voluntario v
JOIN vinculo_voluntario vv ON v.id_voluntario = vv.id_voluntario
WHERE vv.id_projeto = 1
ORDER BY v.nome;

-- 4. Top 3 Maiores Doações
SELECT valor, data_doacao FROM doacao_financeira 
ORDER BY valor DESC LIMIT 3;