create database  RetailChurnDB;
USE RetailChurnDB;

SELECT * 
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'OnlineRetail';


CREATE TABLE OnlineRetail (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice FLOAT,
    CustomerID INT,
    Country VARCHAR(100)
);


BULK INSERT OnlineRetail
FROM 'C:\Users\USER\Desktop\data\Online Retail.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK,
    ERRORFILE = 'C:\Users\USER\Desktop\data\bulk_errors.txt',
    MAXERRORS = 1000
);


CREATE TABLE OnlineRetail_Raw (
    InvoiceNo VARCHAR(50),
    StockCode VARCHAR(50),
    Description VARCHAR(255),
    Quantity VARCHAR(50),
    InvoiceDate VARCHAR(50),
    UnitPrice VARCHAR(50),
    CustomerID VARCHAR(50),
    Country VARCHAR(100)
);



BULK INSERT OnlineRetail_Raw
FROM 'C:\Users\USER\Desktop\data\Online Retail.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);

SELECT *
INTO OnlineRetail_Clean
FROM OnlineRetail_Raw
WHERE 
    ISNUMERIC(Quantity) = 1
    AND ISNUMERIC(UnitPrice) = 1;


    ALTER TABLE OnlineRetail_Clean
ALTER COLUMN Quantity INT;

ALTER TABLE OnlineRetail_Clean
ALTER COLUMN UnitPrice FLOAT;

SELECT TOP 10 *
FROM OnlineRetail_Raw;

DROP TABLE OnlineRetail_Clean;


SELECT *
INTO OnlineRetail_Clean
FROM OnlineRetail_Raw
WHERE 
    Quantity IS NOT NULL
    AND UnitPrice IS NOT NULL;


DROP TABLE IF EXISTS OnlineRetail_Clean;

USE RetailChurnDB;

SELECT * 
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'OnlineRetail_Raw';

SELECT *
INTO OnlineRetail_pro
FROM OnlineRetail_Raw
WHERE 
    ISNUMERIC(Quantity) = 1
    AND ISNUMERIC(UnitPrice) = 1
    AND ISNUMERIC(CustomerID) = 1;

select * from OnlineRetail_pro;

DROP TABLE IF EXISTS OnlineRetail_pro;
DROP TABLE IF EXISTS OnlineRetail_Clean;
SELECT *
INTO OnlineRetail_Clean
FROM OnlineRetail_Raw
WHERE 
    TRY_CAST(Quantity AS INT) IS NOT NULL
    AND TRY_CAST(UnitPrice AS FLOAT) IS NOT NULL
    AND TRY_CAST(CustomerID AS INT) IS NOT NULL;


ALTER TABLE OnlineRetail_Clean
ALTER COLUMN Quantity INT;

ALTER TABLE OnlineRetail_Clean
ALTER COLUMN UnitPrice FLOAT;

ALTER TABLE OnlineRetail_Clean
ALTER COLUMN CustomerID INT;

ALTER TABLE OnlineRetail_Clean
ALTER COLUMN InvoiceDate DATETIME;


DELETE FROM OnlineRetail_Clean
WHERE Quantity <= 0;

SELECT 
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS TotalOrders,
    SUM(Quantity * UnitPrice) AS TotalSpent,
    MAX(InvoiceDate) AS LastPurchaseDate
INTO Customer_Summary
FROM OnlineRetail_Clean
GROUP BY CustomerID;

ALTER TABLE Customer_Summary
ADD Recency INT;

UPDATE Customer_Summary
SET Recency = DATEDIFF(
    DAY,
    LastPurchaseDate,
    (SELECT MAX(InvoiceDate) FROM OnlineRetail_Clean)
);

SELECT TOP 10 *
FROM Customer_Summary;

ALTER TABLE Customer_Summary
ADD Churn INT;

UPDATE Customer_Summary
SET Churn = 
    CASE 
        WHEN Recency > 90 THEN 1
        ELSE 0
    END;

select * from Customer_Summary;

ALTER TABLE Customer_Summary
ADD 
    R_Score INT,
    F_Score INT,
    M_Score INT;

UPDATE Customer_Summary
SET R_Score = 
    CASE 
        WHEN Recency <= 30 THEN 5
        WHEN Recency <= 60 THEN 4
        WHEN Recency <= 90 THEN 3
        WHEN Recency <= 180 THEN 2
        ELSE 1
    END;

UPDATE Customer_Summary
SET F_Score =
    CASE 
        WHEN TotalOrders >= 20 THEN 5
        WHEN TotalOrders >= 10 THEN 4
        WHEN TotalOrders >= 5 THEN 3
        WHEN TotalOrders >= 2 THEN 2
        ELSE 1
    END;


UPDATE Customer_Summary
SET M_Score =
    CASE 
        WHEN TotalSpent >= 10000 THEN 5
        WHEN TotalSpent >= 5000 THEN 4
        WHEN TotalSpent >= 1000 THEN 3
        WHEN TotalSpent >= 500 THEN 2
        ELSE 1
    END;


    ALTER TABLE Customer_Summary
ADD RFM_Segment VARCHAR(50);

UPDATE Customer_Summary
SET RFM_Segment =
    CASE 
        WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4 THEN 'Champions'
        WHEN R_Score >= 3 AND F_Score >= 3 THEN 'Loyal Customers'
        WHEN R_Score >= 4 AND F_Score <= 2 THEN 'New Customers'
        WHEN R_Score <= 2 AND F_Score >= 3 THEN 'At Risk'
        ELSE 'Others'
    END;

    SELECT 
    RFM_Segment,
    COUNT(*) AS Customers
FROM Customer_Summary
GROUP BY RFM_Segment
ORDER BY Customers DESC;

select top 10 *  from Customer_Summary;

ALTER TABLE Customer_Summary
ADD RFM_Total INT;

UPDATE Customer_Summary
SET RFM_Total = R_Score + F_Score + M_Score;

ALTER TABLE Customer_Summary
ADD RFM_Code VARCHAR(10);

UPDATE Customer_Summary
SET RFM_Code = 
    CAST(R_Score AS VARCHAR) + 
    CAST(F_Score AS VARCHAR) + 
    CAST(M_Score AS VARCHAR);

select top 10 * from Customer_Summary;



CREATE OR vw_CustomerInsights AS
SELECT 
    CustomerID,
    TotalOrders,
    TotalSpent,
    Recency,
    Churn,
    RFM_Segment,
    RFM_Total,
    RFM_Code
FROM Customer_Summary;


select top 10 * from vw_CustomerInsights