# Data Model

## Entidades

### clientes

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| nome | VARCHAR(200) | NOT NULL | Nome do cliente |
| email | VARCHAR(300) | UNIQUE, NULL | Email do cliente |
| cidade | VARCHAR(150) | NULL | Cidade do cliente |
| data_cadastro | DATE | NOT NULL DEFAULT CURRENT_DATE | Data de cadastro |
| status | VARCHAR(20) | NOT NULL DEFAULT 'ATIVO', CHECK (status IN ('ATIVO','INATIVO','BLOQUEADO')) | Status do cliente |

### vendedores

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| nome | VARCHAR(200) | NOT NULL | Nome do vendedor |
| data_contratacao | DATE | NOT NULL DEFAULT CURRENT_DATE | Data de contratacao |
| status | VARCHAR(20) | NOT NULL DEFAULT 'ATIVO', CHECK (status IN ('ATIVO','INATIVO')) | Status do vendedor |
| comissao_percentual | NUMERIC(5,2) | NOT NULL DEFAULT 5.00 | Percentual de comissao |

### categorias

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| nome | VARCHAR(150) | NOT NULL, UNIQUE | Nome da categoria |
| descricao | TEXT | NULL | Descricao da categoria |

### produtos

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| nome | VARCHAR(200) | NOT NULL | Nome do produto |
| categoria_id | INTEGER | NOT NULL, FK -> categorias(id) | Categoria do produto |
| preco | NUMERIC(10,2) | NULL | Preco do produto |
| estoque | INTEGER | NOT NULL DEFAULT 0 | Quantidade em estoque |
| ativo | BOOLEAN | NOT NULL DEFAULT TRUE | Se o produto esta ativo |

### pedidos

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| cliente_id | INTEGER | NOT NULL, FK -> clientes(id) | Cliente do pedido |
| vendedor_id | INTEGER | NOT NULL, FK -> vendedores(id) | Vendedor responsavel |
| data_pedido | DATE | NOT NULL DEFAULT CURRENT_DATE | Data do pedido |
| status | VARCHAR(20) | NOT NULL DEFAULT 'PENDENTE', CHECK (status IN ('PENDENTE','PAGO','CANCELADO','ENVIADO','ENTREGUE')) | Status do pedido |
| total | NUMERIC(10,2) | NOT NULL DEFAULT 0.00 | Valor total do pedido |

### itens_pedido

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| pedido_id | INTEGER | NOT NULL, FK -> pedidos(id) | Pedido do item |
| produto_id | INTEGER | NOT NULL, FK -> produtos(id) | Produto do item |
| quantidade | INTEGER | NOT NULL, CHECK (quantidade > 0) | Quantidade comprada |
| preco_unitario | NUMERIC(10,2) | NOT NULL | Preco unitario no momento da venda |

### pagamentos

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| pedido_id | INTEGER | NOT NULL, FK -> pedidos(id) | Pedido do pagamento |
| forma_pagamento | VARCHAR(30) | NOT NULL, CHECK (forma_pagamento IN ('PIX','CARTAO_CREDITO','CARTAO_DEBITO','BOLETO','DINHEIRO')) | Forma de pagamento |
| valor | NUMERIC(10,2) | NOT NULL | Valor do pagamento |
| data_pagamento | DATE | NOT NULL DEFAULT CURRENT_DATE | Data do pagamento |
| status | VARCHAR(20) | NOT NULL DEFAULT 'PENDENTE', CHECK (status IN ('APROVADO','PENDENTE','RECUSADO','ESTORNADO')) | Status do pagamento |

### enderecos

| Coluna | Tipo | Constraints | Descricao |
|--------|------|-------------|-----------|
| id | SERIAL | PK | Identificador unico |
| cliente_id | INTEGER | NOT NULL, FK -> clientes(id) | Cliente do endereco |
| tipo | VARCHAR(20) | NOT NULL DEFAULT 'RESIDENCIAL', CHECK (tipo IN ('RESIDENCIAL','COMERCIAL','ENTREGA')) | Tipo de endereco |
| logradouro | VARCHAR(300) | NOT NULL | Logradouro |
| numero | VARCHAR(20) | NULL | Numero |
| complemento | VARCHAR(200) | NULL | Complemento |
| cidade | VARCHAR(150) | NOT NULL | Cidade |
| estado | VARCHAR(50) | NOT NULL | Estado |
| cep | VARCHAR(20) | NOT NULL | CEP |

## Relacionamentos

- `clientes` 1:N `pedidos` (cliente_id)
- `clientes` 1:N `enderecos` (cliente_id)
- `vendedores` 1:N `pedidos` (vendedor_id)
- `categorias` 1:N `produtos` (categoria_id)
- `pedidos` 1:N `itens_pedido` (pedido_id)
- `pedidos` 1:N `pagamentos` (pedido_id)
- `produtos` 1:N `itens_pedido` (produto_id)

## Indices

| Tabela | Coluna | Nome do indice |
|--------|--------|----------------|
| pedidos | cliente_id | idx_pedidos_cliente_id |
| pedidos | vendedor_id | idx_pedidos_vendedor_id |
| pedidos | data_pedido | idx_pedidos_data_pedido |
| itens_pedido | pedido_id | idx_itens_pedido_pedido_id |
| itens_pedido | produto_id | idx_itens_pedido_produto_id |
| produtos | categoria_id | idx_produtos_categoria_id |
| pagamentos | pedido_id | idx_pagamentos_pedido_id |
| enderecos | cliente_id | idx_enderecos_cliente_id |
