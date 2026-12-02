# PostgreSQL Final Project: Computer Components Store

University SQL Course | Week 10 Final Project
Author: **YOUR NAME** (replace before publishing)

## About

A small PostgreSQL database modelling an online store that sells computer components
(CPUs, GPUs, motherboards, RAM, SSDs, HDDs, power supplies). The project demonstrates
database design, data manipulation and analytical queries: sales by category, customer
rankings, price segments, stock status and more.

## Repository structure

```
.
├── README.md
└── sql/
    ├── 01_schema_and_data.sql   # tables, constraints and sample data
    └── 02_queries.sql           # all queries, grouped by topic
```

## Database structure

| Table | Description | Rows |
|---|---|---|
| `manufacturers` | Hardware makers (Intel, AMD, NVIDIA, ...) | 10 |
| `categories` | Component types (CPU, GPU, RAM, ...) | 7 |
| `components` | Products with price, release year, stock | 30 |
| `customers` | Customers and their cities | 11 |
| `orders` | Orders with dates | 20 |
| `order_items` | Items in each order (many-to-many link) | 45 |
| `reviews` | Customer ratings (created in `02_queries.sql`) | 7 |

Relationships:

- `components` -> `categories` and `manufacturers` (many-to-one)
- `orders` -> `customers` (many-to-one)
- `order_items` links `orders` and `components` (many-to-many)
- `reviews` -> `components` and `customers`

## Setup

Requirements: PostgreSQL 13 or newer.

```bash
createdb components_shop
psql -d components_shop -f sql/01_schema_and_data.sql
psql -d components_shop -f sql/02_queries.sql
```

Or open both files in pgAdmin's Query Tool and run them in order.

## Main queries (`sql/02_queries.sql`)

| Section | Topics | Examples |
|---|---|---|
| 1 | CREATE TABLE, INSERT, UPDATE, DELETE | New `reviews` table, GPU price increase, cleaning unsold items (in a transaction with ROLLBACK) |
| 2 | WHERE, ORDER BY, DISTINCT, aggregates | Filters by price and year, warehouse value |
| 3 | GROUP BY, HAVING, joins, subqueries | Revenue per customer, customers without orders, items above category average |
| 4 | CASE, UNION / INTERSECT / EXCEPT | Price segments, stock status, items sold in both half-years, never-sold items |
| 5 | Window functions | Top items per category (ROW_NUMBER), customer ranking (RANK), running totals (PARTITION BY) |

Revenue is calculated as `quantity * current component price`.

## Results and conclusions

(Fill in after running the queries and preparing your defense, for example: which
category brings the most revenue, who the top customers are, which items are out of stock.)

## Source credits

- Dataset: created by the author for educational purposes. Names of products and
  manufacturers are real, but prices, stock levels, customers and orders are fictional.
- AI usage: Claude (Anthropic) was used for ideas, drafting and debugging, as permitted
  by the course AI policy. All queries were reviewed and are understood by the author.
