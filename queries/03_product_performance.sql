-- ============================================================
-- 03. PRODUCT PERFORMANCE
-- Skill: GROUP BY, aggregations, ORDER BY, percentage-of-total
-- Business question: Which products drive the most revenue,
-- and what share of the business does each one represent?
-- ============================================================

SELECT
    Product,
    COUNT(*)                                              AS orders,
    SUM(Quantity)                                         AS units_sold,
    ROUND(SUM(TotalPrice), 2)                              AS revenue,
    ROUND(AVG(TotalPrice), 2)                              AS avg_order_value,
    ROUND(100.0 * SUM(TotalPrice) / (SELECT SUM(TotalPrice) FROM orders), 2) AS pct_of_total_revenue
FROM orders
GROUP BY Product
ORDER BY revenue DESC;
