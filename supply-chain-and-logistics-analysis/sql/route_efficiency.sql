-- Query 2: Route Efficiency
-- BigQuery Standard SQL
-- Note: Replace <YOUR-PROJECT-ID> with your actual project ID

SELECT
  s.Order_ID,
  s.Order_Date,
  s.Country_Region,
  s.City,
  s.State_Province,
  s.Division,
  s.Region,
  s.Product_Name,
  s.Factory,
  s.Sales,
  s.Units,
  s.Cost,
  s.Profit_Per_Unit,
  s.Profit_Margin_Percent,
  
  -- Efficiency metrics 
  ROUND(s.Cost / NULLIF(s.Units, 0), 2) AS Cost_Per_Unit,
  ROUND(s.Sales / NULLIF(s.Units, 0), 2) AS Sales_Per_Unit,
  
  -- Efficiency score 
  s.Profit_Margin_Percent AS Efficiency_Score

FROM `<YOUR-PROJECT-ID>.candy_distributor.supply_chain_metrics` s

ORDER BY Efficiency_Score DESC