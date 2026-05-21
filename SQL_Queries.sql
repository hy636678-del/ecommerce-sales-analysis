 USE ecommerce_analysis;
 SHOW TABLES;
-- =========================================  
-- SQL ANALYSIS : E-COMMERCE SALES PROJECT
-- =========================================

-- =========================================
-- Project Overview
-- =========================================

-- This SQL analysis was performed on the
-- Amazon E-Commerce Sales dataset exported
-- from Python Pandas to MySQL.

-- Goals:
-- 1. Identify sales trends
-- 2. Find top-performing categories
-- 3. Analyze revenue by states and cities
-- 4. Understand customer order patterns.

-- =========================================
-- 1. Total Sales Revenue
-- =========================================

-- Calculate total revenue generated
SELECT SUM(amount) AS total_sales
FROM sales;

-- =========================================
-- Insight
-- =========================================

-- Observation:
-- The business generated strong total revenue.

-- Meaning:
-- Customer demand and order volume are high.

-- Action:
-- Focus on expanding product availability
-- and marketing efforts.


-- =========================================
-- 2. Top Selling Categories
-- =========================================

-- Find top-selling categories by revenue
SELECT category,
SUM(amount) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;



-- =========================================
-- Insight
-- =========================================

-- Observation:
-- Some categories generated significantly
-- higher sales revenue.

-- Meaning:
-- Customers prefer products from these
-- categories.

-- Action:
-- Increase promotions and stock for
-- top-performing categories.



-- =========================================
-- 3. Top Revenue States
-- =========================================

-- Find top revenue-generating states
SELECT `ship-state`,
       SUM(amount) AS revenue
FROM sales
GROUP BY `ship-state`
ORDER BY revenue DESC;

-- =========================================
-- Insight
-- =========================================

-- Observation:
-- Certain states contributed more revenue.

-- Meaning:
-- These regions have stronger customer demand.

-- Action:
-- Target these states with focused
-- marketing campaigns.

-- =========================================
-- 4. Order Status Analysis
-- =========================================

-- Count total orders by order status
SELECT status,
       COUNT(*) AS total_orders
FROM sales
GROUP BY status;

-- =========================================
-- Insight
-- =========================================

-- Observation:
-- Most orders were successfully shipped.

-- Meaning:
-- The order fulfillment process is efficient.

-- Action:
-- Continue improving delivery services
-- and reduce cancellations.



-- =========================================
-- 5. Top Cities by Revenue
-- =========================================

-- Find top 10 cities by revenue
SELECT `ship-city`,
       SUM(amount) AS revenue
FROM sales
GROUP BY `ship-city`
ORDER BY revenue DESC
LIMIT 10;

-- =========================================
-- Insight
-- =========================================

-- Observation:
-- Metro cities generated the highest revenue.

-- Meaning:
-- Urban customers place more online orders.

-- Action:
-- Focus premium campaigns in metro areas.

-- =========================================
-- 6. Highest Quantity Sold
-- =========================================

-- Find categories with highest quantity sold
SELECT category,
       SUM(qty) AS total_quantity
FROM sales
GROUP BY category
ORDER BY total_quantity DESC;

-- =========================================
-- Insight
-- =========================================

-- Observation:
-- Some categories sold significantly
-- higher quantities.

-- Meaning:
-- These products have higher customer demand.

-- Action:
-- Maintain higher stock levels for
-- fast-selling products.

-- =========================================
-- SQL Conclusion
-- =========================================

-- This SQL analysis helped identify:
-- 1. High-performing product categories
-- 2. Top revenue-generating states and cities
-- 3. Customer order trends
-- 4. Product demand patterns

-- =========================================
-- SQL Concepts Used
-- =========================================
-- SELECT
-- GROUP BY
-- SUM
-- COUNT
-- ORDER BY
-- LIMIT