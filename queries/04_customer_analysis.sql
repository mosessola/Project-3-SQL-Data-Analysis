-- ============================================================
-- 04. CUSTOMER ANALYSIS
-- Skill: GROUP BY, HAVING (filtering aggregated buckets),
-- ORDER BY, aggregations
-- Business question: Who are our top customers, and how many
-- customers actually come back for a second order?
-- ============================================================

-- Top 15 customers by total spend
SELECT
    CustomerID,
    COUNT(*)                   AS orders_placed,
    ROUND(SUM(TotalPrice), 2)  AS total_spend,
    ROUND(AVG(TotalPrice), 2)  AS avg_order_value
FROM orders
GROUP BY CustomerID
ORDER BY total_spend DESC
LIMIT 15;

-- Repeat customers only: HAVING filters the GROUP BY buckets,
-- something WHERE cannot do since COUNT(*) doesn't exist until
-- after grouping
SELECT
    CustomerID,
    COUNT(*)                   AS orders_placed,
    ROUND(SUM(TotalPrice), 2)  AS total_spend
FROM orders
GROUP BY CustomerID
HAVING COUNT(*) > 1
ORDER BY orders_placed DESC, total_spend DESC;

-- Repeat-purchase rate as a single summary number
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS repeat_customer_pct
FROM (
    SELECT CustomerID, COUNT(*) AS order_count
    FROM orders
    GROUP BY CustomerID
);
