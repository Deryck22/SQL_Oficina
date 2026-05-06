-- Consultas referentes aos Clientes
use oficina;

	-- Dados Soltos
Select * From cliente;
select * from veiculo;

	-- Informações relevantes 
SELECT 
    c.Nome as cliente,
    c.CPF,
    v.Marca as veiculo_Marca,
    v.Modelo
FROM cliente c
JOIN veiculo v ON v.cliente_id_cliente = c.id_Cliente;

	-- Estoque baixo
SELECT 
    c.Nome as cliente,
    v.Marca
FROM cliente c
JOIN veiculo v ON v.Cliente_id_Cliente = c.id_cliente where v.modelo like 'o%';
