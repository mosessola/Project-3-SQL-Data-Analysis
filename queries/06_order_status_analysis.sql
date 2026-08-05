-- ============================================================
-- 06. ORDER STATUS & FULFILLMENT
-- Skill: GROUP BY, aggregations, WHERE (row-level filter),
-- ORDER BY
-- Business question: How much revenue is at risk from orders
-- that never finish successfully?
-- ============================================================

-- Breakdown by status
SELECT
    OrderStatus,
    COUNT(*)                   AS orders,
    ROUND(SUM(TotalPrice), 2)  AS revenue,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_of_orders
FROM orders
GROUP BY OrderStatus
ORDER BY orders DESC;

-- WHERE clause example: isolate only the "at risk" orders
-- (Cancelled or Returned) and look at them individually
SELECT
    OrderID, CustomerID, Product, OrderStatus, TotalPrice
FROM orders
WHERE OrderStatus IN ('Cancelled', 'Returned')
ORDER BY TotalPrice DESC
LIMIT 20;

-- Total revenue tied up in failed orders vs. the rest of the business
SELECT
    ROUND(SUM(CASE WHEN OrderStatus IN ('Cancelled','Returned') THEN TotalPrice ELSE 0 END), 2) AS failed_revenue,
    ROUND(SUM(CASE WHEN OrderStatus NOT IN ('Cancelled','Returned') THEN TotalPrice ELSE 0 END), 2) AS healthy_revenue,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus IN ('Cancelled','Returned') THEN TotalPrice ELSE 0 END) / SUM(TotalPrice), 2) AS pct_revenue_at_risk
FROM orders;
