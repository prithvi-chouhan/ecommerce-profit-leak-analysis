-- E-commerce Profit Leak Analysis: SQL queries
-- Table: sales (from ecommerce_clean.csv, 1500 rows)
-- Columns: order_id, order_date (dd-mm-yyyy text), customername, state, city,
--          amount, profit, quantity, category, sub_category
-- Tool: SQLite (sqliteonline). Import CSV with "Column names in first line" ticked.

-- 1. Total rows (sanity check). Expected: 1500
SELECT COUNT(*) AS total_rows
FROM sales;

-- 2. Loss-making rows. Expected: 503
SELECT COUNT(*) AS loss_rows
FROM sales
WHERE profit < 0;

-- 3. Category-wise net profit. Expected: Furniture 2298, Electronics 10494, Clothing 11163
SELECT category, SUM(profit) AS net_profit
FROM sales
GROUP BY category
ORDER BY net_profit;

-- 4. Category-wise total loss (loss rows only). Expected total: -44236
SELECT category, SUM(profit) AS total_loss
FROM sales
WHERE profit < 0
GROUP BY category
ORDER BY total_loss;

-- 5. States with total loss above Rs 5000 (WHERE filters rows, HAVING filters groups)
-- Expected: Madhya Pradesh -9549, Maharashtra -8952
SELECT state, SUM(profit) AS total_loss
FROM sales
WHERE profit < 0
GROUP BY state
HAVING SUM(profit) < -5000
ORDER BY total_loss;

-- 6. Month-wise net profit (month taken from dd-mm-yyyy text using SUBSTR)
-- Expected worst: 06 (-4970), 09 (-4963); best: 11 (11619)
SELECT SUBSTR(order_date, 4, 2) AS month_no, SUM(profit) AS net_profit
FROM sales
GROUP BY SUBSTR(order_date, 4, 2)
ORDER BY net_profit;
