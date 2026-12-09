/*
===============================================================================
Date Exploration
===============================================================================
Goal:
- Identify the time range covered by the sales data.
- Identify the age range of the customers.

Tables used:
- gold.fact_sales
- gold.dim_customers
===============================================================================
*/

-- Find the date of the first and last order
-- How many years of sales are available

SELECT 
MIN (order_date) AS first_order_date,
MAX (order_date) AS last_order_date,
DATEDIFF(year, MIN(order_date), MAX(order_date)) AS order_range_years
FROM gold.fact_sales

-- The first order is from 2010-12-29 and the last one from 2014-01-28.
-- 2010 only has a few days of data, so it should not be compared
-- with full years in later analysis.

-- Find the youngest and the oldest customer
SELECT
MIN (birthdate) AS oldest_birthdate,
DATEDIFF(year, MIN(birthdate), GETDATE()) AS oldest_age,
MAX (birthdate) AS youngest_birthdate,
DATEDIFF(year, MAX(birthdate), GETDATE()) AS youngest_age
FROM gold.dim_customers

-- The oldest customer was born on 1916-02-10 (110 years old) and the
-- youngest on 1986-06-25 (40 years old).
-- Ages are calculated with today's date, not with the date of the sales
-- (2010-2014), so they are higher than the age at purchase time.
-- There are no customers under 40, so the customer base is made up of adults.
