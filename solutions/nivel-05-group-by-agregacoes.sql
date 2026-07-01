-- Exercício 1
SELECT cidade, COUNT(*) AS total_clientes
FROM clientes
WHERE cidade IS NOT NULL
GROUP BY cidade
ORDER BY total_clientes DESC;

-- Exercício 2
SELECT SUM(total) AS valor_total_vendido
FROM pedidos
WHERE status IN ('PAGO', 'ENTREGUE');

-- Exercício 3
SELECT AVG(total) AS ticket_medio
FROM pedidos;

-- Exercício 4
SELECT cliente_id, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY cliente_id
ORDER BY total_pedidos DESC;

-- Exercício 5
SELECT cliente_id, SUM(total) AS total_gasto
FROM pedidos
WHERE status IN ('PAGO', 'ENTREGUE')
GROUP BY cliente_id
ORDER BY total_gasto DESC;

-- Exercício 6
SELECT EXTRACT(YEAR FROM data_pedido) AS ano,
       EXTRACT(MONTH FROM data_pedido) AS mes,
       COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY ano, mes
ORDER BY ano DESC, mes DESC;

-- Exercício 7
SELECT produto_id, SUM(quantidade) AS quantidade_total
FROM itens_pedido
GROUP BY produto_id
ORDER BY quantidade_total DESC;

-- Exercício 8
SELECT v.id, v.nome,
       COALESCE(SUM(p.total) * 0.05, 0) AS comissao_total
FROM vendedores v
LEFT JOIN pedidos p ON v.id = p.vendedor_id
GROUP BY v.id, v.nome
ORDER BY comissao_total DESC;

-- Exercício 9
SELECT cat.nome AS categoria, COUNT(pr.id) AS total_produtos
FROM categorias cat
LEFT JOIN produtos pr ON cat.id = pr.categoria_id
GROUP BY cat.id, cat.nome
ORDER BY total_produtos DESC;

-- Exercício 10
SELECT cat.nome AS categoria,
       SUM(ip.quantidade * ip.preco_unitario) AS faturamento
FROM itens_pedido ip
INNER JOIN produtos pr ON ip.produto_id = pr.id
INNER JOIN categorias cat ON pr.categoria_id = cat.id
GROUP BY cat.id, cat.nome
ORDER BY faturamento DESC;
