-- Problem 01: Find duplicate customers (2026-12-26)
-- Neon PostgreSQL: project pavan-learning, database pavan_learning

DROP TABLE IF EXISTS customers_bronze;

CREATE TABLE customers_bronze (
    customer_id INT,
    customer_name TEXT,
    email TEXT
);

INSERT INTO customers_bronze (customer_id, customer_name, email) VALUES
    (1, 'Asha', 'asha@example.com'),
    (2, 'Ravi', 'ravi@example.com'),
    (2, 'Ravi', 'ravi@example.com'),
    (3, 'Meena', 'meena@example.com'),
    (NULL,'Meena', 'meena@example.com'),
    (3, 'Meena', 'meena@example.com');

-- Duplicate query: verified customer_id 2 -> 2, customer_id 3 -> 3
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers_bronze
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY customer_id;
