
--CREATING DATABASE
--========================================================================================================
CREATE DATABASE Instacart_Analytics;
GO

USE Instacart_Analytics;
GO
--=================================================================================================
-- CREATING PRODUCTS TABLE FOR LOADING DATA INTO IT AS FLAT FILE OPTION FAILED.
-- REASON (product_name) length error

CREATE TABLE dbo.products
(
product_id INT,
product_name NVARCHAR(200),
aisle_id INT,
department_id INT
);


--============================================================================================
-- CREATED orders_prior table and added data from csv file in batches.


CREATE TABLE dbo.order_products__prior
(
order_id INT,
product_id INT,
add_to_cart_order INT,
reordered INT
);


BULK INSERT dbo.order_products__prior
FROM 'C:\Users\asus\Desktop\archive\Dataset\order_products__prior.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    BATCHSIZE = 100000,
    TABLOCK
);

--=====================================================================================================


-- CREATED orders_train table and added data from csv file in batches.


CREATE TABLE dbo.order_products__train
(
    order_id INT,
    product_id INT,
    add_to_cart_order INT,
    reordered INT
    )


BULK INSERT dbo.order_products__train
FROM 'C:\Users\asus\Desktop\archive\Dataset\order_products__train.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    BATCHSIZE = 100000,
    TABLOCK
);

--=====================================================================================================

-- final check for total number of  records


SELECT 'aisles' AS Table_Name, COUNT_BIG(*) AS Total_Rows FROM dbo.aisles
UNION ALL
SELECT 'departments', COUNT_BIG(*) FROM dbo.departments
UNION ALL
SELECT 'orders', COUNT_BIG(*) FROM dbo.orders
UNION ALL
SELECT 'products', COUNT_BIG(*) FROM dbo.products
UNION ALL
SELECT 'order_products__prior', COUNT_BIG(*) FROM dbo.order_products__prior
UNION ALL
SELECT 'order_products__train', COUNT_BIG(*) FROM dbo.order_products__train;

--=====================================================================================================


-- DATA INSPECTION 

SELECT TOP 10 * FROM orders
SELECT TOP 10 * FROM products
SELECT TOP 10 * FROM departments
SELECT TOP 10 * FROM aisles
SELECT TOP 10 * FROM order_products__prior
SELECT TOP 10 * FROM order_products__train


--=========================================================================================================================

-- DATABASE RELATIONSHIPS

SELECT
p.product_id,
p.product_name,
a.aisle,
d.department
FROM products p
JOIN aisles a ON p.aisle_id = a.aisle_id
JOIN departments d ON p.department_id = d.department_id


--=============================================================================================================================================


--CHECKING DATA DISTRIBUTION IN orders_products__prior AND orders_products__train



SELECT TOP 100
o.user_id, o.order_id , o.order_number , pp.product_name , p.add_to_cart_order , p.reordered
FROM orders o JOIN order_products__prior p ON o.order_id = p.order_id
JOIN products AS pp ON p.product_id=pp.product_id


--DISTINCT CUSTOMERS COUNT

SELECT 
COUNT(DISTINCT user_id) FROM orders
--==========================================================================================================================





















































































