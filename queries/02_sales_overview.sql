-- ============================================================
-- 02. SALES OVERVIEW
-- Skill: aggregations (COUNT, SUM, AVG)
-- Business question: What's the overall size and health of
-- the business at a glance?
-- ============================================================

SELECT
    COUNT(*)                       AS total_orders,
    SUM(TotalPrice)                AS total_revenue,
    ROUND(AVG(TotalPrice), 2)      AS avg_order_value,
    SUM(Quantity)                  AS total_units_sold,
    ROUND(AVG(Quantity), 2)        AS avg_units_per_order,
    COUNT(DISTINCT CustomerID)     AS unique_customers
FROM orders;
