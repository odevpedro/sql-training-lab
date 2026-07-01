-- Exercício 1
SELECT p.id AS pedido_id, p.data_pedido, p.status, p.total,
       c.nome AS cliente_nome
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id;

-- Exercício 2
SELECT p.id AS pedido_id, p.data_pedido, p.status, p.total,
       c.nome AS cliente_nome,
       v.nome AS vendedor_nome
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id
INNER JOIN vendedores v ON p.vendedor_id = v.id;

-- Exercício 3
SELECT ip.id AS item_id, ip.pedido_id, ip.quantidade, ip.preco_unitario,
       pr.nome AS produto_nome
FROM itens_pedido ip
INNER JOIN produtos pr ON ip.produto_id = pr.id;

-- Exercício 4
SELECT pr.id, pr.nome, pr.preco, pr.estoque,
       cat.nome AS categoria_nome
FROM produtos pr
INNER JOIN categorias cat ON pr.categoria_id = cat.id;

-- Exercício 5
SELECT pg.id AS pagamento_id, pg.forma_pagamento, pg.valor, pg.status,
       p.id AS pedido_id,
       c.nome AS cliente_nome
FROM pagamentos pg
INNER JOIN pedidos p ON pg.pedido_id = p.id
INNER JOIN clientes c ON p.cliente_id = c.id;

-- Exercício 6
SELECT ip.id AS item_id, ip.quantidade, ip.preco_unitario,
       pr.nome AS produto_nome,
       cat.nome AS categoria_nome
FROM itens_pedido ip
INNER JOIN produtos pr ON ip.produto_id = pr.id
INNER JOIN categorias cat ON pr.categoria_id = cat.id;

-- Exercício 7
SELECT p.id AS pedido_id, c.nome AS cliente, v.nome AS vendedor,
       ip.quantidade
FROM pedidos p
INNER JOIN itens_pedido ip ON p.id = ip.pedido_id
INNER JOIN produtos pr ON ip.produto_id = pr.id
INNER JOIN clientes c ON p.cliente_id = c.id
INNER JOIN vendedores v ON p.vendedor_id = v.id
WHERE pr.nome = 'Fone Bluetooth';

-- Exercício 8
SELECT p.id AS pedido_id, c.nome AS cliente_nome,
       pg.forma_pagamento, pg.valor, pg.status AS status_pagamento
FROM pedidos p
INNER JOIN pagamentos pg ON p.id = pg.pedido_id
INNER JOIN clientes c ON p.cliente_id = c.id;

-- Exercício 9
SELECT c.nome AS cliente_nome,
       e.tipo, e.logradouro, e.numero, e.cidade, e.estado
FROM enderecos e
INNER JOIN clientes c ON e.cliente_id = c.id;

-- Exercício 10
SELECT p.id AS pedido_id, c.nome AS cliente, v.nome AS vendedor,
       p.total, pg.forma_pagamento, pg.data_pagamento
FROM pedidos p
INNER JOIN pagamentos pg ON p.id = pg.pedido_id
INNER JOIN clientes c ON p.cliente_id = c.id
INNER JOIN vendedores v ON p.vendedor_id = v.id
WHERE pg.status = 'APROVADO';
