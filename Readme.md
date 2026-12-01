<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=28&pause=900&color=7C8CFF&center=true&vCenter=true&width=760&lines=E-Commerce+Sales+Analysis;A+hands-on+MySQL+case+study;From+raw+tables+to+business+insights" alt="Animated project title" />

<br/>

**A practical SQL project exploring customers, products, orders, revenue and sales performance.**

<br/>

![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Analysis-6C63FF?style=for-the-badge)
![Project](https://img.shields.io/badge/Project-Portfolio-2026?style=for-the-badge&color=242938)
![Status](https://img.shields.io/badge/Status-Completed-20B486?style=for-the-badge)

</div>

---

## About the project

I built this project to practise SQL on a realistic e-commerce dataset and, more importantly, to understand what the numbers can tell us about a business.

The analysis starts with simple database checks and gradually moves into business questions: which products sell the most, where revenue comes from, how customers behave, which payment methods matter, and how orders are progressing.

The work is done in **MySQL**. The queries are organised from basic to advanced so the progression is easy to follow.

## Dataset at a glance

The dataset contains four related tables covering customers, products, orders and order line items.

| Table | Rows | What it contains |
|---|---:|---|
| `customers` | 500 | Customer details, city, gender and signup date |
| `products` | 40 | Product names, categories and prices |
| `orders` | 1,800 | Order dates, statuses and payment methods |
| `order_details` | 3,252 | Products in each order, quantities and discounts |

**Coverage:** January 2024 – December 2025  
**Customer locations:** 19 cities  
**Product categories:** 5  
**Payment methods:** 6

> The SQL analysis joins these tables into a temporary working table named `allinfoo`. This keeps the business queries shorter and makes it easier to analyse order, customer and product information together.

## What I analysed

There are **24 questions** in the SQL file, grouped by difficulty.

<details open>
<summary><strong>Basic analysis · Q1–Q8</strong></summary>

- Total customers, products and orders
- Number of unique customer cities
- Available product categories and payment methods
- Highest-priced product
- Total delivered orders

</details>

<details>
<summary><strong>Business analysis · Q9–Q12</strong></summary>

- Highest-selling product by quantity
- Category-wise revenue
- Top 10 customers by delivered-order spending
- Monthly revenue trend

</details>

<details>
<summary><strong>Advanced analysis · Q13–Q24</strong></summary>

- Month-over-month revenue growth
- Top 3 products in each category
- Repeat-customer analysis
- Average gap between customer orders
- City-wise revenue ranking
- Customer contribution to total sales
- Payment-method performance
- Top 10 orders by order value
- First and latest purchase per customer
- One-time customers
- Lowest-selling and never-sold products
- Order-status analysis

</details>

## Key findings

These figures were calculated from the supplied CSV files using the same joins and discount formula used in the SQL analysis.

<div align="center">

| **500** | **1,800** | **40** | **19** |
|:---:|:---:|:---:|:---:|
| Customers | Orders | Products | Cities |

</div>

### Sales and product performance

- **Total calculated sales value:** 11,822,992.97
- **Total units sold:** 6,532
- **Books** generated the highest category sales value at **3,124,681.63** (about 26.43% of the total).
- **Shampoo** was the highest-selling product by quantity, with **207 units**.
- **Perfume** and **Lip Balm** were the lowest-selling products, with **121 units each**.
- All 40 products appeared in the order-detail data; there were **no products with zero recorded sales**.

### Customers and locations

- **484 of 500 customers** placed at least one order.
- **438 customers** placed more than one order.
- The top city by calculated sales value was **Gaya**, at **1,148,051.20**.
- The highest-spending customer among delivered orders was **Sanya Jha**, with **84,331.98** in calculated sales value.

### Payment methods

| Payment method | Orders | Sales value | Share of sales value |
|---|---:|---:|---:|
| UPI | 681 | 4,433,268.97 | 37.50% |
| Debit Card | 300 | 2,170,656.48 | 18.36% |
| Credit Card | 315 | 2,084,608.08 | 17.63% |
| Cash | 206 | 1,255,567.25 | 10.62% |
| Wallet | 161 | 946,085.77 | 8.00% |
| Net Banking | 137 | 932,806.42 | 7.89% |

UPI led both by order count and calculated sales value in this dataset.

### Order status

| Order status | Orders | Share of all orders |
|---|---:|---:|
| Delivered | 1,314 | 73.00% |
| Shipped | 173 | 9.61% |
| Processing | 146 | 8.11% |
| Cancelled | 112 | 6.22% |
| Returned | 55 | 3.06% |

Delivered orders account for 73% of all orders. The remaining 27% are in shipped, processing, cancelled or returned states, which is worth monitoring from an operations point of view.

## SQL concepts used

This project gave me practice with:

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- Aggregate functions: `COUNT()`, `SUM()`, `MIN()`, `MAX()`
- `GROUP BY` and `HAVING`
- `INNER JOIN` and `LEFT JOIN`
- Common Table Expressions (CTEs)
- Temporary tables
- Window functions: `ROW_NUMBER()`, `RANK()`, `LAG()` and `OVER()`
- Conditional aggregation with `CASE`
- Date functions: `DATE_FORMAT()` and `DATEDIFF()`
- Null handling with `COALESCE()`

## How to run the project

1. Download or clone this repository.
2. Extract the dataset files if they are provided as a ZIP.
3. Open MySQL Workbench and connect to your MySQL server.
4. Create or select the database:

   ```sql
   CREATE DATABASE ecommerce_analysis;
   USE ecommerce_analysis;
   ```

5. Create the four tables using `create_tables.sql`.
6. Import the CSV files into their matching tables.
7. Open `ecommerce_sales_analysis.sql` in MySQL Workbench and run the queries in order.

**A note about temporary tables:** the script creates `allinfoo` and `months` as temporary tables. Run the script in the same MySQL connection/session. If you run it again in that session, drop the existing temporary tables first:

```sql
DROP TEMPORARY TABLE IF EXISTS allinfoo;
DROP TEMPORARY TABLE IF EXISTS months;
```

## Repository structure

```text
ecommerce-sql-analysis/
│
├── ecommerce_sales_analysis.sql
├── create_tables.sql
├── customers.csv
├── products.csv
├── orders.csv
├── order_details.csv
└── README.md
```

If the CSV files are kept inside a ZIP, extract them before importing.

## Notes on the calculations

- The sales-value formula used throughout the analysis is:

  ```sql
  quantity * price - (quantity * price * discount / 100)
  ```

- Unless a query explicitly filters for `Delivered` orders (such as Q11), most sales and payment analyses include **all order statuses**. The figures should therefore be read as calculated order-line sales value, not as confirmed collected revenue or accounting revenue.
- The average order gap in Q16 is the elapsed days between a customer's first and last order divided by the number of intervals (`distinct orders - 1`).
- Q23 checks both the 10 lowest-selling products and products with no matching order-detail records.
- Q21 ranks product rows within each customer's history. If an order contains multiple products, the selected first/last product represents a row from that order, not necessarily a single product-level purchase event.

## What I learned

The biggest learning for me was that writing a query is only one part of analysis. I had to think about the level of detail in each table, choose the right grouping, avoid double-counting orders after joins, and check whether a percentage was using the correct total.

I also got hands-on practice with window functions and learned how useful they are for ranking, comparing periods and calculating customer-level metrics.

---

<div align="center">

**Thanks for taking a look.**

Built as a hands-on SQL learning project by **[64yadav](https://github.com/64yadav)**

*Data Analysis · MySQL · Business Questions*

</div>
