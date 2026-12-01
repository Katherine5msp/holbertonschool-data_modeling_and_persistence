-- Task 1: Populate order system database

PRAGMA foreign_keys = ON;
ATTACH DATABASE 'task_data.db' AS source;

BEGIN TRANSACTION;

INSERT INTO customers (customer_name, customer_email)
SELECT DISTINCT customer_name, customer_email
FROM source.order_lines_flat;

INSERT INTO orders (order_id, order_date, customer_id)
SELECT DISTINCT o.order_id, o.order_date, c.customer_id
FROM source.order_lines_flat o
JOIN customers c
    ON o.customer_email = c.customer_email;

INSERT INTO products (product_code, product_name, category_name)
SELECT DISTINCT product_code, product_name, category_name
FROM source.order_lines_flat;

INSERT INTO order_items (
    order_id, product_code, unit_price_paid, quantity
)
SELECT order_id, product_code, unit_price_paid, quantity
FROM source.order_lines_flat;

COMMIT;
DETACH DATABASE source;
