# Nível 08 — Consultas Complexas com CTEs e Múltiplos JOINs

## Conceitos praticados
- CTE (WITH)
- Múltiplos JOINs em uma única query
- Subqueries no FROM
- Window Functions
- Combinação de todos os conceitos anteriores

---

### Exercício 1
Crie uma CTE que calcule o total gasto por cliente, e então liste os clientes acima da média.

**Tabelas:** `clientes`, `pedidos`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 2
Liste os 3 produtos mais vendidos (em quantidade) com nome, categoria e total vendido.

**Tabelas:** `itens_pedido`, `produtos`, `categorias`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 3
Calcule o valor total de vendas por mês e a diferença em relação ao mês anterior.

**Tabelas:** `pedidos`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 4
Liste os clientes que compraram produtos de todas as categorias.

**Tabelas:** `clientes`, `pedidos`, `itens_pedido`, `produtos`, `categorias`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 5
Liste o ranking de vendedores por valor total vendido, incluindo a posição (RANK).

**Tabelas:** `vendedores`, `pedidos`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 6
Para cada categoria, liste o produto mais caro e o mais barato vendidos.

**Tabelas:** `produtos`, `categorias`, `itens_pedido`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 7
Liste clientes com pedidos em 2024 mas nenhum pedido em 2025.

**Tabelas:** `clientes`, `pedidos`

```sql
-- Escreva sua query aqui:






```

---

### Exercício 8
Crie uma query que mostre para cada cliente: total de pedidos, valor total gasto, média por pedido, e quantos meses se passaram desde o primeiro pedido.

**Tabelas:** `clientes`, `pedidos`

```sql
-- Escreva sua query aqui:






```
