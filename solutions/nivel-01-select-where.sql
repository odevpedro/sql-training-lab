-- Exercício 1
SELECT id, nome, email, cidade, data_cadastro, status
FROM clientes;

-- Exercício 2
SELECT nome, email, cidade
FROM clientes
WHERE status = 'ATIVO';

-- Exercício 3
SELECT id, nome, estoque
FROM produtos
WHERE estoque < 50;

-- Exercício 4
SELECT id, cliente_id, vendedor_id, data_pedido, status, total
FROM pedidos
WHERE data_pedido BETWEEN '2024-01-01' AND '2024-06-30';

-- Exercício 5
SELECT id, nome, email, cidade
FROM clientes
WHERE nome LIKE '%Silva%';

-- Exercício 6
SELECT id, nome, cidade
FROM clientes
WHERE email IS NULL;

-- Exercício 7
SELECT id, nome, preco
FROM produtos
WHERE preco BETWEEN 100 AND 1000
ORDER BY preco ASC;

-- Exercício 8
SELECT id, nome, data_cadastro
FROM clientes
ORDER BY data_cadastro DESC;

-- Exercício 9
SELECT id, nome, preco
FROM produtos
ORDER BY preco DESC NULLS LAST
LIMIT 5;

-- Exercício 10
SELECT nome, status, cidade
FROM clientes
WHERE status = 'BLOQUEADO';
