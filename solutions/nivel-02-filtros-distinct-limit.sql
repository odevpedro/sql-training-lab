-- Exercício 1
SELECT DISTINCT cidade
FROM clientes
ORDER BY cidade;

-- Exercício 2
SELECT id, nome, data_cadastro
FROM clientes
ORDER BY data_cadastro DESC
LIMIT 10;

-- Exercício 3
SELECT id, nome, cidade, status
FROM clientes
WHERE cidade IN ('São Paulo', 'Rio de Janeiro')
  AND status = 'ATIVO';

-- Exercício 4
SELECT id, nome, preco, estoque
FROM produtos
WHERE ativo = TRUE
  AND estoque > 0;

-- Exercício 5
SELECT id, cliente_id, data_pedido, status
FROM pedidos
WHERE status IN ('PENDENTE', 'PAGO')
ORDER BY data_pedido ASC;

-- Exercício 6
SELECT id, nome, cidade
FROM clientes
WHERE cidade NOT IN ('São Paulo', 'Belo Horizonte');

-- Exercício 7
SELECT id, nome, preco
FROM produtos
WHERE nome LIKE 'C%';

-- Exercício 8
SELECT id, nome, cidade
FROM clientes
ORDER BY id
OFFSET 5
LIMIT 10;

-- Exercício 9
SELECT id, nome, status
FROM clientes
WHERE status IN ('INATIVO', 'BLOQUEADO')
ORDER BY nome;

-- Exercício 10
SELECT DISTINCT forma_pagamento
FROM pagamentos
ORDER BY forma_pagamento;
