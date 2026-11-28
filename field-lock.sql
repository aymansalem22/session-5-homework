-- Session 5 Homework
-- Task 1: Lock the quantity field for Product 211
-- from being updated during the transaction.

BEGIN;

SELECT quantity
FROM Product
WHERE product_id = 211
FOR UPDATE;
