-- Problem 02: NULL check (2026-12-26)
-- Neon PostgreSQL: project pavan-learning, database pavan_learning
-- Count rows in customers_bronze where customer_id is NULL.

select count(*) from customers_bronze where customer_id is null;



