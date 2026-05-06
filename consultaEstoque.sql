

-- Consultas referentes ao estoque
use oficina;

	-- Dados Soltos
Select * From estoque;
select * from pecas;

	-- Informações relevantes 
SELECT 
    p.Nome as peca,
    e.Quantidade,
    e.Localizacao
FROM Pecas p
JOIN Estoque e ON p.id_Pecas = e.Peca_id_Pecas;

	-- Estoque baixo
SELECT 
    p.Nome as peca,
    e.Quantidade,
    e.Localizacao,
    e.nome as setor
FROM Pecas p
JOIN Estoque e ON p.id_Pecas = e.Peca_id_Pecas where e.quantidade < 10;

	-- Estoque baixo + Setor
SELECT 
    p.nome AS peca,
    e.quantidade,
    s.nome AS setor
FROM Estoque e
JOIN Pecas p ON e.Peca_id_Pecas = p.id_Pecas
JOIN Setor s ON e.Setor_id_setor = s.id_setor
WHERE e.quantidade < 10;

	-- Estoque zerado
SELECT 
    p.nome,
    s.nome AS setor
FROM Estoque e
JOIN Pecas p ON e.Peca_id_Pecas = p.id_Pecas
JOIN Setor s ON e.Setor_id_setor = s.id_setor
WHERE e.quantidade = 0;

	-- Peças por Setor
SELECT 
    s.nome AS setor,
    SUM(e.quantidade) AS total_pecas
FROM Estoque e
JOIN Setor s ON e.Setor_id_setor = s.id_setor
GROUP BY s.nome;

	-- Estoque total
SELECT 
    SUM(p.preco * e.quantidade) AS valor_total_estoque
FROM Estoque e
JOIN Pecas p ON e.Peca_id_Pecas = p.id_Pecas;