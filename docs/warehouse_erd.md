# Warehouse Star Schema

```mermaid
erDiagram
    FACT_ORDER_ITEMS }|--|| DIM_CUSTOMER : "belongs to"
    FACT_ORDER_ITEMS }|--|| DIM_PRODUCT : "contains"
    FACT_ORDER_ITEMS }|--|| DIM_DATE : "ordered on"
    FACT_ORDER_ITEMS }|--|| DIM_PAYMENT_METHOD : "paid with"

    FACT_ORDER_ITEMS {
        int order_item_id PK
        int order_id
        int customer_sk FK
        int product_sk FK
        int date_sk FK
        int payment_method_sk FK
        int quantity
        numeric unit_price
        numeric discount_pct
        numeric total_amount
    }

    DIM_CUSTOMER {
        int customer_sk PK
        int customer_id
        text full_name
        text email
        text city
        text state
        boolean is_active
    }

    DIM_PRODUCT {
        int product_sk PK
        int product_id
        text product_name
        text category_name
        numeric unit_price
    }

    DIM_DATE {
        int date_sk PK
        date full_date
        int year
        int month
        int day
        text day_of_week
    }

    DIM_PAYMENT_METHOD {
        int payment_method_sk PK
        text payment_method
        text payment_status
    }