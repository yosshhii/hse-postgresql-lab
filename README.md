# HSE PostgreSQL Lab

A practical SQL assignment completed as part of the Data Management course at HSE University.

## Overview

A relational database for port logistics, including ships, cargo, loading facilities, and cargo loading operations.

The project focuses on relational database design, data manipulation, and advanced SQL queries.

## Technologies

- PostgreSQL
- pgAdmin 4
- SQL

## Database Schema

```mermaid
erDiagram
    SHIP ||--o{ LOADING : performs
    LOADING_PLACE ||--o{ LOADING : hosts
    CARGO ||--o{ LOADING : contains

    SHIP {
        integer id PK
        varchar name
        varchar home_port
        smallint discount
    }

    LOADING_PLACE {
        integer id PK
        varchar name
        varchar port
        smallint fee_percent
    }

    CARGO {
        integer id PK
        varchar name
        varchar storage_port
        numeric price
        integer max_quantity
    }

    LOADING {
        integer id PK
        date loading_date
        integer ship_id FK
        integer loading_place_id FK
        integer cargo_id FK
        integer quantity
        numeric total_cost
        numeric fee_amount
    }
```

## SQL Concepts Covered

- Relational database design
- Primary and foreign keys
- Data integrity constraints
- DDL and DML
- INNER, LEFT and RIGHT JOIN
- Subqueries and correlated subqueries
- Common Table Expressions (CTEs)
- IN, NOT IN, ALL and ANY
- EXISTS and NOT EXISTS
- UNION
- Aggregate functions
- GROUP BY and HAVING
- Date manipulation
- NULL handling and empty-set edge cases

## Project Structure

| File | Description |
| --- | --- |
| `create_tables.sql` | Database schema creation |
| `insert_data.sql` | Sample data insertion |
| `level_1.sql` | Basic queries and data modifications |
| `level_2.sql` | Advanced SQL queries |
| `drop_tables.sql` | Database cleanup |

## Getting Started

1. Install PostgreSQL.
2. Create a database named `lab3`.
3. Connect to the database using pgAdmin 4.
4. Execute the scripts in the following order:

   - `create_tables.sql`
   - `insert_data.sql`
   - `level_1.sql`
   - `level_2.sql`

To reset the database, execute `drop_tables.sql`.

## Implementation Notes

- Calendar dates preserve the weekdays from the original dataset.
- Loading costs are adjusted according to ship discounts.
- Loading fees are calculated from the discounted loading cost.
- Queries avoid hardcoded entity identifiers.
- Relevant queries handle empty sets and missing relationships.