-- Query 4: Factory Optimization Recommendations
-- BigQuery Standard SQL
-- Note: Replace <YOUR-PROJECT-ID> with your actual project ID
-- Purpose: Identify products to relocate for cost savings & efficiency

SELECT
  pma.Product_Name,
  pma.Factory AS Current_Factory,
  pma.Division,
  pma.Region,
  
  -- Current performance
  pma.Total_Orders,
  pma.Total_Units,
  ROUND(pma.Total_Sales, 2) AS Total_Sales,
  ROUND(pma.Avg_Profit_Margin_Percent, 2) AS Current_Margin_Percent,
  ROUND(pma.Avg_Days_to_Ship, 2) AS Avg_Shipping_Days,
  
  -- Optimization score 
  ROUND((pma.Avg_Profit_Margin_Percent * 100) / NULLIF(pma.Avg_Days_to_Ship, 0), 2) AS Optimization_Priority,
  
  -- Recommendation
  CASE 
    WHEN pma.Avg_Profit_Margin_Percent > 30 AND pma.Avg_Days_to_Ship > 5 THEN 'HIGH PRIORITY - Move to closer factory'
    WHEN pma.Avg_Profit_Margin_Percent > 20 AND pma.Avg_Days_to_Ship > 4 THEN 'MEDIUM PRIORITY - Consider moving'
    WHEN pma.Avg_Profit_Margin_Percent > 15 THEN 'LOW PRIORITY - Monitor'
    ELSE 'No action needed'
  END AS Recommendation

FROM `<YOUR-PROJECT-ID>.candy_distributor.product_margin_analysis` pma

ORDER BY Optimization_Priority DESC