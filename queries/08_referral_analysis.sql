-- ============================================================
-- 08. REFERRAL SOURCE PERFORMANCE
-- Skill: GROUP BY, aggregations, ORDER BY
-- Business question: Which acquisition channels bring in the
-- most orders and revenue?
-- ============================================================

SELECT
    ReferralSource,
    COUNT(*)                   AS orders,
    ROUND(SUM(TotalPrice), 2)  AS revenue,
    ROUND(AVG(TotalPrice), 2)  AS avg_order_value,
    ROUND(100.0 * SUM(TotalPrice) / (SELECT SUM(TotalPrice) FROM orders), 2) AS pct_of_total_revenue
FROM orders
GROUP BY ReferralSource
ORDER BY revenue DESC;
