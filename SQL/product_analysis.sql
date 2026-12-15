Use SuperstoreDB;
GO
Select Top 10
Product_ID,
Product_Name,
Category,
Sub_Category,
Sum(Sales) AS Total_Sales,
Sum(Profit) AS Total_Profit
From dbo.Orders_Clean
Group By 
Product_ID,
Product_name,
Category,
Sub_Category 
ORDER BY Total_Profit DESC;
Select Top 10
Product_ID,
Product_Name,
Category,
Sub_Category,
Sum(Sales) AS Total_Sales,
Sum(Profit) AS Total_Profit
From dbo.Orders_Clean
Group BY 
Product_ID,
Product_Name,
Category,
Sub_category
Having SUM(Profit) <0 
Order By Total_Profit ASC;