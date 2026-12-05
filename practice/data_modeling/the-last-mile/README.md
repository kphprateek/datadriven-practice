# The Last Mile

*Order placed. Now track it to the door.*

[Data Modeling · Medium · on DataDriven](https://datadriven.io/problems/the_last_mile)

## How it went

| | |
|---|---|
| Solved | 2026-12-05 |
| Accepted | on the 3rd submission |
| Hints | none |
| Concepts | Attributes, Data Types, Dimension Tables, Entities, Fact Tables, Foreign Keys, Grain Definition, One-to-Many, Primary Keys, Snowflake Schema |

## The design

```mermaid
erDiagram
    Order {
        unspecified Order_id PK
        unspecified Date
        unspecified time
        unspecified Quantity
        unspecified Amount
        unspecified Shipped_Status
        unspecified Status
        unspecified Delivery_id FK
        unspecified Customer_id FK
        unspecified shipent_id PK
    }
    new_table {
    }
    Package_2 {
        unspecified Shipment_id FK
        unspecified Order_id
        unspecified Tracking_No
    }
    Packagescan {
        unspecified Scan_id PK
        unspecified Shipment_id FK
        unspecified Event
        unspecified Time
    }
    Order only one optionally to zero or more Package_2 : "Shipment_id = shipent_id"
    Packagescan only one optionally to zero or more Package_2 : "Shipment_id"
```

The accepted design is in [`schema.sql`](./schema.sql) as DDL and in [`schema.json`](./schema.json) as JSON.
