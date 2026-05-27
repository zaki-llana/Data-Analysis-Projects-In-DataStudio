-- Query 1: Supply Chain Metrics
-- BigQuery Standard SQL
-- Note: Replace <YOUR-PROJECT-ID> with your actual project ID

SELECT
  s.`Order ID` AS Order_ID,
  s.`Order Date` AS Order_Date,
  s.`Ship Date` AS Ship_Date,
  TIMESTAMP_DIFF(s.`Ship Date`, s.`Order Date`, DAY) AS Days_to_Ship,
  s.Country_Region,
  s.State_Province,
  s.City,
  s.Division,
  s.Region,
  p.`Product Name` AS Product_Name,
  p.Factory,
  s.Sales,
  s.Units,
  s.Cost,
  s.`Gross Profit` AS Gross_Profit,
  ROUND(s.Sales / NULLIF(s.Units, 0), 2) AS Sales_Per_Unit,
  ROUND(s.Cost / NULLIF(s.Units, 0), 2) AS Cost_Per_Unit,
  ROUND(s.`Gross Profit` / NULLIF(s.Units, 0), 2) AS Profit_Per_Unit,
  ROUND((s.`Gross Profit` / NULLIF(s.Sales, 0)) * 100, 2) AS Profit_Margin_Percent

FROM `<YOUR-PROJECT-ID>.candy_distributor.sales` s
LEFT JOIN `<YOUR-PROJECT-ID>.candy_distributor.products` p
  ON s.`Product ID` = p.`Product ID`

WHERE s.Sales > 0
ORDER BY s.`Order Date` DESC