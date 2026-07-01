-- Exercício 1
WITH gastos_cliente AS (
    SELECT c.id, c.nome, COALESCE(SUM(p.total), 0) AS total_gasto
    FROM clientes c
    LEFT JOIN pedidos p ON c.id = p.cliente_id
    GROUP BY c.id, c.nome
),
media_geral AS (
    SELECT AVG(total_gasto) AS media FROM gastos_cliente
)
SELECT gc.id, gc.nome, gc.total_gasto
FROM gastos_cliente gc
CROSS JOIN media_geral mg
WHERE gc.total_gasto > mg.media
ORDER BY gc.total_gasto DESC;

-- Exercício 2
SELECT pr.id, pr.nome AS produto, cat.nome AS categoria,
       SUM(ip.quantidade) AS total_vendido
FROM itens_pedido ip
INNER JOIN produtos pr ON ip.produto_id = pr.id
INNER JOIN categorias cat ON pr.categoria_id = cat.id
GROUP BY pr.id, pr.nome, cat.nome
ORDER BY total_vendido DESC
LIMIT 3;

-- Exercício 3
WITH vendas_mensais AS (
    SELECT DATE_TRUNC('month', data_pedido) AS mes,
           SUM(total) AS receita
    FROM pedidos
    WHERE status NOT IN ('CANCELADO')
    GROUP BY DATE_TRUNC('month', data_pedido)
)
SELECT mes, receita,
       LAG(receita) OVER (ORDER BY mes) AS receita_mes_anterior,
       receita - LAG(receita) OVER (ORDER BY mes) AS diferenca
FROM vendas_mensais
ORDER BY mes;

-- Exercício 4
WITH categorias_por_cliente AS (
    SELECT p.cliente_id, COUNT(DISTINCT pr.categoria_id) AS categorias_compradas
    FROM pedidos p
    INNER JOIN itens_pedido ip ON p.id = ip.pedido_id
    INNER JOIN produtos pr ON ip.produto_id = pr.id
    GROUP BY p.cliente_id
),
total_categorias AS (
    SELECT COUNT(*) AS total FROM categorias
)
SELECT c.id, c.nome, cc.categorias_compradas
FROM clientes c
INNER JOIN categorias_por_cliente cc ON c.id = cc.cliente_id
CROSS JOIN total_categorias tc
WHERE cc.categorias_compradas = tc.total
ORDER BY c.nome;

-- Exercício 5
SELECT v.id, v.nome,
       COALESCE(SUM(p.total), 0) AS valor_total_vendido,
       RANK() OVER (ORDER BY COALESCE(SUM(p.total), 0) DESC) AS posicao
FROM vendedores v
LEFT JOIN pedidos p ON v.id = p.vendedor_id
GROUP BY v.id, v.nome
ORDER BY posicao;

-- Exercício 6
WITH precos_por_categoria AS (
    SELECT cat.nome AS categoria, pr.nome AS produto, pr.preco,
           ROW_NUMBER() OVER (
               PARTITION BY cat.id
               ORDER BY pr.preco DESC NULLS LAST
           ) AS rn_max,
           ROW_NUMBER() OVER (
               PARTITION BY cat.id
               ORDER BY pr.preco ASC NULLS LAST
           ) AS rn_min
    FROM produtos pr
    INNER JOIN categorias cat ON pr.categoria_id = cat.id
    WHERE pr.preco IS NOT NULL
      AND EXISTS (SELECT 1 FROM itens_pedido ip WHERE ip.produto_id = pr.id)
)
SELECT categoria,
       MAX(CASE WHEN rn_max = 1 THEN produto END) AS produto_mais_caro,
       MAX(CASE WHEN rn_max = 1 THEN preco::TEXT END) AS preco_max,
       MAX(CASE WHEN rn_min = 1 THEN produto END) AS produto_mais_barato,
       MAX(CASE WHEN rn_min = 1 THEN preco::TEXT END) AS preco_min
FROM precos_por_categoria
GROUP BY categoria
ORDER BY categoria;

-- Exercício 7
SELECT c.id, c.nome, c.email
FROM clientes c
WHERE EXISTS (
    SELECT 1 FROM pedidos p
    WHERE p.cliente_id = c.id
      AND EXTRACT(YEAR FROM p.data_pedido) = 2024
)
AND NOT EXISTS (
    SELECT 1 FROM pedidos p
    WHERE p.cliente_id = c.id
      AND EXTRACT(YEAR FROM p.data_pedido) = 2025
)
ORDER BY c.nome;

-- Exercício 8
SELECT c.id, c.nome,
       COUNT(p.id) AS total_pedidos,
       COALESCE(SUM(p.total), 0) AS valor_total_gasto,
       COALESCE(AVG(p.total), 0) AS media_por_pedido,
       COALESCE(
           EXTRACT(YEAR FROM AGE(CURRENT_DATE, MIN(p.data_pedido))) * 12
           + EXTRACT(MONTH FROM AGE(CURRENT_DATE, MIN(p.data_pedido))),
           0
       )::INTEGER AS meses_desde_primeiro_pedido
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nome
ORDER BY valor_total_gasto DESC;
