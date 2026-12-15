Use SuperstoreDB;
Go
Select
Sum(Sales) As Total_Sales,
Sum(Profit) AS Total_Profit,
Round( 
Sum(Profit) * 100.0 / Sum(Sales),
2
) 
As Profit_Margin 
From dbo.Orders_Clean
Group BY Category
Order By Total_Sales DESC;

Select
Region,
Sum(Sales) AS Total_Sales,
Sum(Profit) AS Total_Profit,
Round(
Sum(Profit) * 100.0 / Sum(Sales),
2
  ) AS Profit_Margin
From dbo.Orders_Clean 
Group By Region
Order By Total_Sales Desc;

