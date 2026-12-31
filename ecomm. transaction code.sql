WITH CTE_Duplicates AS (
    SELECT Customer_ID,
        ROW_NUMBER() OVER (
            PARTITION BY Customer_ID
            ORDER BY (SELECT NULL)             
        ) AS ROW_NUM
    FROM [E-commerce Transaction Dataset]
)
DELETE FROM CTE_Duplicates
WHERE ROW_NUM >1;


SELECT *
FROM [E-commerce Transaction Dataset]

SELECT Unit_Price, COUNT(*)
FROM [E-commerce Transaction Dataset]
GROUP BY Unit_Price
HAVING COUNT(*) >1;

SELECT 
    Unit_Price,
    FORMAT(Unit_Price, 'N2') AS UnitPrice_Formatted
FROM [E-commerce Transaction Dataset];


ALTER TABLE [E-commerce Transaction Dataset]
DROP COLUMN Unit_Price;
EXEC sp_rename '[E-commerce Transaction Dataset].UnitPriceDisplay', 'Unit_Price', 'COLUMN';

ALTER TABLE [E-commerce Transaction Dataset]
DROP COLUMN Unit_Price;

SELECT AVG(unit_price) AS mean_price
FROM [E-commerce Transaction Dataset];

SELECT AVG(Quantity) AS mean_quantity
FROM [E-commerce Transaction Dataset];

SELECT DISTINCT
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY unit_price) OVER() AS median_value
FROM [E-commerce Transaction Dataset]


SELECT MIN(Unit_Price) AS min_unit_price,
       MAX(Unit_Price) AS max_unit_price
FROM [E-commerce Transaction Dataset]


SELECT MIN(Quantity) AS min_quantity,
       MAX(Quantity) AS max_quantity
FROM [E-commerce Transaction Dataset]



SELECT STDEV(unit_price) AS sample_std_dev
FROM [E-commerce Transaction Dataset];

SELECT TOP 5 
SUM(Quantity) AS total_units_sold
FROM [E-commerce Transaction Dataset]
GROUP BY Customer_ID
ORDER BY total_units_sold DESC

WITH ranked_sales AS (
    SELECT 
        Description,
        customer_id,
        SUM(quantity) AS total_units_sold,
        DENSE_RANK() OVER (PARTITION BY description ORDER BY SUM(quantity) DESC) AS sales_rank
    FROM 
    [E-commerce Transaction Dataset]
       
    GROUP BY 
        description,
        customer_id
        )
SELECT 
        description,
        customer_id,
        total_units_sold
FROM 
    ranked_sales
WHERE 
    sales_rank = 1
ORDER BY
total_units_sold DESC;

SELECT
country,
SUM(quantity * unit_price) AS TotalRevenue
FROM [E-commerce Transaction Dataset]
GROUP BY country
ORDER BY TotalRevenue DESC;

SELECT
YEAR(invoice_date) AS sales_year,
MONTH(invoice_date) AS sales_month,
SUM(quantity * unit_price) AS TotalRevenue
FROM [E-commerce Transaction Dataset]
GROUP BY YEAR(Invoice_Date), MONTH(Invoice_Date)
ORDER BY sales_month ASC

SELECT description, COUNT(Invoice_Date) AS times_purchased
FROM [E-commerce Transaction Dataset]
GROUP BY Description
ORDER BY times_purchased DESC;

SELECT
customer_id,
CASE 
WHEN COUNT(DISTINCT invoice_no) >1 THEN 'Repeat Customer'
ELSE 'One-Time Buyer'
END AS customer_segment
FROM [E-commerce Transaction Dataset]
GROUP BY Customer_ID;