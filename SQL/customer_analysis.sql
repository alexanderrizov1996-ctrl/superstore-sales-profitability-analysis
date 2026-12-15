Use SuperstoreDB;
Go
Select Top 10 
Customer_ID,
Customer_Name,
Sum(Sales) AS Total_Sales,
Sum(Profit) AS Total_Profit,
Count(DISTINCT Order_ID) AS Total_Orders
From dbo.Orders_Clean
Group By Customer_ID, Customer_Name 
Order BY Total_Sales DESC;
Select Top 10 
Customer_ID,
Customer_Name,
Sum(Sales) AS Total_Sales,
Sum(Profit) AS Total_Profit,
Count(DISTINCT Order_ID) AS Total_Orders
From dbo.Orders_Clean
Group By Customer_ID, Customer_Name 
Order BY Total_Profit DESC;
Select 
Segment,
COUNT(Distinct Customer_ID) AS Total_Customer,
Count (Distinct Order_ID) AS Total_Orders,
Sum(Sales) AS Total_Sales,
Sum(Profit) AS Total_profit
From dbo.Orders_Clean
Group By Segment 
Order by Total_Sales DESC;
