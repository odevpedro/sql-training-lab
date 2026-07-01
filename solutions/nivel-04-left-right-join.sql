-- Exercício 1
SELECT c.id AS cliente_id, c.nome AS cliente_nome,
       p.id AS pedido_id, p.data_pedido, p.status, p.total
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
ORDER BY c.id;

-- Exercício 2
SELECT c.id, c.nome, c.email, c.cidade
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
WHERE p.id IS NULL;

-- Alternativa com NOT EXISTS
-- SELECT c.id, c.nome, c.email, c.cidade
-- FROM clientes c
-- WHERE NOT EXISTS (
--     SELECT 1 FROM pedidos p WHERE p.cliente_id = c.id
-- );

-- Exercício 3
SELECT pr.id AS produto_id, pr.nome AS produto_nome,
       ip.id AS item_id, ip.quantidade, ip.preco_unitario
FROM produtos pr
LEFT JOIN itens_pedido ip ON pr.id = ip.produto_id
ORDER BY pr.id;

-- Exercício 4
SELECT pr.id, pr.nome, pr.preco
FROM produtos pr
LEFT JOIN itens_pedido ip ON pr.id = ip.produto_id
WHERE ip.id IS NULL;

-- Alternativa com NOT EXISTS
-- SELECT pr.id, pr.nome, pr.preco
-- FROM produtos pr
-- WHERE NOT EXISTS (
--     SELECT 1 FROM itens_pedido ip WHERE ip.produto_id = pr.id
-- );

-- Exercício 5
SELECT v.id AS vendedor_id, v.nome AS vendedor_nome,
       p.id AS pedido_id, p.data_pedido, p.total
FROM vendedores v
LEFT JOIN pedidos p ON v.id = p.vendedor_id
ORDER BY v.id;

-- Exercício 6
SELECT v.id, v.nome, v.status
FROM vendedores v
LEFT JOIN pedidos p ON v.id = p.vendedor_id
WHERE p.id IS NULL;

-- Alternativa com NOT EXISTS
-- SELECT v.id, v.nome, v.status
-- FROM vendedores v
-- WHERE NOT EXISTS (
--     SELECT 1 FROM pedidos p WHERE p.vendedor_id = v.id
-- );

-- Exercício 7
SELECT c.id AS cliente_id, c.nome AS cliente_nome,
       e.id AS endereco_id, e.tipo, e.logradouro, e.cidade
FROM clientes c
LEFT JOIN enderecos e ON c.id = e.cliente_id
ORDER BY c.id;

-- Exercício 8
SELECT c.id, c.nome, c.cidade
FROM clientes c
LEFT JOIN enderecos e ON c.id = e.cliente_id
WHERE e.id IS NULL;

-- Alternativa com NOT EXISTS
-- SELECT c.id, c.nome, c.cidade
-- FROM clientes c
-- WHERE NOT EXISTS (
--     SELECT 1 FROM enderecos e WHERE e.cliente_id = c.id
-- );

-- Exercício 9
SELECT p.id AS pedido_id, p.data_pedido, p.total,
       pg.id AS pagamento_id, pg.forma_pagamento, pg.valor, pg.status
FROM pedidos p
LEFT JOIN pagamentos pg ON p.id = pg.pedido_id
ORDER BY p.id;

-- Exercício 10
SELECT cat.id AS categoria_id, cat.nome AS categoria_nome,
       pr.id AS produto_id, pr.nome AS produto_nome, pr.ativo
FROM categorias cat
LEFT JOIN produtos pr ON cat.id = pr.categoria_id
ORDER BY cat.id;
