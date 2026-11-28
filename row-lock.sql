-- Session 5 Homework
-- Task 2: Lock the row for Product 211
-- from being updated during the transaction.

BEGIN;

SELECT *
FROM Product
WHERE product_id = 211
FOR UPDATE;
