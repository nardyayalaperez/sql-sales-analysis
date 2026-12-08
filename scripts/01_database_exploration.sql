/*
===============================================================================
Database Exploration
===============================================================================
Purpose:
- Explore the structure of the database.
- List all tables and check the columns and data types of each table.

Tables used:
- INFORMATION_SCHEMA.TABLES
- INFORMATION_SCHEMA.COLUMNS
===============================================================================
*/

-- Explore all objects in the database
SELECT * FROM INFORMATION_SCHEMA.TABLES

-- The database contains 3 tables in the gold schema:
-- dim_customers, dim_products and fact_sales.


-- Explore all columns of a table
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers'

-- dim_customers contains customer details such as country, gender,
-- marital status and birthdate, which will be used to segment customers.
