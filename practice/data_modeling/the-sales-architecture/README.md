# The Sales Architecture

*Numbers are easy. Making them queryable at scale is the real job.*

[Data Modeling · Medium · on DataDriven](https://datadriven.io/problems/the_sales_architecture)

## How it went

| | |
|---|---|
| Solved | 2026-12-05 |
| Accepted | on the first submission |
| Hints | none |
| Concepts | Denormalization, Dimension Tables, Fact Tables, Foreign Keys, Grain Definition, Metric Additivity, One-to-Many, Primary Keys, Star Schema, Surrogate Keys |

## The design

```mermaid
erDiagram
    customer {
        unspecified Customer_id PK
        unspecified Name
        unspecified Contact_info
        unspecified address
        unspecified SignedIn
    }
    Product {
        unspecified Product_id PK
        unspecified Customer_id FK
        unspecified Quantity
        unspecified Price
        unspecified Catelog
        unspecified Seller_id FK
    }
    Seller {
        unspecified Seller_id PK
        unspecified Product_id FK
        unspecified Stock
    }
    Order {
        unspecified Order_id PK
        unspecified Location
        unspecified Region
        unspecified TImePlaced
        unspecified Customer_id FK
    }
    Sale {
        unspecified Order_id FK
        unspecified Amoount
    }
    Order only one to zero or more customer : "Customer_id = Order_id"
    customer only one optionally to zero or more Product : "Customer_id"
    Seller only one optionally to zero or more Product : "Seller_id"
    Order only one optionally to zero or more Sale : "Order_id"
```

The accepted design is in [`schema.sql`](./schema.sql) as DDL and in [`schema.json`](./schema.json) as JSON.
