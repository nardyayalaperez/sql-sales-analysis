# sql-sales-analysis

Exploratory and business analysis of a retail sales database using SQL Server,
to understand the data, measure key business metrics and identify the best and
worst performing products, categories and customers.

## Objective

Answer key business questions such as:
- What are the main business metrics (sales, orders, customers, products)?
- Which product categories generate the most revenue and the highest profit?
- Which countries generate the most revenue?
- Which products and customers perform best and worst?
- Are there products that have never been sold?

## Dataset

A sales database modeled as a star schema with three tables:

| Table | Type | Description |
|---|---|---|
| `gold.fact_sales` | Fact | One row per order line: dates, quantity, price, sales amount |
| `gold.dim_customers` | Dimension | Customer details: country, gender, marital status, birthdate |
| `gold.dim_products` | Dimension | Product details: category, subcategory, cost |

## Tools

- SQL Server
- SQL Server Management Studio (SSMS)

## Project Structure

```
scripts/
├── 01_database_exploration.sql    -- tables and columns available
├── 02_dimensions_exploration.sql  -- countries, categories, subcategories
├── 03_date_exploration.sql        -- date range and customer ages
├── 04_measures_exploration.sql    -- key business metrics report
├── 05_magnitude_analysis.sql      -- totals by country, gender, category
├── 06_ranking_analysis.sql        -- top and bottom products and customers
└── 07_additional_analysis.sql     -- my own analysis: revenue by country,
                                      unsold products, revenue share, profit margin
```

## 🔧 SQL Techniques Used

- Aggregations: `SUM`, `COUNT`, `AVG`, `MIN`, `MAX`
- `GROUP BY`, `ORDER BY`, `DISTINCT`, `TOP`
- `LEFT JOIN` between fact and dimension tables
- `UNION ALL` to build a metrics report
- Date functions: `DATEDIFF`, `GETDATE`
- Window functions: `ROW_NUMBER`, `SUM() OVER()`
- Subqueries

## Key Findings


## How to Run

1. Download the dataset and the database setup script (`init_database.sql`) from
   [Data with Baraa – SQL Data Analytics Project](https://github.com/DataWithBaraa/sql-data-analytics-project).
2. Run the setup script in SQL Server to create the `DataWarehouseAnalytics` database
   and load the data. Update the CSV file paths to match the folder where you saved them.
3. Run the scripts in the `scripts/` folder in order (01 → 07).

## Credits

Based on the SQL EDA project by [Data with Baraa](https://www.youtube.com/@DataWithBaraa).
Queries, comments, additional analysis and conclusions written by me while following
and extending the project.
