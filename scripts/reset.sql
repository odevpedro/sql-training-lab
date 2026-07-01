-- Respeita a ordem das FKs ao deletar
DELETE FROM pagamentos;
DELETE FROM itens_pedido;
DELETE FROM enderecos;
DELETE FROM pedidos;
DELETE FROM produtos;
DELETE FROM categorias;
DELETE FROM vendedores;
DELETE FROM clientes;

-- Reinicia as sequences
ALTER SEQUENCE clientes_id_seq RESTART WITH 1;
ALTER SEQUENCE vendedores_id_seq RESTART WITH 1;
ALTER SEQUENCE categorias_id_seq RESTART WITH 1;
ALTER SEQUENCE produtos_id_seq RESTART WITH 1;
ALTER SEQUENCE pedidos_id_seq RESTART WITH 1;
ALTER SEQUENCE itens_pedido_id_seq RESTART WITH 1;
ALTER SEQUENCE pagamentos_id_seq RESTART WITH 1;
ALTER SEQUENCE enderecos_id_seq RESTART WITH 1;
