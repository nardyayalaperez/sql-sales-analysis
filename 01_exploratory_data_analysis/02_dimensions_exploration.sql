/*
===============================================================================
Dimensions Exploration
===============================================================================
Goal:
- Identify the unique values in the main dimensions (countries, categories,
  subcategories and products) to understand how the data is organized.

Key findings:
- Customers come from 6 countries (Germany, United States, Australia,
  United Kingdom, Canada and France), plus some records with 'n/a' as country.
- Products are organized in 4 categories (Accessories, Bikes, Clothing and
  Components), 36 subcategories and 295 products.
- 7 products (all pedals) have no category or subcategory (NULL).

Tables used:
- gold.dim_customers
- gold.dim_products
===============================================================================
*/

-- Explore All Countries our customers come from

SELECT DISTINCT country FROM gold.dim_customers;

-- Customers come from 6 countries: Germany, United States, Australia,
-- United Kingdom, Canada and France. The business operates mainly in
-- North America, Europe and Australia.
-- There is also an 'n/a' value: some customers have no country registered,
-- which is a data quality issue to keep in mind when analyzing by country.

-- Explore All Categories "The major Divisions"

SELECT DISTINCT category, subcategory, product_name FROM gold.dim_products
ORDER BY 1,2, 3;

-- Products are organized in 3 levels: category > subcategory > product.
-- There are 4 categories: Accessories, Bikes, Clothing and Components.
-- Components has the most products (127), followed by Bikes (97).
