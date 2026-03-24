-- Kaggle dataset name : coffee_sales
-- Cleaning & Prossesing in SQL

CREATE TABLE coffee_sales (
	date DATE,
	datetime TIMESTAMP,
	cash_type VARCHAR(10),
	card VARCHAR(50),
	money NUMERIC,
	coffee_name VARCHAR(50)
);
select * from coffee_sales LIMIT 100;

-- Dataset nya terdiri dari 2 CSV files. yang satu memiliki column card transaction data, dan yang satu tidak

CREATE TABLE coffee_sales_tmp (
	date DATE,
	datetime TIMESTAMP,
	cash_type VARCHAR(10),
	money NUMERIC,
	coffee_name VARCHAR(50)
);
select * from coffee_sales_tmp;

-- Menggabungkan Index_1 CSV & Index_2

INSERT INTO coffee_sales SELECT
date,
datetime,
cash_type,
NULL AS card,
money,
coffee_name
FROM coffee_sales_tmp;
SELECT * FROM coffee_sales WHERE card IS NULL;

-- Check akhir data tersebut
SELECT 
COUNT(*) as total_rows,
COUNT(card) as card_transactions,
COUNT(*) - COUNT(card) as cash_transactions
FROM coffee_sales;


-- Check rentang waktu data
SELECT min(date) as start, max(date) as end from coffee_sales;
SELECT date from coffee_sales order by date;

-- Check NULL & INVALID ?
SELECT
	COUNT(*) FILTER (WHERE date IS NULL) AS null_date,
	COUNT(*) FILTER (WHERE datetime IS NULL) AS null_datetime,
	COUNT(*) FILTER (WHERE money IS NULL) AS null_money,
	COUNT(*) FILTER (WHERE coffee_name IS NULL) AS null_coffee,
	COUNT(*) FILTER (WHERE card IS NULL) AS null_card
FROM coffee_sales;
-- ( card beberapa null itu normal karena cash tidak memiliki card )

-- Check apakah nilai uang masuk akal
SELECT * FROM coffee_sales WHERE money <= 0;

-- Normalisasikan kategori
SELECT DISTINCT coffee_name FROM coffee_sales ORDER BY 1;
-- karna ada yang duplikat ( padahal konteks nya sama ) maka :
SELECT DISTINCT INITCAP(TRIM(coffee_name)) as coffee_name_clean FROM coffee_sales;
UPDATE coffee_sales SET coffee_name = INITCAP(TRIM(coffee_name));

-- Check cash_type
SELECT DISTINCT cash_type FROM coffee_sales;
UPDATE coffee_sales SET cash_type = INITCAP(TRIM(cash_type));

-- BUAT BASE CTE agar analisis lebih jelas
WITH base_sales AS (
	select date,datetime,initcap(trim(coffee_name)) as coffee_name,
			initcap(trim(cash_type)) as cash_type,card,money FROM coffee_sales
			WHERE money > 0 AND date IS NOT NULL
) SELECT * FROM base_sales;

-- SANITY CHECK
WITH base_sales AS (
	select date,datetime,initcap(trim(coffee_name)) as coffee_name,
			initcap(trim(cash_type)) as cash_type,card,money FROM coffee_sales
			WHERE money > 0 AND date IS NOT NULL
) SELECT 
	COUNT(*) AS total_clean_rows,
	COUNT(card) AS card,
	COUNT(*) - COUNT(CARD) AS cash,
	SUM(money) AS total_revenue
FROM base_sales;


-- MENGHITUNG PENJUALAN TREN DALAM DATE
select date, sum(money) as revenue, count(*) as total_transations
from coffee_sales group by date order by date;
-- dari data yang di lihat trend harian itu sangat fluktuatif

select date_trunc('month', date) as month, sum(money) as revenue, count(*) as total_transations
from coffee_sales group by month order by month;
-- , dan per bulan nya memiliki tren naik turun tapi naik seiring waktu


-- TOP 3 PRODUK PALING BER KONTRIBUSI KE REVENUE
SELECT coffee_name, sum(money) as revenue, count(*) total_rows
	FROM coffee_sales GROUP BY coffee_name ORDER BY revenue DESC LIMIT 3;

-- PRODUK KURANG DI MINATI
SELECT coffee_name, count(*) total_order, sum(money) as revenue
	FROM coffee_sales GROUP BY coffee_name ORDER BY total_order ASC LIMIT 3;

-- Cash VS Card
SELECT cash_type, COUNT(*) AS total_transactions, SUM(money) AS revenue, AVG(money) AS avg_transations
	FROM coffee_sales GROUP BY cash_type;
-- INSIGHT : Card lebih sering di pakai di bandingkan Cash ,Dan rata rata transaksi lebih besar 1$ dengan Cash


-- JAM - JAM RAMAI 
SELECT EXTRACT(HOUR FROM datetime) AS hour, COUNT(*) AS total_orders, SUM(money) AS revenue
	FROM coffee_sales GROUP BY hour ORDER BY total_orders DESC;
-- INSIGHT : jam paling ramai itu di jam 10 pagi, dan jam paling sepi jam 11 malam

SELECT card, COUNT(*) as total_orders, SUM(money) as total_spent FROM coffee_sales
	WHERE card IS NOT NULL GROUP BY card ORDER BY total_spent DESC 

-- KPI_SUMMARY
SELECT 
	SUM(money) as total_revenue,
	COUNT(*) as total_orders,
	ROUND(SUM(MONEY) / COUNT(*), 2) as aov,
	ROUND(COUNT(
CASE
	WHEN cash_type = 'Card' THEN 1 
END)::numeric / COUNT(*) * 100, 2) AS card_percentage
FROM coffee_sales;

-- MONTHLY REVENUE
select date_trunc('month', date) as month, sum(money) as revenue
from coffee_sales group by month order by month;

--- TOP PRODUCT
SELECT coffee_name, sum(money) as revenue, count(*) total_orders
	FROM coffee_sales GROUP BY coffee_name ORDER BY revenue DESC;

-- Payment method
SELECT cash_type, COUNT(*) AS total_transactions, SUM(money) AS revenue, ROUND(AVG(money)) AS avg_transations
	FROM coffee_sales GROUP BY cash_type;

-- PEAK HOUR
SELECT EXTRACT(HOUR FROM datetime) AS hour, COUNT(*) AS total_orders, SUM(money) AS revenue
	FROM coffee_sales GROUP BY hour ORDER BY hour;