# SQL Training Lab

Laboratório prático de SQL com PostgreSQL em Docker para desenvolvedores iniciantes.

## Objetivo

Fornecer um ambiente real de estudo de SQL com dados consistentes, exercícios progressivos e soluções separadas para consulta.

## Tecnologias

- PostgreSQL 16 (Alpine)
- Docker Compose
- SQL puro (DDL, DML, DQL)

## Estrutura de pastas

```
sql-training-lab/
├── docker-compose.yml          # Orquestração do container PostgreSQL
├── db/
│   ├── schema.sql              # Criação das tabelas, constraints e índices
│   └── seed.sql                # Dados de treino (clientes, pedidos, etc.)
├── scripts/
│   └── reset.sql               # Limpa dados e reinicia sequences
├── exercises/                  # Enunciados dos exercícios (Markdown)
│   ├── nivel-01-select-where.md
│   ├── nivel-02-filtros-distinct-limit.md
│   ├── nivel-03-inner-join.md
│   ├── nivel-04-left-right-join.md
│   ├── nivel-05-group-by-agregacoes.md
│   ├── nivel-06-having.md
│   ├── nivel-07-subqueries.md
│   └── nivel-08-consultas-complexas.md
├── solutions/                  # Resoluções dos exercícios (SQL)
│   ├── nivel-01-select-where.sql
│   ├── nivel-02-filtros-distinct-limit.sql
│   ├── nivel-03-inner-join.sql
│   ├── nivel-04-left-right-join.sql
│   ├── nivel-05-group-by-agregacoes.sql
│   ├── nivel-06-having.sql
│   ├── nivel-07-subqueries.sql
│   └── nivel-08-consultas-complexas.sql
└── README.md
```

## Banco de dados

O schema contém as seguintes tabelas relacionadas:

- **clientes** — dados cadastrais dos clientes
- **vendedores** — equipe de vendas com comissão
- **categorias** — categorias de produtos
- **produtos** — catálogo de produtos vinculados a categorias
- **pedidos** — pedidos realizados por clientes com um vendedor
- **itens_pedido** — itens de cada pedido
- **pagamentos** — pagamentos associados a pedidos
- **enderecos** — endereços dos clientes (residencial, comercial, entrega)

## Como usar

### Subir o banco

```bash
docker-compose up -d
```

O PostgreSQL será iniciado em segundo plano. O schema e os dados de seed são carregados automaticamente na primeira inicialização.

### Verificar o container

```bash
docker ps
```

### Ver logs

```bash
docker logs sql-training-postgres
```

### Parar o container

```bash
docker-compose down
```

### Apagar tudo e recriar do zero

```bash
docker-compose down -v
docker-compose up -d
```

O volume de dados será removido e recriado, executando novamente o schema e o seed.

### Verificar se a porta 5432 está em uso

```bash
sudo lsof -i :5432
```

### Alterar a porta (caso 5432 já esteja ocupada)

Edite o `docker-compose.yml` e altere:

```yaml
ports:
  - "5433:5432"
```

Depois reconecte usando a porta `5433`.

### Conectar via psql

```bash
docker exec -it sql-training-postgres psql -U trainer -d sql_training
```

### Conectar via DBeaver

1. Clique no ícone de "Nova Conexão" (plugue)
2. Escolha PostgreSQL
3. Host: `localhost`
4. Porta: `5432`
5. Database: `sql_training`
6. Usuário: `trainer`
7. Senha: `trainer123`
8. Clique em "Testar Conexão" e depois "Concluir"

### Conectar via DataGrip

1. File > New > Data Source > PostgreSQL
2. Host: `localhost`
3. Porta: `5432`
4. Database: `sql_training`
5. Usuário: `trainer`
6. Senha: `trainer123`
7. Clique em "Test Connection" e depois "OK"

## Queries de verificação inicial

Após conectar, execute estas queries para confirmar que os dados foram carregados:

```sql
-- Quantos registros em cada tabela?
SELECT 'clientes' AS tabela, COUNT(*) FROM clientes
UNION ALL
SELECT 'vendedores', COUNT(*) FROM vendedores
UNION ALL
SELECT 'categorias', COUNT(*) FROM categorias
UNION ALL
SELECT 'produtos', COUNT(*) FROM produtos
UNION ALL
SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL
SELECT 'itens_pedido', COUNT(*) FROM itens_pedido
UNION ALL
SELECT 'pagamentos', COUNT(*) FROM pagamentos
UNION ALL
SELECT 'enderecos', COUNT(*) FROM enderecos;

-- Amostra de clientes
SELECT * FROM clientes LIMIT 5;

-- Amostra de pedidos com cliente
SELECT p.id, c.nome, p.total, p.status
FROM pedidos p
JOIN clientes c ON c.id = p.cliente_id
LIMIT 5;
```

## Como usar os exercícios

1. Abra os arquivos da pasta `exercises/` em ordem numérica
2. Leia o enunciado de cada exercício
3. Escreva sua query no espaço indicado
4. Teste a query no banco conectado
5. Confira o resultado com a solução em `solutions/`

## Como usar as solucoes

Cada arquivo em `solutions/` contém as respostas dos exercícios do nível correspondente.

**Recomendação:** tente resolver cada exercício sozinho antes de consultar a solução. O aprendizado vem da prática e do erro.

## Reset dos dados

Para limpar todos os dados e reiniciar as sequences sem recriar o container:

```bash
docker exec -i sql-training-postgres psql -U trainer -d sql_training < scripts/reset.sql
```

Depois execute o seed novamente:

```bash
docker exec -i sql-training-postgres psql -U trainer -d sql_training < db/seed.sql
```

Ou simplesmente recrie o container com `docker-compose down -v && docker-compose up -d`.
