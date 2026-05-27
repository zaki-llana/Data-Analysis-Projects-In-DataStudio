# Supply Chain & Logistics Analysis
## US Candy Distributor Inc.

## Project Overview
This project analyzes a US Candy Distributor's supply chain and logistics dataset to identify profitability trends, factory efficiency gaps, and optimization opportunities. The analysis covers **10,194 records** across **5 factories**, **15 products**, and **38,654 units sold**, revealing critical insights for strategic business decisions.

## View Report in Data Studio 
https://datastudio.google.com/u/0/reporting/8664e11f-f288-454a-aa05-a4989e1f94fd/page/p_6sdh04xy3d

## Pages
### 1. **Cover Page**
Summary of KPIs, key issues discovered, and recommended solutions for each problem

### 2. **Executive Summary** - Supply Chain Overview
High-level metrics and geographic performance analysis
- Total records, sales, profit, and margin metrics
- Sales distribution by division and state
- Factory performance ranking
- Interactive filters: Date range, Product, Region, State, Factory, Division

### 3. **Factory Efficiency Analysis** - Operational Performance
Compares factory productivity and cost metrics
- Efficiency scores by factory
- Cost per unit and profit per unit breakdown
- Factory performance comparison chart
- Identifies efficiency gaps requiring investigation

### 4. **Product Profitability Analysis** - Best & Worst Performers
Identifies top and underperforming products by margin
- Product-level profit margins and sales volume
- 15 products ranked by profitability
- Sales per unit and cost per unit analysis
- Actionable recommendations for inventory allocation

### 5. **Factory Optimization Analysis** - Route Optimization
Flags products for relocation to reduce shipping costs
- High-priority products flagged for relocation
- Optimization priority scoring
- 92.5% of records identified for review
- Geographic proximity recommendations

## Key Findings & Insight
### Financial Performance
| Metric | Value |
|--------|-------|
| **Total Sales** | $141,783.63 |
| **Total Cost** | $48,340.83 |
| **Total Profit** | $93,442.80 |
| **Average Profit Margin** | **66.51%** |

### Sales & Volume Insights
- **Highest Sales Volume:** California (~30K in sales)
- **Top-Selling Division:** Chocolate (~135K units)
- **Total Units Sold:** 38,654 across all products
- **Sales Concentration:** 3 states generate 60%+ of total sales

### Product Performance
**Top 3 Highest Margin Products:**
1. **Everlasting Gobstopper** - 80% profit margin (Secret Factory)
2. **Hair Toffee** - 77.78% profit margin (The Other Factory)
3. **Wonka Bar - Nutty Crunch Surprise** - 71.35% profit margin (Lot's O' Nuts)

**Lowest Margin Product:**
- **Wonka Gum** - 52% profit margin (The Other Factory)

**Performance Gap:** 59.41 points between highest and lowest efficiency factories

### Optimization Opportunities
- **49 products** flagged as HIGH PRIORITY for relocation
- **92.5%** of records identified for factory reassignment
- **Potential Impact:** Reduced transportation costs, faster delivery times
- **Target:** Move products to geographically closer factories

## Recommendations
### 1. Executive Summary - Regional Strategy
**Finding:** Sales heavily concentrated in California; most states underperforming  
**Action:** 
- Launch regional marketing campaigns in underperforming states
- Develop partnerships with local distributors
- Analyze barriers to entry in low-performing regions
- Consider price adjustments for competitive markets

### 2. Factory Efficiency - Operational Improvements
**Finding:** Large gap between Lot's O' Nuts (70) and The Other Factory (10)  
**Action:** 
- Conduct operational audit at The Other Factory
- Benchmark processes against Lot's O' Nuts
- Implement efficiency training programs
- Consider consolidating production from low-efficiency factories
- Invest in automation or equipment upgrades

### 3. Product Profitability - Inventory Management
**Finding:** Top 3 products show margins of 70%+ vs. bottom products at 50%  
**Action:** 
- Increase inventory levels for high-margin products (Everlasting Gobstopper, Hair Toffee)
- Allocate larger marketing budgets to top performers
- Launch promotion campaigns for low-margin products
- Review pricing strategy for underperforming items
- Consider discontinuing products below 50% margin threshold

### 4. Factory Optimization - Supply Chain Redesign
**Finding:** 92.5% of products shipped over long distances  
**Action:** 
- Relocate high-volume products to geographically closer factories
- Reduce average shipping days and transportation costs
- Establish product-factory assignment matrix
- Monitor shipping distances and costs post-relocation
- Expected savings: 20-30% reduction in logistics costs

## Workflow
### Data Pipeline Architecture
```
┌─────────────────────┐
│  Cloud Storage      │
│  Bucket (Raw Data)  │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  BigQuery           │
│  (Data Warehouse)   │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  SQL Views          │
│  (Transformations)  │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Data Studio        │
│  (Visualization)    │
└─────────────────────┘
```

### Process Steps
**1. Data Collection**
- Raw data stored in Google Cloud Storage bucket
- Data includes sales transactions, products, and factory information
- Format: CSV/structured table format

**2. Data Transformation and View Creation (BigQuery SQL)**
Created 4 key views:
- `supply_chain_metrics` - Base view with calculated columns
- `product_margin_analysis` - Product-level profitability
- `route_efficiency` - Shipping and cost analysis
- `factory_optimization_recommendations` - Priority scoring
- Applied aggregations, calculations, and business logic
- Generated metrics: profit margins, efficiency scores, optimization priority

**3. Visualization**
- Connected views to Data Studio
- Built a cover page to summarize analysis and recommendations
- Built 4 interactive dashboards with filters
- Enabled drill-down analysis by product, factory, region

## Tech Stack
| Component | Technology | Purpose |
|-----------|-----------|---------|
| **Storage** | Google Cloud Storage | Store raw data in cloud |
| **Data Warehouse** | Google BigQuery | Process & query dataset |
| **Transformation** | SQL | Build views & aggregate metrics |
| **Visualization** | Google Data Studio | Create interactive dashboards |

### SQL Skills Demonstrated
- Aggregate functions (SUM, AVG, COUNT, GROUP BY)
- LEFT JOIN 
- CASE statements for conditional logic  
- NULLIF handling  
- Mathematic calculations (ROUND, calculated KPIs)
- ORDER BY for sorting

## Data Source
- **Dataset:** US Candy Distributor
- **Source:** Maven Analytics 
- **Details:** Sales and geospatial factory to customer shipment data for a US national candy distributor, inlcuding information around customer & factory locations, sales orders & goals, and product details.
- **Link:** https://mavenanalytics.io/data-playground/us-candy-distributor

