Use SuperstoreDB;
GO
Create or Alter View dbo.vw_Sales_By_Region
AS 
SELECT 
 Region,
 COUNT(DISTINCT Order_ID) AS Total_Orders,
 SUM(SALES) AS Total_Sales,
 SUM(Profit) AS Total_Profit,
 ROUND(
 Sum(Profit) * 100.0 / Sum(Sales),
 2
 ) AS Profit_Margin
 FROM dbo.Orders_Clean
 Group By Region;
 Go

 SELECT* 
 FROM dbo.vw_Sales_By_Region
 Order By Total_Profit DESC;

 Use SuperstoreDB;
 Go 

 CREATE OR ALTER VIEW dbo.vw_Sales_By_Segment
 AS 
 Select 
    Segment,
 Count(DISTINCT Customer_ID) AS Total_Customers,
 COUNT(DISTINCT Order_Id) AS Total_Orders,
 SUM(Sales) AS Total_Sales,
 SUM(Profit) AS Total_Profit,
 Round(
 Sum(Profit) * 100.0/ Sum(Sales),
 2 
 ) AS Profit_Margin
 From dbo.Orders_Clean
 Group By Segment;
 Go

 SELECT *
 FROM dbo.vw_Sales_By_Segment
 Order By Total_Sales DESC;

USE SuperstoreDB;
GO
Create Or Alter View dbo.vw_Monthly_Sales
AS 
Select
Year(Order_Date) AS Sales_Year,
Month(Order_Date) AS Sales_Month,
DATENAME(MONTH, Order_Date) AS Month_Name,
Count(DISTINCT ORDER_ID) AS Total_Orders,
SUM(Sales) As Total_Sales,
Sum(Profit) AS Total_Profit
FROM dbo.Orders_Clean
Group By 
Year(Order_Date),
Month(Order_Date),
DATENAME(Month, Order_Date);
GO

SELECT * 
FROM dbo.vw_Monthly_Sales
Order By Sales_Year, Sales_Month DESC;

Use SuperstoreDB;
Go
Create OR Alter View dbo.vw_Top_Products
AS
Select 
Product_ID,
Product_Name,
Category,
Sub_Category,
Count(DISTINCT Order_ID) AS Total_Orders,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM dbo.Orders_Clean
Group BY
Product_ID,
Product_Name,
Category,
Sub_Category;
GO 

Select Top 10 * 
From dbo.vw_Top_Products
Order By Total_Profit DESC;

Select Top 10*
From dbo.vw_Top_Products
Order By Total_Profit ASC;

Use SuperstoreDB;
GO
Select Table_schema,
Table_Name
From Information_schema.views
where table_schema = 'dbo'
Order by Table_Name;

SELECT COUNT(*) AS Total_rows
FROM dbo.vw_Sales_By_Category;
SELECT COUNT(*) AS Total_Rows
From dbo.vw_Sales_BY_Region;
SELECT COUNT(*)AS Total_Rows
FROM dbo.vw_Sales_By_Segment;
SELECT COUNT(*) AS Total_Rows
From dbo.vw_Monthly_Sales;
Select Count(*) As Total_Rows 
From dbo.vw_Top_Products;

SELECT TOP 5 * FROM dbo.vw_Sales_By_Category;
SELECT TOP 5 * FROM dbo.vw_Sales_By_Region;
SELECT TOP 5 * FROM dbo.vw_Sales_By_Segment;
SELECT TOP 5 * FROM dbo.vw_Monthly_Sales;
SELECT TOP 5 * FROM dbo.vw_Top_Products;
