# Global Superstore: SQL Data Cleaning & Business Analysis

An end-to-end SQL project on the **Global Superstore** retail dataset using **MySQL 8.0**. It covers database setup, data loading, cleaning, and business analysis that answers key questions about sales, profitability, discounts, shipping, and growth.

---

## Project Structure

```
├── 01_schema_and_cleaning.sql   # Database, table, data load, cleaning
├── 02_business_analysis.sql     # KPI and business analysis queries
└── README.md
```

---

## Tech Stack

| Tool | Purpose |
|------|---------|
| MySQL 8.0 | Database and querying |
| MySQL Workbench | SQL client |
| Dataset | Global Superstore (CSV) |

---

## Dataset Overview

The table `superstore_orders` holds order-line level data with the following fields:

| Group | Columns |
|-------|---------|
| Order info | `row_id`, `order_id`, `order_date`, `ship_date`, `ship_mode`, `order_priority` |
| Customer | `customer_id`, `customer_name`, `segment` |
| Location | `postal_code`, `city`, `state`, `country`, `region`, `market` |
| Product | `product_id`, `category`, `sub_category`, `product_name` |
| Metrics | `sales`, `quantity`, `discount`, `profit`, `shipping_cost` |

---

## 1. Schema & Data Cleaning (`01_schema_and_cleaning.sql`)

**Steps performed:**

1. **Database creation** with `utf8mb4` / `utf8mb4_unicode_ci` so international names and characters are stored correctly.
2. **Table creation** with appropriate data types (`DECIMAL` for money, `INT` for counts).
3. **Data loading** with `LOAD DATA INFILE` and a verification `COUNT(*)`.
4. **Duplicate check** on `order_id` + `product_id`, followed by a self-join comparison on `sales` and `quantity` to confirm whether the repeats were true duplicates or legitimate separate line items.
5. **Duplicate removal** via a self-join `DELETE` that keeps the row with the lowest `row_id`.
6. **Date standardisation:** `order_date` and `ship_date` were loaded as text, converted with `STR_TO_DATE(..., '%m/%d/%Y')`, then altered to the `DATE` data type.
7. **Missing values:** blank or NULL `postal_code` values were replaced with `'Not Available'`.

### Loading Data: Common Issues

- **`secure_file_priv` error:** run `SHOW VARIABLES LIKE 'secure_file_priv';` and place the CSV in the folder it returns (usually `C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/`).
- **Line terminator:** if rows load incorrectly or the count is wrong, switch between `'\r\n'` (Windows) and `'\n'` (Unix) in `LINES TERMINATED BY`.
- **Safe update mode:** `SET SQL_SAFE_UPDATES = 0;` is needed to run the bulk `UPDATE` and `DELETE` statements.

---

## 2. Business Analysis (`02_business_analysis.sql`)

| # | Analysis | SQL Concepts Used |
|---|----------|-------------------|
| 1 | **Overall KPIs:** total orders, customers, units sold, sales, profit, profit margin % | Aggregations, `COUNT(DISTINCT)` |
| 2 | **Category & sub-category profitability** | `GROUP BY`, margin calculation |
| 3 | **Discount impact analysis:** how discount levels (none / low / medium / high) affect profit and margin | `CASE WHEN` bucketing |
| 4 | **Market & ship mode performance:** delivery time, sales, profit, and shipping cost | `DATEDIFF`, multi-column grouping |
| 5 | **Top 3 best-selling products per category** | CTE, `DENSE_RANK() OVER (PARTITION BY ...)` |
| 6 | **Year-over-Year (YoY) sales growth** | CTE, `LAG()` window function |

### Discount Buckets Used

| Bucket | Range |
|--------|-------|
| No discount | 0% |
| Low | 1% – 20% |
| Medium | 21% – 40% |
| High | Above 40% |

---

## How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/<your-repo-name>.git
   ```
2. Download the **Global Superstore** CSV and place it in your MySQL `secure_file_priv` folder.
3. Open `01_schema_and_cleaning.sql` in MySQL Workbench, update the file path in `LOAD DATA INFILE`, and run it.
4. Run `02_business_analysis.sql` to generate the analysis outputs.

---

## Key Skills Demonstrated

- Database and table design
- Bulk data import and troubleshooting
- Data cleaning: duplicates, date conversion, missing values
- Aggregations and conditional logic (`CASE WHEN`)
- CTEs and window functions (`DENSE_RANK`, `LAG`)
- Translating raw data into business insights

---

## Author

**Your Name**
[LinkedIn](https://linkedin.com/in/your-profile) | [GitHub](https://github.com/your-username)

---

*If you found this project useful, feel free to star the repository.*
