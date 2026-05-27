-- Query 3: Product Margin Analysis 
-- BigQuery Standard SQL
-- Note: Replace <YOUR-PROJECT-ID> with your actual project ID

SELECT
  s.Product_Name,
  s.Factory,
  s.Division,
  s.Region,
  
  -- Count of orders
  COUNT(s.Order_ID) AS Total_Orders,
  
  -- Volume metrics
  SUM(s.Units) AS Total_Units,
  ROUND(SUM(s.Sales), 2) AS Total_Sales,
  ROUND(SUM(s.Cost), 2) AS Total_Cost,
  ROUND(SUM(s.Gross_Profit), 2) AS Total_Profit,
  
  -- Average metrics
  ROUND(AVG(s.Sales_Per_Unit), 2) AS Avg_Sales_Per_Unit,
  ROUND(AVG(s.Cost_Per_Unit), 2) AS Avg_Cost_Per_Unit,
  ROUND(AVG(s.Profit_Per_Unit), 2) AS Avg_Profit_Per_Unit,
  
  -- Margin metrics 
  ROUND(AVG(s.Profit_Margin_Percent), 2) AS Avg_Profit_Margin_Percent,
  ROUND(AVG(s.Days_to_Ship), 2) AS Avg_Days_to_Ship

FROM `<YOUR-PROJECT-ID>.candy_distributor.supply_chain_metrics` s

GROUP BY s.Product_Name, s.Factory, s.Division, s.Region
ORDER BY Avg_Profit_Margin_Percent DESC