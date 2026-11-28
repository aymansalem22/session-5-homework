# Session 5 — Homework

This repository contains the locking tasks from Database Mentorship Session 5.

## Task 1 — Field / Column Lock

### Requirement

Write a transaction query to lock the `quantity` field for the product with:

```text
product_id = 211
```

from being updated.

### Solution

```sql
BEGIN;

SELECT quantity
FROM Product
WHERE product_id = 211
FOR UPDATE;
```

### Explanation

The query starts a transaction and selects the `quantity` value for Product 211 using `FOR UPDATE`.

---

## Task 2 — Row Lock

### Requirement

Write a transaction query to lock the row for the product with:

```text
product_id = 211
```

from being updated.

### Solution

```sql
BEGIN;

SELECT *
FROM Product
WHERE product_id = 211
FOR UPDATE;
```

### Explanation

The query starts a transaction and selects the complete Product 211 row using `FOR UPDATE`.

---

## Testing

The queries were tested in PostgreSQL.

### Field Lock Query

The query successfully returned:

```text
quantity = 10
```

for Product 211.

### Row Lock Query

The query successfully returned the complete Product 211 row:

```text
product_id   = 211
product_name = Test Product
quantity     = 10
price        = 100.00
```

Both queries executed successfully without SQL errors.

## Note

The two queries above follow the locking solutions provided in the Session 5 mentorship material.
