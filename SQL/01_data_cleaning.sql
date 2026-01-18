
DELETE FROM orders
WHERE Order_ID IN (
    SELECT Order_ID FROM (
        SELECT Order_ID
        FROM orders
        GROUP BY Order_ID
        HAVING COUNT(*) > 1
    ) temp
);


UPDATE orders
SET Sales = 0
WHERE Sales IS NULL;

UPDATE orders
SET Profit = 0
WHERE Profit IS NULL;


UPDATE orders
SET Category = TRIM(UPPER(Category)),
    Region = TRIM(UPPER(Region));



USE sales_project;
GO

ALTER TABLE dbo.orders
ADD Profit_Margin DECIMAL(10,2);
GO

UPDATE dbo.orders
SET Profit_Margin = ROUND((Profit * 100.0) / Sales, 2)
WHERE Sales > 0;

SELECT TOP 5 * 
FROM orders;







