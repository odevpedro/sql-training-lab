-- Exercício 1
SELECT cidade, COUNT(*) AS total_clientes
FROM clientes
WHERE cidade IS NOT NULL
GROUP BY cidade
HAVING COUNT(*) > 3
ORDER BY total_clientes DESC;

-- Exercício 2
SELECT cliente_id, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY cliente_id
HAVING COUNT(*) > 3
ORDER BY total_pedidos DESC;

-- Exercício 3
SELECT cliente_id, SUM(total) AS total_gasto
FROM pedidos
WHERE status IN ('PAGO', 'ENTREGUE')
GROUP BY cliente_id
HAVING SUM(total) > 2000
ORDER BY total_gasto DESC;

-- Exercício 4
SELECT cat.nome AS categoria, COUNT(pr.id) AS total_produtos
FROM categorias cat
INNER JOIN produtos pr ON cat.id = pr.categoria_id
GROUP BY cat.id, cat.nome
HAVING COUNT(pr.id) > 3
ORDER BY total_produtos DESC;

-- Exercício 5
SELECT EXTRACT(YEAR FROM data_pedido) AS ano,
       EXTRACT(MONTH FROM data_pedido) AS mes,
       COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY ano, mes
HAVING COUNT(*) > 5
ORDER BY ano DESC, mes DESC;

-- Exercício 6
SELECT vendedor_id, COUNT(*) AS total_vendas
FROM pedidos
GROUP BY vendedor_id
HAVING COUNT(*) > 5
ORDER BY total_vendas DESC;

-- Exercício 7
SELECT produto_id, SUM(quantidade) AS quantidade_total
FROM itens_pedido
GROUP BY produto_id
HAVING SUM(quantidade) > 5
ORDER BY quantidade_total DESC;

-- Exercício 8
SELECT forma_pagamento, COUNT(*) AS total_uso
FROM pagamentos
GROUP BY forma_pagamento
HAVING COUNT(*) > 10
ORDER BY total_uso DESC;
