# Task 1: Normalize an Order Management System

## Overview

This task redesigns the original `order_lines_flat` table into a normalized relational database targeting Third Normal Form (3NF).

The original table combined customer, order, product, and purchase information in a single structure, creating data redundancy and potential update, insertion, and deletion anomalies.

## 1. Original Dataset

The original table contained:

- order_id
- order_date
- customer_name
- customer_email
- product_code
- product_name
- category_name
- unit_price_paid
- quantity

Dataset inventory:

- 8 order-line records
- 4 unique customers
- 6 unique orders
- 4 unique products

## 2. Functional Dependencies

The identified functional dependencies are:

- customer_email → customer_name
- order_id → order_date, customer_email
- product_code → product_name, category_name
- (order_id, product_code) → unit_price_paid, quantity

These dependencies informed the separation of customers, orders, products, and order items.

## 3. Identified Database Anomalies

### Update Anomaly

Product information was repeated across multiple order lines.

For example, product P200 (Mouse) appeared in three different orders. Changing its name in the original table required updating multiple records.

### Insert Anomaly

The original flat structure combined product information with order information, making it difficult to maintain products independently of orders.

### Delete Anomaly

Deleting the last order line associated with a product could also remove the only stored occurrence of that product's information.

## 4. Normalized Database Design

The redesigned database contains four tables.

### customers

- customer_id (Primary Key)
- customer_name
- customer_email (Unique)

### orders

- order_id (Primary Key)
- order_date
- customer_id (Foreign Key)

### products

- product_code (Primary Key)
- product_name
- category_name

### order_items

- order_id (Composite Primary Key, Foreign Key)
- product_code (Composite Primary Key, Foreign Key)
- unit_price_paid
- quantity

The `order_items` table acts as a junction table connecting orders and products.

The historical purchase price is stored in `order_items`, preserving the price paid for each product in a particular order.

## 5. Normalization Decisions

- Customer information is stored once.
- Order information is maintained independently.
- Product information is stored once.
- Order lines are represented separately.
- Composite primary keys prevent duplicate product lines within the same order.
- Foreign key constraints enforce referential integrity.
- Historical purchase prices are preserved independently of product information.
- Quantity values must be greater than zero.

## 6. Entity Relationship Diagram

See `1-order-er-diagram.md`.

The diagram represents the relationships between customers, orders, products, and order items.

## 7. Validation Results

| Table | Records |
|---|---:|
| Customers | 4 |
| Orders | 6 |
| Products | 4 |
| Order items | 8 |

Additional validation:

- Foreign key check: no violations.
- Original records missing: 0.
- Extra normalized records: 0.
- Product P200 update experiment: three original order lines reflected the product-name change.
- JOIN reconstruction preserved all eight original order lines.
- Line totals were calculated using quantity multiplied by `unit_price_paid`.
- Experimental UPDATE operations were rolled back.

## 8. Files

- `1-normalized-schema.sql` — Creates the normalized database schema.
- `1-populate-data.sql` — Transfers original records into normalized tables.
- `1-order-er-diagram.md` — Mermaid ER diagram.
- `task_data.db` — Original working dataset.
- `task1_normalized.db` — Normalized database.

## Conclusion

The redesigned structure separates customers, orders, products, and order items into independent relational structures.

It reduces redundancy, preserves historical purchase prices, maintains the relationship between orders and products, and enforces referential integrity through primary and foreign key constraints.
