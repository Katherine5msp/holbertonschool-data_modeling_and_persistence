# Task 1 — Order System ER Diagram

```mermaid
erDiagram
    CUSTOMERS {
        INTEGER customer_id PK
        TEXT customer_name
        TEXT customer_email
    }

    ORDERS {
        INTEGER order_id PK
        TEXT order_date
        INTEGER customer_id FK
    }

    PRODUCTS {
        TEXT product_code PK
        TEXT product_name
        TEXT category_name
    }

    ORDER_ITEMS {
        INTEGER order_id PK, FK
        TEXT product_code PK, FK
        REAL unit_price_paid
        INTEGER quantity
    }

    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
```
