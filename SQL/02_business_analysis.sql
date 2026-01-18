-- Total Sales & Profit
SELECT SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM orders;

-- Region-wise performance
SELECT Region, SUM(Sales) AS Sales, SUM(Profit) AS Profit
FROM orders
GROUP BY Region
ORDER BY Sales DESC;

-- Top 5 products by profit
SELECT TOP 5 
       Product_Name, 
       SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Product_Name
ORDER BY Total_Profit DESC;


-- Monthly sales trend
SELECT 
    MONTH(Order_Date) AS [Month],
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY MONTH(Order_Date)
ORDER BY [Month];

