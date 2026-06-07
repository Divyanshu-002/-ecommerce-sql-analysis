# 🛒 E-Commerce Sales & Seller Performance Analysis
### A MySQL project modelling a Snapdeal-style e-commerce platform

---

## 📌 Project Overview

This project involves designing and querying a relational database for an e-commerce platform similar to Snapdeal. The goal was to answer real **business questions** using SQL — from identifying top-selling products to flagging underperforming sellers.

> Built as part of a Product Management internship application to demonstrate data-driven thinking using SQL.

---

## 🗄️ Database Schema

The database `snapdeal_db` has **5 tables**:

```
customers     → customer profiles and location
sellers       → seller details and ratings
products      → product catalog with category and pricing
orders        → order records with delivery status
order_items   → line items linking orders to products
```

### Entity Relationship:
```
customers ──< orders ──< order_items >── products >── sellers
```

---

## 📁 File Structure

```
snapdeal_sql_project/
│
├── 01_create_schema.sql      → CREATE DATABASE + all 5 tables
├── 02_insert_data.sql        → Sample data (20 customers, 8 sellers, 25 products, 30 orders)
├── 03_business_queries.sql   → 12 analytical SQL queries
└── README.md
```

---

## 🔍 Business Questions Answered

| # | Question | SQL Concepts Used |
|---|----------|-------------------|
| Q1  | Top 5 best-selling products | JOIN, GROUP BY, ORDER BY |
| Q2  | Revenue breakdown by category | JOIN, SUM, AVG |
| Q3  | Seller performance ranking | Multi-table JOIN, SUM |
| Q4  | Return rate by category | CASE WHEN, ROUND |
| Q5  | Monthly revenue trend (2024) | DATE_FORMAT, GROUP BY |
| Q6  | High-value customers (> ₹10K) | HAVING, SUM |
| Q7  | Cancellation rate by city | CASE WHEN, HAVING |
| Q8  | Average order value per customer | AVG, COUNT |
| Q9  | Products with zero orders (dead stock) | LEFT JOIN, WHERE NULL |
| Q10 | Top 3 products per category | Window Function: RANK() OVER |
| Q11 | Low-rated sellers with high returns | HAVING with multiple conditions |
| Q12 | Executive summary dashboard | Nested subqueries |

---

## 💡 Key Insights from the Data

- **Electronics** has the highest return rate (~15%) — likely due to product-expectation mismatch
- **TechMart India** is the top seller by revenue with a 4.8 rating
- **Books** category has the lowest return rate (~5%) — high customer satisfaction
- **Month-on-month revenue grew** from Jan to Aug 2024
- Several products have **zero orders** — need better discoverability or promotions
- **QuickShop** (rating 3.2) shows high cancellations — a seller quality risk

---

## 🛠️ How to Run

1. Open **MySQL Workbench** and connect to your local server
2. Run `01_create_schema.sql` — creates the database and all tables
3. Run `02_insert_data.sql` — inserts 100+ rows of sample data
4. Run `03_business_queries.sql` — execute each query one by one to see results

**Requirements:** MySQL 8.0+ (for window functions in Q10)

---

## 🧠 Concepts Demonstrated

- Relational database design with foreign keys
- Multi-table JOINs (INNER, LEFT)
- Aggregate functions: SUM, COUNT, AVG, ROUND
- Conditional logic with CASE WHEN
- Filtering groups with HAVING
- Date functions: DATE_FORMAT, YEAR
- Window functions: RANK() OVER (PARTITION BY)
- Subqueries for dashboard summaries
- NULL detection with LEFT JOIN

---

## 👨‍💻 Author

**Divyanshu**  
Aspiring Product Manager | SQL Enthusiast  
[LinkedIn](#) | [GitHub](#)
