-- ============================================================
-- 05. PAYMENT METHOD ANALYSIS
-- Skill: GROUP BY, aggregations, ORDER BY
-- Business question: Which payment methods are customers
-- actually using, and does any one channel dominate?
-- ============================================================

SELECT
    PaymentMethod,
    COUNT(*)                    AS orders,
    ROUND(SUM(TotalPrice), 2)   AS revenue,
    ROUND(AVG(TotalPrice), 2)   AS avg_order_value,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_of_orders
FROM orders
GROUP BY PaymentMethod
ORDER BY revenue DESC;
