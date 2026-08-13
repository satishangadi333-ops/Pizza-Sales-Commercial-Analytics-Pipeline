-- ===================================================================
-- SYSTEM LAYER: COMPREHENSIVE BUSINESS PERFORMANCE PIPELINE
-- MODULE: pizza_sales_analytics_queries
-- ENTERPRISE DB ENGINE: MySQL Server (ANSI SQL Standard)
-- DOCUMENT TYPE: CORE OPERATIONAL REVENUE & LOGISTICS ANALYSIS
-- ===================================================================

USE pizzadb;

-- ===================================================================
-- LEVEL 1: STRATEGIC BUSINESS KEY PERFORMANCE INDICATORS (KPIs)
-- ===================================================================

-- TRANSACTION METRIC 1.1: Cumulative Gross Revenue Arrays
-- Enterprise Objective: Calculate total absolute revenue generated from all historical point-of-sale transactions.
SELECT SUM(total_price) AS Total_Revenue 
FROM pizza_sales;


-- TRANSACTION METRIC 1.2: Average Order Value (AOV Metric)
-- Enterprise Objective: Calculate the baseline arithmetic mean of financial capital captured per unique customer invoice.
SELECT ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS Avg_Order_Value 
FROM pizza_sales;


-- TRANSACTION METRIC 1.3: Total Quantity Volume Realization
-- Enterprise Objective: Aggregate the absolute sum of all independent physical units distributed across the commercial infrastructure.
SELECT SUM(quantity) AS Total_Pizzas_Sold 
FROM pizza_sales;


-- TRANSACTION METRIC 1.4: Absolute Structural Invoicing Volume
-- Enterprise Objective: Quantify total unique transactional data records securely captured within the operational database layer.
SELECT COUNT(DISTINCT order_id) AS Total_Orders 
FROM pizza_sales;


-- TRANSACTION METRIC 1.5: Volumetric Basket Density Index
-- Enterprise Objective: Compute the average inventory unit distribution density calculated per distinct customer transaction log.
SELECT ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 2) AS Avg_Pizzas_Per_Order 
FROM pizza_sales;


-- ===================================================================
-- LEVEL 2: TEMPORAL DEMAND SPECTRUMS & REVENUE DISTRIBUTION
-- ===================================================================

-- ANALYTICAL VIEW 2.1: Weekly Operational Demand Velocity
-- Enterprise Objective: Extract localized day-of-week transaction velocity trends to optimize labor allocation and retail staffing grids.
SELECT DAYNAME(order_date) AS Order_Day, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY DAYNAME(order_date)
ORDER BY Total_Orders DESC;


-- ANALYTICAL VIEW 2.2: Seasonal Macro-Economic Monthly Distribution
-- Enterprise Objective: Map chronological volume changes across fiscal months to identify recurring peak seasonal capacity limits.
SELECT MONTHNAME(order_date) AS Month_Name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY MONTHNAME(order_date)
ORDER BY Total_Orders DESC;


-- ANALYTICAL VIEW 2.3: Cross-Category Gross Revenue Contribution Mix
-- Enterprise Objective: Evaluate product segment market share density using subqueries to benchmark margin distributions.
SELECT pizza_category, 
       ROUND(SUM(total_price), 2) AS Total_Sales,
       ROUND((SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales)) * 100, 2) AS Percentage_of_Total_Sales
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Percentage_of_Total_Sales DESC;


-- ANALYTICAL VIEW 2.4: Core Physical Portfolio Sizing Allocations
-- Enterprise Objective: Track consumer preference distribution across available visual inventory dimensions to direct supply chain procurement paths.
SELECT pizza_size, 
       ROUND(SUM(total_price), 2) AS Total_Sales,
       ROUND((SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales)) * 100, 2) AS Percentage_of_Total_Sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY Percentage_of_Total_Sales DESC;


-- ANALYTICAL VIEW 2.5: Volumetric Category Throughput Logs
-- Enterprise Objective: Verify absolute unit velocity metrics across target business lines to ensure optimal fresh asset rotation schedules.
SELECT pizza_category, SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;


-- ===================================================================
-- LEVEL 3: PORTFOLIO PERFORMANCE FORENSICS (HIGH & LOW ALIGNMENTS)
-- ===================================================================

-- PERFORMANCE METRIC 3.1: Top 5 Highest Capital-Generating Assets
-- Enterprise Objective: Isolate the top five high-margin core operational items to drive active marketing strategy enhancements.
SELECT pizza_name, ROUND(SUM(total_price), 2) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC
LIMIT 5;


-- PERFORMANCE METRIC 3.2: Bottom 5 Lowest Capital-Generating Assets
-- Enterprise Objective: Identify stagnant stock keeping units (SKUs) falling below target margins for imminent menu elimination.
SELECT pizza_name, ROUND(SUM(total_price), 2) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC
LIMIT 5;


-- PERFORMANCE METRIC 3.3: Top 5 Highest Volume Asset Distributions
-- Enterprise Objective: Pinpoint the five assets generating the highest market movement to control fulfillment lane speeds.
SELECT pizza_name, SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity_Sold DESC
LIMIT 5;


-- PERFORMANCE METRIC 3.4: Bottom 5 Lowest Volume Asset Distributions
-- Enterprise Objective: Flag inventory rows operating at weak demand volumes to minimize holding costs and waste cycles.
SELECT pizza_name, SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity_Sold ASC
LIMIT 5;


-- PERFORMANCE METRIC 3.5: Top 5 Customer Order Penetration Drivers
-- Enterprise Objective: Discover which specific products create the highest multi-item market basket engagement profiles.
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC
LIMIT 5;


-- PERFORMANCE METRIC 3.6: Bottom 5 Customer Order Penetration Drivers
-- Enterprise Objective: Audit weak structural performance nodes to support systemic operational review choices.
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC
LIMIT 5;