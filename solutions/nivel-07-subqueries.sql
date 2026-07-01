-- Exercício 1
SELECT id, nome, email
FROM clientes
WHERE id IN (
    SELECT DISTINCT cliente_id FROM pedidos
);

-- Alternativa com EXISTS
-- SELECT c.id, c.nome, c.email
-- FROM clientes c
-- WHERE EXISTS (
--     SELECT 1 FROM pedidos p WHERE p.cliente_id = c.id
-- );

-- Exercício 2
SELECT id, nome, preco
FROM produtos
WHERE preco > (SELECT AVG(preco) FROM produtos WHERE preco IS NOT NULL)
ORDER BY preco;

-- Exercício 3
SELECT c.id, c.nome, SUM(p.total) AS total_gasto
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nome
HAVING SUM(p.total) > (SELECT AVG(total) FROM pedidos)
ORDER BY total_gasto DESC;

-- Exercício 4
SELECT cat.nome AS categoria, pr.nome AS produto, pr.preco
FROM produtos pr
INNER JOIN categorias cat ON pr.categoria_id = cat.id
WHERE pr.preco = (
    SELECT MAX(p2.preco)
    FROM produtos p2
    WHERE p2.categoria_id = pr.categoria_id
      AND p2.preco IS NOT NULL
)
ORDER BY cat.nome;

-- Exercício 5
SELECT c.id, c.nome, c.email
FROM clientes c
WHERE NOT EXISTS (
    SELECT 1 FROM pedidos p WHERE p.cliente_id = c.id
);

-- Exercício 6
SELECT v.id, v.nome
FROM vendedores v
WHERE NOT EXISTS (
    SELECT 1 FROM pedidos p WHERE p.vendedor_id = v.id
);

-- Exercício 7
SELECT c.nome AS cliente, p.id AS pedido, p.total,
       p.total - (SELECT AVG(total) FROM pedidos) AS diferenca_media
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
ORDER BY diferenca_media DESC;

-- Exercício 8
SELECT pr.id, pr.nome, pr.preco
FROM produtos pr
WHERE NOT EXISTS (
    SELECT 1 FROM itens_pedido ip WHERE ip.produto_id = pr.id
);
