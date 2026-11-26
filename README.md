\# HSE PostgreSQL Lab



A practical SQL assignment completed as part of the Data Management course at HSE University.



\## Overview



The project implements a relational database for port logistics, including ships, cargo, loading facilities, and cargo loading operations.



The main objective is to practice relational database design, data manipulation, and advanced SQL queries using PostgreSQL.



\## Technologies



\- PostgreSQL

\- pgAdmin 4

\- SQL



\## Database Schema



```mermaid

erDiagram

&#x20;   SHIP ||--o{ LOADING : performs

&#x20;   LOADING\_PLACE ||--o{ LOADING : hosts

&#x20;   CARGO ||--o{ LOADING : contains



&#x20;   SHIP {

&#x20;       integer id PK

&#x20;       varchar name

&#x20;       varchar home\_port

&#x20;       smallint discount

&#x20;   }



&#x20;   LOADING\_PLACE {

&#x20;       integer id PK

&#x20;       varchar name

&#x20;       varchar port

&#x20;       smallint fee\_percent

&#x20;   }



&#x20;   CARGO {

&#x20;       integer id PK

&#x20;       varchar name

&#x20;       varchar storage\_port

&#x20;       numeric price

&#x20;       integer max\_quantity

&#x20;   }



&#x20;   LOADING {

&#x20;       integer id PK

&#x20;       date loading\_date

&#x20;       integer ship\_id FK

&#x20;       integer loading\_place\_id FK

&#x20;       integer cargo\_id FK

&#x20;       integer quantity

&#x20;       numeric total\_cost

&#x20;       numeric fee\_amount

&#x20;   }

```



The database consists of four related tables:



\- `ship` — ships, home ports, and discounts.

\- `loading\_place` — loading facilities, ports, and fee rates.

\- `cargo` — cargo types, storage ports, prices, and quantities.

\- `loading` — cargo loading operations and their associated costs.



The `fee\_amount` column is added during the execution of the Level 1 tasks.



\## SQL Concepts Covered



\- Relational database design

\- Primary and foreign keys

\- Data integrity constraints

\- DDL and DML statements

\- INNER, LEFT and RIGHT JOIN

\- Subqueries and correlated subqueries

\- Common Table Expressions (CTEs)

\- IN and NOT IN

\- ALL and ANY

\- EXISTS and NOT EXISTS

\- UNION

\- Aggregate functions

\- GROUP BY and HAVING

\- Date manipulation

\- NULL handling

\- Empty-set edge cases



\## Project Structure



```text

hse-postgresql-lab/

├── README.md

├── create\_tables.sql

├── insert\_data.sql

├── level\_1.sql

├── level\_2.sql

└── drop\_tables.sql

```



\## Getting Started



\### Prerequisites



\- PostgreSQL

\- pgAdmin 4 or another PostgreSQL client



\### Setup



1\. Create a PostgreSQL database named `lab3`.

2\. Connect to the database.

3\. Execute the SQL scripts in the following order:



| Script | Description |

|---|---|

| `create\_tables.sql` | Create the database schema |

| `insert\_data.sql` | Populate tables with sample data |

| `level\_1.sql` | Basic SQL queries and data modifications |

| `level\_2.sql` | Advanced SQL queries |



Individual queries can be executed separately to inspect their results.



\### Resetting the Database



Execute `drop\_tables.sql` to remove all project tables, then repeat the setup steps.



\## Implementation Notes



\- Calendar dates were assigned to preserve the weekdays specified in the original dataset.

\- Loading costs are calculated using cargo prices, quantities, and ship discounts.

\- Loading fees are calculated based on the discounted loading cost.

\- Queries avoid hardcoded entity identifiers.

\- Relevant queries handle empty sets and missing relationships.

\- Aggregation queries preserve entities with no matching records where required.



\## Purpose



This educational project demonstrates practical experience with PostgreSQL, relational database design, and SQL query development.

