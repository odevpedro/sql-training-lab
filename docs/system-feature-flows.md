# System Feature Flows

## 1. Inicializacao do Ambiente

### Fluxo: Subir o banco com Docker

1. Usuario executa `docker compose up -d` na raiz do projeto
2. Docker cria o volume `pgdata` e o container `sql-training-postgres`
3. PostgreSQL inicia e executa os scripts em `/docker-entrypoint-initdb.d/`
4. `db/schema.sql` executa primeiro: cria tabelas, constraints e indices
5. `db/seed.sql` executa em seguida: insere dados de treino
6. Healthcheck verifica se o banco esta pronto via `pg_isready`
7. Container fica disponivel na porta `5432`

### Fluxo: Reset dos dados

1. Opcao A: `docker compose down -v && docker compose up -d` (destroi volume e recria)
2. Opcao B: `docker exec -i sql-training-postgres psql ... < scripts/reset.sql` seguido de `... < db/seed.sql`

## 2. Estrutura do Laboratorio

### Fluxo: Pratica de exercicios

1. Aluno conecta ao banco (psql, DBeaver, DataGrip)
2. Abre o arquivo Markdown do nivel desejado em `exercises/`
3. Le o enunciado e escreve a query
4. Executa contra o banco de dados
5. Confere o resultado com o arquivo de solucao em `solutions/`

### Niveis

| Nivel | Tema | Total Exercicios |
|-------|------|-----------------|
| 01 | SELECT, WHERE, ORDER BY | 10 |
| 02 | DISTINCT, LIMIT, filtros | 10 |
| 03 | INNER JOIN | 10 |
| 04 | LEFT/RIGHT JOIN | 10 |
| 05 | GROUP BY + agregacoes | 10 |
| 06 | HAVING | 8 |
| 07 | Subqueries | 8 |
| 08 | CTEs e consultas complexas | 8 |

## 3. Modelo de Dados

### Entidades e Relacionamentos

- `clientes` 1:N `pedidos`
- `clientes` 1:N `enderecos`
- `vendedores` 1:N `pedidos`
- `categorias` 1:N `produtos`
- `pedidos` 1:N `itens_pedido`
- `pedidos` 1:N `pagamentos`
- `produtos` 1:N `itens_pedido`

### Regras de Negocio

- Pedidos podem ser PENDENTE, PAGO, CANCELADO, ENVIADO, ENTREGUE
- Pagamentos podem ser APROVADO, PENDENTE, RECUSADO, ESTORNADO
- Produtos podem ter preco NULL ou zero
- Clientes podem ter status ATIVO, INATIVO, BLOQUEADO
- Enderecos podem ser RESIDENCIAL, COMERCIAL, ENTREGA
